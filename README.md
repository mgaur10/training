# GCP Service Account Operation & Impersonation Training

This repository contains Terraform configurations to demonstrate Google Cloud Platform (GCP) Service Account creation, IAM role binding, VPC network setup, and Compute Engine instance provisioning with secure Identity-Aware Proxy (IAP) access.

## Architecture Overview

The configuration provisions the following resources:
1. **Google Service Account**: Created for compute instances with the `roles/compute.viewer` role assigned at the project level.
2. **VPC Network & Subnetwork**: A custom VPC network with automatic subnetwork creation disabled, and a dedicated subnetwork in the specified region.
3. **Firewall Rule**: Enables SSH access through Identity-Aware Proxy (IAP) by allowing ingress traffic from the IP range `35.235.240.0/20` on port 22.
4. **Compute Engine Instance**: A virtual machine (`n1-standard-2`) running Debian 12, configured to use the custom subnetwork and the created service account. OS Login is enabled for secure SSH access.

## Modernization Improvements

This repository has been modernized to adhere to enterprise-grade standards:
- **Terraform Version Upgrade**: Upgraded to require Terraform `>= 1.3.0` and Google/Google-Beta providers `>= 6.0.0, < 7.0.0`.
- **Network Configuration Bug Fix**: Fixed a critical bug where the Compute Engine instance was incorrectly assigned to the `"default"` network instead of the newly created custom subnetwork. This ensures proper isolation and allows the IAP firewall rule to function correctly.
- **Security & Sanitization**: Sanitized all sensitive data, replacing personal emails, project IDs, and service account keys with generic placeholders.
- **Code Quality**: Formatted all files using `terraform fmt` and validated the configuration using `terraform validate`.
- **Compliance**: Added Apache 2.0 license headers and pre-production disclaimers to all configuration files.

## Getting Started

### Prerequisites
- [Terraform](https://developer.hashicorp.com/terraform/downloads) `>= 1.3.0`
- A GCP Project with billing enabled
- GCP credentials configured locally or via environment variables

### Deployment

1. Clone the repository.
2. Navigate to the `SA-Operation&Impersonation` directory.
3. Update `terraform.tfvars` with your specific GCP configuration:
   ```hcl
   student_id_email     = "YOUR_EMAIL@example.com"
   project_id           = "YOUR_PROJECT_ID"
   service_account_name = "cepf-viewer"
   vpc_network_name     = "cepf-vpc"
   vm_name              = "cepf-vm"
   region               = "us-west1"
   zone                 = "us-west1-c"
   subnet               = "cepf-vpc-subnet"
   ```
4. Initialize Terraform:
   ```sh
   terraform init
   ```
5. Validate the configuration:
   ```sh
   terraform validate
   ```
6. Review the execution plan:
   ```sh
   terraform plan
   ```
7. Apply the configuration:
   ```sh
   terraform apply
   ```

## License

This project is licensed under the Apache License 2.0. See the LICENSE file for details.
