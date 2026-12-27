$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"

# Run this from the extracted profile-pack folder:
# powershell -ExecutionPolicy Bypass -File .\assets\download-assets.ps1

$assets = $PSScriptRoot
$images = @(
    @{
        Name = "arthur-awakening.jpg"
        Url  = "https://pbs.twimg.com/media/FzVR8vcaQAM0j_Q.jpg"
        Source = "Tapas Original promotional cover artwork, surfaced via TBATE NOVEL AR on X"
    },
    @{
        Name = "sylvia-dragon.jpg"
        Url  = "https://fwmedia.fandomwire.com/wp-content/uploads/2025/04/19013644/the-beginning-after-the-end-27.jpg?aspect_ratio=800%3A500&crop=center&format=webp&height=500&quality=85&sharpen=true&width=800"
        Source = "Studio A-Cat anime adaptation image, credited by FandomWire"
    },
    @{
        Name = "arthur-sylvia.jpg"
        Url  = "https://static.wixstatic.com/media/3dcbb8_e2ad42b31efe4949b1121c00edd4f618~mv2.webp/v1/fill/w_980%2Ch_490%2Cal_c%2Cq_85%2Cusm_0.66_1.00_0.01%2Cenc_avif%2Cquality_auto/3dcbb8_e2ad42b31efe4949b1121c00edd4f618~mv2.webp"
        Source = "TBATE Arthur and Sylvia image shown in The Nerds Junction article"
    },
    @{
        Name = "arthur-cover.jpg"
        Url  = "https://1.bp.blogspot.com/-2w6LVMWQ_u4/XvB5Au-m5BI/AAAAAAAAAXI/qPfJVpJVaJU8r6NK5xb7c_9n1SE93rbiQCK4BGAsYHg/s1079/100967082_541363706529705_1461401849995970560_n.jpg"
        Source = "TBATE comic cover artwork, mirrored by Asura Team"
    }
)

$headers = @{ "User-Agent" = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/120 Safari/537.36" }

foreach ($item in $images) {
    $out = Join-Path $assets $item.Name
    try {
        Write-Host "Downloading $($item.Name) ..."
        Invoke-WebRequest -Uri $item.Url -OutFile $out -Headers $headers -MaximumRedirection 8
        Write-Host "Saved: $out" -ForegroundColor Green
    }
    catch {
        Write-Warning "Could not download $($item.Name): $($_.Exception.Message)"
        Write-Warning "Open this URL in your browser and save the image as $($item.Name): $($item.Url)"
    }
}

Write-Host ""
Write-Host "Done. Check the assets folder for the four image files." -ForegroundColor Cyan
