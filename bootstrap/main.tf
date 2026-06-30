provider "aws" {
 region="ap-south-1"
 assume_role {

   role_arn = "arn:aws:iam::423308949200:role/shopsphere-devops-role"

 }
}


resource "aws_s3_bucket" "terraform_state" {

 bucket="shopsphere-terraform-state"

}


resource "aws_dynamodb_table" "terraform_lock" {

 name="terraform-lock"

 billing_mode="PAY_PER_REQUEST"

 hash_key="LockID"


 attribute {

  name="LockID"

  type="S"

 }

}
