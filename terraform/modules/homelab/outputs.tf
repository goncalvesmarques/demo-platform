output "url" {
  description = "Public URL of the demo."
  value       = "https://${var.hostname}"
}

output "metadata" {
  description = "Demo metadata echoed back for the control plane."
  value = {
    target     = "homelab"
    demo_id    = var.demo_id
    project    = var.project
    expires_at = var.expires_at
    labels     = var.labels
  }
}
