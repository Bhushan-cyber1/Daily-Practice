terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.40.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "8c7f87da-a447-4222-8e07-a8253eaea14b"
}
resource "azurerm_resource_group" "rg78" {
  name     = "example-resources"
  location = "West Europe"
}
resource "azurerm_storage_account" "sa78" {
  name                     = "examplestorageaccount78"
  resource_group_name      = azurerm_resource_group.rg78.name
  location                 = azurerm_resource_group.rg78.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
 depends_on = [ azurerm_resource_group.rg78 ]
  #
}
resource "azurerm_storage_container" "container78" {
  name                  = "example-container"
  storage_account_name  = "examplestorageaccount78"
  container_access_type = "private"
    depends_on = [ azurerm_storage_account.sa78 ]
}