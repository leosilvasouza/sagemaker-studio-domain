# Module: `module-data-science`

This module, `module-data-science`, provides an infrastructure setup for data science environments on AWS. It includes a Docker image configuration for Jupyter notebooks, as well as AWS Service Catalog resources for managing data science infrastructure provisioning. The Docker image is built with specific data science libraries and dependencies, while the Service Catalog setup allows for easy deployment and management of cloud resources.

## Folder Structure

```plaintext
module-data-science/
├── modules/
│   └── ServiceCatalog/
│       ├── main.tf               # Main Service Catalog configuration (portfolio, product creation, etc.)
│       ├── outputs.tf            # Outputs for accessing resource IDs or configuration details
│       └── variables.tf          # Input variables for configuring the Service Catalog
└── versions.tf                   # Terraform version configuration
```


- **`modules/ServiceCatalog`**: Contains the Terraform configurations for creating a Service Catalog portfolio and products to manage resources like EC2 instances or SageMaker Domains.

  - `main.tf`: Defines resources for the Service Catalog portfolio and product creation. Each product is associated with a specific CloudFormation template.
  - `outputs.tf`: Outputs relevant resource IDs and attributes for reference in other modules or resources.
  - `variables.tf`: Defines variables for the module, such as portfolio and product information, along with paths to CloudFormation templates.

- **`versions.tf`**: Specifies the Terraform version and required providers.

### How to Use This Module

#### Prerequisites

- Ensure you have Docker installed to build images and push them to AWS ECR.
- AWS credentials with permissions for ECR, Service Catalog, and any other resources used by the CloudFormation templates.
- Terraform installed and configured.

#### Steps to Consume the Module

1. **Configure Service Catalog Portfolio and Products**

   In your Terraform configuration, call the module and provide the necessary variables:

    ```hcl
    module "service_catalog" {
     source              = "./modules/ServiceCatalog"
     portfolio_name      = "DataSciencePortfolio"
     portfolio_provider  = "YourCompanyName"
     portfolio_description = "Portfolio for data science environments"

     products = [
       {
         name         = "JupyterNotebookEnvironment"
         owner        = "DataScienceTeam"
         description  = "Jupyter notebook environment with essential libraries"
         version_name = "v1.0"
         version_desc = "Initial version with basic packages"
         template_url = "https://<s3-bucket-url>/cf_templates/jupyter_notebook_template.json"
       }
     ]
    }
    ```

2. **Apply the Terraform Configuration**

    Run Terraform to create the resources in your AWS account:
    ```hcl
    terraform init
    terraform apply
    ```

3. **Access Output Values**

    After deployment, Terraform will output relevant IDs and configurations that you can use to interact with the provisioned resources.

#### Input Variables
* `portfolio_name`: Name of the Service Catalog portfolio.
* `portfolio_provider`: The provider name for the portfolio, typically your company or team.
* `portfolio_description`: Description of the portfolio, outlining its purpose.
* `products`: List of product configurations to be added to the portfolio. Each product includes:
    * `name`: The name of the product.
    `owner`: The team or individual responsible for the product.
    `description`: Description of the product's functionality.
    `version_name`: Version identifier for the product.
    `version_desc`: Additional details about the version.
    `template_url`: S3 URL pointing to the CloudFormation template for the product.

### Summary
    
This module provides a flexible setup for data science environments, allowing users to easily build and deploy Jupyter notebooks and other resources through AWS Service Catalog. By defining products and configurations in the Service Catalog, teams can standardize and manage their infrastructure more effectively across environments.
