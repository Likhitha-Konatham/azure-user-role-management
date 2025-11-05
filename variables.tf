
# User Passwords

variable "a_user_password" {
  description = "Password for A User"
  type        = string
  sensitive   = true
}

variable "b_user_password" {
  description = "Password for B User"
  type        = string
  sensitive   = true
}

variable "c_user_password" {
  description = "Password for C User"
  type        = string
  sensitive   = true
}

variable "d_user_password" {
  description = "Password for D User"
  type        = string
  sensitive   = true
}

variable "e_user_password" {
  description = "Password for E User"
  type        = string
  sensitive   = true
}


# Resource Group & DNS Zone

variable "aks_rg_name" {
  description = "Resource group name for AKS"
  type        = string
  default     = "aks-resource-group"
}

variable "aks_rg_location" {
  description = "Location for AKS resource group"
  type        = string
  default     = "East US"
}

variable "region_rg_name" {
  description = "Resource group name for region admin"
  type        = string
  default     = "region-admin-rg"
}

variable "region_rg_location" {
  description = "Location for region admin resource group"
  type        = string
  default     = "West Europe"
}

variable "dns_zone_name" {
  description = "DNS Zone name"
  type        = string
  default     = "test.internal"
}
