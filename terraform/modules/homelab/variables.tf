variable "demo_id" {
  description = "Demo identifier, used in the request file and the namespace name."
  type        = string
}

variable "project" {
  description = "Application to deploy: api or cwyd."
  type        = string
}

variable "hostname" {
  description = "Public hostname served through the homelab demo tunnel."
  type        = string
}

variable "expires_at" {
  description = "RFC 3339 expiry time; the in-cluster demo-reaper deletes the namespace after it."
  type        = string
}

variable "labels" {
  description = "Labels applied to the demo namespace (demo-id, project, managed-by)."
  type        = map(string)
}
