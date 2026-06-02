variable "api_management_id" {
  description = "The ID of the parent Azure API Management service (Classic Premium SKU) that hosts this workspace."
  type        = string
}

variable "name" {
  description = "Name of the API Management workspace. Used as the workspace identifier on the parent APIM service."
  type        = string
}

variable "display_name" {
  description = "Human-readable display name of the API Management workspace."
  type        = string

  validation {
    condition     = length(var.display_name) > 0
    error_message = "display_name must be a non-empty string."
  }
}

variable "description" {
  description = "Description of the API Management workspace."
  type        = string
  default     = ""
}

variable "role_assignments" {
  description = "List of workspace-scoped role assignments. Each entry is forwarded to `azurerm_role_assignment` scoped at the workspace ID."
  type = list(object({
    role_definition_name = optional(string, "")
    role_definition_id   = optional(string, "")
    principal_id         = string
    principal_type       = optional(string, "")
    condition            = optional(string, "")
    condition_version    = optional(string, "")
    description          = optional(string, "")
    name                 = optional(string, "")
  }))
  default = []
}

variable "named_values" {
  description = "Map of workspace-scoped named values keyed by the resource name. Each value supports either a literal `value` or a `value_from_key_vault` reference."
  type = map(object({
    display_name = string
    value        = optional(string)
    secret       = optional(bool, false)
    tags         = optional(list(string), [])
    value_from_key_vault = optional(object({
      secret_id          = string
      identity_client_id = optional(string)
    }))
  }))
  default = {}
}

variable "certificates" {
  description = "Map of workspace-scoped certificates keyed by the resource name. Each entry must set exactly one of `certificate_data_base64` (with optional `password`) or `key_vault_secret_id` (with optional `user_assigned_identity_client_id`)."
  type = map(object({
    certificate_data_base64          = optional(string)
    password                         = optional(string)
    key_vault_secret_id              = optional(string)
    user_assigned_identity_client_id = optional(string)
  }))
  default = {}
}

variable "policy" {
  description = "Optional workspace-scoped policy. Exactly one of `xml_content` or `xml_link` must be set when this variable is not null."
  type = object({
    xml_content = optional(string)
    xml_link    = optional(string)
  })
  default = null

  validation {
    condition = var.policy == null ? true : (
      (try(var.policy.xml_content, null) != null && try(var.policy.xml_link, null) == null) ||
      (try(var.policy.xml_content, null) == null && try(var.policy.xml_link, null) != null)
    )
    error_message = "When `policy` is set, exactly one of `xml_content` or `xml_link` must be provided."
  }
}

variable "policy_fragments" {
  description = "Map of workspace-scoped policy fragments keyed by the resource name."
  type = map(object({
    xml_content = string
    description = optional(string, "")
    xml_format  = optional(string, "")
  }))
  default = {}
}

variable "api_version_sets" {
  description = "Map of workspace-scoped API version sets keyed by the resource name."
  type = map(object({
    display_name        = string
    versioning_scheme   = string
    description         = optional(string, "")
    version_header_name = optional(string, "")
    version_query_name  = optional(string, "")
  }))
  default = {}
}
