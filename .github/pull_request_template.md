## What and why

<!-- One or two sentences. Link the Jira card: HOM-XXX -->

## How it was tested

<!-- terraform plan output summary, CI run, manual checks -->

## Checklist

- [ ] No secrets, tokens, state files or `*.tfvars` committed
- [ ] No home network details (LAN IPs, tailnet addresses, internal hostnames)
- [ ] Every new cloud resource carries the `demo-id`, `project` and `managed-by` labels/tags
- [ ] New resources cannot accept inbound traffic except through the Cloudflare Tunnel
- [ ] `CHANGELOG.md` updated with the Jira key
