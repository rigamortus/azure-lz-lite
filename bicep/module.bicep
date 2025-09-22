param vnets array
param subnets array
param nsgid string

var spokevnetworkloadName = vnetModule[1].outputs.vnetname
var spokevnetworkdmzName = vnetModule[2].outputs.vnetname
var hubvnetName = vnetModule[0].outputs.vnetname
var firewallSubnetId = subnetModule1.outputs.id
var bastionSubnetId = subnetModule2.outputs.id
var mgmtSubnetId = subnetModule3.outputs.id
var workloadSubnetId = subnetModule4.outputs.id
var dmzSubnetId = subnetModule5.outputs.id


param subscriptionId string = '01865a64-1974-4037-8780-90e5bebf910e'


module vnetModule './vnets/vnet.bicep' = [
  for vnet in vnets: {
    name: 'deploy-${vnet.name}'
    scope: resourceGroup(subscriptionId, vnet.rg)
    params: {
      name: vnet.name
      location: vnet.location
      tags: vnet.tags
      addressprefix: vnet.addressprefix
    }
  }
]

module subnetModule1 './subnets/subnet.bicep' = {
  name: 'deploy-${subnets[0].name}'
  scope: resourceGroup(subscriptionId, subnets[0].rg)
  dependsOn: [vnetModule]
  params: {
    name: subnets[0].name
    vnetName: hubvnetName
    addressprefix: subnets[0].addressprefix
    nsgid: nsgid
  }
}

module subnetModule2 './subnets/subnet.bicep' = {
  name: 'deploy-${subnets[1].name}'
  scope: resourceGroup(subscriptionId, subnets[1].rg)
  dependsOn: [subnetModule1]
  params: {
    name: subnets[1].name
    vnetName: hubvnetName
    addressprefix: subnets[1].addressprefix
    nsgid: nsgid
  }
}

module subnetModule3 './subnets/subnet.bicep' =  {
  name: 'deploy-${subnets[2].name}'
  scope: resourceGroup(subscriptionId, subnets[2].rg)
  dependsOn: [subnetModule2]
  params: {
    name: subnets[2].name
    vnetName: hubvnetName
    addressprefix: subnets[2].addressprefix
    nsgid: nsgid
  }
}

module subnetModule4 './subnets/subnet.bicep' = {
  name: 'deploy-${subnets[3].name}'
  scope: resourceGroup(subscriptionId, subnets[3].rg)
  dependsOn: [subnetModule3]
  params: {
    name: subnets[3].name
    vnetName: spokevnetworkloadName
    addressprefix: subnets[3].addressprefix
    nsgid: nsgid
  }
}

module subnetModule5 './subnets/subnet.bicep' = {
  name: 'deploy-${subnets[4].name}'
  scope: resourceGroup(subscriptionId, subnets[4].rg)
  dependsOn: [subnetModule4]
  params: {
    name: subnets[4].name
    vnetName: spokevnetworkdmzName
    addressprefix: subnets[4].addressprefix
    nsgid: nsgid
  }
}
