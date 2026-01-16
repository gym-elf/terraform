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

output "flavor_ids" {
  value = { for name, flavor in openstack_compute_flavor_v2.test_flavor : name => flavor.id }
}

output "floating_ip_address" {
  value = openstack_networking_floatingip_v2.floatingip_1.address
  description = "The floating IP address assingned"
  }
  
 output "floating_ip_id" {
  value = openstack_networking_floatingip_v2.floatingip_1.id
  description = "The ID of thhe floating IP "
  } 
 
