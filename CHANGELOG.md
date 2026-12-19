# Changelog

All notable changes to this project are documented here. Each entry links its Jira card.

## [Unreleased]

### Added

- Repository scaffold: Terraform root `terraform/envs/demo` with a partial S3 backend for Cloudflare R2 (one workspace per demo), module interfaces for `vps`, `aws`, `homelab` and `dns`, CI with `terraform fmt`/`validate`, `tflint`, `checkov` and `gitleaks` behind a single `gate` check, PR template and contributor guide (HOM-127).
