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

variable "flavors" {
  description = "Map of flavors"
  type = map(object({
    vcpus = number
    ram   = number
    disk  = number
  }))
  
  default = {
    flavor_littles = {
      vcpus = 1
      ram   = 1024
      disk  = 5
    },
    
    flavor_middle = {
      vcpus = 2
      ram   = 2048
      disk  = 10
    },
    
    flavor_biggest = {
      vcpus = 4
      ram   = 8192
      disk  = 15
    }
  }
}
