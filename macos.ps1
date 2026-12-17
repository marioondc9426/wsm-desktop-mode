param([string]$Res = '1600x900', [switch]$Gtk)  # padrao: janela do reims (o mac segue o tamanho dela). -Gtk: janela do qemu
# abre a VM do WSM com o desktop inteiro do macOS numa janela do QEMU
if (Get-Process wsmd -ErrorAction SilentlyContinue) {
    Write-Host 'o wsm ta aberto, ele esconde a janela do qemu. fecha ele primeiro.'
    exit 1
}
if (Get-Process qemu-system-x86_64 -ErrorAction SilentlyContinue) {
    Write-Host 'ja tem um qemu rodando. desliga a vm primeiro, dois no mesmo disco corrompe o macos.'
    exit 1
}
$wsm = "$env:LOCALAPPDATA\Programs\WSM\bin\wsm.exe"
$cmd = (& $wsm vm-cmd | Out-String).Trim()
if ($cmd -notmatch '^"([^"]+)"\s+(.+)$') {
    Write-Host 'nao entendi o comando do wsm vm-cmd (mudou na atualizacao?)'
    exit 1
}
$exe = $Matches[1]
$qargs = $Matches[2]
if ($qargs -notmatch '-display none') {
    Write-Host 'o comando do wsm nao tem mais "-display none", nao vou chutar'
    exit 1
}
if ($Gtk) {
    $env:REIMS_VGPU_WINDOW = '0'
    $qargs = $qargs.Replace('-display none', '-display gtk,zoom-to-fit=off')
} else {
    $env:REIMS_VGPU_WINDOW = '1'
}
$qargs = $qargs -replace 'resolution=\d+x\d+', "resolution=$Res"
Start-Process -FilePath $exe -ArgumentList $qargs -WorkingDirectory (Split-Path $exe)
