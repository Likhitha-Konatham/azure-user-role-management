# Get subscription dynamically

data "azurerm_subscription" "primary" {}

# Resource group for AKS 

resource "azurerm_resource_group" "aks_rg" {
  name     = var.aks_rg_name
  location = var.aks_rg_location
}

# Resource group to simulate region-specific admin

resource "azurerm_resource_group" "region_rg" {
  name     = var.region_rg_name
  location = var.region_rg_location
}

# DNS Zone example (internal test domain)

resource "azurerm_dns_zone" "dns_zone" {
  name                = var.dns_zone_name
  resource_group_name = azurerm_resource_group.aks_rg.name
}

# -------------------------------
# Role Assignments
# -------------------------------

# A-user: Viewer for all resources

resource "azurerm_role_assignment" "a_user_reader" {
  principal_id         = azuread_user.a_user.object_id
  role_definition_name = "Reader"
  scope                = data.azurerm_subscription.primary.id
}

# B-user: View AKS resources only

resource "azurerm_role_assignment" "b_user_aks_viewer" {
  principal_id         = azuread_user.b_user.object_id
  role_definition_name = "Azure Kubernetes Service Cluster User Role"
  scope                = azurerm_resource_group.aks_rg.id
}

# C-user: DNS Contributor

resource "azurerm_role_assignment" "c_user_dns_contributor" {
  principal_id         = azuread_user.c_user.object_id
  role_definition_name = "DNS Zone Contributor"
  scope                = azurerm_dns_zone.dns_zone.id
}

# D-user: Region-specific admin

resource "azurerm_role_assignment" "d_user_region_admin" {
  principal_id         = azuread_user.d_user.object_id
  role_definition_name = "Contributor"
  scope                = azurerm_resource_group.region_rg.id
}

# E-user: Full subscription admin

resource "azurerm_role_assignment" "e_user_owner" {
  principal_id         = azuread_user.e_user.object_id
  role_definition_name = "Owner"
  scope                = data.azurerm_subscription.primary.id
}
