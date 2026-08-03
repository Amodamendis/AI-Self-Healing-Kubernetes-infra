resource "aws_ecr_repository" "spiker_app" {
  name                 = var.spiker_app_repo_name
  image_tag_mutability = "MUTABLE"
  force_destroy        = true

  image_scanning_configuration {
    scan_on_push = false
  }
}

resource "aws_ecr_repository" "agent" {
  name                 = var.agent_repo_name
  image_tag_mutability = "MUTABLE"
  force_destroy        = true

  image_scanning_configuration {
    scan_on_push = false
  }
}