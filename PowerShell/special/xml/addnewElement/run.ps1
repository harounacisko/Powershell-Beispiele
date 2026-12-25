function addNewElement {
    $myInput = "input.xml"
    $xml = New-Object XML
    $xml.Load($myInput)
    $nodes = $xml.SelectNodes("/book//*")
    $i=1
    foreach ($node in $nodes) {
       $nEl = $xml.CreateElement('id')
       $nEL.InnerText=$i
        $node.AppendChild($nEl)
        $i++
    }
    $xml.Save($myInput)
}
addNewElement