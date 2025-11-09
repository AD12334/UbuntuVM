Write-Host ""
Write-Host "BBBBBB   OOOOO  OOOOO TTTTTTT IIIIIII   N   N   GGGG"  -ForegroundColor Yellow
Write-Host "B     B  O   O  O   O    TT     II      NN  N  G"      -ForegroundColor Yellow
Write-Host "BBBBBB   O   O  O   O    TT     II      N N N  G  GG" -ForegroundColor Yellow
Write-Host "B     B  O   O  O   O    TT     II      N  NN  G   G" -ForegroundColor Yellow
Write-Host "BBBBBB   OOOOO  OOOOO    TT   IIIIII    N   N   GGGG" -ForegroundColor Yellow
Write-Host ""
Write-Host "Starting the VM..." -ForegroundColor Cyan
vagrant up --provision
Write-Host ""

Write-Host "Reloading VM to apply all settings..."
vagrant reload

Write-Host ""
Write-Host "IIIIIII IIIIII  II     IIIIIII  IIIIII  IIIIII   IIIIII IIIIII " -ForegroundColor Green
Write-Host "II      II      II     II   II  I    I  I     I  II     I     I " -ForegroundColor Green
Write-Host "II      IIIIII  II     II   II  IIIIII  I      I IIIIII I      I" -ForegroundColor Green
Write-Host "II      II      II     II   II  I    I  I     I  II     I     I" -ForegroundColor Green
Write-Host "II      IIIIII  IIIIII IIIIIII  I    I  IIIIII   IIIIII IIIIII " -ForegroundColor Green
Write-Host ""
Write-Host "VM has been reloaded successfully!!!" -ForegroundColor Cyan