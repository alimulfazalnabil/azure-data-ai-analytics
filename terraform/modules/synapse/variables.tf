variable "synapse_workspace_name" {
  type        = string
  description = "Name of the Synapse workspace."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group in which to deploy the Synapse workspace."
}

variable "location" {
  type        = string
  description = "Azure region for the Synapse workspace."
}

variable "storage_data_lake_gen2_filesystem_id" {
  type        = string
  description = "ID of the Data Lake Gen2 filesystem (e.g. the 'gold' zone) backing the Synapse workspace."
}

variable "sql_administrator_login" {
  type        = string
  description = "SQL administrator login for the built-in Synapse SQL pool."
}

variable "sql_administrator_login_password" {
  type        = string
  description = "SQL administrator password for the built-in Synapse SQL pool."
  sensitive   = true
}

variable "spark_pool_name" {
  type        = string
  default     = "sparkpool01"
  description = "Name of the Synapse Spark pool."
}

variable "spark_node_size" {
  type        = string
  default     = "Small"
  description = "Node size for the Spark pool."
}

variable "spark_min_nodes" {
  type        = number
  default     = 3
  description = "Minimum node count for Spark pool autoscaling."
}

variable "spark_max_nodes" {
  type        = number
  default     = 10
  description = "Maximum node count for Spark pool autoscaling."
}

variable "tags" {
  type    = map(string)
  default = {}
}
