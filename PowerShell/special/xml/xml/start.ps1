
$file ="file.xml"

[xml]$xmlContent = Get-Content -Path $file
$ns = $xmlContent.DocumentElement.NamespaceURI

#$xmlContent.bestellungen.bestellung.nummer.id
