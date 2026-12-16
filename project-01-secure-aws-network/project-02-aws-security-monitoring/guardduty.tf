resource "aws_sns_topic" "security_alerts" {
  name = "${var.project_name}-alerts"
}

resource "aws_cloudwatch_event_rule" "guardduty_findings" {
  name = "${var.project_name}-guardduty-findings"
  description = "Capture GuardDuty security findings"

  event_pattern = jsonencode({
    source = ["aws.guardduty"]
    "detail-type" = ["GuardDuty Finding"]
  })
}

resource "aws_cloudwatch_event_target" "guardduty_to_sns" {
  rule = aws_cloudwatch_event_rule.guardduty_findings.name
  target_id = "SendToSNS"
  arn = aws_sns_topic.security_alerts.arn
}

resource "aws_sns_topic_policy" "security_alerts" {
  arn = aws_sns_topic.security_alerts.arn

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "events.amazonaws.com"
      }
      Action = "sns:Publish"
      Resource = aws_sns_topic.security_alerts.arn
      Condition = {
        ArnEquals = {
          "aws:SourceArn" = aws_cloudwatch_event_rule.guardduty_findings.arn
        }
      }
    }]
  })
}
