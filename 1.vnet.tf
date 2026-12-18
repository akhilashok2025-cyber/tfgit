provider "azurerm" {
    features{}
}
#create a vnet in TCS-TF-Labs with address block
resource "azurerm_virtual_network" "vnet" {
  name = "vnet30"
  resource_group_name = "TCS-TF-Labs"
  location = "centralindia"
  address_space = [ "10.30.0.0/16" ]
  tags = {
    purpose = "demo"
    git = "true"
    env = "devenv"
  }
}