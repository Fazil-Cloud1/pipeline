terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.38.1"
    }
  }

  backend "azurerm" {
    resource_group_name  = "chan-rg"
    storage_account_name = "sachan1"
    container_name       = "chancont"
    key                  = "joey.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}

  subscription_id = "027bc23a-8a9d-41f9-b17f-65bf7ca72059"
}
