$siteRoot = Split-Path $PSScriptRoot -Parent

$template = Join-Path $siteRoot "_templates/blog-post.md"
$postsFolder = Join-Path $siteRoot "_posts"

$title = Read-Host "Enter post title"

if ([string]::IsNullOrWhiteSpace($title)) {
    Write-Host "No title entered. Cancelled."
    exit
}


# Create a URL-friendly filename
$slug = $title.ToLower()
$slug = $slug -replace '[^a-z0-9 ]', ''
$slug = $slug -replace '\s+', '-'

$date = Get-Date -Format "yyyy-MM-dd"
$filename = "$date-$slug.md"
$filepath = Join-Path $postsFolder $filename

# Prevent accidental overwriting
if (Test-Path $filepath) {
    Write-Host "A post with that filename already exists."
    exit
}

# Copy the template
Copy-Item $template $filepath

# Fill in title and date
$content = Get-Content $filepath -Raw
$content = $content.Replace("Post Title", $title)
$content = $content.Replace(
    "2026-12-06 16:00:00",
    (Get-Date -Format "yyyy-MM-dd HH:mm:ss")
)

Set-Content -Path $filepath -Value $content -NoNewline

Write-Host ""
Write-Host "Created successfully: $filepath" -ForegroundColor Green

# Open the new post in VS Code
code $filepath
