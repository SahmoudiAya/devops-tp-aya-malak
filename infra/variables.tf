variable "image" {
  type    = string
  default = "devops-app:local"
}

variable "environment" {
  type    = string
  default = "staging"
}

variable "external_port" {
  type    = number
  default = 8080
}

variable "secret_key" {
  type      = string
  sensitive = true
  default   = "dev-only"
}
