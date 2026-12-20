# AGENTS.md — demo-platform

Guidance for anyone (human or AI agent) changing this repository.

## What this repo is

Infrastructure for on-demand, short-lived demos of portfolio projects. A visitor on goncalvesmarques.com picks a target (`vps`, `aws` or `homelab`) and a project (`api` or `cwyd`); a workflow runs Terraform from this repo and every layer tears the demo down within 60 minutes.

## Hard rules

- **This repository is public.** Never commit secrets, tokens, Terraform state, `*.tfvars`, `backend.hcl` or anything about the home network (LAN IPs, tailnet addresses, internal hostnames).
- **No inbound ports anywhere.** Security groups and firewalls have no ingress rules; public traffic only arrives through a Cloudflare Tunnel.
- **No cluster credentials in CI.** The `homelab` module only writes a request file to a separate repository; the homelab pulls it.
- **Label everything.** Every resource carries `demo-id`, `project`, `managed-by=demo-platform` and an expiry, because the sweeper and the AWS permission boundary depend on them.
- **Pin everything.** GitHub Actions by full commit SHA, tools and providers by exact version, downloaded binaries by checksum.

## Workflow

- Branch from `main` as `HOM-<number>-<short-description>`.
- Commit messages follow `type(HOM-<number>): summary` (e.g. `feat(HOM-130): add hcloud server`).
- Commits and PRs never mention AI assistance: no agent `Co-Authored-By` trailer and no `Generated with …` line.
- The `gate` check must be green before merge.
- Update `CHANGELOG.md` under `[Unreleased]` with the Jira key.

## Layout

```
terraform/envs/demo   root module (one workspace per demo, state in Cloudflare R2)
terraform/modules/*   vps (Hetzner), aws (EC2), homelab (request file), dns (Cloudflare)
.github/workflows     ci.yml (fmt, validate, tflint, checkov, gitleaks, gate)
```

## Local checks

```bash
terraform fmt -recursive terraform
for d in terraform/envs/* terraform/modules/*; do terraform -chdir="$d" init -backend=false && terraform -chdir="$d" validate; done
tflint --init && tflint --recursive --chdir=terraform --config "$PWD/.tflint.hcl"
```
