variable "qa_rg" {
  type = map(object({
    rgname   = string
    location = string
    }

  ))
}
variable "owner" {
  type = string
}
variable "env_vnet" {
  type = map(object({
    vnet          = string
    location      = string
    rgname        = string
    address_space = list(string)

    subnet = map(object({
      subnet_name      = string
      address_prefixes = list(string)
    }))
  }))
}
variable "envstore" {
  type = map(object({
    stname       = string
    location     = string
    rgname       = string
    art          = string
    account_tier = string
  }))
}
variable "container" {
  type = map(object({
    cont_name             = string

    container_access_type = string
  }))

}
variable "qa_public_ip" {
  type = map(object({
    public_ip_name              = string
    public_ip_location          = string
    public_ip_rgname            = string
    public_ip_allocation_method = string
  }))
}
variable "vms" {}