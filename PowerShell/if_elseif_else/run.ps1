for ($i = 0; $i -lt 2100; $i++) {
    if ($i -gt 999) {
        Write-Host $i
    }elseif ($i -gt 99) {
       Write-Host "0$($i)"
    }elseif ($i -gt 9) {
         Write-Host "00$($i)"
    }else {
        Write-Host "000$($i)"
    }
}