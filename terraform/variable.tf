variable "terralandingzone" {
  description = "Name of the landing zone"
  type = map(object(
    {
      virtualnetworkname=string
      virtualnetworkcidrblock=string
      subnets=map(object(
    {
        cidrblock=string
    }))
      networkinterfacename=string
      publicipaddressname=string
      virtualmachinename=string
      networksecuritygroupname=string
    }
   ))
}

variable "resource_group_location" {
  description = "Location of the resource group"
  type        = string
}

# variable "network_interfaces_count" {
#   description = "Number of network interfaces to create"
#   type        = number
# }
