function replaceSpecialCHaracter($string) {
    #$text.Replace('<', '&lt;').Replace('>', '&gt;')
    return (((($string.Replace('"', '&quot;')).Replace('<', '&lt;')).Replace('>', '&gt;')).Replace('&' ,'&amp;')).Replace("'",  "&apos;")
}

# Folder containing source CSV files
$folderPath     = 'import'
# Destination folder for the new files
$folderPathDest = 'output'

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
        <id>{0},{1}</id>
        <reasonchange>{2}</reasonchange>
        <status>{3}</status>
        <title>{4}</title>
        <description>{5}</description>
    </img>
"@

# Generate a list of all files in the folder and pipe it to ForEach-Object
Get-ChildItem -Path $folderPath -Filter '*.csv' -File | ForEach-Object { 
    # Combines destination path and file name with extension .xml
    $filePathdest = Join-Path -Path $folderPathDest -ChildPath ('{0}.xml' -f $_.BaseName)
    # Import the CSV file
    $data  = Import-Csv -Path $_.FullName -Delimiter ";"
    $imgs = foreach ($img in $data) {
        # output a <img> section with placeholders filled in
        $imgTemplate -f $img.ID, $img.Version, $img.ReasonChange, $img.Status,$img.Title, $img.Description
    }
    # create the completed XML and write this to file
    $xmlTemplate -replace '@@IMGNODES@@', ($imgs -join [environment]::NewLine) |
    Set-Content -Path $filePathdest -Encoding utf8
}