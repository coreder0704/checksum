# UTF8 BOMで必ず保存する！UTF8(BOMなし)で保存すると標準出力が文字化けする。

# 出力をUTF-8に設定
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# 1. ファイルをウィンドウにドラッグ＆ドロップ
$filePath = Read-Host "ファイルをドラッグ＆ドロップしてください"
$filePath = $filePath.Trim('"') # パスの引用符を除去

# 2. サイトに記載されているハッシュ値をコピー＆ペースト
$expectedHash = Read-Host "サイトにあるハッシュ値を入力してください"
$expectedHash = $expectedHash.Trim()

# 3. 計算するアルゴリズムを選択（デフォルトはSHA256）
$algorithm = Read-Host "アルゴリズムを入力してください (未入力ならSHA256)"
if ($algorithm -eq "") { $algorithm = "SHA256" }

# 実行
$actualHash = (Get-FileHash $filePath -Algorithm $algorithm).Hash

Write-Host "--- 判定結果 ---" -ForegroundColor Cyan
if ($actualHash -eq $expectedHash) {
    Write-Host "一致しました！ (OK)" -ForegroundColor Green
} else {
    Write-Host "一致しません！ (NG)" -ForegroundColor Red
    Write-Host "計算値: $actualHash"
    Write-Host "期待値: $expectedHash"
}
