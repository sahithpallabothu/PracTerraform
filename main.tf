terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.34.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
  features {}
  #we are using below settings as we are using labs environment but in real world you can remove this
  use_cli = true
  resource_provider_registrations = "none"
}

#Resouce Group -- As we are using labs resource grp is already created
# Uncomment the following lines if you want to create a new resource group

# resource "azurerm_resource_group" "rg_grp" {
#   name     = var.resource_group_name
#   location = var.location
# }

#virtual machine module
module "virtual_machine" {
  source              = "./modules/virtual_machine"
  count = var.enable_vm ? 1 : 0
  resource_group_name = var.resource_group_name
  location            = var.location
  vm_name             = var.vm_name
  admin_username      = "adminuser" # Replace with your desired admin username
  admin_password      = var.admin_password # Replace with your desired admin password
  
}


#storage account module
module "storage_account" {
  source              = "./modules/storage_account"
  count = var.enable_storage_account ? 1 : 0
  resource_group_name = var.resource_group_name
  location            = var.location
  storage_account_name = var.storage_account_name
  storage_account_container_name = var.storage_account_container_name
}


#sql db module
module "sql_database" {
  source = "./modules/sqlserver"
  count = var.enable_sql_db ? 1 : 0
  resource_group_name = var.resource_group_name
  location = var.location
  sql_db_name = var.sql_db_name
  sql_server_name = var.sql_server_name
  admin_sql_password = var.admin_password
  admin_sql_username = var.admin_sql_username
}


#function app module

# module "function_app" {
#   source = "./modules/functions"

  
# }