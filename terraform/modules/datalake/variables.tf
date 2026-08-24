variable "storage_account_name" {
  type        = string
  description = "Name of the Data Lake Gen2 storage account (must be globally unique, lowercase, no dashes)."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group in which to deploy the storage account."
}

variable "location" {
  type        = string
  description = "Azure region for the storage account."
}

variable "tags" {
  type    = map(string)
  default = {}
}
