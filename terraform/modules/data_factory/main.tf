resource "azurerm_data_factory" "adf" {
  name                             = var.adf_name
  resource_group_name              = var.resource_group_name
  location                         = var.location
  managed_virtual_network_enabled  = true

  identity {
    type = "SystemAssigned"
  }

  tags = var.tags
}
