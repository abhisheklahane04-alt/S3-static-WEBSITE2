variable "aws_region" {
   default = "ap-south-1"
}


variable "aws_access_key" {
 default = "your access key"
}


variable "aws_secrt_key" {
   type = string
   description = "your secret key"
   sensitive = true
 default = ""
}


variable "aws_s3_bucket_name" {
   default = "demo-s3-day-4-skillected-bucket-101-batch-project"


 }


variable "aws_s3_bucket_region" {
 default = "ap-south-1"
}

