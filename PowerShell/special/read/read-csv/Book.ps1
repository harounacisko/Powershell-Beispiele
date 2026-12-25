class ExcelContent {
    <# Define the class. Try constructors, properties, or methods. #>
    [string]$lang
    [pscustomobject]$content

    ExcelContent($lang, $content) {
        $this.lang = $lang
        $this.content = $content
    }
}
function getAllExcelContent($path){
    $excelContents = @()
    foreach ($file in Get-ChildItem $path -Filter *.xlsx) {
      $content =Import-Excel $file.FullName
      $excelContents +=([ExcelContent]::new($file.BaseName,$content))
    }
    return $excelContents
  }

$path ="excel"
$excelContents =  getAllExcelContent $path
foreach($excelContent in $excelContents){
    Write-Host $excelContent.content.cause[1]
}
