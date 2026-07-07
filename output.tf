output "vault-secrets" {
  value = data.vault_kv_secret_v2.example.data["username"]
  sensitive = true
}