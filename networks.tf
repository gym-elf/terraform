resource "openstack_networking_network_v2" "private_network" {
  name = "private_network"
}

resource "openstack_networking_subnet_v2" "private_subnet" {
  name       = "private_subnet"
  network_id = openstack_networking_network_v2.private_network.id
  cidr       = "192.168.1.0/24"
  ip_version = 4
  gateway_ip = "192.168.1.1"
}

resource "openstack_networking_router_v2" "router_1" {
  name                = "router"
  external_network_id = data.openstack_networking_network_v2.external_network_1.id
}

resource "openstack_networking_router_interface_v2" "router_interface_1" {
  router_id = openstack_networking_router_v2.router_1.id
  subnet_id = openstack_networking_subnet_v2.private_subnet.id
}

data "openstack_networking_network_v2" "external_network_1" {
  external = true
}

resource "openstack_networking_port_v2" "server_port" {
  name       = "server_port"
  network_id = openstack_networking_network_v2.private_network.id
}

resource "openstack_networking_floatingip_v2" "floatingip_1" {
  pool = data.openstack_networking_network_v2.external_network_1.name
}

resource "openstack_networking_floatingip_associate_v2" "fip_assoc" {
  floating_ip = openstack_networking_floatingip_v2.floatingip_1.address
  port_id     = openstack_networking_port_v2.server_port.id
}
