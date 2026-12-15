resource "aws_sns_topic" "security_alerts" {
  name = "${var.project_name}-alerts"
}

resource "aws_cloudwatch_metric_alarm" "guardduty_findings" {
  alarm_name = "${var.project_name}-guardduty-findings"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods = 1
  metric_name = "FindingCount"
  namespace = "AWS/GuardDuty"
  period = 300
  statistic = "Sum"
  threshold = 0

  alarm_description = "Alert when GuardDuty detects security findings."

  dimensions = {
    DetectorId = aws_guardduty_detector.security.id
  }

  alarm_actions = [aws_sns_topic.security_alerts.arn]
}
