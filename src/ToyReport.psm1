function Invoke-ToyReport {
    <#
    .SYNOPSIS
    Creates a small HTML sales report from a CSV file.

    .DESCRIPTION
    Invoke-ToyReport reads simple sales data with Product, Quantity, and
    UnitPrice columns. It writes an HTML report with a product summary table,
    detailed line items, and the total sales value.

    The command is intentionally dependency-free and cross-platform. It does
    not require Excel, COM automation, or any external PowerShell modules.

    .PARAMETER InputCsvPath
    Path to the input CSV file.

    .PARAMETER OutputHtmlPath
    Path where the HTML report should be written.

    .EXAMPLE
    Invoke-ToyReport -InputCsvPath ./examples/sales.csv -OutputHtmlPath ./report.html
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory, Position = 0)]
        [ValidateNotNullOrEmpty()]
        [string] $InputCsvPath,

        [Parameter(Mandatory, Position = 1)]
        [ValidateNotNullOrEmpty()]
        [string] $OutputHtmlPath
    )

    # Keep parsing culture-invariant so the same CSV works on every platform.
    $culture = [System.Globalization.CultureInfo]::InvariantCulture

    function ConvertTo-ToyDecimal {
        param(
            [Parameter(Mandatory)]
            [AllowNull()]
            [object] $Value,

            [Parameter(Mandatory)]
            [string] $ColumnName
        )

        $number = [decimal] 0
        $styles = [System.Globalization.NumberStyles]::Number
        if (-not [decimal]::TryParse([string] $Value, $styles, $culture, [ref] $number)) {
            throw "Column '$ColumnName' contains a value that is not a number: '$Value'."
        }

        return $number
    }

    function Format-ToyMoney {
        param(
            [Parameter(Mandatory)]
            [decimal] $Value
        )

        return '$' + $Value.ToString('N2', $culture)
    }

    function ConvertTo-ToyHtmlText {
        param(
            [AllowNull()]
            [object] $Value
        )

        return [System.Net.WebUtility]::HtmlEncode([string] $Value)
    }

    $resolvedInputPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($InputCsvPath)
    if (-not (Test-Path -LiteralPath $resolvedInputPath -PathType Leaf)) {
        throw "Input CSV was not found: $InputCsvPath"
    }

    $rows = @(Import-Csv -LiteralPath $resolvedInputPath)
    if ($rows.Count -eq 0) {
        throw "Input CSV does not contain any rows: $InputCsvPath"
    }

    # Validate the minimal public contract before doing any calculations.
    $requiredColumns = @('Product', 'Quantity', 'UnitPrice')
    $actualColumns = @($rows[0].PSObject.Properties.Name)
    foreach ($requiredColumn in $requiredColumns) {
        if ($actualColumns -notcontains $requiredColumn) {
            throw "Input CSV must contain a '$requiredColumn' column."
        }
    }

    # Normalize each CSV row into calculated line items.
    $lineItems = foreach ($row in $rows) {
        $quantity = ConvertTo-ToyDecimal -Value $row.Quantity -ColumnName 'Quantity'
        $unitPrice = ConvertTo-ToyDecimal -Value $row.UnitPrice -ColumnName 'UnitPrice'
        $sales = $quantity * $unitPrice

        [pscustomobject] @{
            Product = [string] $row.Product
            Region = [string] $row.Region
            Quantity = $quantity
            UnitPrice = $unitPrice
            Sales = $sales
        }
    }

    $summary = $lineItems |
        Group-Object -Property Product |
        Sort-Object -Property Name |
        ForEach-Object {
            [pscustomobject] @{
                Product = $_.Name
                Quantity = [decimal] (($_.Group | Measure-Object -Property Quantity -Sum).Sum)
                Sales = [decimal] (($_.Group | Measure-Object -Property Sales -Sum).Sum)
            }
        }

    $totalSales = [decimal] (($lineItems | Measure-Object -Property Sales -Sum).Sum)

    $summaryRows = foreach ($item in $summary) {
        '<tr><td>{0}</td><td class="number">{1}</td><td class="number">{2}</td></tr>' -f
            (ConvertTo-ToyHtmlText $item.Product),
            $item.Quantity.ToString('N2', $culture),
            (Format-ToyMoney $item.Sales)
    }

    $detailRows = foreach ($item in $lineItems) {
        '<tr><td>{0}</td><td>{1}</td><td class="number">{2}</td><td class="number">{3}</td><td class="number">{4}</td></tr>' -f
            (ConvertTo-ToyHtmlText $item.Product),
            (ConvertTo-ToyHtmlText $item.Region),
            $item.Quantity.ToString('N2', $culture),
            (Format-ToyMoney $item.UnitPrice),
            (Format-ToyMoney $item.Sales)
    }

    $generatedAt = (Get-Date).ToUniversalTime().ToString('u', $culture)
    $html = @"
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>ToyReport Sales Report</title>
  <style>
    body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif; margin: 2rem; color: #1f2937; }
    main { max-width: 900px; }
    table { border-collapse: collapse; width: 100%; margin: 1rem 0 2rem; }
    th, td { border: 1px solid #d1d5db; padding: 0.5rem 0.65rem; text-align: left; }
    th { background: #f3f4f6; }
    .number { text-align: right; }
    .total { font-size: 1.25rem; font-weight: 700; }
    .meta { color: #6b7280; }
  </style>
</head>
<body>
  <main>
    <h1>ToyReport Sales Report</h1>
    <p class="meta">Generated at $generatedAt UTC from $(ConvertTo-ToyHtmlText (Split-Path -Leaf $resolvedInputPath)).</p>
    <p class="total">Total sales: $(Format-ToyMoney $totalSales)</p>

    <h2>Summary by Product</h2>
    <table>
      <thead>
        <tr><th>Product</th><th class="number">Quantity</th><th class="number">Sales</th></tr>
      </thead>
      <tbody>
        $($summaryRows -join "`n        ")
      </tbody>
    </table>

    <h2>Line Items</h2>
    <table>
      <thead>
        <tr><th>Product</th><th>Region</th><th class="number">Quantity</th><th class="number">Unit Price</th><th class="number">Sales</th></tr>
      </thead>
      <tbody>
        $($detailRows -join "`n        ")
      </tbody>
    </table>
  </main>
</body>
</html>
"@

    $resolvedOutputPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputHtmlPath)
    $outputDirectory = Split-Path -Path $resolvedOutputPath -Parent
    if ($outputDirectory -and -not (Test-Path -LiteralPath $outputDirectory -PathType Container)) {
        New-Item -ItemType Directory -Path $outputDirectory -Force | Out-Null
    }

    Set-Content -LiteralPath $resolvedOutputPath -Value $html -Encoding utf8
    return Get-Item -LiteralPath $resolvedOutputPath
}

Export-ModuleMember -Function Invoke-ToyReport
