output "synapse_workspace_id" {
  value = azurerm_synapse_workspace.synapse.id
}

output "synapse_principal_id" {
  value = azurerm_synapse_workspace.synapse.identity[0].principal_id
}

output "spark_pool_id" {
  value = azurerm_synapse_spark_pool.spark.id
}
