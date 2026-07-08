terraform {
  required_version = ">= 1.5"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.58.0"
    }
  }
}

provider "azurerm" {
  subscription_id = "6624be5f-ecc9-4003-9a06-088a747e8d51"
  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
  }
}
