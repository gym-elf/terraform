resource "openstack_compute_flavor_v2" "test_flavor" {
  for_each = var.flavors
  
  name     = each.key
  vcpus    = each.value.vcpus
  ram      = each.value.ram
  disk     = each.value.disk
}

resource "openstack_compute_instance_v2" "flavor_small" {
  name       = "lf_server"
  image_name = "Ubuntu 24.04 LTS 64-bit"
  flavor_id  = openstack_compute_flavor_v2.test_flavor["flavor_littles"].id
  key_pair   = openstack_compute_keypair_v2.ssh_key.name

  network {
    port = openstack_networking_port_v2.server_port.id
  }

  security_groups = [openstack_networking_secgroup_v2.ssh.name]
}

