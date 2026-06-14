# Repository Root
$repoRoot = ".\Azure_Admin"

$folders = @(
    "terraform\landing-zone",
    "terraform\networking",
    "terraform\storage",
    "terraform\monitoring",
    "terraform\keyvault",

    "scripts\powershell",
    "scripts\azure-cli",
    "scripts\automation",

    "architecture",
    "docs",
    "runbooks",
    "migrations",
    "cost-optimization"
)

foreach ($folder in $folders) {

    $path = Join-Path $repoRoot $folder

    if (!(Test-Path $path)) {
        New-Item -ItemType Directory -Path $path -Force | Out-Null
        Write-Host "Created: $path"
    }

    New-Item -ItemType File `
             -Path (Join-Path $path ".gitkeep") `
             -Force | Out-Null
}

Write-Host "Repository structure created successfully."