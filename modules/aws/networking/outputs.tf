output "vpc_id" {
  description = "VPC ID."
  value       = aws_vpc.this.id
}

output "subnet_ids" {
  description = "Subnet IDs keyed by input name."
  value       = { for key, subnet in aws_subnet.this : key => subnet.id }
}

output "public_subnet_ids" {
  description = "Public subnet IDs."
  value       = [for key in keys(local.public_subnets) : aws_subnet.this[key].id]
}

output "private_subnet_ids" {
  description = "Private subnet IDs."
  value       = [for key in keys(local.private_subnets) : aws_subnet.this[key].id]
}

output "nat_gateway_ids" {
  description = "NAT gateway IDs keyed by Availability Zone."
  value       = { for key, gateway in aws_nat_gateway.this : key => gateway.id }
}
