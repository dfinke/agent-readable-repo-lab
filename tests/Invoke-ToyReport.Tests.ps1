BeforeAll {
    $script:RepoRoot = Split-Path -Parent $PSScriptRoot
    $script:ModulePath = Join-Path (Join-Path $script:RepoRoot 'src') 'ToyReport.psm1'
    $script:SampleCsvPath = Join-Path (Join-Path $script:RepoRoot 'examples') 'sales.csv'

    Import-Module $script:ModulePath -Force
}

Describe 'Invoke-ToyReport' {
    It 'exports the command' {
        Get-Command Invoke-ToyReport -ErrorAction Stop | Should -Not -BeNullOrEmpty
    }

    It 'accepts the expected parameters' {
        $parameterNames = (Get-Command Invoke-ToyReport).Parameters.Keys

        $parameterNames | Should -Contain 'InputCsvPath'
        $parameterNames | Should -Contain 'OutputHtmlPath'
    }

    It 'creates an HTML file' {
        $outputPath = Join-Path ([System.IO.Path]::GetTempPath()) "ToyReport-$([System.Guid]::NewGuid()).html"

        try {
            Invoke-ToyReport -InputCsvPath $script:SampleCsvPath -OutputHtmlPath $outputPath
            Test-Path -LiteralPath $outputPath -PathType Leaf | Should -BeTrue
        }
        finally {
            if (Test-Path -LiteralPath $outputPath) {
                Remove-Item -LiteralPath $outputPath -Force
            }
        }
    }

    It 'includes the expected total sales value' {
        $outputPath = Join-Path ([System.IO.Path]::GetTempPath()) "ToyReport-$([System.Guid]::NewGuid()).html"

        try {
            Invoke-ToyReport -InputCsvPath $script:SampleCsvPath -OutputHtmlPath $outputPath
            $html = Get-Content -LiteralPath $outputPath -Raw

            $html | Should -Match ([regex]::Escape('$1,315.00'))
        }
        finally {
            if (Test-Path -LiteralPath $outputPath) {
                Remove-Item -LiteralPath $outputPath -Force
            }
        }
    }
}
