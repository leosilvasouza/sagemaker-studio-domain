variable "portfolio_name" {
  type        = string
  description = "Nome do portfólio do Service Catalog"
}

variable "portfolio_description" {
  type        = string
  description = "Descrição do portfólio do Service Catalog"
}

variable "portfolio_provider" {
  type        = string
  description = "Nome do provedor do portfólio"
}

variable "products" {
  type = list(object({
    name               = string
    owner              = string
    description        = string
    version_name       = string
    version_desc       = string
    template_file_path = string
  }))
  description = "Lista de produtos a serem criados no portfólio, cada produto com seus parâmetros"
}

variable "aws_region" {
  type        = string
  description = "AWS Region"
  default     = "us-east-1"
}

variable "bucket_key" {
  type        = string
  description = "Bucket key name"
}

variable "bucket_name" {
  type        = string
  description = "Name of bucket that will upload files"
}

variable "kms_key_id" {
  type        = string
  description = "KMS Key ID"
  default     = "hdi_default"
}