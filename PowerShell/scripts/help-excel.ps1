$excel = "${env:ProgramFiles}\Microsoft Office\root\Office16\EXCEL.EXE"

# $workbook = "${MYDESKTOP}\Countdown.xlsm"

$process = Start-Process -FilePath $excel -ArgumentList `/?` -PassThru

