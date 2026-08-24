variable "adf_name" {
  type        = string
  description = "Name of the Azure Data Factory instance."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group in which to deploy the Data Factory."
}

variable "location" {
  type        = string
  description = "Azure region for the Data Factory."
}

variable "tags" {
  type    = map(string)
  default = {}
}
