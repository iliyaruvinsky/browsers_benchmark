# הוראות העלאה ל-GitHub

## אופציה 1: שימוש בסקריפט (מומלץ)

1. פתח PowerShell בתיקיית הפרויקט
2. הרץ:
```powershell
.\deploy_to_github.ps1
```

## אופציה 2: פקודות ידניות

אם הסקריפט לא עובד, הרץ את הפקודות הבאות ידנית:

```powershell
# אתחול repository
git init

# הוספת remote
git remote add origin https://github.com/iliyaruvinsky/browsers_benchmark.git

# הוספת כל הקבצים
git add .

# יצירת commit
git commit -m "Initial commit: Browser AI Evaluation Report"

# שינוי branch ל-main
git branch -M main

# העלאה ל-GitHub
git push -u origin main
```

## אופציה 3: שימוש ב-GitHub Desktop

1. פתח GitHub Desktop
2. File > Add Local Repository
3. בחר את התיקייה: `C:\Users\iliya\Downloads\MACCABI_BROWSERS_BENCHMARK`
4. Publish repository
5. בחר את ה-repo: `iliyaruvinsky/browsers_benchmark`

## קבצים שיועלו:

### קבצים ראשיים (חובה):
- ✅ `browser_ai_evaluation_report.md` - המסמך הראשי
- ✅ `verification_report.md` - דוח בדיקה
- ✅ `README.md` - תיעוד
- ✅ `LLM_HANDOVER.md` - העברת ידע
- ✅ `.gitignore` - הגדרות

### קבצי מחקר (אופציונלי):
- `browser_ai_comparison_hebrew.md`
- `browser_ai_comparison_hebrew_1.md`
- `enterprise_ai_browser_comparison_final.md`
- וקבצים נוספים...

## הערות:

- אם ה-repo כבר קיים ב-GitHub, ייתכן שתצטרך לעשות `git pull` קודם
- אם יש בעיות הרשאות, בדוק את הגדרות GitHub Authentication
- לפרטים נוספים: ראה `README.md`

