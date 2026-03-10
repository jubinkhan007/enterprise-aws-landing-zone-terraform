variable "name" {
  description = "Name of the Transit Gateway"
  type        = string
}

variable "description" {
  description = "Description of the Transit Gateway"
  type        = string
  default     = "Transit Gateway for Enterprise Landing Zone"
}

variable "amazon_side_asn" {
  description = "The Autonomous System Number (ASN) for the Amazon side of a BGP session"
  type        = number
  default     = 64512
}

variable "enable_auto_accept_shared_attachments" {
  description = "Whether to automatically accept cross-account attachments"
  type        = bool
  default     = true
}

variable "vpc_attachments" {
  description = "Maps of VPC attachments"
  type = map(object({
    vpc_id      = string
    subnet_ids  = list(string)
    dns_support = bool
    ipv6_support = bool
  }))
  default = {}
}
