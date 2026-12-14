# Turns the official P-384 vectors into tests/vectors/*.tsv.
#   -Wycheproof: folder with ecdsa_secp384r1_sha*_test.json of github.com/C2SP/wycheproof (testvectors_v1)
#   -Nist: folder with SigVer.rsp of NIST CAVP 186-4ecdsatestvectors.zip
# Lines: key <point> | der <hash> <msg> <DER sig> <0|1> <id> | raw <hash> <msg> <r||s> <0|1> <id>
param([Parameter(Mandatory)][string]$Wycheproof, [Parameter(Mandatory)][string]$Nist)
$ErrorActionPreference = 'Stop'
$out = Join-Path (Split-Path $PSScriptRoot -Parent) 'vectors'
New-Item -ItemType Directory -Force $out | Out-Null

$lines = New-Object System.Collections.Generic.List[string]
foreach ($file in Get-ChildItem $Wycheproof -Filter 'ecdsa_secp384r1_sha*_test.json' | Sort-Object Name) {
    $j = Get-Content $file.FullName -Raw | ConvertFrom-Json
    foreach ($g in $j.testGroups) {
        $hash = $g.sha.Replace('-', '').ToLower()
        $lines.Add("key`t$($g.publicKey.uncompressed)")
        foreach ($t in $g.tests) {
            if ($t.result -eq 'acceptable') { throw "unexpected acceptable case $($t.tcId)" }
            $exp = if ($t.result -eq 'valid') { 1 } else { 0 }
            $lines.Add("der`t$hash`t$($t.msg)`t$($t.sig)`t$exp`t$($file.BaseName):$($t.tcId)")
        }
    }
}
[IO.File]::WriteAllText("$out\wycheproof.tsv", ($lines -join "`n") + "`n")

$lines = New-Object System.Collections.Generic.List[string]
$hash = ''; $v = @{}; $num = 0
foreach ($line in Get-Content (Join-Path $Nist 'SigVer.rsp')) {
    if ($line.StartsWith('[')) {
        $hash = if ($line -match '^\[P-384,SHA-(256|384|512)\]') { "sha$($Matches[1])" } else { '' }
        continue
    }
    if ($line -notmatch '^(\w+) = (\S+)') { continue }
    $k = $Matches[1]; $v[$k] = $Matches[2]
    if ($k -ne 'Result' -or -not $hash) { continue }
    $num++
    $exp = if ($v['Result'] -eq 'P') { 1 } else { 0 }
    $f = 'Qx', 'Qy', 'R', 'S' | ForEach-Object { $v[$_].PadLeft(96, '0') }
    if ($f | Where-Object { $_.Length -ne 96 }) { throw "oversized field in case $num" }
    $msg = $v['Msg']; if ($msg.Length % 2) { $msg = "0$msg" }
    $lines.Add("key`t04$($f[0])$($f[1])")
    $lines.Add("raw`t$hash`t$msg`t$($f[2])$($f[3])`t$exp`tnist:$num")
}
[IO.File]::WriteAllText("$out\nist.tsv", ($lines -join "`n") + "`n")
