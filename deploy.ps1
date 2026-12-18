# Publica site/ en CloudPanel (anhr-cp01) del homelab.
# Requiere: VPN anhur-vpn activa y los alias SSH anhr-cp01 y anhr-core01.
# La parte root la hace scripts/migracion/cp-sitio-estatico.sh (repo anhur-infrastructure) en anhr-core01.
$ErrorActionPreference = "Stop"
$Dominio = "matiasriedel.anhrcloud.net"
$Usuario = "matiasriedel"
$Tar = Join-Path $env:TEMP "portfolio-site.tgz"

Set-Location $PSScriptRoot
if (Test-Path $Tar) { Remove-Item $Tar -Force }
tar -czf $Tar -C site .
Write-Host "Paquete: $((Get-Item $Tar).Length) bytes"

scp -q $Tar anhr-cp01:/tmp/portfolio-site.tgz
if (-not $?) { throw "Falló la subida a anhr-cp01" }
ssh anhr-core01 "bash /root/anhur-run/cp-sitio-estatico.sh $Dominio $Usuario /tmp/portfolio-site.tgz"
Remove-Item $Tar -Force
Write-Host "Listo: https://$Dominio/"
