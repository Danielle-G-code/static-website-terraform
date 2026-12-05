# outputs.tf     ← output values

# removed bucket_website_output as S3 is now fully private

output "cloudfront_url" {
    value = aws_cloudfront_distribution.website_distribution.domain_name
}