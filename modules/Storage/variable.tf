variable "envstore" {
    type = map(object({
        stname = string
        location = string
        rgname = string
        art = string
        account_tier = string
 }))
}
    