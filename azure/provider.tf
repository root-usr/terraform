terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.51.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.6"
    }
    # provider for api
    http = {
      source  = "hashicorp/http"
      version = "3.4.4"
    }
  }
}

provider "azurerm" {
  features {}
}

data "azurerm_subscription" "current" {}