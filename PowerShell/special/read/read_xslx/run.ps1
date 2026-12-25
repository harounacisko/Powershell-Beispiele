
$PSDefaultParameterValues = @{'Out-File:Encoding' = 'utf8'}
$csvfile = "text.csv"
Write-Host "Welcome to the demo of Importing a csv file in PowerShell"
$data= Import-Csv -Path $csvfile 
$colNames =  ($data[0].psobject.Properties).name

foreach($dt in $data){
    Write-Host "Stunde name is:" $dt.($colNames[0])
    Write-Host "Montag name is:" $dt.($colNames[1])
    Write-Host "Dienstag name is:" $dt.($colNames[2])
    Write-Host "Mittwoch is:" $dt.($colNames[3])
    Write-Host "Donnerstag date is:" $dt.($colNames[4])
    Write-Host "Freitag date is:" $dt.($colNames[5])
    Write-Host "************************"
}

foreach($dt in $data){
    Write-Host "Stunde name is:  $($dt.Stunde)"
    Write-Host "Montag name is: $($dt.Montag)"
    Write-Host "Dienstag name is: $($dt.Dienstag)"
    Write-Host "Mittwoch is: $($dt.Mittwoch)"
    Write-Host "Donnerstag date is: $($dt.Donnerstag)"
    Write-Host "Freitag date is: $($dt.Freitag)"
    Write-Host "========================="
}
    
    
<#
Stunde,Montag,Dienstag,Mittwoch,Donnerstag,Freitag
1,Mathematik,Deutsch,Englisch,Erdkunde,Politik
2,Sport,Deutsch,Englisch,Sport,Geschichte
3,Sport,"Religion (ev., kath.)",Kunst,,Kunst
#>

$colNames =  ($data[0].psobject.Properties).name
$colNames[0]