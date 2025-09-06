variable "resource_group_name" {
  description = "The name of the resource group where the resources will be created."
  type        = string
}

variable "location" {
  description = "The Azure region where the resources will be created."
  type        = string
}

#virtual machine variables
variable "vm_name" {
  description = "The name of the virtual machine."
  type        = string
  
}

#Flag to enable or disable the creation of the virtual machine
variable "enable_vm" {
  description = "Flag to enable or disable the creation of the virtual machine."
  type        = bool  
}

variable "admin_password" {
  description = "The admin password for the virtual machine."
  type        = string
  sensitive   = true
}

#----------------------------------------
#storage account variables
#-----------------------------------------
variable "storage_account_name" {
  description = "The name of the storage account."
  type        = string
  
}

variable "enable_storage_account" {
  description = "Flag to enable or disable the creation of the storage account."
  type        = bool
  
}

variable "storage_account_container_name" {
  description = "The name of the storage account container."
  type        = string
  
}

#---------------------------------------
 # sql database variables
#--------------------------------------
variable "enable_sql_db" {
  description = "Flag to enable or disable the creation of the sql database."
  type        = bool
}

variable "sql_server_name"{
    type=string
    description = "Name of Sql Server"
}

variable "sql_db_name"{
  type = string
  description = "Name of Sql DB"
}

variable "admin_sql_username" {
  type = string
  description = "The admin username for the SQL server."
  
}

variable "admin_sql_password" {
  type = string
  description = "The admin password for the SQL server."
  sensitive = true
  
}