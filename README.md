# demo-platform

On-demand, short-lived demos for the projects on [goncalvesmarques.com](https://goncalvesmarques.com).

A visitor picks **where** a demo runs (a Hetzner VPS, AWS or my homelab) and **what** runs (a REST API or *Chat With Your Docs*, a RAG app). Terraform from this repository provisions it, the demo is reachable at `https://demo-<id>.goncalvesmarques.com`, and several independent layers make sure it is gone within **60 minutes**.

> **Status:** scaffold. Module interfaces and CI are in place; providers are being implemented one at a time (VPS → AWS → homelab).

## How it works

```mermaid
flowchart LR
  visitor([Visitor]) --> site[goncalvesmarques.com]
  site -->|POST /demos + Turnstile| api[demo-api<br/>Cloudflare Worker]
  api -->|workflow_dispatch| gha[GitHub Actions<br/>Terraform]
  gha --> state[(State<br/>Cloudflare R2)]
  gha --> vps[VPS<br/>Hetzner + k3s]
  gha --> aws[AWS<br/>EC2 + k3s]
  gha -->|commit request file| req[demo-requests repo]
  req -->|pull| argo[Homelab<br/>Argo CD]
  vps & aws & argo -->|outbound only| tunnel[Cloudflare Tunnel]
  tunnel --> url([demo-&lt;id&gt;.goncalvesmarques.com])
  api -. cron: expired .-> gha
```

## Design principles

| Principle | How |
| --- | --- |
| No inbound ports | Security groups and firewalls have no ingress rules; traffic only arrives through an outbound Cloudflare Tunnel. |
| No long-lived cloud keys | AWS via GitHub OIDC with a permission boundary (one region, allowed instance types, tagged resources only). |
| No cluster credentials in CI | The homelab target only commits a request file; Argo CD pulls it. |
| Nothing outlives its TTL | Control-plane cron → `terraform destroy`; VM self-shutdown (terminate on AWS); in-cluster reaper; tag-based sweeper; budget alarms. |
| Everything as code, everything pinned | Terraform, CI and policies live here; actions pinned by SHA, tools and binaries by version and checksum. |

## Repository layout

```
terraform/
  envs/demo/        root module: one workspace per demo, partial S3 backend for R2
  modules/vps/      Hetzner Cloud server + cloud-init (k3s, cloudflared, chart)
  modules/aws/      EC2 + cloud-init, no-ingress security group
  modules/homelab/  request file for the homelab (no Kubernetes API access)
  modules/dns/      Cloudflare Tunnel and demo-<id> CNAME
.github/workflows/  ci.yml: fmt, validate, tflint, checkov, gitleaks → gate
```

## Running locally

```bash
cd terraform/envs/demo
cp backend.hcl.example backend.hcl            # fill in the R2 account ID
export AWS_ACCESS_KEY_ID=... AWS_SECRET_ACCESS_KEY=...   # R2 token scoped to the state bucket
terraform init -backend-config=backend.hcl
terraform workspace select -or-create a1b2c3d4e5
terraform plan -var demo_id=a1b2c3d4e5 -var target=vps -var project=api
```

## Contributing

See [AGENTS.md](AGENTS.md) for the rules (public repo: no secrets, no home-network details) and the branch/PR conventions.
