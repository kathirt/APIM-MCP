// ============================================================================
// APIM Policy Module
// ============================================================================
// This module applies the MCP Server policy to the APIM API operation
// Run this after deploying main.bicep and the policy file
// ============================================================================

@description('Name of the existing APIM instance')
param apimName string

@description('Policy XML content')
param policyContent string

// Reference existing APIM
resource apim 'Microsoft.ApiManagement/service@2023-09-01-preview' existing = {
  name: apimName
}

// Reference existing API
resource mcpApi 'Microsoft.ApiManagement/service/apis@2023-09-01-preview' existing = {
  parent: apim
  name: 'mcp-server-api'
}

// Reference existing operation
resource mcpOperation 'Microsoft.ApiManagement/service/apis/operations@2023-09-01-preview' existing = {
  parent: mcpApi
  name: 'mcp-jsonrpc'
}

// Apply policy to the operation
resource operationPolicy 'Microsoft.ApiManagement/service/apis/operations/policies@2023-09-01-preview' = {
  parent: mcpOperation
  name: 'policy'
  properties: {
    format: 'xml'
    value: policyContent
  }
}
