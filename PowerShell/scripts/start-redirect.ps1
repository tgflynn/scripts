Start-Process -FilePath "your-command.exe" `
    -ArgumentList "arg1", "arg2" `
    -RedirectStandardOutput "stdout.txt" `
    -RedirectStandardError "stderr.txt" `
    -NoNewWindow `
    -Wait
