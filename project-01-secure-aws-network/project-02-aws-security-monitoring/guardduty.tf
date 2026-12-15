resource "aws_guardduty_detector" "security" {
  enable = true

  tags = {
    Project = var.project_name
  }
}
