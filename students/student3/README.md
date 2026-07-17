# מסמך סטודנט

## התחלה מהירה

1. העתק את ה-CLS לתיקייה זו:
   ```powershell
   copy ..\..\common\hebrew-academic-template.cls .
   ```

2. צור `main.tex` שמתחיל ב:
   ```latex
   \documentclass{hebrew-academic-template}
   ```

3. קמפל פעמיים (השנייה — לתוכן העניינים):
   ```powershell
   lualatex main.tex
   lualatex main.tex
   ```

## כללי CLS חשובים

**כל תא בטבלה חייב עטיפה** — אחרת ייכתב הפוך:

```latex
\begin{fancytable}{כותרת הטבלה}{lll}
\mixedcell{טקסט} & \mixedcell{עוד טקסט \en{English}} & \numcell{0.9973} \\
\end{fancytable}
```

- `\mixedcell{...}` — תא עם טקסט
- `\numcell{...}` — תא עם מספר בלבד
- `\en{...}` — אנגלית בתוך עברית

ראה `README.md` בשורש הריפו לרשימת הפקודות המלאה ולתיעוד תקלות ה-BiDi.

## דרישות המטלה

- 30+ עמודים (עברית-אנגלית מעורב) או 50+ (אנגלית בלבד)
- תוכן עניינים, רשימת טבלאות, רשימת איורים
- גרפים ותמונות
- ביבליוגרפיה בפורמט IEEE
- הגשה: `main.tex`, ה-CLS, ו-`main.pdf`
