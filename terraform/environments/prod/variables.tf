variable "resource_group_name" {
  type        = string
  description = "Name of the resource group for the production data platform."
}

variable "location" {
  type        = string
  description = "Azure region for all resources."
  default     = "eastus"
}

variable "storage_account_name" {
  type        = string
  description = "Globally unique name for the Data Lake Gen2 storage account."
}

variable "adf_name" {
  type        = string
  description = "Name of the Azure Data Factory instance."
}

variable "synapse_workspace_name" {
  type        = string
  description = "Name of the Synapse Analytics workspace."
}

variable "sql_administrator_login" {
  type        = string
  description = "SQL administrator login for the Synapse workspace."
  default     = "sqladminuser"
}

variable "sql_administrator_login_password" {
  type        = string
  description = "SQL administrator password for the Synapse workspace."
  sensitive   = true
}

variable "tags" {
  type    = map(string)
  default = {
    project     = "azure-data-ai-analytics"
    environment = "prod"
  }
}
