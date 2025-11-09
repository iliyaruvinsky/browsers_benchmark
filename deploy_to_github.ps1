# סקריפט להעלאת הפרויקט ל-GitHub
# הרץ את הסקריפט מתוך התיקייה: .\deploy_to_github.ps1

Write-Host "=== העלאת פרויקט ל-GitHub ===" -ForegroundColor Green

# בדיקה אם git מותקן
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Git לא מותקן! אנא התקן Git תחילה." -ForegroundColor Red
    exit 1
}

# אתחול repo אם לא קיים
if (-not (Test-Path .git)) {
    Write-Host "📦 מאתחל Git repository..." -ForegroundColor Yellow
    git init
}

# הוספת remote אם לא קיים
$remoteUrl = "https://github.com/iliyaruvinsky/browsers_benchmark.git"
$remoteExists = git remote -v | Select-String "origin"

if (-not $remoteExists) {
    Write-Host "🔗 מוסיף remote repository..." -ForegroundColor Yellow
    git remote add origin $remoteUrl
} else {
    Write-Host "✅ Remote כבר קיים" -ForegroundColor Green
}

# הוספת כל הקבצים
Write-Host "📝 מוסיף קבצים..." -ForegroundColor Yellow
git add .

# Commit
Write-Host "💾 יוצר commit..." -ForegroundColor Yellow
git commit -m "Initial commit: Browser AI Evaluation Report

- Main evaluation report (browser_ai_evaluation_report.md)
- Verification report (verification_report.md)
- README and documentation
- Research materials"

# Push ל-GitHub
Write-Host "🚀 מעלה ל-GitHub..." -ForegroundColor Yellow
Write-Host "⚠️  אם זו הפעם הראשונה, ייתכן שתצטרך להזין פרטי התחברות" -ForegroundColor Cyan

git branch -M main
git push -u origin main

Write-Host "✅ הושלם! הפרויקט עלה ל-GitHub" -ForegroundColor Green
Write-Host "🔗 Repository: $remoteUrl" -ForegroundColor Cyan

