output "url" {
  description = "Public URL of the demo."
  value       = one(concat(module.vps[*].url, module.aws[*].url, module.homelab[*].url))
}

output "expires_at" {
  description = "RFC 3339 time after which every teardown layer removes the demo."
  value       = local.expires_at
}

output "dns_hostname" {
  description = "Hostname managed by the dns module."
  value       = module.dns.hostname
}
