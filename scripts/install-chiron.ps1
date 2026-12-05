# Installs one Chiron course edition into its own folder: the agent persona
# (AGENTS.md), the course charter, and the course's grading rubrics.
# Safe: does not touch any existing global OpenCode config.
# Each course gets its own folder, so several courses can be installed side by side.
# Usage: .\install-chiron.ps1 [-Course fde-dojo|scrum-lead] [-TargetDir "C:\path\to\folder"]

param(
    [ValidateSet("fde-dojo", "scrum-lead")]
    [string]$Course = "fde-dojo",
    [string]$TargetDir
)

$ErrorActionPreference = "Stop"

$Courses = @{
    "fde-dojo"   = @{ Name = "FDE Dojo"; Agent = "chiron-fde-dojo.md"; Charter = "charter.md"
                      Rubrics = @("track-a", "track-b"); Start = "Chiron, I'm starting the FDE Dojo, Track A Unit 0." }
    "scrum-lead" = @{ Name = "Scrum Lead Academy"; Agent = "chiron-scrum-lead.md"; Charter = "charter-scrum-lead.md"
                      Rubrics = @("scrum-lead"); Start = "Chiron, I'm starting the Scrum Lead Academy, Unit SL0." }
}
$Selected = $Courses[$Course]
if (-not $TargetDir) { $TargetDir = Join-Path $HOME $Course }

$ArchiveUrl = "https://codeload.github.com/mchellappa/chiron/zip/refs/heads/main"
$WorkDir = Join-Path ([System.IO.Path]::GetTempPath()) ("chiron-install-" + [guid]::NewGuid())

Write-Host "$($Selected.Name) - Chiron agent installer"
Write-Host "Target folder: $TargetDir"

try {
    New-Item -ItemType Directory -Force -Path $WorkDir | Out-Null
    $Zip = Join-Path $WorkDir "chiron.zip"
    Invoke-WebRequest -Uri $ArchiveUrl -OutFile $Zip -UseBasicParsing
    Expand-Archive -Path $Zip -DestinationPath $WorkDir -Force
    $Src = Join-Path $WorkDir "chiron-main"

    New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null
    Copy-Item -Path (Join-Path $Src "agent\$($Selected.Agent)") -Destination (Join-Path $TargetDir "AGENTS.md") -Force
    Copy-Item -Path (Join-Path $Src $Selected.Charter) -Destination $TargetDir -Force
    foreach ($dir in $Selected.Rubrics) {
        $Dest = Join-Path $TargetDir "rubrics\$dir"
        New-Item -ItemType Directory -Force -Path $Dest | Out-Null
        Copy-Item -Path (Join-Path $Src "rubrics\$dir\*") -Destination $Dest -Recurse -Force
    }
} catch {
    Write-Error "Install failed (source: $ArchiveUrl): $_"
    exit 1
} finally {
    Remove-Item -Recurse -Force -Path $WorkDir -ErrorAction SilentlyContinue
}

Write-Host ""
Write-Host "Done. Installed to $TargetDir (AGENTS.md, $($Selected.Charter), rubrics\)."
Write-Host ""
Write-Host "To start your first session:"
Write-Host "  cd `"$TargetDir`""
Write-Host "  opencode"
Write-Host ""
Write-Host "Then say: $($Selected.Start)"
