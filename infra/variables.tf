variable "project_name" {
  type        = string
  description = "Project name used as a resource prefix."
}

variable "region" {
  type        = string
  description = "DigitalOcean region to deploy into."
  default     = "nyc1"
}

variable "ssh_public_key" {
  type        = string
  description = "Public SSH key injected into the Droplet at launch."
}

variable "do_token" {
  type        = string
  description = "DigitalOcean API token."
  sensitive   = true
}

variable "droplet_size" {
  type        = string
  description = "Droplet size slug."
  default     = "s-1vcpu-1gb"
}
