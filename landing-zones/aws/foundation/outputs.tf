output "organizational_unit_ids" {
  description = "Created organizational unit IDs."
  value       = { for key, unit in module.organizational_units : key => unit.id }
}

output "vpc_id" {
  description = "Foundation VPC ID."
  value       = module.network.vpc_id
}

output "subnet_ids" {
  description = "Foundation subnet IDs."
  value       = module.network.subnet_ids
}
