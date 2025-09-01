# Set base folder
$base = "C:\Users\steve\OneDrive\Documents\Full Project"

# Create folders
$folders = @(
    "$base\css",
    "$base\js",
    "$base\images",
    "$base\projects",
    "$base\projects\terraform-demo",
    "$base\projects\azure-static-site",
    "$base\projects\python-scripts",
    "$base\assets"
)

foreach ($folder in $folders) {
    if (-not (Test-Path $folder)) {
        New-Item -ItemType Directory -Path $folder | Out-Null
    }
}

# Create and populate files
$fileContents = @{
    "$base\index.html" = @"
<!DOCTYPE html>
<html lang='en'>
<head>
    <meta charset='UTF-8'>
    <meta name='viewport' content='width=device-width, initial-scale=1.0'>
    <title>My Portfolio</title>
    <link rel='stylesheet' href='css/main.css'>
</head>
<body>
    <header><h1>Welcome to my portfolio site!</h1></header>
    <nav>
        <a href='index.html'>Home</a> |
        <a href='about.html'>About</a> |
        <a href='projects.html'>Projects</a> |
        <a href='contact.html'>Contact</a>
    </nav>
</body>
</html>
"@

    "$base\about.html" = "<h1>About Me</h1><p>This is a brief description about me.</p>"
    "$base\projects.html" = "<h1>Projects</h1><p>Portfolio projects will be listed here.</p>"
    "$base\contact.html" = "<h1>Contact</h1><p>Contact form or email info here.</p>"
    "$base\README.md" = "# My Portfolio Starter Kit"

    "$base\css\main.css" = "body { font-family: Arial, sans-serif; margin: 0; padding: 0; }"
    "$base\css\projects.css" = "/* Projects page styling */"
    "$base\css\responsive.css" = "/* Responsive design styles */"

    "$base\js\main.js" = "// Main JavaScript file"
    "$base\js\form-validation.js" = "// Form validation JS"

    "$base\assets\favicon.ico" = ""
    "$base\assets\logo.png" = ""

    "$base\projects\terraform-demo\README.md" = "# Terraform Demo Project"
    "$base\projects\terraform-demo\main.tf" = "// Terraform configuration goes here"
    "$base\projects\terraform-demo\screenshot.png" = ""

    "$base\projects\azure-static-site\README.md" = "# Azure Static Site Project"
    "$base\projects\azure-static-site\index.html" = "<h1>Azure Static Site Demo</h1>"

    "$base\projects\python-scripts\README.md" = "# Python Scripts Project"
    "$base\projects\python-scripts\example.py" = "print('Hello from Python scripts project')"
}

foreach ($file in $fileContents.Keys) {
    Set-Content -Path $file -Value $fileContents[$file]
}

Write-Host "All folders and files created and populated successfully!"
