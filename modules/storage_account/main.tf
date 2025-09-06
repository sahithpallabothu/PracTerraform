resource "azurerm_storage_account" "storage_account" {
  
  name                     = var.storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  
  
 #use this if you dont want to use soft delete of storage account 
  blob_properties {
    delete_retention_policy {
      #peremenantly deletes the storage account
      permanent_delete_enabled = true
    }
  }
  #end of removing soft delete configuration

  tags = {
    environment = "lab"
  }
  
}

#creating a container in the storage account
resource "azurerm_storage_container" "container" {
  name                  = var.storage_account_container_name
  storage_account_id    = azurerm_storage_account.storage_account.id
  container_access_type = "private"
  depends_on = [ azurerm_storage_account.storage_account ]

}

/*
  within storage container need to create 2 virtual directories

  az-images
  az-pdfs

  and each virtual directory should have 2 files
*/

resource "azurerm_storage_blob" "image1" {
  name = "images/car_1.png"
  storage_account_name = azurerm_storage_account.storage_account.name
  storage_container_name = azurerm_storage_container.container.name
  type = "Block"
  source = "${path.module}/resources/images/car_1.png"
  metadata = {
    "title" = "Image 1",
    "description" = "This is Image of a car."
  }
  depends_on = [ azurerm_storage_container.container ]
}

resource "azurerm_storage_blob" "image2" {
  name = "images/car_2.png"
  storage_account_name = azurerm_storage_account.storage_account.name
  storage_container_name = azurerm_storage_container.container.name
  type = "Block"
  source = "${path.module}/resources/images/car_2.png"
  metadata = {
    "title" = "Image 2",
    "description" = "This is Image of a car."
  }
  depends_on = [ azurerm_storage_container.container ]
}

resource "azurerm_storage_blob" "pdf1" {
  name = "pdfs/Test_Pdf1.pdf"
  storage_account_name = azurerm_storage_account.storage_account.name
  storage_container_name = azurerm_storage_container.container.name
  type = "Block"
  source = "${path.module}/resources/pdfs/Test_Pdf1.pdf"
  metadata = {
    "title" = "Pdf 1",
    "description" = "This is a sample pdf."
  }
  depends_on = [ azurerm_storage_container.container ]
}

resource "azurerm_storage_blob" "pdf2" {
  name = "pdfs/Test_Pdf2.pdf"
  storage_account_name = azurerm_storage_account.storage_account.name
  storage_container_name = azurerm_storage_container.container.name
  type = "Block"
  source = "${path.module}/resources/pdfs/Test_Pdf2.pdf"
  depends_on = [ azurerm_storage_container.container ]
}