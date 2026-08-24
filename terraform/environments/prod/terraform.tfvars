# Example values — override locally or via CI/CD secrets.
# Do NOT commit real secrets (e.g. sql_administrator_login_password) to source control.

resource_group_name    = "rg-data-ai-analytics-prod"
location                = "eastus"
storage_account_name    = "stdataanalyticsprod"
adf_name                = "adf-data-analytics-prod"
synapse_workspace_name  = "synw-data-analytics-prod"
sql_administrator_login = "sqladminuser"

tags = {
  project     = "azure-data-ai-analytics"
  environment = "prod"
  owner       = "data-platform-team"
}
