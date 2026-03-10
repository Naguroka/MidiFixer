$results = @()

# Check MIDI services and common dependencies
$services = "midisrv", "hidserv", "MMCSS", "Schedule", "AudioSrv", "AudioEndpointBuilder", "DasSrv", "SystemEventsBroker", "PlugPlay"
foreach ($s in $services) {
    try {
        $status = Get-Service -Name $s -ErrorAction Stop
        $results += [PSCustomObject]@{
            Type      = "Service"
            Name      = $status.Name
            Status    = $status.Status
            StartType = $status.StartType
        }
    }
    catch {
        $results += [PSCustomObject]@{
            Type      = "Service"
            Name      = $s
            Status    = "Not Found"
            StartType = "N/A"
        }
    }
}

# Check MIDI PNP Devices
try {
    $devices = Get-PnpDevice -FriendlyName "*MIDI*" -ErrorAction SilentlyContinue
    foreach ($d in $devices) {
        $results += [PSCustomObject]@{
            Type      = "PnpDevice"
            Name      = $d.FriendlyName
            Status    = $d.Status
            StartType = $d.ConfigManagerErrorCode
        }
    }
}
catch {}

$results | ConvertTo-Json
