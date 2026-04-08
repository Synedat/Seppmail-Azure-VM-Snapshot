# Example wrapper for a scheduled snapshot run
param(
  [string]$AutomationAccount = 'aa-seppmail-ops',
  [string]$ResourceGroup = 'rg-automation'
)

Write-Host "Start snapshot workflow for SEPPmail VM"
Start-AzAutomationRunbook -AutomationAccountName $AutomationAccount `
  -ResourceGroupName $ResourceGroup `
  -Name 'New-VmSnapshot' -Verbose
