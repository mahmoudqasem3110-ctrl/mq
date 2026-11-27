$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$html = Get-Content -Raw (Join-Path $root 'index.html')
$eco = Get-Content -Raw (Join-Path $root 'economics.html')
$calendar = Get-Content -Raw (Join-Path $root 'content-calendar.md')
$conceptCount = ([regex]::Matches($calendar, '(?m)^## \d+\.')).Count
$candidateCount = ([regex]::Matches($html, 'class="tag"')).Count
$fieldCount = ([regex]::Matches($eco, 'type="number"')).Count
$hasCheckout = $html -match '(?i)add to cart|type="submit"|<form|<button|payment gateway'
$hasNoSalesLabel = $html -match 'not a live store|no products for sale'
if ($conceptCount -ne 15 -or $candidateCount -lt 5 -or $fieldCount -ne 6 -or -not $html.Contains('CHECKOUT DISABLED') -or $hasCheckout -or -not $hasNoSalesLabel) {
  Write-Output "FAIL concepts=$conceptCount candidates=$candidateCount calculatorFields=$fieldCount checkoutUI=$hasCheckout noSalesLabel=$hasNoSalesLabel"
  exit 1
}
Write-Output "PASS concepts=$conceptCount candidates=$candidateCount calculatorFields=$fieldCount checkoutUI=$hasCheckout noSalesLabel=$hasNoSalesLabel"
