terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">=3.66.0"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = ">=2.40.0"
    }
    databricks = {
      source  = "databricks/databricks"
      version = ">=1.0.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
  client_id       = var.client_id
  client_secret   = var.client_secret
  tenant_id       = var.tenant_id
}

provider "azuread" {
  client_id     = var.client_id
  client_secret = var.client_secret
  tenant_id     = var.tenant_id
}

# Provider for Databricks Account-level operations
provider "databricks" {
  alias                = "accounts"
  account_id           = var.account_id
  host                 = "https://accounts.azuredatabricks.net"
  azure_client_id      = var.client_id
  azure_client_secret  = var.client_secret
  azure_tenant_id      = var.tenant_id
}

# Provider for Databricks Workspace-level operations
provider "databricks" {
  alias                           = "workspace"
  host                            = var.workspace_host
  azure_client_id                 = var.client_id
  azure_client_secret             = var.client_secret
  azure_tenant_id                 = var.tenant_id
  azure_workspace_resource_id     = "/subscriptions/${var.subscription_id}/resourceGroups/${var.workspace_resource_group}/providers/Microsoft.Databricks/workspaces/${var.workspace_name}"
}