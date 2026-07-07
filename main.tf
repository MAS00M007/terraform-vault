provider "aws" {
  region = "ap-south-1"
}

provider "vault" {
  address = "http://127.0.0.1:8200"
  skip_child_token = true

  auth_login {
    path = "auth/approle/login"

    parameters = {
      role_id = var.role_id
      secret_id = var.secret_id
          }
  }
}

data "vault_kv_secret_v2" "example" {
  mount = "kv" 
  name  = "test-key"
}

