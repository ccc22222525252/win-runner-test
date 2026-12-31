$OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
Write-Output "=== 晚秋的 Windows 执行器 首次测试 ==="
Write-Output ("系统: " + (Get-CimInstance Win32_OperatingSystem).Caption)
Write-Output ("版本: " + [System.Environment]::OSVersion.VersionString)
Write-Output ("CPU: " + (Get-CimInstance Win32_Processor).Name)
Write-Output ("内存: " + [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1GB,1) + " GB")
Write-Output ("磁盘: " + (Get-PSDrive C).Used + " used / " + (Get-PSDrive C).Free + " free")
Write-Output ""
Write-Output "--- 工具版本 ---"
Write-Output ("PowerShell: " + $PSVersionTable.PSVersion.ToString())
Write-Output ("dotnet: " + ((dotnet --version) 2>&1 | Out-String).Trim())
Write-Output ("python: " + ((python --version) 2>&1 | Out-String).Trim())
Write-Output ("node: " + ((node --version) 2>&1 | Out-String).Trim())
Write-Output ("java: " + ((java -version 2>&1) -join " "))
Write-Output ("git: " + ((git --version) 2>&1 | Out-String).Trim())
Write-Output ""
Write-Output "--- 当前目录 ---"
Get-ChildItem | Select-Object Name,Length
Write-Output "=== 测试完成 ==="