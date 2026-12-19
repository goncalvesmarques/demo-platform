# Cloudflare DNS and Tunnel (HOM-130, HOM-131).
#
# Planned resources:
# - a Cloudflare Tunnel per cloud demo (the homelab uses a fixed tunnel)
# - a proxied CNAME demo-<id> -> <tunnel-id>.cfargotunnel.com, with the demo labels in the record comment
#
# The Cloudflare token is scoped to DNS Edit and Tunnel Edit on this zone only.
# Intentionally empty in the scaffold (HOM-127).
