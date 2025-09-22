# Data source to fetch the Microsoft Entra ID group
data "azuread_group" "databricks_users" {
  display_name     = var.group_name
  security_enabled = true
}

# Create external group in Databricks Account
# This group will be linked to the Entra ID group via external_id
resource "databricks_group" "external_group" {
  provider     = databricks.accounts
  display_name = var.group_name
  external_id  = data.azuread_group.databricks_users.object_id
}

# Assign the group to the workspace with USER permissions
resource "databricks_mws_permission_assignment" "workspace_access" {
  provider     = databricks.accounts
  workspace_id = var.workspace_id
  principal_id = databricks_group.external_group.id
  permissions  = ["USER"]
}


