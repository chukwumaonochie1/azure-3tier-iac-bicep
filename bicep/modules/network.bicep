param location string

resource vnet 'Microsoft.Network/virtualNetworks@2023-05-01' = {
  name: 'vnet-3tier-iac'
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: [
        '10.1.0.0/16'
      ]
    }
    subnets: [
      {
        name: 'subnet-web'
        properties: {
          addressPrefix: '10.1.1.0/24'
        }
      }
      {
        name: 'subnet-app'
        properties: {
          addressPrefix: '10.1.2.0/24'
        }
      }
      {
        name: 'subnet-db'
        properties: {
          addressPrefix: '10.1.3.0/24'
        }
      }
    ]
  }
}

output vnetId string = vnet.id
