variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "project" {
  description = "Name of the project which used in resource names"
  type        = string
  default     = "terraform-test-2"
}

variable "environment" {
  description = "Environment (dev, prod)"
  type        = string
  default     = "dev"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "Australia East"
}

variable "vnet_address_space" {
  description = "Address space for the virtual network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnets" {
  description = "Map of subnets"
  type = map(object({
    address_prefixes = list(string)
  }))
  default = {
    "public" = {
      address_prefixes = ["10.0.1.0/24"]
    },
    "private" = {
      address_prefixes = ["10.0.2.0/24"]
    }
  }
}
