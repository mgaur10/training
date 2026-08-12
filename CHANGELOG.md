# Changelog

All notable changes to this project will be documented in this file.

## [1.1.0] - 2025-02-17

### Added
- Added `README.md` with detailed architecture overview, modernization summary, and deployment instructions.
- Added `CHANGELOG.md` to track repository updates.
- Added Apache 2.0 license headers and pre-production disclaimers to all Terraform files.

### Changed
- **Upgraded Terraform & Providers**:
  - Set minimum required Terraform version to `>= 1.3.0`.
  - Configured `google` and `google-beta` providers to use version constraints `>= 6.0.0, < 7.0.0`.
- **Sanitized Configurations**:
  - Replaced hardcoded personal emails, project IDs, and service account keys with generic placeholders in `terraform.tfvars` and `variable.tf`.

### Fixed
- **Network Configuration Bug**:
  - Fixed the `google_compute_instance.default` resource which was incorrectly pointing to the `"default"` network. It now correctly references the custom subnetwork `google_compute_subnetwork.vpc_subnetwork.id`, allowing the IAP firewall rule to apply correctly and secure SSH access to function.
