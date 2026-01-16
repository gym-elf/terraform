terraform {
  required_providers {
    selectel = {
      source = "selectel/selectel" 
    }
    openstack = {
      source = "terraform-provider-openstack/openstack"
    }
  }

backend "s3" {
    endpoints                    = { s3 = "https://s3.ru-7.storage.selcloud.ru" }
    key                          = "f.teraformfstates"
    region                       = "ru-7"   
    skip_region_validation       = true   
    skip_credentials_validation  = true
    skip_requesting_account_id   = true
    skip_s3_checksum             = true
    skip_metadata_api_check      = true
 }
}


provider  "selectel" {
    region = "ru-7b"
    auth_region = "ru-7"
    domain_name = "519084"
    username    = var.login
    password    = var.password
    auth_url    = "https://cloud.api.selcloud.ru/identity/v3/"
}

provider "openstack" {
  auth_url    = "https://cloud.api.selcloud.ru/identity/v3"
  domain_name = "519084"
  tenant_id   = selectel_vpc_project_v2.project1.id
  user_name   = var.login
  password    = var.password
  region      = "ru-7"
}
