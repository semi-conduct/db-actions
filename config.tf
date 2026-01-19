terraform {
  required_providers {
    mysql = {
      source  = "petoju/mysql"
      version = ">= 3.0"
    }
  }
}

provider "mysql" {
  endpoint = var.db_host
  username = var.privileges_user
  password = var.privileges_pass
  tls      = false
}