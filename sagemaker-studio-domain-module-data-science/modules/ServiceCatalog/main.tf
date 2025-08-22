# Criação do Service Catalog Portfolio
resource "aws_servicecatalog_portfolio" "portfolio" {
  name          = var.portfolio_name
  description   = var.portfolio_description
  provider_name = var.portfolio_provider
}

# Loop para criação de múltiplos produtos a partir dos templates fornecidos
resource "aws_servicecatalog_product" "product" {  
  for_each    = { for product in var.products : product.name => product }

  name        = each.value.name
  owner       = each.value.owner
  description = each.value.description
  type        = "CLOUD_FORMATION_TEMPLATE"

  provisioning_artifact_parameters {
    name         = each.value.version_name
    description  = each.value.version_desc
    #template_url = each.value.template_url
    template_url = "https://${var.bucket_name}.s3.${var.aws_region}.amazonaws.com/${aws_s3_object.cf_templates[each.key].key}"
    type         = "CLOUD_FORMATION_TEMPLATE"
  }

  depends_on = [ aws_s3_object.cf_templates ]
}

# Associa cada produto criado ao portfólio
resource "aws_servicecatalog_product_portfolio_association" "product_association" {
  for_each    = aws_servicecatalog_product.product
  portfolio_id = aws_servicecatalog_portfolio.portfolio.id
  product_id   = each.value.id

  depends_on = [aws_servicecatalog_portfolio.portfolio]
}

# Faz o upload dos arquivos da pasta cf_templates para o bucket S3
resource "aws_s3_object" "cf_templates" {
  for_each   = { for product in var.products : product.name => product }
  bucket     = var.bucket_name
  source     = each.value.template_file_path
  key        = "${var.bucket_key}/${each.value.name}.json"
  kms_key_id = var.kms_key_id
}