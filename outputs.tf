
output "ec2_public_ip" {
  description = "Public IPv4 address of the EC2 instance"
  value       = aws_instance.terraform_lab.public_ip
}

output "ec2_instance_id" {
  description = "AWS EC2 instance ID"
  value       = aws_instance.terraform_lab.id
}

output "vpc_id" {
  description = "Terraform-managed VPC ID"
  value       = aws_vpc.terraform_lab.id
}
