$javaCandidate = Get-ChildItem 'C:\Program Files\Eclipse Adoptium' -Directory -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -like 'jdk-21*' } |
    Sort-Object Name -Descending |
    Select-Object -First 1

if (-not $javaCandidate) {
    throw 'No se encontro una instalacion de JDK 21 en C:\Program Files\Eclipse Adoptium.'
}

$env:JAVA_HOME = $javaCandidate.FullName
$env:Path = "$env:JAVA_HOME\bin;$env:Path"

$projectRoot = Split-Path -Parent $PSScriptRoot
$reportsRoot = Join-Path $projectRoot 'reports\ultima-ejecucion'
$karateReportsRoot = Join-Path $reportsRoot 'karate-reports'
$surefireReportsRoot = Join-Path $reportsRoot 'surefire-reports'

Remove-Item $reportsRoot -Recurse -Force -ErrorAction SilentlyContinue

Write-Host "JAVA_HOME=$env:JAVA_HOME"

& (Join-Path $projectRoot 'mvnw.cmd') clean test

if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

New-Item -ItemType Directory -Force -Path $karateReportsRoot | Out-Null
New-Item -ItemType Directory -Force -Path $surefireReportsRoot | Out-Null

Copy-Item -Path (Join-Path $projectRoot 'target\karate-reports\*') -Destination $karateReportsRoot -Recurse -Force
Copy-Item -Path (Join-Path $projectRoot 'target\surefire-reports\*') -Destination $surefireReportsRoot -Recurse -Force

Write-Host "Reportes copiados en $reportsRoot"
