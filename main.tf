terraform {
  required_version = ">= 1.6.0"

  required_providers {
    github = {
      source  = "integrations/github"
      version = "6.7.3"
    }
  }
}

variable "github_owner" {
  type = string
}

provider "github" {
  owner = var.github_owner
}

resource "github_repository" "lab" {
  name        = "devops-terraform-lab"
  description = "Managed by Terraform"
  visibility  = "public"
  auto_init   = true
  has_issues  = true
}

output "repository_url" {
  value = github_repository.lab.html_url
}

resource "github_branch_protection" "main" {
  repository_id  = github_repository.lab.node_id
  pattern        = "main"
  enforce_admins = true
  required_pull_request_reviews {
    required_approving_review_count = 1
    dismiss_stale_reviews           = true
  }
}
