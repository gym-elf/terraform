resource "selectel_vpc_project_v2" "project1" {
  name = "f"
}

resource "selectel_iam_serviceuser_v1" "user1" {
  name     = "user1"
  password = "t+X.JL,RHvZ^@A8V_Z]8"

  role {
    role_name   = "member"
    scope       = "project"
    project_id  = selectel_vpc_project_v2.project1.id
   }
}
