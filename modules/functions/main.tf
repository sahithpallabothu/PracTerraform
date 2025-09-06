
#function using consumption plan
resource "azurerm_app_service_plan" "az_app_service_plan_function"{
  name                = var.function_service_plan_name
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
  kind                = "FunctionApp"

  sku {
    tier = "Dynamic"
    size = "Y1"
  }
}