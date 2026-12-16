output "cloudtrail_bucket_name" {
  description = "S3 bucket storing CloudTrail logs"
  value = aws_s3_bucket.cloudtrail_logs.bucket
}

output "cloudtrail_trail_arn" {
  description = "ARN of the security monitoring trail"
  value = aws_cloudtrail.security_trail.arn
}

output "cloudtrail_trail_name" {
  description = "Name of the CloudTrail trail"
  value = aws_cloudtrail.security_trail.name
}

output "guardduty_detector_id" {
  description = "GuardDuty detector ID"
  value = aws_guardduty_detector.security.id
}

output "security_alerts_topic_arn" {
  description = "SNS topic ARN for security alerts"
  value = aws_sns_topic.security_alerts.arn
}

output "security_log_group_name" {
  description = "CloudWatch log group for CloudTrail"
  value = aws_cloudwatch_log_group.security_logs.name
}
