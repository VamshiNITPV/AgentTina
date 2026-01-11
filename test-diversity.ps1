$messages = @("hi","hello","what's up","hey tina","hi there","hello again","how are you","what's going on")
$responses = @()

Write-Host "=== RESPONSE DIVERSITY TEST ===" -ForegroundColor Magenta
Write-Host ""

foreach ($msg in $messages) {
  $json = @{userId="test_diversity"; message=$msg} | ConvertTo-Json -Compress
  try {
    $r = Invoke-WebRequest -Uri "http://localhost:12345/api/chat/message" -Method POST -ContentType "application/json" -Body $json -TimeoutSec 8 -UseBasicParsing -ErrorAction Stop
    $resp = $r.Content | ConvertFrom-Json
    Write-Host "Input:  '$msg'" -ForegroundColor Cyan
    Write-Host "Output: '$($resp.data.message)'" -ForegroundColor Yellow
    Write-Host ""
    $responses += $resp.data.message
  } catch {
    Write-Host "Input: '$msg'" -ForegroundColor Red
    Write-Host "Error: $_" -ForegroundColor Red
    Write-Host ""
  }
  Start-Sleep 2
}

Write-Host "=== ANALYSIS ===" -ForegroundColor Green
Write-Host "Total responses: $($responses.Count)"
$unique = $responses | Select-Object -Unique
Write-Host "Unique responses: $($unique.Count)"
Write-Host ""

if ($unique.Count -gt 3) {
  Write-Host "✅ PASS: Bot generates diverse, natural responses!" -ForegroundColor Green
  Write-Host "   Shows good variation and personality in replies"
} elseif ($unique.Count -gt 1) {
  Write-Host "⚠️  PARTIAL: Some diversity but could be more varied" -ForegroundColor Yellow
} else {
  Write-Host "❌ FAIL: Bot uses templated/repetitive responses" -ForegroundColor Red
}
