# Hetzner Cloud target (HOM-130).
#
# Planned resources:
# - hcloud_firewall with NO inbound rules (no SSH, no HTTP): traffic only arrives via the tunnel
# - hcloud_server (small shared vCPU) with cloud-init:
#     k3s, cloudflared (tunnel token for this demo), `cosign verify`, helm install of the shared chart,
#     `shutdown -h +<ttl>` as the self-destruct layer
# - every resource labelled with var.labels and expires-at
#
# Intentionally empty in the scaffold (HOM-127) so CI can validate the module interface first.
