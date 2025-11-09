@echo off
echo === העלאת פרויקט ל-GitHub ===
echo.

cd /d "%~dp0"

echo [1/6] מאתחל Git repository...
git init
if errorlevel 1 (
    echo ERROR: Git לא מותקן או לא זמין
    pause
    exit /b 1
)

echo [2/6] מוסיף remote repository...
git remote remove origin 2>nul
git remote add origin https://github.com/iliyaruvinsky/browsers_benchmark.git

echo [3/6] מוסיף קבצים...
git add .

echo [4/6] יוצר commit...
git commit -m "Initial commit: Browser AI Evaluation Report

- Main evaluation report (browser_ai_evaluation_report.md)
- Verification report (verification_report.md)
- README and documentation
- Research materials"

echo [5/6] משנה branch ל-main...
git branch -M main

echo [6/6] מעלה ל-GitHub...
echo.
echo ⚠️  אם זו הפעם הראשונה, ייתכן שתצטרך להזין פרטי התחברות
echo.
git push -u origin main

if errorlevel 1 (
    echo.
    echo ❌ שגיאה בהעלאה. בדוק:
    echo    1. האם יש לך הרשאות ל-repository?
    echo    2. האם אתה מחובר ל-GitHub?
    echo    3. נסה: git push -u origin main
) else (
    echo.
    echo ✅ הושלם! הפרויקט עלה ל-GitHub
    echo 🔗 Repository: https://github.com/iliyaruvinsky/browsers_benchmark
)

pause

