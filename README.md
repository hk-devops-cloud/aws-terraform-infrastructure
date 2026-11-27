# aws-terraform-infrastructure

# AWS Infrastructure Automation with Terraform

## Project Overview

Designed, deployed, and destroyed AWS cloud infrastructure using Terraform Infrastructure as Code (IaC).

Automated the provisioning of networking resources, security policies, and an Ubuntu EC2 instance in the AWS us-east-2 region.

## Technologies Used

- Terraform and HashiCorp AWS Provider
- Amazon VPC and EC2
- Internet Gateway and Route Tables
- Public Subnets
- AWS Security Groups
- Ubuntu Server 24.04
- AWS CLI and SSH
- Visual Studio Code

## Infrastructure Architecture

Internet → Internet Gateway → VPC (10.20.0.0/16) → Public Subnet (10.20.1.0/24) → EC2 Instance

The environment included a public route table, a Security Group restricting SSH to an authorized IP address, and an Ubuntu EC2 instance.

## Implementation

1. Configured Terraform and AWS CLI authentication.
2. Created a custom AWS VPC using Terraform.
3. Provisioned a public subnet.
4. Attached an Internet Gateway.
5. Created a route table and subnet association.
6. Configured Security Group ingress and egress rules.
7. Provisioned an Ubuntu EC2 instance using a Canonical AMI.
8. Configured Terraform outputs for resource IDs and the EC2 public IP.
9. Verified SSH access and inspected Terraform state.
10. Destroyed all nine managed resources using Terraform.

## Terraform Workflow

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform output
terraform state list
terraform plan -destroy
terraform destroy
```

## Troubleshooting

**Issue: Unsaved Terraform configuration**

Terraform reported no infrastructure changes because the updated configuration had not been saved in VS Code.

**Resolution:** Saved `main.tf` and reran `terraform plan`.

**Issue: Invalid AWS resource type**

Terraform rejected an incorrectly named Security Group rule resource.

**Resolution:** Corrected the resource type to `aws_vpc_security_group_egress_rule`.

## Security Practices

- Restricted inbound SSH to a single authorized IPv4 address.
- Used AWS CLI authentication rather than storing credentials in Terraform code.
- Excluded Terraform state and private variable files from version control.
- Reused an existing AWS key pair without exposing the private key.

## Project Outcome

Successfully automated an AWS infrastructure deployment involving nine Terraform-managed resources and verified the ability to recreate and remove the environment through code.

## Future Improvements

- Remote Terraform state management
- Reusable Terraform modules
- Automated deployment through GitHub Actions
- Multiple environments using separate state configurations
- Terraform security and policy scanning
