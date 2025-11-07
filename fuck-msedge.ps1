$EdgePath = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application"
$Setup = Get-ChildItem -Path "$EdgePath" -Recurse -Filter "setup.exe" -ErrorAction SilentlyContinue | Select-Object -First 1

if($Setup) {
	Write-host "Uninstalling Garbage Browser, Fuck Edge... (btw linux better, fuck shitdows 11)" -ForgroundColor Brown
	Start-Process $Setup.FullName -ArgumentList "--uninstall --force-uninstall --system-level" -wait
	Write-host "The shittiest browser has been removed. Fuck you Microsoft, and i hope Microsoft dies as a company, oh and edge will come back after the next major update. consider running this again after that." -ForgroundColor Green
rm /ProgramFiles(x86)/Microsoft
 } else {
	Write-host "your garbage has been taken out already." -ForgroundColor Red
 }