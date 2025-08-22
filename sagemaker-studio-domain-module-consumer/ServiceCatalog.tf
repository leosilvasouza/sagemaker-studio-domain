################
# ServiceCatalog
################
module "service_catalog" {
# checkov:skip=CKV_TF_1: It's not necessary work with commit hash

  source                = "git::ssh://git@github.com/aws-sagemaker-project/module-data-science.git?ref=v0.3.1"

  portfolio_name        = "ServiceCatalogPortfolio"
  portfolio_provider    = "provider"
  portfolio_description = "Portfólio para provisionamento de produtos diversos"
  bucket_name           = "bucket name"
  bucket_key            = "cf_templates_products"
  aws_region            = "us-east-2"
  kms_key_id            = "arn:aws:kms:us-east-2:123456789123:key/a54be1ba-5c58-404e-8c43-6f529db58298"

  products = [
    {
      name               = "sagemaker-domain-latest"
      owner              = "Admin"
      description        = "Versao final do provosionamento do sagemaker como produto do service catalog"
      version_name       = "v1.0"
      version_desc       = "Provisionamento do domínio"
      template_file_path = "${path.module}/cf_templates/sagemaker_domain_team1_template.yaml"
    },
    {
      name               = "ecr-team1-custom"
      owner              = "Admin"
      description        = "Repositorio das imagens dos notebooks"
      version_name       = "v1.0"
      version_desc       = "Repositório para publicação da imagem default dos notebooks"
      template_file_path = "${path.module}/cf_templates/ecr_team1_template.json"
    }
    # Outros produtos podem ser adicionados aqui
  ]
}
