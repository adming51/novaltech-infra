resource "azurerm_public_ip" "mypip" {
  for_each            = var.pub_ip
  name                = each.value.pip_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  allocation_method   = each.value.allocation_method
}
