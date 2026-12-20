terraform {
  required_version = ">= 1.17.0, < 2.0.0"

  # Partial configuration: the real values come from `-backend-config=backend.hcl`
  # (see backend.hcl.example). State lives in Cloudflare R2, one workspace per demo.
  backend "s3" {}
}
