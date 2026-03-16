param location string = 'eastus'
param adminIp string
param adminUsername string
@secure()
param adminPassword string

module network 'modules/network.bicep' = {
  name: 'networkDeploy'
  params: {
    location: location
  }
}

module security 'modules/security.bicep' = {
  name: 'securityDeploy'
  params: {
    location: location
    adminIp: adminIp
  }
}

module webvm 'modules/webvm.bicep' = {
  name: 'webVmDeploy'
  params: {
    location: location
    adminUsername: adminUsername
    adminPassword: adminPassword
    subnetId: '${network.outputs.vnetId}/subnets/subnet-web'
  }
}

module apache 'modules/apache-extension.bicep' = {
  name: 'apacheInstall'
  params: {
    location: location
    vmName: webvm.outputs.vmName
  }
}
