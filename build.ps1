# PowerShell script to compile servlet and package WAR

$servletJar = ".\lib\servlet-api.jar"
$src = ".\src"
$classes = ".\WEB-INF\classes"

# Create classes folder if it doesn't exist
if (-not (Test-Path $classes)) {
    New-Item -ItemType Directory -Force -Path $classes
}

# Compile servlet
Write-Host "Compiling HelloServlet..."
javac -cp $servletJar -d $classes "$src\HelloServlet.java"

# Package WAR
$warFile = "myapp.war"
if (Test-Path $warFile) { Remove-Item $warFile }

Write-Host "Packaging WAR..."
jar -cvf $warFile -C WEB-INF .

Write-Host "Build completed: $warFile"
