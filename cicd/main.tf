terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.14.0"
    }
  }
}

provider "azurerm" {
  features {}
}



resource "azurerm_resource_group" "rg" {
  location = "cicd-group"
  name     = "eastus2"
}

resource "azurerm_storage_account" "storage" {
  name                = "continousdeployment"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  account_tier = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_storage_container" "example" {
  name                 = "aminesyo"
  resource_group_name  = azurerm_storage_account.storage.id
  container_access_type = "container"
}
