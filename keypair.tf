resource "openstack_compute_keypair_v2" "ssh_key" {
  name       = "keypair"
  public_key = file("~/.ssh/id_ed25519.pub")
}
