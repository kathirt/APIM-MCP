using 'main.bicep'

// ============================================================================
// Development Environment Parameters
// ============================================================================

param location = 'eastus'
param namePrefix = 'apimmcp'
param environment = 'dev'

// APIM Configuration
param apimPublisherEmail = 'admin@contoso.com'  // TODO: Replace with your email
param apimPublisherName = 'APIM MCP Demo'
param apimSku = 'Developer'
