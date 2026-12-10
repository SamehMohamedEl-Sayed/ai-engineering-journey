# Logs the GitHub CLI in with the browser device flow, without waiting for keypresses.
# The one-time code is printed below; enter it at https://github.com/login/device.
$gh = 'C:\Program Files\GitHub CLI\gh.exe'
'' | & $gh auth login --hostname github.com --git-protocol https --web
& $gh auth setup-git
& $gh auth status
