# save this script as install_chrome.ps1
$ChromePath = "C:\Program Files\Google\Chrome\Application\chrome.exe"

if (!(Test-Path $ChromePath)) {
    Write-Output "Google Chrome is not installed. Installing now..."
    $LocalTempDir = $env:TEMP
    $ChromeInstallerPath = "$LocalTempDir\chrome_installer.exe"
    Invoke-WebRequest -Uri "https://dl.google.com/chrome/install/latest/chrome_installer.exe" -OutFile $ChromeInstallerPath
    Start-Process -FilePath $ChromeInstallerPath -ArgumentList "/silent /install" -Wait
    Remove-Item -Path $ChromeInstallerPath
} else {
    Write-Output "Google Chrome is already installed."
}

pause;
