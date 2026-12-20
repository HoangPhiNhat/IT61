# Cho den khi web thuc su tra loi roi moi mo trinh duyet.
param([int]$Port = 5000, [int]$GiayToiDa = 180)

[Console]::OutputEncoding = [Text.Encoding]::UTF8
$diaChi = "http://127.0.0.1:$Port"

for ($i = 0; $i -lt ($GiayToiDa * 2); $i++) {
    try {
        $tcp = New-Object System.Net.Sockets.TcpClient
        $tcp.Connect("127.0.0.1", $Port)
        $tcp.Close()
        Write-Host ""
        Write-Host "============================================================"
        Write-Host "  WEB ĐÃ SẴN SÀNG. Mở được rồi: $diaChi"
        Write-Host "  Trình duyệt đang tự mở. Nếu không thấy, hãy tự dán địa chỉ trên."
        Write-Host "============================================================"
        Write-Host ""
        Start-Process $diaChi
        return
    } catch {
        Start-Sleep -Milliseconds 500
    }
}

Write-Host ""
Write-Host "[LƯU Ý] Đã chờ $GiayToiDa giây mà vẫn chưa kết nối được tới $diaChi"
Write-Host "        Xem thông báo lỗi ở phía trên cửa sổ này."
Write-Host ""
