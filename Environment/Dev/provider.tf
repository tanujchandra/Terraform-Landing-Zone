terraform {
  backend "azurerm" {
    resource_group_name  = "rg-state"
    storage_account_name = "strtanuj"
    container_name       = "conttanuj"
    key                  = "rg.terraform.tfstate"
  }
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.76.0"
    }
  }
}


provider "azurerm" {
  features {}
}