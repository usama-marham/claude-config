# Links this repo's config into %USERPROFILE%\.claude
# Best run with Windows Developer Mode on (Settings > For developers) or as admin.
$ErrorActionPreference = "Stop"
$Repo   = $PSScriptRoot
$Target = Join-Path $env:USERPROFILE ".claude"
New-Item -ItemType Directory -Force -Path $Target | Out-Null

$items = @("CLAUDE.md", "settings.json", "hooks", "agents", "skills")
foreach ($name in $items) {
    $src = Join-Path $Repo $name
    $dst = Join-Path $Target $name
    $isDir = Test-Path $src -PathType Container

    if (Test-Path $dst) {
        $item = Get-Item $dst -Force
        if ($item.LinkType) { Remove-Item $dst -Force -Recurse:$false }
        else {
            Move-Item $dst "$dst.bak" -Force
            Write-Host "Backed up existing $name -> $name.bak"
        }
    }

    try {
        New-Item -ItemType SymbolicLink -Path $dst -Target $src | Out-Null
        Write-Host "Linked  $name"
    } catch {
        if ($isDir) {
            New-Item -ItemType Junction -Path $dst -Target $src | Out-Null
            Write-Host "Junction $name"
        } else {
            Copy-Item $src $dst
            Write-Warning "Copied $name (symlink not allowed). Enable Developer Mode and re-run to link it."
        }
    }
}
Write-Host "Done. Restart Claude Code to pick up the config."
