resource "azurerm_api_management_workspace_certificate" "this" {
  for_each = var.certificates

  name                             = each.key
  api_management_workspace_id      = azurerm_api_management_workspace.this.id
  certificate_data_base64          = try(each.value.certificate_data_base64, null) != "" ? try(each.value.certificate_data_base64, null) : null
  password                         = try(each.value.password, null) != "" ? try(each.value.password, null) : null
  key_vault_secret_id              = try(each.value.key_vault_secret_id, null) != "" ? try(each.value.key_vault_secret_id, null) : null
  user_assigned_identity_client_id = try(each.value.user_assigned_identity_client_id, null) != "" ? try(each.value.user_assigned_identity_client_id, null) : null

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace_certificate"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace_certificate"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace_certificate"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_workspace_certificate"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
