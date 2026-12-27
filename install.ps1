$ErrorActionPreference='Stop'
if (-not [Environment]::Is64BitOperatingSystem) { throw "Windows x64 necessario" }
$base=if($env:DRAGON_RECORDS_INSTALL){$env:DRAGON_RECORDS_INSTALL}else{Join-Path $env:LOCALAPPDATA DragonRecordsServer}
$dest=Join-Path $base '1.0.0'
if(Test-Path -LiteralPath $dest){ throw "Ja existe $dest" }
$tmp=Join-Path $base ([Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tmp -Force | Out-Null
$file=Join-Path $tmp 'server.zip'
Invoke-WebRequest -UseBasicParsing -Uri 'https://github.com/SirusInsano/Dragon-Records/releases/download/v1.0.0/DragonRecords-Server-1.0.0-Windows-x64.zip' -OutFile $file
if((Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash -ne 'ffdf57636864b341ea7b7deb1ca495ad4bba0adf84871f693eddd583479a00df'){throw "SHA256 incorreto"}
$app=Join-Path $tmp 'app'
New-Item -ItemType Directory -Path $app | Out-Null
& "$env:SystemRoot\System32\tar.exe" -xf $file -C $app
if($LASTEXITCODE -ne 0){throw 'Falha ao extrair'}
& (Join-Path $app 'dragon-records.cmd') help
if($LASTEXITCODE -ne 0){throw 'Falha no teste'}
Move-Item -LiteralPath $app -Destination $dest
Remove-Item -LiteralPath $file
Remove-Item -LiteralPath $tmp
$path=[Environment]::GetEnvironmentVariable('Path','User')
if(!$env:DRAGON_RECORDS_INSTALL -and ($path -split ';') -notcontains $dest){[Environment]::SetEnvironmentVariable('Path',($dest+';'+$path),'User')}
$env:Path=$dest+';'+$env:Path
Write-Output "Instalado em $dest. Execute dragon-records init para criar a equipe."