[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$Source,
    [Parameter(Mandatory, ParameterSetName='Slides')][string]$Slides,
    [Parameter(ParameterSetName='Slides')]
    [ValidatePattern('^[\p{L}][\p{L} ()-]*$')][string]$Language = 'English',
    [Parameter(Mandatory, ParameterSetName='Exact')][string]$Destination
)
$ErrorActionPreference = 'Stop'
$sourceFile = Get-Item -LiteralPath $Source
if ($sourceFile.Extension -ne '.txt' -or $sourceFile.PSIsContainer) {
    throw 'Expected a Panopto .txt export.'
}
$body = [IO.File]::ReadAllText($sourceFile.FullName).Trim()
if (!$body -or $body -match '^(<!doctype\s+html|<html\b)' -or $body -match '^\[[^\r\n]*\]$') {
    throw 'Empty transcript, header only, or HTML response.'
}
if ($PSCmdlet.ParameterSetName -eq 'Slides') {
    $pdf = Get-Item -LiteralPath $Slides
    if ($pdf.PSIsContainer -or $pdf.Extension -ne '.pdf') { throw 'Expected a slide PDF.' }
    $Destination = Join-Path $pdf.DirectoryName "$($pdf.BaseName) - $Language Transcript.txt"
}
$target = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Destination)
if ([IO.Path]::GetExtension($target) -ne '.txt') { throw 'Destination must end in .txt.' }
$hash = (Get-FileHash -LiteralPath $sourceFile.FullName -Algorithm SHA256).Hash
$status = 'Already saved'
if (![IO.File]::Exists($target)) {
    [IO.File]::Copy($sourceFile.FullName, $target, $false)
    $status = 'Saved'
}
if ((Get-FileHash -LiteralPath $target -Algorithm SHA256).Hash -ne $hash) {
    throw 'Contents differ. Choose another destination to preserve both files.'
}
"$status and verified: $target"
