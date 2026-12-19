# AWS target (HOM-131).
#
# Planned resources:
# - aws_security_group with NO ingress rules: traffic only arrives via the tunnel
# - aws_instance (small, single region, IMDSv2 required, encrypted root volume)
#     instance_initiated_shutdown_behavior = "terminate"
#     cloud-init: k3s, cloudflared, `cosign verify`, helm install of the shared chart, `shutdown -h +<ttl>`
# - tags from var.labels plus expires-at (the permission boundary denies untagged creates)
#
# Credentials come from GitHub OIDC (no static keys). Intentionally empty in the scaffold (HOM-127).
