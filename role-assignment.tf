resource "azurerm_role_assignment" "this" {
  for_each = {
    for ra in var.role_assignments :
    "${ra.principal_id}|${coalesce(ra.role_definition_name, ra.role_definition_id, "unset")}" => ra
  }

  scope                = azurerm_api_management_workspace.this.id
  name                 = each.value.name != "" ? each.value.name : null
  role_definition_name = each.value.role_definition_name != "" ? each.value.role_definition_name : null
  role_definition_id   = each.value.role_definition_id != "" ? each.value.role_definition_id : null
  principal_id         = each.value.principal_id
  principal_type       = each.value.principal_type != "" ? each.value.principal_type : null
  condition            = each.value.condition != "" ? each.value.condition : null
  condition_version    = each.value.condition_version != "" ? each.value.condition_version : null
  description          = each.value.description != "" ? each.value.description : null

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_role_assignment"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_role_assignment"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_role_assignment"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
