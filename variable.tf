variable "privileges_user" {
  type    = string
  default = "root"
}

variable "privileges_pass" {
  type    = string
  default = "123"
}

variable "db_host" {
  type    = string
  default = "mysql.local"
}

variable "mysql_users" {
  type = map(object({
    password      = optional(string, null)
    host          = optional(string, "%")
    databases     = optional(list(string), [])
    db_grants     = optional(list(string), [])
    global_grants = optional(list(string), [])
    tls_option    = optional(string, "NONE")
  }))
  default = {}
}