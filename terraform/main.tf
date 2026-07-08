############################
# Resource Group
############################

resource "azurerm_resource_group" "terrarg" {
  name     = "terrarg"
  location = var.resource_group_location
}
# resource "azurerm_storage_account" "terrasa" {
#   name                     = "terrasa886076"
#   resource_group_name      = azurerm_resource_group.terrarg.name
#   location                 = var.resource_group_location
#   account_tier             = "Standard"
#   account_replication_type = "LRS"
# }
# resource "azurerm_storage_container" "terrasacontainer" {
#   for_each = toset(["data","code","scripts"])
#   name                  = each.value
#   storage_account_id    = azurerm_storage_account.terrasa.id
#   container_access_type = "private"
# }

# resource "azurerm_storage_blob" "terrasablob" {
#   for_each = tomap(
#   {   doc1 = "1.pdf"
#       doc2 = "2.pdf"
#       doc3 = "3.pdf"
#     })
#   name                 = "${each.key}.pdf"
#   storage_account_name   = azurerm_storage_account.terrasa.name
#   storage_container_name = azurerm_storage_container.terrasacontainer["data"].name
#   type                 = "Block"
#   source               = each.value
# }



###########Section 1###############
resource "azurerm_virtual_network" "terravnet" {
  name                = var.terralandingzone.production.virtualnetworkname
  location            = var.resource_group_location
  resource_group_name = azurerm_resource_group.terrarg.name
  address_space       = [var.terralandingzone.production.virtualnetworkcidrblock]
}

resource "azurerm_subnet" "terrasubnet" {
  for_each = var.terralandingzone.production.subnets
  name                 = each.key
  resource_group_name  = azurerm_resource_group.terrarg.name
  virtual_network_name = azurerm_virtual_network.terravnet.name
  address_prefixes     = [each.value.cidrblock]
}
resource "azurerm_network_interface" "terrasubnet1_nic" {
  name                = var.terralandingzone.production.networkinterfacename
  location            = var.resource_group_location
  resource_group_name = azurerm_resource_group.terrarg.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.terrasubnet["terrasubnet01"].id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = azurerm_public_ip.terrapubip.id
  }
}

resource "azurerm_public_ip" "terrapubip" {
  name                = var.terralandingzone.production.publicipaddressname
  resource_group_name = azurerm_resource_group.terrarg.name
  location            = var.resource_group_location
  allocation_method   = "Static"

}

resource "azurerm_network_security_group" "terransg" {
  name                = var.terralandingzone.production.networksecuritygroupname
  location            = var.resource_group_location
  resource_group_name = azurerm_resource_group.terrarg.name

  security_rule {
    name                       = "terransg_rule"
    priority                   = 300
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "3389"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_subnet_network_security_group_association" "terrasubnet1_nsg" {
  for_each = azurerm_subnet.terrasubnet
  subnet_id                 = azurerm_subnet.terrasubnet[each.key].id
  network_security_group_id = azurerm_network_security_group.terransg.id
}

resource "azurerm_windows_virtual_machine" "terawinvm" {
  name                = var.terralandingzone.production.virtualmachinename
  resource_group_name = azurerm_resource_group.terrarg.name
  location            = var.resource_group_location
  size                = "Standard_D2s_v3"
  admin_username      = azurerm_key_vault_secret.vmpassword.name
  admin_password      = azurerm_key_vault_secret.vmpassword.value
  network_interface_ids = [
    azurerm_network_interface.terrasubnet1_nic.id
  ]
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Premium_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-Datacenter"
    version   = "latest"
  }
}

# resource "azurerm_managed_disk" "terradatadisk1" {
#   name                 = "${var.vm_name}-disk1"
#   location             = var.resource_group_location
#   resource_group_name  = azurerm_resource_group.terrarg.name
#   storage_account_type = "Standard_LRS"
#   create_option        = "Empty"
#   disk_size_gb         = 10
# }

# resource "azurerm_virtual_machine_data_disk_attachment" "example" {
#   managed_disk_id    = azurerm_managed_disk.terradatadisk1.id
#   virtual_machine_id = azurerm_windows_virtual_machine.terawinvm.id
#   lun                = "0"
#   caching            = "ReadWrite"
# }
