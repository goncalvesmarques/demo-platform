variable "demo_id" {
  description = "Demo identifier, used in names and labels."
  type        = string
}

variable "project" {
  description = "Application to deploy: api or cwyd."
  type        = string
}

variable "hostname" {
  description = "Public hostname served through the Cloudflare Tunnel."
  type        = string
}

variable "expires_at" {
  description = "RFC 3339 expiry time; written to labels and used by cloud-init for self-shutdown."
  type        = string
}

variable "labels" {
  description = "Labels applied to every resource (demo-id, project, managed-by)."
  type        = map(string)
}
