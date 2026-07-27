dev_rg = {
  rg1 = {
    rgname   = "dev_rg"
    location = "West Europe"
  }
  rg2 = {
    rgname   = "dev_rg1"
    location = "West Europe"
  }
}
owner = "Ashwani"
envstore = {
  store1 = {
    stname       = "storwa1"
    location     = "West Europe"
    art          = "LRS"
    rgname       = "dev_rg1"
    account_tier = "Standard"
  }
}
container = {
  contain1 = {
    cont_name             = "blobcont"
    container_access_type = "private"
    storname              = "storwa1"
  }
  contain2 = {
    cont_name             = "blobcont1"
    container_access_type = "private"
    storname              = "storwa1"
  }
}


env_vnet = {
  vnet1 = {
    vnet          = "qa_vnet"
    location      = "West Europe"
    rgname        = "dev_rg"
    address_space = ["10.0.0.0/16"]
    subnet = {
      subnet1 = {
        subnet_name      = "front_subnet"
        address_prefixes = ["10.0.1.0/24"]

      }
      subnet2 = {
        subnet_name      = "Azurebastionsubnet"
        address_prefixes = ["10.0.2.0/24"]

      }
      subnet3 = {
        subnet_name      = "back_subnet"
        address_prefixes = ["10.0.3.0/24"]

      }
    }
  }
}
qa_public_ip = {
  pub_ip1 = {
    public_ip_name              = "front_ip"
    public_ip_location          = "West Europe"
    public_ip_rgname            = "dev_rg"
    public_ip_allocation_method = "Static"
  }

  pub_ip2 = {
    public_ip_name              = "my_ip"
    public_ip_location          = "West Europe"
    public_ip_rgname            = "dev_rg"
    public_ip_allocation_method = "Static"
  }
}

vms = {
  vm1 = {
    nic_name        = "front_nic"
    nic_location    = "West Europe"
    rgname          = "dev_rg"
    vm_name         = "front-vm"
    vm_location     = "West Europe"
    vm_size         = "Standard_B1s"
    admin_username  = "Nemuadmin"
    admin_password  = "Nemuuser@123"
    nic_subnet_name = "front_subnet"
    nic_vnet        = "qa_vnet"
    nic_rgname      = "dev_rg"
    nic_pip_name    = "my_ip"

  }
}

