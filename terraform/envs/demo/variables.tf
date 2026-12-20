variable "demo_id" {
  description = "Random demo identifier (10 lowercase letters or digits). Used in the hostname, the workspace name and every tag/label."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]{10}$", var.demo_id))
    error_message = "demo_id must be exactly 10 lowercase letters or digits."
  }
}

variable "target" {
  description = "Where the demo runs: vps (Hetzner), aws (EC2) or homelab (Argo CD pull)."
  type        = string

  validation {
    condition     = contains(["vps", "aws", "homelab"], var.target)
    error_message = "target must be one of: vps, aws, homelab."
  }
}

variable "project" {
  description = "Which application the demo runs: api or cwyd (Chat With Your Docs)."
  type        = string

  validation {
    condition     = contains(["api", "cwyd"], var.project)
    error_message = "project must be one of: api, cwyd."
  }
}

variable "ttl_minutes" {
  description = "How long the demo lives before every teardown layer kicks in."
  type        = number
  default     = 60

  validation {
    condition     = var.ttl_minutes >= 15 && var.ttl_minutes <= 60
    error_message = "ttl_minutes must be between 15 and 60."
  }
}

variable "zone_name" {
  description = "Cloudflare zone that hosts the demo hostnames."
  type        = string
  default     = "goncalvesmarques.com"
}
