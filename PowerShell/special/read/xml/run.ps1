[xml]$xml = Get-Content .\book.xml -Encoding UTF8
$editions = Select-Xml -Xml $xml -XPath "//edition"
$languages = Select-Xml -Xml $xml -XPath "//@language"
<#
foreach ($edition in $editions) {
    Write-Host $edition.node.GetAttribute("language") 
}
#>
$list =@()
foreach ($language in $languages) {
    $list +=$language.node.'#text'
   # Write-Host $language.node.'#text'
}
foreach($el in $list){
    Write-Host $el
}