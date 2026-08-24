output "storage_account_id" {
  value = azurerm_storage_account.datalake.id
}

output "primary_endpoint" {
  value = azurerm_storage_account.datalake.primary_dfs_endpoint
}

output "zone_ids" {
  value = { for k, v in azurerm_storage_data_lake_gen2_filesystem.zones : k => v.id }
}
