resource "aws_cloudwatch_log_group" "security_logs" {
  name = "/aws/cloudtrail/${var.project_name}"
  retention_in_days = 90

  tags = {
    Name = "security-monitoring-logs"
    Project = var.project_name
  }
}
