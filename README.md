# Faktory ovlivňující studijní výsledky středoškoláků

Zápočtový mini-projekt do předmětu **KMA/PRAST (Pravděpodobnost a statistika)**. Cílem projektu je pomocí základních statistických metod analyzovat reálná data o prospěchu středoškolských studentů z matematiky a ověřit vliv vybraných faktorů na jejich závěrečnou známku.

## Zkoumané otázky
1. **Přístup k internetu (`internet`):** Dosahují studenti s domácím přístupem k internetu lepších závěrečných známek (`G3`) než studenti bez něj?
2. **Doba studia (`studytime`):** Existuje vztah mezi týdenní dobou domácí přípravy a závěrečnou známkou?
3. **Počet absencí (`absences`):** Souvisí vyšší počet školních absencí s horším prospěchem (a jak výsledek ovlivňují nulové známky)?

## Struktura repozitáře
* `student_data.csv` – zdrojový datový soubor (395 studentů, 33 proměnných)
* `main.R` – R skript obsahující deskriptivní statistiky, generování grafů a statistické testy
* `*.tex` – vygenerované grafy (histogramy, krabicové grafy, bodový graf s regresní přímkou) a výsledná závěrečná zpráva vysázená v LaTeXu

## Použité metody a hlavní zjištění
Veškeré testy byly vyhodnoceny na hladině významnosti $\alpha = 0{,}05$:

* **Přístup k internetu vs. známka `G3`:** Normalita byla zamítnuta Shapiro-Wilkovým testem, proto byl použit neparametrický **Kruskalův-Wallisův test** ($Q = 4{,}58$, $p = 0{,}0323$). Studenti s přístupem k internetu doma dosahují statisticky významně lepších známek.
* **Doba studia vs. známka `G3`:** **Spearmanova pořadová korelace** ($r_S = 0{,}105$, $p = 0{,}0367$) ukázala statisticky významný, ale velmi slabý pozitivní vztah.
* **Absence vs. známka `G3`:** Na celých datech vztah zanikal kvůli 38 studentům s kombinací `G3 = 0` a `absences = 0`. Po očištění na aktivní studenty (`G3 > 0`, $n = 357$) vyšla vysoce významná negativní **Spearmanova korelace** ($r_S = -0{,}244$, $p < 0{,}001$). **Jednoduchá lineární regrese** ($\widehat{\text{G3}} = 12{,}055 - 0{,}084 \cdot \text{absences}$, $R^2 = 0{,}045$) ukazuje pokles známky přibližně o 1 bod na každých 12 absencí.

## Jak spustit analýzu
1. Naklonujte si repozitář nebo stáhněte soubory `main.R` a `student_data.csv` do jedné složky.
2. Otevřete `main.R` v RStudiu (nebo v běžném R) a nastavte pracovní adresář na tuto složku.
3. Spusťte skript – nevyžaduje žádné externí balíčky (používá pouze základní R). Výsledky testů se vypíší do konzole a grafy se uloží jako PDF soubory.

## Zdroj dat
* Cortez, P., Silva, A. *Student Performance Data Set* (UCI Machine Learning Repository / [Kaggle](https://www.kaggle.com/datasets/devansodariya/student-performance-data)), 2008.

## Autor
* **Šimon Kolařík** (Prosinec 2026)
