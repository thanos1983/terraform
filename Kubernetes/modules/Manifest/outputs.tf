output "id" {
  description = "The id of manifest."
  value       = kubernetes_manifest.manifest.id
}

output "object" {
  description = "The object of manifest."
  value       = kubernetes_manifest.manifest.object
}
