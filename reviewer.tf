variable "collaborator_login" {
  type = string
}

resource "github_repository_collaborator" "reviewer" {
  repository = github_repository.lab.name
  username   = var.collaborator_login
  permission = "push"
}
