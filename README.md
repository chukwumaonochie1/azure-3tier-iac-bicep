## Bicep Templates

This project includes multiple Bicep templates to show the progression of the deployment:

- `01-network-foundation.bicep` – deploys the virtual network and subnets
- `02-network-and-nsgs.bicep` – adds Network Security Groups
- `03-network-security-complete.bicep` – adds security rules and subnet associations
- `main.bicep` – final working template for the current deployment stage

For security reasons, the admin IP is passed as a deployment parameter and is not hardcoded in the Bicep template.