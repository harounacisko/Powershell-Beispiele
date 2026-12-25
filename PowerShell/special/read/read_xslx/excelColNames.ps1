$file = "cs.xlsx"
$content = Import-Excel $file
$colNames= $content[0].psobject.Properties.name
$colNames