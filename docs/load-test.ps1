

# Tech Challenge 2 - Controlled Flask ALB Load Test

$Url = "http://k8s-default-flaskapp-45f3cc8d84-954296402.us-east-2.elb.amazonaws.com/"

$DurationSeconds = 30
$EndTime = (Get-Date).AddSeconds($DurationSeconds)

$SuccessfulRequests = 0
$FailedRequests = 0

Write-Host "Starting controlled Flask load test..."
Write-Host "Duration: $DurationSeconds seconds"

while ((Get-Date) -lt $EndTime) {
    try {
        $Response = Invoke-WebRequest -Uri $Url -UseBasicParsing -TimeoutSec 5

        if ($Response.StatusCode -eq 200) {
            $SuccessfulRequests++
        }
        else {
            $FailedRequests++
        }
    }
    catch {
        $FailedRequests++
    }

    Start-Sleep -Milliseconds 200
}

Write-Host ""
Write-Host "Load test complete."
Write-Host "Successful requests: $SuccessfulRequests"
Write-Host "Failed requests: $FailedRequests"
