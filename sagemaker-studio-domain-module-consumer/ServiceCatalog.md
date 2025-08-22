# Service Catalog Terraform Module

This module provides an automated setup for managing AWS Service Catalog products and portfolios, allowing users to define and deploy multiple CloudFormation-based products under a single portfolio. It is especially useful for creating structured environments, such as SageMaker Domains and EC2 instances, where each product can be customized using templates in the `cf_templates` folder.

---
## Folder Structure

```plaintext
module-data-science/
├── docker/
│   ├── Dockerfile                # Dockerfile to build notebook image and upload to ECR
│   └── requirements.txt          # List of libraries and dependencies to install in the Docker image
├── ServiceCatalog.tf             # Consumer module to service catalog create products like Sagemaker, ECR...
└── versions.tf                   # Terraform version configuration
```

### Folder and File Explanations

- **`docker/`**: Contains Docker-related files to build and push images to AWS ECR (Elastic Container Registry). The Docker image includes Jupyter notebooks and necessary data science libraries.

  - `Dockerfile`: Builds the image by specifying base OS, installing libraries, setting up Jupyter, and any other configurations needed for data science work.
  - `requirements.txt`: Defines Python packages and dependencies required in the Jupyter environment (e.g., pandas, numpy, scikit-learn).
 
  
## Usage

To use this module, add a `module "service_catalog"` block to your Terraform configuration and customize the fields as needed. Below is an example configuration with two products (`SageMaker-team1-Domain-Product` and `SageMaker-team2-Domain-Product`) that are both associated with a single portfolio (`HDIServiceCatalogPortfolio`).

```hcl
module "service_catalog" {
  source = "git::ssh://git@github.com/aws-sagemaker-project/module-data.git//modules/ServiceCatalog?ref=v0.2.6"
  
  portfolio_name       = "HDIServiceCatalogPortfolio"
  portfolio_provider   = "HDI"
  portfolio_description = "Portfólio para provisionamento de produtos diversos"

  products = [
    {
      name          = "SageMaker-team1-Domain-Product"
      owner         = "Admin"
      description   = "Produto de SageMaker Domain para Service Catalog"
      version_name  = "v1.0"
      version_desc  = "Versão inicial do SageMaker domain product"
      template_url  = "${path.module}/cf_templates/sagemaker_domain_team1_template.json"
    },
    {
      name          = "SageMaker-team2-Domain-Product"
      owner         = "Admin"
      description   = "Produto de SageMaker Domain para Service Catalog"
      version_name  = "v1.0"
      version_desc  = "Versão inicial do SageMaker domain product"
      template_url  = "${path.module}/cf_templates/sagemaker_domain_team2_template.json" 
    }
    # Additional products can be added here
  ]
}
```

1. **Build and Push Docker Image to ECR**

   - Navigate to the `docker/` directory and build the Docker image using the provided `Dockerfile`. 
   - Use the following commands:

     ```bash
      ./deploy_notebook_image.sh
     ```

# Parameters Explained

- **portfolio_name**: The name of the Service Catalog portfolio. This is the main portfolio where all products will be organized. In the example, it is set to `HDIServiceCatalogPortfolio`.
- **portfolio_provider**: Defines the provider name for the portfolio, typically indicating the team or company managing the resources. Here, it is set to `"HDI"`.
- **portfolio_description**: A description of the portfolio, providing details on its purpose or scope.
- **products**: A list of objects defining each product to be added to the portfolio. Each product has several required fields:
  - **name**: The product name, unique within the portfolio, identifying this resource.
  - **owner**: The owner or administrator for the product.
  - **description**: A brief description of the product's functionality or purpose.
  - **version_name**: The name of the product version, such as `v1.0`, to keep track of product updates.
  - **version_desc**: A description for this specific version, for additional context or changelog purposes.
  - **template_url**: The URL or path to the CloudFormation template file in the `cf_templates` directory. This template defines the AWS infrastructure that will be deployed when the product is launched (e.g., a SageMaker Domain or an EC2 instance).

---

## cf_templates Folder

The `cf_templates` folder is a designated directory for CloudFormation templates. Each template defines a specific infrastructure setup or product, such as a SageMaker Domain, EC2 instance, or any other AWS resource compatible with Service Catalog. By organizing templates in this directory, you can maintain a library of infrastructure configurations that can be easily reused across multiple products.

### Example Structure

```plaintext
module-consumer/
├── cf_templates/
│   ├── sagemaker_domain_team1_template.json
│   ├── sagemaker_domain_team2_template.json
│   └── ec2_instance_template.json
└── main.tf
```
<br>
<br>Each template in cf_templates is referenced in the template_url field for corresponding products, allowing Terraform to provision different configurations in Service Catalog.

## Provisioning Multiple Products

To provision multiple products under the same portfolio, define each product configuration as an entry in the `products` list. This enables you to manage all resources in a single portfolio without the need for multiple module instances.

### Example Provisioning Flow

1. **Define Portfolio**: Customize `portfolio_name`, `portfolio_provider`, and `portfolio_description` to create a new portfolio in Service Catalog.
2. **Configure Products**: For each product, add a new item in the `products` array, specifying the product’s `name`, `description`, `owner`, `version details`, and `CloudFormation template path`.
3. **Deploy**: Run `terraform apply` to provision the Service Catalog portfolio and associate the products as defined.

---

This module provides a scalable way to manage AWS Service Catalog portfolios and products, helping teams standardize infrastructure deployment across AWS environments with minimal configuration. By following this structure, you ensure that each product is well-defined, version-controlled, and organized within a single portfolio, improving both resource management and operational efficiency.

This README provides a comprehensive guide on using the module, explaining each parameter's purpose, how to set up multiple products, and how the `cf_templates` folder organizes your CloudFormation templates for modular and scalable resource provisioning.

```plaintext
This README provides a comprehensive guide on using the module, explaining each parameter's purpose, how to set up multiple products, and how the `cf_templates` folder organizes your CloudFormation templates for modular and scalable resource provisioning.
```
