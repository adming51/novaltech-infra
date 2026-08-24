resource "azurerm_network_security_group" "mynsg" {
  for_each            = var.nsg
  name                = each.value.nsg_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  security_rule {
    name                       = each.value.rule_name
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

}


resource "azurerm_subnet_network_security_group_association" "example" {
  for_each                  = var.nsg
  subnet_id                 = data.azurerm_subnet.datasubnet[each.key].id
  network_security_group_id = azurerm_network_security_group.mynsg[each.key].id
}


