rgs = {
  rg1 = {
    name     = "rg-tanuj"
    location = "centralindia"
  }
}
vnets = {
  vnet1 = {
    vnet_name                = "vnet-tanuj"
    location            = "centralindia"
    rg_name = "rg-tanuj"
    address_space       = ["10.0.0.0/16"]

  }
}

subnets = {
  subnet1 = {
    subnet_name                 = "frontend-subnet"
    rg_name  = "rg-tanuj"
    vnet_name = "vnet-tanuj"
    address_prefixes     = ["10.0.1.0/24"]
  }
  snet2 = {
    subnet_name                 = "backend-subnet"
    rg_name  = "rg-tanuj"
    vnet_name = "vnet-tanuj"
    address_prefixes     = ["10.0.2.0/24"]
  }

}

public_ip = {
  pip1 = {
    public_ip_name                = "pip-tanuj-frontend-vm"
    resource_group_name = "rg-tanuj"
    location            = "centralindia"
    allocation_method   = "Static"
  }
}


nics = {
  nic1 = {
    nic_name        = "frontend-vm-nic"
    rg_name     = "rg-tanuj"
    location    = "centralindia"
    vnet_name   = "vnet-tanuj"
    subnet_name = "frontend-subnet"
    pip_name    = "pip-tanuj-frontend-vm"
  }
}

vms = {
  vm1 = {
    nic_name        = "frontend-vm-nic"
    vm_name        = "frontend-vm"
    rg_name         = "rg-tanuj"
    location        = "centralindia"
    vnet_name   = "vnet-tanuj"
    subnet_name = "frontend-subnet"
    public_ip_name    = "pip-tanuj-frontend-vm"
    vm_size         = "Standard_DC1ds_v3"
    admin_username  = "devopsadmin"
    admin_password  = "Tanuj@12345"
  }
}

