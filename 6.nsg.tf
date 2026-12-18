resource "azurerm_network_security_group" "webnsg" {
  name = "webnsg40"
  resource_group_name = "TCS-TF-Labs"
  location = "centralindia"
  tags = {
    purpose = "demo nsg01s"
  }
}
resource "azurerm_network_security_rule" "webrule40" {
  name                        = "httpallow"
  priority                    = 1000
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "80"
  #destination_port_ranges      = ["80", "443","555-560"]
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = "TCS-TF-Labs"
  network_security_group_name = azurerm_network_security_group.webnsg.name
}
resource "azurerm_network_security_rule" "Allow-WebSubnet-To-DB" {
  name                        = "Allow-WebSubnet-To-DB"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  #destination_port_range      = "80"
  destination_port_ranges      = [ "1443","3306"]
  source_address_prefix       = "10.40.1.0/24"
  destination_address_prefix  = "10.40.2.0/24"
  resource_group_name         = "TCS-TF-Labs"
  network_security_group_name = azurerm_network_security_group.webnsg.name
}