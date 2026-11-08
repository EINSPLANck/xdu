param([switch]$Clean)
$ErrorActionPreference = 'Stop'
$projectRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../..'))
Push-Location -LiteralPath $projectRoot
try {
    foreach ($command in @('latexmk', 'xelatex', 'biber')) {
        if (-not (Get-Command $command -ErrorAction SilentlyContinue)) {
            throw "Missing command: $command. Install TeX Live or MiKTeX and add its bin directory to PATH."
        }
    }
    New-Item -ItemType Directory -Force -Path 'support/build','support/output' | Out-Null
    if ($Clean) {
        & latexmk -norc -r support/config/latexmkrc -c thesis.tex
        if ($LASTEXITCODE -ne 0) { throw 'latexmk clean failed.' }
        Write-Host 'Intermediate files cleaned. The last exported PDF is preserved.'
    } else {
        & latexmk -norc -r support/config/latexmkrc thesis.tex
        if ($LASTEXITCODE -ne 0) { throw 'Build failed. See support/build/thesis.log. The last exported PDF has not been replaced.' }
        Copy-Item -LiteralPath 'support/build/thesis.pdf' -Destination 'support/output/thesis.pdf' -Force
        Write-Host 'PDF ready: support/output/thesis.pdf'
    }
} finally {
    Pop-Location
}
