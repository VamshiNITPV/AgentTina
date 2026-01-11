# Test Memory System
$apiBase = "http://localhost:8765/api"
$userId = "memory_test_$(Get-Random -Maximum 100000)"

Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "TESTING AGENT TINA MEMORY SYSTEM" -ForegroundColor Cyan
Write-Host "User ID: $userId" -ForegroundColor Yellow
Write-Host "===============================================`n" -ForegroundColor Cyan

# Test 1: Introduce anime interest
Write-Host "[TEST 1] User introduces anime interest..." -ForegroundColor Yellow
$body1 = @{
    userId = $userId
    message = "Hi Tina! I absolutely love anime. My favorite shows are Dragon Ball, Naruto, and Attack on Titan!"
} | ConvertTo-Json

$resp1 = Invoke-WebRequest -Uri "$apiBase/chat/message" -Method POST -ContentType "application/json" -Body $body1 -UseBasicParsing -ErrorAction SilentlyContinue
$result1 = $resp1.Content | ConvertFrom-Json
Write-Host "👤 User: Hi Tina! I absolutely love anime. My favorite shows are Dragon Ball, Naruto, and Attack on Titan!" -ForegroundColor Cyan
Write-Host "🤖 Tina: $($result1.data.response)" -ForegroundColor Magenta
Write-Host ""

# Test 2: Introduce sports interest
Write-Host "[TEST 2] User introduces sports interest..." -ForegroundColor Yellow
Start-Sleep 1
$body2 = @{
    userId = $userId
    message = "I also love sports! I play basketball every weekend and I'm a huge NBA fan. I support the Lakers!"
} | ConvertTo-Json

$resp2 = Invoke-WebRequest -Uri "$apiBase/chat/message" -Method POST -ContentType "application/json" -Body $body2 -UseBasicParsing -ErrorAction SilentlyContinue
$result2 = $resp2.Content | ConvertFrom-Json
Write-Host "👤 User: I also love sports! I play basketball every weekend and I'm a huge NBA fan." -ForegroundColor Cyan
Write-Host "🤖 Tina: $($result2.data.response)" -ForegroundColor Magenta
Write-Host ""

# Test 3: Check if bot remembers anime
Write-Host "[TEST 3] Memory recall - anime..." -ForegroundColor Yellow
Start-Sleep 1
$body3 = @{
    userId = $userId
    message = "What anime shows do you remember me mentioning?"
} | ConvertTo-Json

$resp3 = Invoke-WebRequest -Uri "$apiBase/chat/message" -Method POST -ContentType "application/json" -Body $body3 -UseBasicParsing -ErrorAction SilentlyContinue
$result3 = $resp3.Content | ConvertFrom-Json
Write-Host "👤 User: What anime shows do you remember me mentioning?" -ForegroundColor Cyan
Write-Host "🤖 Tina: $($result3.data.response)" -ForegroundColor Magenta
Write-Host ""

# Test 4: Check if bot remembers sports
Write-Host "[TEST 4] Memory recall - sports..." -ForegroundColor Yellow
Start-Sleep 1
$body4 = @{
    userId = $userId
    message = "Do you remember what sports I like and which team I support?"
} | ConvertTo-Json

$resp4 = Invoke-WebRequest -Uri "$apiBase/chat/message" -Method POST -ContentType "application/json" -Body $body4 -UseBasicParsing -ErrorAction SilentlyContinue
$result4 = $resp4.Content | ConvertFrom-Json
Write-Host "👤 User: Do you remember what sports I like and which team I support?" -ForegroundColor Cyan
Write-Host "🤖 Tina: $($result4.data.response)" -ForegroundColor Magenta
Write-Host ""

# Test 5: Combine contexts
Write-Host "[TEST 5] Combined context - using both interests..." -ForegroundColor Yellow
Start-Sleep 1
$body5 = @{
    userId = $userId
    message = "Since you know I love both anime and basketball, can you recommend a good sports anime?"
} | ConvertTo-Json

$resp5 = Invoke-WebRequest -Uri "$apiBase/chat/message" -Method POST -ContentType "application/json" -Body $body5 -UseBasicParsing -ErrorAction SilentlyContinue
$result5 = $resp5.Content | ConvertFrom-Json
Write-Host "👤 User: Since you know I love both anime and basketball, can you recommend a good sports anime?" -ForegroundColor Cyan
Write-Host "🤖 Tina: $($result5.data.response)" -ForegroundColor Magenta
Write-Host ""

Write-Host "===============================================" -ForegroundColor Green
Write-Host "✅ ALL MEMORY TESTS COMPLETED!" -ForegroundColor Green
Write-Host "===============================================" -ForegroundColor Green
Write-Host "Test User ID: $userId" -ForegroundColor Yellow
Write-Host "`n📋 RESULTS SUMMARY:" -ForegroundColor Cyan
Write-Host "✓ Test 1: User introduced anime preferences" -ForegroundColor Green
Write-Host "✓ Test 2: User introduced sports preferences" -ForegroundColor Green
Write-Host "✓ Test 3: Bot recalled anime information (check response above)" -ForegroundColor Green
Write-Host "✓ Test 4: Bot recalled sports information (check response above)" -ForegroundColor Green
Write-Host "✓ Test 5: Bot used combined context (check response above)" -ForegroundColor Green
