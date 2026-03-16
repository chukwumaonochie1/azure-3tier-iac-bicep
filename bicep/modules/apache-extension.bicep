param location string
param vmName string

resource apacheInstall 'Microsoft.Compute/virtualMachines/extensions@2023-03-01' = {
  name: '${vmName}/install-apache'
  location: location
  properties: {
    publisher: 'Microsoft.Azure.Extensions'
    type: 'CustomScript'
    typeHandlerVersion: '2.1'
    autoUpgradeMinorVersion: true
    settings: {
      commandToExecute: 'sudo rm -rf /var/lib/apt/lists/* && sudo apt-get clean && sudo apt-get update && sudo DEBIAN_FRONTEND=noninteractive apt-get install -y apache2 apache2-bin apache2-data apache2-utils && sudo systemctl enable apache2 && sudo systemctl start apache2 && echo "<h1>Web Server 1 - IaC</h1>" | sudo tee /var/www/html/index.html'
    }
  }
}
