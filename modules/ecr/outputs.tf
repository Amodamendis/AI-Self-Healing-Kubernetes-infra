output "spiker_app_repository_url" {
  value = aws_ecr_repository.spiker_app.repository_url
}

output "agent_repository_url" {
  value = aws_ecr_repository.agent.repository_url
}