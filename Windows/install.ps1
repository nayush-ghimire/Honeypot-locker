$desktop = [Environment]::GetFolderPath('Desktop')
$s = (New-Object -ComObject WScript.Shell).CreateShortcut("$desktop\passwords.txt.lnk")
$s.TargetPath   = "$env:SystemRoot\System32\rundll32.exe"
$s.Arguments    = "user32.dll,LockWorkStation"
$s.IconLocation = "$env:SystemRoot\System32\imageres.dll,-102"
$s.Save()
