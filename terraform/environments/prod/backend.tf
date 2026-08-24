terraform {
  backend "azurerm" {
    # Values supplied via `terraform init -backend-config=...` or environment
    # variables (ARM_ACCESS_KEY, etc.) to avoid hardcoding secrets in source control.
    resource_group_name  = "rg-tfstate-prod"
    storage_account_name = "sttfstateprodanalytics"
    container_name       = "tfstate"
    key                  = "data-ai-analytics/prod.terraform.tfstate"
  }
}
