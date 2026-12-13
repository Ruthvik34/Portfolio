param(
    [string]$PdfFile = ""
)

$ErrorActionPreference = "Stop"

if ([string]::IsNullOrWhiteSpace($PdfFile)) {
    $latestPdf = Get-ChildItem -Path . -Filter "*.pdf" -File |
        Sort-Object LastWriteTime -Descending |
        Select-Object -First 1
    if (-not $latestPdf) {
        Write-Error "No PDF file found in repository root."
        exit 1
    }
    $PdfFile = $latestPdf.Name
} else {
    if (-not (Test-Path -Path $PdfFile -PathType Leaf)) {
        Write-Error "Specified PDF file not found: $PdfFile"
        exit 1
    }
    $PdfFile = (Get-Item -Path $PdfFile).Name
}

$pdfInfo = Get-Item -Path $PdfFile
$sizeKb = [math]::Round($pdfInfo.Length / 1KB, 1)
$version = Get-Date -Format "yyyyMMdd"

$htmlPath = (Resolve-Path "index.html").Path
$content = [System.IO.File]::ReadAllText($htmlPath)

# Replace any existing resume PDF references (with or without ?v=...) in index.html
$content = [regex]::Replace(
    $content,
    '(?<=["''`>/])[^"''`#\s<>/\\]+\.pdf\?v=\d+',
    "${PdfFile}?v=${version}"
)
$content = [regex]::Replace(
    $content,
    '(?<=["''`>/])[^"''`#\s<>/\\]+\.pdf(?=["''`<#\s])',
    $PdfFile
)

# Update the displayed PDF size badge (e.g., "1-Page Verified &bull; 254.4 KB")
$content = [regex]::Replace(
    $content,
    '(\d+-Page Verified\s*&bull;\s*)[\d.]+\s*KB',
    "`${1}${sizeKb} KB"
)

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($htmlPath, $content, $utf8NoBom)

Write-Output "Synced index.html -> ${PdfFile} (v=${version}, size=${sizeKb} KB)"
