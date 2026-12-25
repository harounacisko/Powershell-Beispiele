
$file ="input.xml"
[xml]$xmlContent = Get-Content -Path $file
$xmlContent.bestellungen.bestellung.nummer.id
