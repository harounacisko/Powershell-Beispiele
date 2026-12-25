# Load the XML document
$xmlDoc = New-Object System.Xml.XmlDocument
$xmlDoc.Load("file.xml")

# create namespace prefixes
$nametable = new-object System.Xml.NameTable;
$nsmgr = new-object System.Xml.XmlNamespaceManager($nametable);
$nsmgr.AddNamespace("produkt", "http://localhost/XML/produkt");
$nsmgr.AddNamespace("n", "http://localhost/XML/n");


# Select nodes using XPath
$childNodes = $xmlDoc.SelectNodes("//bestellung/produkt:nummer",$nsmgr)

# Iterate over the selected nodes
foreach ($child in $childNodes) {
    #Write-Host $child.InnerXml
}