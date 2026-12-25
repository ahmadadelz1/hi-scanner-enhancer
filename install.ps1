# Installs the newest Hi Scanner Enhancer. Run in PowerShell:
#   irm https://tinyurl.com/hi-enhancer | iex
# It downloads the setup program from this project's GitHub releases, checks it, and starts it.
& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'   # the progress bar makes downloads very slow in Windows PowerShell
    $repo = 'ahmadadelz1/hi-scanner-enhancer'
    $dir = $null
    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        $programs = if ($env:ProgramW6432) { $env:ProgramW6432 } else { $env:ProgramFiles }
        if (-not (Test-Path -LiteralPath (Join-Path $programs '3dscanner/launcher.exe'))) {
            throw 'The scanner software was not found on this laptop. Install it first.'
        }

        Write-Host 'Looking for the newest version...'
        $release = Invoke-RestMethod -UseBasicParsing "https://api.github.com/repos/$repo/releases/latest"
        $asset = @($release.assets | Where-Object {
            $_.name -like '*.exe' -and $_.digest -match '^sha256:[0-9a-f]{64}$' -and
            $_.browser_download_url -like "https://github.com/$repo/releases/download/*" })[0]
        if (-not $asset) { throw 'The newest release has no setup program yet. Try again later.' }

        $dir = Join-Path ([IO.Path]::GetTempPath()) ([Guid]::NewGuid().ToString())
        New-Item -ItemType Directory -Path $dir | Out-Null
        $file = Join-Path $dir 'Hi Scanner Enhancer Setup.exe'
        Write-Host "Downloading Hi Scanner Enhancer $($release.tag_name.TrimStart('v'))..."
        Invoke-WebRequest -UseBasicParsing $asset.browser_download_url -OutFile $file
        if ((Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash -ne $asset.digest.Substring(7)) {
            throw 'The download was damaged and was not installed. Try again.'
        }

        Write-Host 'Save your work in the scanner software, then press Yes when Windows asks for permission.'
        $setup = Start-Process -FilePath $file -Wait -PassThru
        if ($setup.ExitCode -eq 0) { Write-Host 'Done. Start it with the new shortcut on the desktop.' -ForegroundColor Green }
        else { Write-Host 'The setup was closed before it finished. Nothing more was done.' -ForegroundColor Yellow }
    }
    catch { Write-Host "Not installed: $($_.Exception.Message)" -ForegroundColor Red }
    finally { if ($dir -and (Test-Path -LiteralPath $dir)) { Remove-Item -LiteralPath $dir -Recurse -Force -ErrorAction SilentlyContinue } }
}
