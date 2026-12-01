$excel = "${env:ProgramFiles}\Microsoft Office\root\Office16\EXCEL.EXE"

$workbook = "${MYDESKTOP}\Countdown.xlsm"

$process = Start-Process -FilePath $excel -ArgumentList "`"$workbook`"" -PassThru

$process.Id
$process.ProcessName
$process.HasExited

$process.WaitForExit()
$process.HasExited