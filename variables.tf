variable "account_id" {
  description = "Databricks Account ID"
  type        = string
}

variable "workspace_id" {
  description = "Databricks Workspace ID (numeric)"
  type        = string
}

variable "workspace_host" {
  description = "Databricks Workspace Host URL"
  type        = string
}

variable "group_name" {
  description = "Name of the Microsoft Entra ID group to sync"
  type        = string
  default     = "alfeudatabricksusers"
}

variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}

# Note: assign_workspace_user_role variable removed as external groups
# don't use databricks_group_role - they are managed automatically

# Service Principal Authentication Variables
variable "client_id" {
  description = "Azure Service Principal Application (Client) ID"
  type        = string
}

variable "client_secret" {
  description = "Azure Service Principal Secret"
  type        = string
  sensitive   = true
}

variable "tenant_id" {
  description = "Azure Tenant ID"
  type        = string
}

variable "workspace_resource_group" {
  description = "Resource group name where the Databricks workspace is located"
  type        = string
}

variable "workspace_name" {
  description = "Name of the Databricks workspace resource in Azure"
  type        = string
}