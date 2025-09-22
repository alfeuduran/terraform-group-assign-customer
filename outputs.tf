output "entra_id_group_object_id" {
  description = "Object ID of the Microsoft Entra ID group"
  value       = data.azuread_group.databricks_users.object_id
}

output "entra_id_group_display_name" {
  description = "Display name of the Microsoft Entra ID group"
  value       = data.azuread_group.databricks_users.display_name
}

output "databricks_group_id" {
  description = "ID of the created Databricks group"
  value       = databricks_group.external_group.id
}

output "databricks_group_display_name" {
  description = "Display name of the Databricks group"
  value       = databricks_group.external_group.display_name
}

output "databricks_group_external_id" {
  description = "External ID of the Databricks group (linked to Entra ID Object ID)"
  value       = databricks_group.external_group.external_id
}

output "workspace_permission_assignment_id" {
  description = "ID of the workspace permission assignment"
  value       = databricks_mws_permission_assignment.workspace_access.id
}

output "workspace_id" {
  description = "Workspace ID where the group was assigned"
  value       = databricks_mws_permission_assignment.workspace_access.workspace_id
}

output "group_permissions" {
  description = "Permissions assigned to the group in the workspace"
  value       = databricks_mws_permission_assignment.workspace_access.permissions
}

output "external_group_note" {
  description = "Note about external group management"
  value       = "External groups are managed automatically by Databricks via Entra ID sync. No manual role assignment needed."
}