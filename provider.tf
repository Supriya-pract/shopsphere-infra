provider "aws" {

 region = "ap-south-1"


 assume_role {

   role_arn = "arn:aws:iam::423308949200:role/shopsphere-devops-role"

 }

}

