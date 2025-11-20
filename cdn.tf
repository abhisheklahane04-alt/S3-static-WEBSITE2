resource "aws_cloudfront_origin_access_identity" "oai" {
 comment = "OAI for static site"
}


resource "aws_cloudfront_distribution" "cdn" {
 enabled             = true
 comment             = "CDN for static website"
 default_root_object = "index.html"


 origin {
   domain_name = aws_s3_bucket.demo-s3-day-4-bucket.bucket_regional_domain_name
   origin_id   = "s3-origin-${aws_s3_bucket.demo-s3-day-4-bucket.id}"


   s3_origin_config {
     origin_access_identity = aws_cloudfront_origin_access_identity.oai.cloudfront_access_identity_path
   }
 }


 default_cache_behavior {
   allowed_methods  = ["GET", "HEAD"]
   cached_methods   = ["GET", "HEAD"]
   target_origin_id = "s3-origin-${aws_s3_bucket.demo-s3-day-4-bucket.id}"


   viewer_protocol_policy = "redirect-to-https"


   forwarded_values {
     query_string = false
     cookies { forward = "none" }
   }


   min_ttl     = 0
   default_ttl = 3600
   max_ttl     = 86400
 }


 custom_error_response {
   error_code            = 404
   response_code         = 200
   response_page_path    = "/index.html"
   error_caching_min_ttl = 300
 }


 price_class = "PriceClass_100"


 restrictions {
   geo_restriction {
     restriction_type = "none"
   }
 }


 viewer_certificate {
   cloudfront_default_certificate = true
 }
}


