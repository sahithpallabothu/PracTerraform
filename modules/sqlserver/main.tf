
resource "azurerm_mssql_server" "pracsqlserver" {
  name                         = var.sql_server_name
  resource_group_name          = var.resource_group_name
  location                     = var.location
  version                      = "12.0"
  administrator_login          = vsr.amdin_sql_username
  administrator_login_password = var.admin_sql_password
}

data "azurerm_mssql_database" "sqldb" {
  name      = var.sql_db_name
  server_id = azurerm_mssql_server.pracsqlserver.id
  collation    = "SQL_Latin1_General_CP1_CI_AS"

}

