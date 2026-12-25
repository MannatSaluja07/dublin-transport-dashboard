terraform {
  backend "s3" {
    bucket       = "dtd-tfstate-253613561806"
    key          = "dublin-transport-dashboard/terraform.tfstate"
    region       = "eu-west-1"
    encrypt      = true
    use_lockfile = true
  }
}
