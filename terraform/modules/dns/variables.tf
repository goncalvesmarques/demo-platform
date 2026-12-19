variable "hostname" {
  description = "Hostname to publish, e.g. demo-<id>.goncalvesmarques.com."
  type        = string
}

variable "labels" {
  description = "Demo labels, written to the DNS record comment so the sweeper can find it."
  type        = map(string)
}
