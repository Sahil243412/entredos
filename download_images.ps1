# Create images directory if it doesn't exist
$imageDir = Join-Path $PSScriptRoot "images"
if (-not (Test-Path $imageDir)) {
    New-Item -ItemType Directory -Path $imageDir | Out-Null
    Write-Host "Created images directory at $imageDir"
}

# Function to download image
function Download-Image {
    param (
        [string]$Url,
        [string]$OutputFilename
    )
    $OutputPath = Join-Path $imageDir $OutputFilename
    try {
        Invoke-WebRequest -Uri $Url -OutFile $OutputPath
        Write-Host "Downloaded: $OutputFilename"
    } catch {
        Write-Error "Failed to download $OutputFilename from $Url"
    }
}

# Image URLs (Unsplash source for placeholders)
# Using 'food', 'restaurant', 'tapas', 'wine' keywords
# Format: https://source.unsplash.com/widthxheight/?keyword

$images = @{
    "hero.jpg"     = "https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?width=1920&height=1080&q=80" # Restaurant interior/food
    "about.jpg"    = "https://images.unsplash.com/photo-1559339352-11d035aa65de?width=800&height=600&q=80"    # Cozy restaurant scene
    "gallery1.jpg" = "https://images.unsplash.com/photo-1563538421-4a7b73812d6a?width=600&height=400&q=80"    # Tapas
    "gallery2.jpg" = "https://images.unsplash.com/photo-1529042410759-befb1204b468?width=600&height=400&q=80"    # Meat dish
    "gallery3.jpg" = "https://images.unsplash.com/photo-1551024709-8f23befc6f87?width=600&height=400&q=80"    # Dessert
    "gallery4.jpg" = "https://images.unsplash.com/photo-1510812431401-41d2bd2722f3?width=600&height=400&q=80"    # Wine
    "gallery5.jpg" = "https://images.unsplash.com/photo-1587574293340-e0011c4e8ecf?width=600&height=400&q=80"    # Interior
    "gallery6.jpg" = "https://images.unsplash.com/photo-1572097662973-e847c29378ba?width=600&height=400&q=80"    # Terrace/Outdoor
}

Write-Host "Downloading images..."

foreach ($name in $images.Keys) {
    Download-Image -Url $images[$name] -OutputFilename $name
}

Write-Host "Download complete!"
