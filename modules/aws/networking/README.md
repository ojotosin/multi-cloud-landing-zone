# AWS Networking Module

Creates a DNS-enabled VPC, typed public/private subnets, internet routing, one NAT gateway per private-subnet Availability Zone, dedicated private route tables, and optional VPC flow logs in CloudWatch.

Private-subnet AZs must have a public subnet in the same AZ when NAT is enabled. Required tags are `Environment`, `Owner`, `CostCenter`, and `ManagedBy`.
