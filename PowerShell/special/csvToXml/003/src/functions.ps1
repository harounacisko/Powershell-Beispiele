function getGrafic($text) {
    if (!($text)) {
        return
    }
    return $text.Replace("graphics/", "")
}

function getGraficName($text) {
    if (!($text)) {
        return
    }
    return (((($text.Replace("graphics/", "")).Replace(".jpg", "")).Replace(".eps", "")).Replace(".jpeg", "")).Replace(".psd", "")
}

function createImgXmlFile($path, $imgXml) {
    $xpath = "//@file"
    [xml]$content = Get-Content $path -Encoding UTF8
    $files = Select-Xml -Xml $content -XPath $xpath
    $header = @"
<?xml version="1.0" encoding="utf-8" standalone="yes"?>
<imgs>
"@ 
    $footer = "</imgs>"
    $value = $null
    foreach ($file in $files) {
        $value += @"
<img name="$(getGraficName $file.node.'#text')">$(getGrafic $file.node.'#text')</img>
"@
    }
    Set-Content -Path $imgXml -Value $header 
    Add-Content -Path $imgXml -Value $value -Encoding UTF8
    Add-Content -Path $imgXml -Value $footer
    Write-Host "Anzahl is $($files.Count)"
}

function replaceSpecialCharacter($string) {
    if($nul -eq $string){
        return $string
    }
    return (((($string.Replace('"', '&quot;')).Replace('<', '&lt;')).Replace('>', '&gt;')).Replace('&' , '&amp;')).Replace("'", "&apos;")
}
function transformCsvToXml($csvFile ,$filePathdest) {
   # create a template Here-string for the XML (all <img> nodes need to be inside a root node)
$xmlTemplate = @"
<?xml version="1.0" encoding="utf-8"?>
<imgs>
@@IMGNODES@@
</imgs>
"@

# and also a template for the individual <img> nodes
# inside are placeholders '{0}' we will fill in later
$imgTemplate = @"
    <img>
        <id md="{0}">{0}.{1}</id>
        <reasonchange>{2}</reasonchange>
        <status>{3}</status>
        <title>{4}</title>
        <description>{5}</description>
    </img>
"@
  
# Import the CSV file
$data = Import-Csv -Path $csvFile -Delimiter ";"
$imgs = foreach ($img in $data) {
    # output a <img> section with placeholders filled in
    $id = $img.ID; $version = replaceSpecialCharacter $img.Version;
    $reasonChange = replaceSpecialCharacter $img.ReasonChange; $status = replaceSpecialCharacter $img.Status
    $title = replaceSpecialCharacter $img.Title; $description = replaceSpecialCharacter $img.Description
    $imgTemplate -f $id, $version, $reasonChange, $status, $title, $description
}
# create the completed XML and write this to file
$xmlTemplate -replace '@@IMGNODES@@', ($imgs -join [environment]::NewLine) |
Set-Content -Path $filePathdest -Encoding utf8
    
}

