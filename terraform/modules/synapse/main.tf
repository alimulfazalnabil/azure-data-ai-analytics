resource "azurerm_synapse_workspace" "synapse" {
  name                                 = var.synapse_workspace_name
  resource_group_name                  = var.resource_group_name
  location                             = var.location
  storage_data_lake_gen2_filesystem_id = var.storage_data_lake_gen2_filesystem_id
  sql_administrator_login              = var.sql_administrator_login
  sql_administrator_login_password     = var.sql_administrator_login_password

  identity {
    type = "SystemAssigned"
  }

  tags = var.tags
}

# Allows Azure services (ADF, Power BI) to reach the workspace endpoints
resource "azurerm_synapse_firewall_rule" "allow_azure_services" {
  name                 = "AllowAllWindowsAzureIps"
  synapse_workspace_id = azurerm_synapse_workspace.synapse.id
  start_ip_address     = "0.0.0.0"
  end_ip_address       = "0.0.0.0"
}

resource "azurerm_synapse_spark_pool" "spark" {
  name                 = var.spark_pool_name
  synapse_workspace_id = azurerm_synapse_workspace.synapse.id
  node_size_family     = "MemoryOptimized"
  node_size            = var.spark_node_size
  cache_size           = 100

  auto_scale {
    max_node_count = var.spark_max_nodes
    min_node_count = var.spark_min_nodes
  }

  auto_pause {
    delay_in_minutes = 15
  }

  spark_version = "3.4"

  tags = var.tags
}
