variable "resource_group_name" {
  description = "The name of the resource group where the storage account will be created."
  type        = string
  
}

variable "location" {
  description = "The Azure region where the storage account will be created."
  type        = string
  
}

variable "sql_server_name"{
    type=string
    description = "Name of Sql Server"
}

variable "sql_db_name"{
  type = string
  description = "Name of Sql DB"
}

variable "admin_sql_password" {
  type = string
  description = "The admin password for the SQL server."
  sensitive = true
  
}

variable "admin_sql_username" {
  type = string
  description = "The admin username for the SQL server."
  
}