terraform {
  backend "gcs" {
    bucket = "project-564c0edc-0d3a-4a57-879-internship-storage"
    prefix = "terraform/state/terraform-ansible-automation"
  }
}
