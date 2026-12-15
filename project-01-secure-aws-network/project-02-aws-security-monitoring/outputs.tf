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
