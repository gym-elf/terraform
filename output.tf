output "login" {
  value = var.login
}

output "password" {
  value = var.password
  sensitive = true
}

output "access_key" {
  value = var.access_key
  sensitive = true
}

output "secret_key" {
  value = var.secret_key
  sensitive = true
}

output "password_user1" {
  value = var.password_user1
  sensitive = true
}
