variable "env_rg" {
    type = map(object( {
        rgname = string
        location = string
    }

    ))
}
variable "owner" {
    type = string
}
