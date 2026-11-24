$newRoot = 'D:\Vikas_aasha_web_clone_new\Vastwebmulti'
$csproj = Join-Path $newRoot 'AashaDigitalIndia24Testing.csproj'
$xml = Get-Content $csproj -Raw
$includes = [regex]::Matches($xml, 'Include="([^"]+\.(cshtml|css))"') | ForEach-Object { $_.Groups[1].Value }
$set = New-Object 'System.Collections.Generic.HashSet[string]' ([StringComparer]::OrdinalIgnoreCase)
foreach ($i in $includes) { [void]$set.Add($i.Replace('/','\')) }
$missing = @()
Get-ChildItem -Path $newRoot -Recurse -Include *.cshtml,*.css -File | Where-Object { $_.FullName -notmatch '\\bin\\|\\obj\\|\\packages\\' } | ForEach-Object {
    $rel = $_.FullName.Substring($newRoot.Length + 1)
    if (-not $set.Contains($rel)) { $missing += $rel }
}
$admin = $missing | Where-Object { $_ -like 'Areas\ADMIN\Views\*' } | Sort-Object
$passcode = $missing | Where-Object { $_ -match 'passcode|PassCode' } | Sort-Object
Write-Host "ADMIN views missing:" $admin.Count
$admin | Select-Object -First 80
Write-Host '--- passcode related missing ---'
$passcode
Write-Host 'total missing' $missing.Count
$out = Join-Path 'D:\Vikas_aasha_web_clone_new\scripts' 'missing-csproj-content.txt'
$missing | Sort-Object | Set-Content $out
Write-Host "Wrote" $out