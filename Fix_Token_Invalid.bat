@echo off
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -Command "Start-Process cmd -ArgumentList '/c, %~dpnx0' -Verb runAs"
    exit /b
)

chcp 65001 > nul

title Evils Fix ToKen Expired / Invalid Payload

echo Evils Fix ToKen Expired / Invalid Payload - discord.gg/gta5rpvn (Coded by MC)
echo.
echo Đang tắt set time zone automatically và sync now thời gian, chờ chút ...
color D
TIMEOUT /T 3

powershell -command "Set-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Services\tzautoupdate' -Name 'Start' -Value 4"
echo Đã tắt set time zone automatically
TIMEOUT /T 3

powershell -command "Set-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Services\w32time\Parameters' -Name 'Type' -Value 'NoSync'"

net stop w32time
net start w32time

echo Đang thử đồng bộ hóa với máy chủ time.windows.com...
w32tm /config /manualpeerlist:"time.windows.com,0x1" /syncfromflags:manual /reliable:YES /update
w32tm /resync /nowait

TIMEOUT /T 5
w32tm /query /status | findstr /C:"Stratum" >nul
if %errorlevel% neq 0 (
    echo Đồng bộ hóa với time.windows.com thất bại. Thử với máy chủ khác...
    
    echo Đang thử đồng bộ hóa với máy chủ time.nist.gov...
    w32tm /config /manualpeerlist:"time.nist.gov,0x1" /syncfromflags:manual /reliable:YES /update
    w32tm /resync /nowait

    TIMEOUT /T 5
    w32tm /query /status | findstr /C:"Stratum" >nul
    if %errorlevel% neq 0 (
        echo Đồng bộ hóa với time.nist.gov thất bại. Thử với máy chủ dự phòng...

        echo Đang thử đồng bộ hóa với máy chủ pool.ntp.org...
        w32tm /config /manualpeerlist:"pool.ntp.org,0x1" /syncfromflags:manual /reliable:YES /update
        w32tm /resync /nowait
    )
)

TIMEOUT /T 5
w32tm /query /status | findstr /C:"Stratum" >nul
if %errorlevel% neq 0 (
    echo Đồng bộ hóa thời gian không thành công. Vui lòng kiểm tra kết nối mạng và cài đặt hệ thống.
    pause
) else (
    echo Đã fix thành công và đồng bộ thời gian ngay lập tức!
)

echo.
echo Đang vào lại game ...
TIMEOUT /T 3

powershell -Command "Start-Process '%USERPROFILE%\AppData\Local\Evils\EVILS.exe' -NoNewWindow"
exit
