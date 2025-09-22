param name string
param addressprefix string
param vnetName string
param nsgid string
//param tags object


resource vnet 'Microsoft.Network/virtualNetworks@2024-03-01' existing = {
  name: vnetName
}

// resource vnetspoke 'Microsoft.Network/virtualNetworks@2024-07-01' existing = {
//   name: spokevnetworkloadName
// }

// resource vnetspoke2 'Microsoft.Network/virtualNetworks@2024-07-01' existing = {
//   name: spokevnetworkdmzName
// }

resource arosubnet 'Microsoft.Network/virtualNetworks/subnets@2024-03-01' = {
  parent: vnet
  name: name
  properties: { 
    addressPrefix: addressprefix
    privateLinkServiceNetworkPolicies: 'Disabled'
    networkSecurityGroup: contains(['master-subnet', 'worker-subnet'], name) ? null : {
      id: nsgid
    }
  }
}

output id string = arosubnet.id
