resource "selectel_vpc_project_v2" "project1" {
  name = "f"
}

resource "selectel_iam_serviceuser_v1" "user1" {
  name     = "user1"
  password = var.password_user1

  role {
    role_name   = "member"
    scope       = "project"
    project_id  = selectel_vpc_project_v2.project1.id
   }
}
