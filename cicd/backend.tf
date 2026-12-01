terraform {
  backend "azurerm" {
    storage_account_name = "storageaccountaminyo"
    container_name       = "githubactionstate"
    key                  = "estados.tfstate"
  }
}