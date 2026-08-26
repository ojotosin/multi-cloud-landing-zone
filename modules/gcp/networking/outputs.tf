output "network_id" {
  description = "VPC network ID."
  value       = google_compute_network.this.id
}

output "network_self_link" {
  description = "VPC network self link."
  value       = google_compute_network.this.self_link
}

output "subnet_ids" {
  description = "Subnet IDs keyed by input name."
  value       = { for key, subnet in google_compute_subnetwork.this : key => subnet.id }
}
