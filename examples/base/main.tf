module "example" {
  source = "../.."

  api_management_id = "/subscriptions/4c9233a8-b427-4590-8320-71830d3eac1f/resourceGroups/example-rg/providers/Microsoft.ApiManagement/service/example-apim"
  name              = "example"
  display_name      = "Example Workspace"
}
