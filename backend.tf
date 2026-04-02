terraform {
  backend "s3" {
    bucket  = "tf-state-lab3-marushkevych-roman-10-tf"
    key     = "env/dev/var-10.tfstate"
    region  = "eu-central-1"
    encrypt = true
  }
}