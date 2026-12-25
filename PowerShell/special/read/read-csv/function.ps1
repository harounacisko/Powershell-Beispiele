$file = "input2.csv"
$csvTemp = "temp.csv"
$users = Import-Csv -Path input2.csv #-Header "UserPrincipalName","DisplayName","Title","UserType","IsLicensed"
$users.DisplayName
function addNewColumn($file) {
    Import-Csv $file | 
    #Select-Object *, @{Name = 'column3';Expression={'setvalue'} } | 
    Select-Object *,"titel" | 
    Export-Csv $csvTemp -NoTypeInformation
    Import-Csv $csvTemp | Export-Csv $file -NoTypeInformation
}
addNewColumn $file