# Fetch all Azure AD domains

data "azuread_domains" "default" {}


# Select default domain dynamically

locals {
  default_domain = data.azuread_domains.default.domains[0].domain_name
}


# A-user: Viewer for all resources

resource "azuread_user" "a_user" {
  user_principal_name = "a-user@${local.default_domain}"
  display_name        = "A User"
  password            = var.a_user_password
}


# B-user: View AKS resources only

resource "azuread_user" "b_user" {
  user_principal_name = "b-user@${local.default_domain}"
  display_name        = "B User"
  password            = var.b_user_password
}


# C-user: Manage DNS records

resource "azuread_user" "c_user" {
  user_principal_name = "c-user@${local.default_domain}"
  display_name        = "C User"
  password            = var.c_user_password
}


# D-user: Region admin

resource "azuread_user" "d_user" {
  user_principal_name = "d-user@${local.default_domain}"
  display_name        = "D User"
  password            = var.d_user_password
}


# E-user: Subscription admin

resource "azuread_user" "e_user" {
  user_principal_name = "e-user@${local.default_domain}"
  display_name        = "E User"
  password            = var.e_user_password
}
