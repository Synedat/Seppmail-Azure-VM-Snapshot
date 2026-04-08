param(
  [string]$ResourceGroupName = 'rg-snapshots',
  [int]$KeepDays = 14
)

$limit = (Get-Date).AddDays(-$KeepDays)
Get-AzSnapshot -ResourceGroupName $ResourceGroupName |
  Where-Object {$_.TimeCreated -lt $limit} |
  ForEach-Object {
    Write-Host "Would remove snapshot $($_.Name) created $($_.TimeCreated)"
  }
