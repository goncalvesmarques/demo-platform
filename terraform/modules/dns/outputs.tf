output "hostname" {
  description = "Published hostname."
  value       = var.hostname
}

output "comment" {
  description = "Comment stored on the DNS record, used by the sweeper to match demo records."
  value       = join(" ", [for k in sort(keys(var.labels)) : "${k}=${var.labels[k]}"])
}
