variable "env_vnet" {
    type = map(object({
        vnet = string
        location = string
        rgname = string
        address_space = list (string)
    
    subnet = map(object({
      subnet_name      = string
      address_prefixes = list(string)
    }))
    }))
}
variable "owner" {
type = string
}
