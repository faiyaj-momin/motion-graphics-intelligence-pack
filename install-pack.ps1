param(
  [Parameter(Mandatory = $true)]
  [string]$TargetPath
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $TargetPath -PathType Container)) {
  throw "Target project folder does not exist: $TargetPath"
}

$sourceRoot = (Resolve-Path -LiteralPath $PSScriptRoot).Path.TrimEnd("\")
$targetRoot = (Resolve-Path -LiteralPath $TargetPath).Path.TrimEnd("\")
$comparison = [System.StringComparison]::OrdinalIgnoreCase

if (
  $targetRoot.Equals($sourceRoot, $comparison) -or
  $targetRoot.StartsWith("$sourceRoot\", $comparison) -or
  $sourceRoot.StartsWith("$targetRoot\", $comparison)
) {
  throw "Source and target folders must not overlap."
}

$copyFolders = @(
  ".agents\agents",
  ".agents\skills",
  "motion-graphics-intelligence"
)
$excludedSkillFolders = @(
  "remotion-best-practices",
  "remotion-markup",
  "remotion-maps",
  "remotion-render",
  "remotion-interactivity"
)
$copied = 0
$skipped = 0

foreach ($folder in $copyFolders) {
  $sourceFolder = Join-Path $sourceRoot $folder
  if (-not (Test-Path -LiteralPath $sourceFolder -PathType Container)) {
    throw "Required pack folder is missing: $sourceFolder"
  }

  Get-ChildItem -LiteralPath $sourceFolder -File -Recurse -Force | ForEach-Object {
    $relativePath = [System.IO.Path]::GetRelativePath($sourceFolder, $_.FullName)
    if (
      $folder -eq ".agents\skills" -and
      $excludedSkillFolders -contains ($relativePath.Split([System.IO.Path]::DirectorySeparatorChar)[0])
    ) {
      return
    }

    $destination = Join-Path (Join-Path $targetRoot $folder) $relativePath

    if (Test-Path -LiteralPath $destination) {
      $script:skipped++
      return
    }

    $destinationFolder = Split-Path -Parent $destination
    New-Item -ItemType Directory -Force -Path $destinationFolder | Out-Null
    Copy-Item -LiteralPath $_.FullName -Destination $destination
    $script:copied++
  }
}

$sourceRules = Join-Path $sourceRoot "AGENTS.md"
$targetRules = Join-Path $targetRoot "AGENTS.md"
if (Test-Path -LiteralPath $targetRules) {
  Write-Warning "Target already has AGENTS.md; it was not overwritten. Merge pack rules manually if needed."
  $skipped++
} else {
  Copy-Item -LiteralPath $sourceRules -Destination $targetRules
  $copied++
}

Write-Output "Pack installation complete. Files copied: $copied. Existing files skipped: $skipped."
Write-Output "Maintenance documentation and GitHub reports were not copied."
Write-Output "Remotion upstream skill folders were skipped pending licence confirmation."
