function replaceSpecialCHaracter($string) {
    #$text.Replace('<', '&lt;').Replace('>', '&gt;')
    return (((($string.Replace('"', '&quot;')).Replace('<', '&lt;')).Replace('>', '&gt;')).Replace('&' ,'&amp;')).Replace("'",  "&apos;")
}
$csvFile = "input.csv"
$xmlFile = "output.xml"
$content = ""
$data = Import-Csv -Path $csvFile  -Delimiter ";"
foreach ($line in $data) {
    $id = replaceSpecialCHaracter $line.ID; $reasonChange = replaceSpecialCHaracter $line.ReasonChange; $status = replaceSpecialCHaracter $line.Status;
    $titel = replaceSpecialCHaracter $line.Titel; $description = replaceSpecialCHaracter $line.Description
    $content += @"
<line id="$($id).$($line.Version)" reason="$($reasonChange)" status="$($status)" titel="$($titel)" description="$($description)"></line>
"@
}
$value = "<lines>" + $content + "</lines>"
Set-Content -Value $value -Path $xmlFile -Encoding UTF8
Write-Host "END"