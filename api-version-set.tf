resource "azurerm_api_management_workspace_api_version_set" "this" {
  for_each = var.api_version_sets

  name                        = each.key
  api_management_workspace_id = azurerm_api_management_workspace.this.id
  display_name                = each.value.display_name
  versioning_scheme           = each.value.versioning_scheme
  description                 = each.value.description != "" ? each.value.description : null
  version_header_name         = each.value.version_header_name != "" ? each.value.version_header_name : null
  version_query_name          = each.value.version_query_name != "" ? each.value.version_query_name : null

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace_api_version_set"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace_api_version_set"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace_api_version_set"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace_api_version_set"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
