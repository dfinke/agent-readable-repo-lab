# API

## Invoke-ToyReport

Reads sales data from a CSV file and writes an HTML report.

```powershell
Invoke-ToyReport -InputCsvPath <string> -OutputHtmlPath <string>
```

## Parameters

`InputCsvPath`

Path to a CSV file containing sales data.

Required columns:

- `Product`
- `Quantity`
- `UnitPrice`

Optional columns:

- `Region`

`OutputHtmlPath`

Path where the HTML report should be written. Missing parent directories are created.

## Output

The command writes an HTML file and returns the output file object.

## CSV Format

```csv
Product,Region,Quantity,UnitPrice
Widget,East,10,12.50
Gadget,West,3,40.00
```

## Constraints

- Works on Windows, macOS, and Linux with PowerShell 7 or later.
- Does not require Excel.
- Does not use COM automation.
- Has no external runtime dependencies.
