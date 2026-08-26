output "id" {
  description = "Numeric folder ID."
  value       = google_folder.this.folder_id
}

output "name" {
  description = "Folder resource name."
  value       = google_folder.this.name
}
