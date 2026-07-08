# vm_name = "terrawinvm"
# admin_username = "terrauser"
# admin_password = "Welcome@12345"
resource_group_location = "Central India"
terralandingzone={
      production={
        virtualnetworkname="terravnet"
        virtualnetworkcidrblock="10.0.0.0/16"
      subnets={
        terrasubnet01={cidrblock="10.0.0.0/24"}
        terrasubnet02={cidrblock="10.0.1.0/24"}
      }
        networkinterfacename="terrainterface01"
        publicipaddressname="terrapubip01"
        virtualmachinename="terrawinvm01"
        networksecuritygroupname="terransg01"
      }
}