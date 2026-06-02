resource "azurerm_api_management_workspace_policy_fragment" "this" {
  for_each = var.policy_fragments

  name                        = each.key
  api_management_workspace_id = azurerm_api_management_workspace.this.id
  xml_content                 = each.value.xml_content
  description                 = each.value.description != "" ? each.value.description : null
  xml_format                  = each.value.xml_format != "" ? each.value.xml_format : null

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace_policy_fragment"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace_policy_fragment"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace_policy_fragment"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace_policy_fragment"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
