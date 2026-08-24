terraform {
  required_version = ">= 1.8.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "prod" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

module "datalake" {
  source = "../../modules/datalake"

  storage_account_name = var.storage_account_name
  resource_group_name  = azurerm_resource_group.prod.name
  location             = azurerm_resource_group.prod.location
  tags                 = var.tags
}

module "data_factory" {
  source = "../../modules/data_factory"

  adf_name            = var.adf_name
  resource_group_name = azurerm_resource_group.prod.name
  location            = azurerm_resource_group.prod.location
  tags                = var.tags
}

module "synapse" {
  source = "../../modules/synapse"

  synapse_workspace_name                = var.synapse_workspace_name
  resource_group_name                    = azurerm_resource_group.prod.name
  location                               = azurerm_resource_group.prod.location
  storage_data_lake_gen2_filesystem_id   = module.datalake.zone_ids["gold"]
  sql_administrator_login                = var.sql_administrator_login
  sql_administrator_login_password       = var.sql_administrator_login_password
  tags                                   = var.tags
}

# Grants the Data Factory managed identity write access to the data lake
resource "azurerm_role_assignment" "adf_storage_contributor" {
  scope                = module.datalake.storage_account_id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = module.data_factory.principal_id
}

# Grants the Synapse managed identity write access to the data lake
resource "azurerm_role_assignment" "synapse_storage_contributor" {
  scope                = module.datalake.storage_account_id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = module.synapse.synapse_principal_id
}
