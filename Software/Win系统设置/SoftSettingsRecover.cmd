::2026.06.18
::注意換行符必须是：windows（CR+LF）

Title 安装系统后恢复一些软件的设置
::界面颜色大小，Cols为宽，Lines为高
color 0a
cls

:: 检查并请求管理员权限
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo 请求管理员权限...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

::pushd命令，将当前目录的路径保存下来，并且切换到你指定的新目录路径。
pushd %~dp0

::設置文件所在位置
set "SyncDir=E:\My Documents\Nutstore\NutStoreSync"
set "SoftDir=D:\Program Files\CingFox\Software"

:any-listen
::robocopy "%SyncDir%\PSoftware\any-listen\AnyListenDatas" "C:\Users\%USERNAME%\AppData\Roaming\any-listen\AnyListenDatas" /MIR /ZB /R:3 /W:5

:anytxt
robocopy "%SyncDir%\Customization\Software\Anytxt\config" "C:\ProgramData\Anytxt\config" /MIR /ZB /R:3 /W:5

:Archivarius3000
::xcopy "%SyncDir%\Customization\Software\Archivarius3000\Archivarius3000.cfg" "C:\Users\%USERNAME%\AppData\Roaming\Archivarius 3000\" /y

:clashverge（CVR）
::robocopy "%SyncDir%\PSoftware\CVR\io.github.clash-verge-rev.clash-verge-rev" "C:\Users\%USERNAME%\AppData\Roaming\io.github.clash-verge-rev.clash-verge-rev" /MIR /ZB /R:3 /W:5

:docker-desktop
::xcopy "%SyncDir%\Customization\Software\docker-desktop\config.json" "C:\Users\%USERNAME%\.docker\" /y

:flclash
robocopy "%SyncDir%\PSoftware\FlClash\com.follow" "C:\Users\%USERNAME%\AppData\Roaming\com.follow" /MIR /ZB /R:3 /W:5

:gitextension
xcopy "%SyncDir%\Customization\Software\GitExtensions\.gitconfig" "C:\Users\%USERNAME%\" /y

:karing
::robocopy "%SyncDir%\PSoftware\karing\karing" "C:\Users\%USERNAME%\AppData\Roaming\karing\karing" /MIR /ZB /R:3 /W:5

:licalender
xcopy "%SyncDir%\Customization\Software\licalender\liConfig.json" "C:\Users\%USERNAME%\AppData\Roaming\pro.softsoft.li-calendar\" /y

:LXmusicDesktop
robocopy "%SyncDir%\PSoftware\LXmusic\LxDatas" "C:\Users\%USERNAME%\AppData\Roaming\lx-music-desktop\LxDatas" /MIR /ZB /R:3 /W:5

:Motrix
xcopy "%SyncDir%\Customization\Software\Motrix\settings.json" "C:\Users\%USERNAME%\AppData\Roaming\Motrix\" /y

:Rayburst
xcopy "%SyncDir%\Customization\Software\Rayburst\config.json" "C:\Users\%USERNAME%\AppData\Roaming\dev.aninsomniacy.rayburst\" /y
xcopy "%SyncDir%\Customization\Software\Rayburst\system.json" "C:\Users\%USERNAME%\AppData\Roaming\dev.aninsomniacy.rayburst\" /y

:satelite
::del /s /q "%SoftDir%\Satelite-Portable\data\store.corrupt-*.json"
::xcopy "%SyncDir%\PSoftware\satelite\data\store.json" "%SoftDir%\Satelite-Portable\data\" /y

:end
timeout /t 3 /nobreak >nul
exit