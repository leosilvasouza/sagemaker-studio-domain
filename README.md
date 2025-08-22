# Provisionamento do SageMaker Studio Domain com Terraform
Este repositório contém a infraestrutura como código (IaC) para provisionar e gerenciar um Amazon SageMaker Studio Domain utilizando Terraform. O projeto segue uma abordagem de Service Catalog e incorpora uma pipeline de CI/CD para a construção e publicação de imagens Docker personalizadas no Amazon ECR, que são então usadas nos notebooks do SageMaker.

# O que é Amazon SageMaker Studio Domain?
O Amazon SageMaker Studio é um ambiente de desenvolvimento totalmente integrado (IDE) baseado em web para machine learning (ML). Ele oferece uma única interface visual para realizar todas as etapas do fluxo de trabalho de ML, desde a preparação de dados e a construção de modelos até o treinamento, o ajuste e a implantação.

O SageMaker Studio Domain é a unidade administrativa mais alta dentro do SageMaker Studio. Ele representa o ambiente de trabalho compartilhado da sua organização ou equipe. Dentro de um domínio, os usuários podem ter seus próprios perfis, que gerenciam seus recursos de computação e armazenamento, como notebooks e instâncias.

## Arquitetura do Projeto
A solução foi projetada para automatizar o ciclo de vida completo do ambiente, desde a construção da imagem do notebook até o provisionamento do domínio no SageMaker. A arquitetura se baseia em duas pipelines de CI/CD principais, utilizando GitHub Actions.

1. Pipeline de Construção de Imagem (01-build-image)
Essa pipeline é responsável por criar e publicar as imagens Docker personalizadas para os notebooks do SageMaker Studio.

O código-fonte da imagem (Dockerfiles) reside no diretório docker/.

Ao executar, a pipeline faz o checkout do código, faz login no Amazon ECR (Elastic Container Registry), e constrói a imagem a partir de um Dockerfile específico (dockerfile-python3.9 no seu caso).

Após a construção, a imagem é publicada no seu repositório ECR (meu-repo), tornando-a disponível para uso no SageMaker Studio.

Essa automação garante que os desenvolvedores de ML possam usar ambientes de notebook padronizados, com todas as bibliotecas e dependências necessárias já pré-instaladas, economizando tempo e esforço.

2. Pipeline de Provisionamento com Terraform (02-deploy_terraform)
Esta é a pipeline principal que utiliza o Terraform para provisionar o SageMaker Studio Domain e seus recursos associados. A automação completa acontece em várias etapas:

Setup e Instalação: Inicializa o ambiente do runner, instalando o Terraform CLI e configurando as credenciais de acesso necessárias (incluindo o uso de chaves SSH para autenticação no GitHub).

Validação de Código: Executa terraform fmt para garantir que o código Terraform esteja formatado de acordo com as convenções e terraform validate para verificar a sintaxe e a configuração.

Análise de Segurança: Utiliza o Checkov para escanear o código Terraform em busca de falhas de segurança e violações de boas práticas, garantindo que a infraestrutura seja provisionada de forma segura.

Plan e Apply: Esta etapa crucial gera um plano (terraform plan) das alterações que serão aplicadas na infraestrutura. A aplicação (terraform apply) ocorre automaticamente apenas em pushes para a branch main, garantindo que as mudanças sejam implantadas no ambiente de produção de forma controlada.

A integração do Terraform com o AWS Service Catalog permite que as equipes de ML e data science provisionem ambientes de trabalho de forma padronizada e segura, sem a necessidade de acesso direto aos recursos subjacentes. Isso promove a governança e o compliance, enquanto mantém a agilidade no desenvolvimento.

# Como Usar
#### Pré-requisitos
* AWS CLI configurado com as credenciais de acesso.
* GitHub Actions Runner self-hosted configurado e online.
* Variáveis de ambiente e secrets do GitHub configurados, como AWS_REGION, ECR_REPO, e SSH_PRIVATE_KEY.

#### Fluxo de Trabalho
1. Desenvolvimento da Imagem:
* Modifique ou adicione Dockerfiles no diretório docker/ conforme a necessidade.
* A pipeline 01-build-image será acionada manualmente (workflow_dispatch) ou via push, e a nova imagem será publicada no ECR.

2. Desenvolvimento da Infraestrutura:
* Faça as alterações necessárias nos arquivos .tf para modificar a configuração do SageMaker Studio.
* Envie as alterações para uma branch de recurso (feature/). As pipelines de validação e segurança (checking-syntax, validate-syntax, checkov-security-scan) serão executadas automaticamente.
* Quando as alterações estiverem prontas, crie um Pull Request para a branch main e, após a aprovação, realize o merge.

3. Deploy em Produção:
* O push para a branch main irá acionar a etapa terraform apply da pipeline 02-deploy_terraform, que aplicará as mudanças na sua conta AWS, provisionando ou atualizando o SageMaker Studio Domain.

Este fluxo de trabalho garante que a infraestrutura seja reprodutível, auditável e segura, seguindo as melhores práticas de GitOps e IaC.