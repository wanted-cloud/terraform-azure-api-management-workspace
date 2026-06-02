/*
 * # wanted-cloud/terraform-azure-api-management-workspace
 *
 * Terraform building block module for an Azure API Management Workspace and its workspace-scoped sub-resources (policy, policy fragments, named values, certificates, API version sets) plus workspace-scoped RBAC role assignments. Instantiate per team or tenant alongside a parent `terraform-azure-api-management` service.
 */

resource "azurerm_api_management_workspace" "this" {
  name              = var.name
  api_management_id = var.api_management_id
  display_name      = var.display_name
  description       = var.description != "" ? var.description : null

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
