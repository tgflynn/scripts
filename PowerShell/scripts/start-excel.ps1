$excel = "${env:ProgramFiles}\Microsoft Office\root\Office16\EXCEL.EXE"

$process = Start-Process -FilePath $excel -PassThru

$process.Id
$process.ProcessName
$process.HasExited

$process.WaitForExit()
$process.HasExited