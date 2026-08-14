output "storage_account_id" {
  description = "The ID of the storage account."
  value       = azurerm_storage_account.sa.id
}

output "storage_account_name" {
  description = "The name of the storage account."
  value       = azurerm_storage_account.sa.name
}

output "primary_blob_endpoint" {
  description = "The primary blob endpoint URL."
  value       = azurerm_storage_account.sa.primary_blob_endpoint
}

output "container_ids" {
  description = "A map of container names to their resource IDs."
  value       = { for k, v in azurerm_storage_container.containers : k => v.id }
}