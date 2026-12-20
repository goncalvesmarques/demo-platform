locals {
  # First-level subdomain on purpose: Cloudflare Universal SSL only covers *.<zone>.
  hostname   = "demo-${var.demo_id}.${var.zone_name}"
  expires_at = timeadd(plantimestamp(), "${var.ttl_minutes}m")

  # Applied to every resource; the sweeper and the permission boundary rely on them.
  labels = {
    "demo-id"    = var.demo_id
    "project"    = var.project
    "managed-by" = "demo-platform"
  }

  common = {
    demo_id    = var.demo_id
    project    = var.project
    hostname   = local.hostname
    expires_at = local.expires_at
    labels     = local.labels
  }
}

module "dns" {
  source = "../../modules/dns"

  hostname = local.hostname
  labels   = local.labels
}

module "vps" {
  source = "../../modules/vps"
  count  = var.target == "vps" ? 1 : 0

  demo_id    = local.common.demo_id
  project    = local.common.project
  hostname   = local.common.hostname
  expires_at = local.common.expires_at
  labels     = local.common.labels
}

module "aws" {
  source = "../../modules/aws"
  count  = var.target == "aws" ? 1 : 0

  demo_id    = local.common.demo_id
  project    = local.common.project
  hostname   = local.common.hostname
  expires_at = local.common.expires_at
  labels     = local.common.labels
}

module "homelab" {
  source = "../../modules/homelab"
  count  = var.target == "homelab" ? 1 : 0

  demo_id    = local.common.demo_id
  project    = local.common.project
  hostname   = local.common.hostname
  expires_at = local.common.expires_at
  labels     = local.common.labels
}
