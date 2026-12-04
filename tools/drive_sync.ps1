# Two-way sync: E:\Projects\JinAagam <-> G:\My Drive\Jinaagam\JinAagam. Newer file wins, NEVER deletes.
$L="E:\Projects\JinAagam"; $D="G:\My Drive\Jinaagam\JinAagam"; $log="$L\tools\drive_sync.log"
$xd='scratch','__pycache__','node_modules','.git','.wrangler','.tmp.driveupload','parts_pre_*','backup'
$xf='*.pyc','desktop.ini','granth.zip','Jainendra%20*','Kriya Kalap*'
"=== $(Get-Date) ===" | Out-File $log -Append -Encoding utf8
"-- push" | Out-File $log -Append -Encoding utf8
robocopy $L $D /E /XO /NJH /NDL /NP /NFL /XD $xd /XF $xf /FFT /R:1 /W:2 | Select-Object -Last 8 | Out-File $log -Append -Encoding utf8
"-- pull" | Out-File $log -Append -Encoding utf8
robocopy $D $L /E /XO /NJH /NDL /NP /NFL /XD $xd /XF $xf /FFT /R:1 /W:2 | Select-Object -Last 8 | Out-File $log -Append -Encoding utf8
