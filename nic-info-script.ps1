<#
.SYNOPSIS
	Lists network interface information and assigned IP settings.
#>

$ErrorActionPreference = 'Stop'

try {
	$ipConfigurations = Get-NetIPConfiguration

	foreach ($configuration in $ipConfigurations) {
		$adapter = Get-NetAdapter -InterfaceIndex $configuration.InterfaceIndex

		[pscustomobject]@{
			Name            = $adapter.Name
			Description     = $adapter.InterfaceDescription
			Status          = $adapter.Status
			MACAddress      = $adapter.MacAddress
			IPv4Addresses   = ($configuration.IPv4Address.IPAddress -join ', ')
			IPv6Addresses   = ($configuration.IPv6Address.IPAddress -join ', ')
			DefaultGateways = ($configuration.IPv4DefaultGateway.NextHop -join ', ')
			DNSServers      = ($configuration.DnsServer.ServerAddresses -join ', ')
		}
	}
}
catch {
	Write-Error "Could not retrieve network information: $($_.Exception.Message)"
	exit 1
}
