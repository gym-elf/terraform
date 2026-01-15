variable "login" {
  description = "Login for the service user"
  type        = string
}
variable "password" {
  description = "Password for the service user"
  type        = string
  sensitive   = true
}

variable "access_key" {
  description = "Key for the bucket"
  type        = string
  sensitive   = true
}

variable "secret_key" {
  description = "Key for the bucket"
  type        = string
  sensitive   = true
}

variable "password_user1" {
  description = "Password for the service user"
  type        = string
  sensitive   = true
}
