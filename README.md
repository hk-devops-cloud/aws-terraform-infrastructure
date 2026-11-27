# aws-terraform-infrastructure

# AWS Infrastructure Automation with Terraform

## Project Overview

# AWS Infrastructure with Terraform

Terraform configuration for deploying a basic AWS network and Ubuntu EC2 instance in `us-east-2`.

The setup includes a custom VPC, public subnet, Internet Gateway, route table, Security Group, and EC2 instance. SSH access is restricted to a configurable IPv4 CIDR.

## Architecture

| Resource | Configuration |
|---|---|
| VPC | 10.20.0.0/16 |
| Public subnet | 10.20.1.0/24 |
| Internet Gateway | Attached to VPC |
| Route table | Default route via Internet Gateway |
| EC2 | Ubuntu 24.04, t3.micro |
| Security Group | SSH from specified /32 CIDR |
| Region | us-east-2 |

## Requirements

- Terraform
- AWS CLI with valid credentials
- Existing EC2 key pair in us-east-2

## Usage

Set the SSH CIDR in `terraform.tfvars`:

```hcl
ssh_cidr = "YOUR_PUBLIC_IP/32"
```

The current EC2 configuration references the key pair `EC2-1-Pairkey`. Update this in `main.tf` if using a different key pair.

Initialize and deploy:

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

Retrieve the instance IP:

```bash
terraform output -raw ec2_public_ip
```

Clean up when finished:

```bash
terraform destroy
```

## Notes

- Terraform state is stored locally and excluded from version control.
- The EC2 instance is deployed in a public subnet with a public IPv4 address.
- This is a single-instance lab environment without high availability.
- EC2, EBS, and public IPv4 usage may incur AWS charges.

## Verification

The deployment was tested by connecting to the Ubuntu instance over SSH and checking the deployed resources in AWS. A subsequent Terraform plan returned no changes.

All nine managed resources were successfully removed using `terraform destroy`.
