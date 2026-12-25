$xml=New-Object XML

$xml.Load("input.xml")

$nodes = $xml.SelectNodes("//staff");
$i=1
foreach($node in $nodes) {
    $val =$node.branch
    Write-Host "Branch value is:$val" 
    $node.SetAttribute("branch", "IT");
    $node.SetAttribute("testekoId",$node.employee.Name)
    $i++
    Write-Host "Updated!!!"
}

$xml.Save("ouput.xml")