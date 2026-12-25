

function getTaxonomyValue {
   param ($val, $path)
   $namespace = @{
      n       = "http://www.schema.de/2004/ST4/XmlImportExport/Node"
   }
   $xpath = "//n:ExternesProjektTaxonomyNode[n:Data-OntologyTitle/n:Value='$($val)']/@n:Id"
   $content = (Select-Xml -Path $path -Namespace $namespace -XPath $xpath).Node
   $pos = ($content.Value).IndexOf("#")
   return  ($content.Value).Substring(0, $pos)
}


$val = "P13292"
$path = "Taxonomien.xml"
$test = getTaxonomyValue $val $path
Write-Host "Test is: $($test)"