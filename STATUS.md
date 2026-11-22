# Projektstatus – reverse-aging

Alleinige aktuelle Statusquelle dieses registrierten Projekts. Historische Abnahmen und Übergaben sind Belege, keine konkurrierenden Statusquellen.

| Feld | Wert |
|---|---|
| Projekt | reverse-aging |
| Arbeitsstatus | aktiv; COS-022: getrennter Build-/Artefakt-/Publisher-Workflow lokal vorbereitet, nicht veröffentlicht. |
| Letzte Statusaktualisierung | 2026-11-22T20:15:47+01:00 |
| Zuletzt erledigt | COS-022: gemeinsame CI-UID/GID-Korrektur unabhängig geprüft, unveränderter Wrapper; 25 künstliche Shellfälle und 122 Artefaktfälle bestanden, hier keine Veröffentlichung. |
| Nächster Schritt | Geprüften lokalen Kandidaten über den bestehenden Weg auf Vorprod ausliefern und rücklesen. |
| Offene Entscheidung | keine |
| Inhaltsstand | geprüft: Unterseite Fettstoffwechsel am 17.11.2026 von Ernesto als Fassung 1.0 freigegeben; die Dosierungen auf Pfad A bleiben ausdrücklich redaktionelle Vorschläge und sind in der Fußnote so gekennzeichnet. |
| Prüfstand | offen: lokale Builds und unabhängiger enger CI-Recheck bestanden, tatsächlicher eigener CI-/Vorprod-Nachweis steht aus. |
| Site-Stand | veröffentlicht: letzter dokumentierter Prod-Nachweis fee705f, COS-022-Kandidat bisher ausschließlich lokal. |
| Site-Projekt-ID | GitHub ernesto-earth/reverse-aging |
| Site-Version | fee705f / 2026-11-18T12:25:36.174Z |
| Site-URL | http://heger.earth/reverse-aging/ (Link auch als .webloc im Ordner) |
| Zuletzt aktualisiert durch | Hermes, COS-022; lokale Vorbereitung ohne Veröffentlichung oder Betriebsumstellung. |

## Belege

### COS-022 – gemeinsame CI-Rechtekorrektur geprüft, 22.11.2026

- Runner-UID/GID und schreibbares HOME für den credentialfreien Container ergänzt;
  alle bestehenden Isolationsgates erhalten. `deleg_a0b22914` ohne Blocker,
  Workflow-Pin `3b6e1894f6259e57176547a4371310e6c13c2a76a506f1cf97edb9253e6adcc7`.
  25/25 künstliche Shellfälle, 122 Artefaktfälle/49 Shellblöcke bestanden; keine
  eigene Linux-/Hostingabnahme. Nur Rezepte wurde separat tatsächlich ausgeliefert.
- Vorherige Statuszeit `2026-11-22T15:21:34+01:00`; Zuletzt erledigt: COS-022: Workflow lokal getrennt und mit Artefakt-Fixtures geprüft; zwei isolierte Builds desselben eingefrorenen Quellstands liefern identische Dateihashes.
- Vorheriger nächster Schritt: COS-022-Zweitprüfung und tatsächlichen CI-/Vorprod-Nachweis abschließen.
- Vorheriger Prüfstand: offen: lokale Workflow-Fixtures und isolierte Wiederholungsbuilds bestanden, unabhängige COS-022-Schlussprüfung und tatsächlicher CI-Lauf stehen aus.

### COS-022 – lokale Workflowvorbereitung, 22.11.2026

- Nur `.github/workflows/deploy.yml` und diese Statuspflege geändert; aktiver
  `veroeffentlichen.sh` bleibt bytegleich zu HEAD. Text, Hub, Assets und historische
  fachliche Freigaben unverändert; nichts veröffentlicht.
- Fünf-Workflow-Harness im COS: 118 Artefakt-/Grenzfälle und 49 Shellblöcke bestanden;
  Routinen-Verifiersuite 32/32. Kein tatsächlicher Docker-/Hostinglauf daraus ableiten.
- Zwei tatsächliche Sandbox-Builds derselben privaten Git-Snapshotkopie
  `4ac9ab9852d9486c6158b51f97c72792e965388b`: je 25 öffentliche Dateien für beide
  Zielpräfixe, vollständige Pfad-/Hashinventare identisch; Kopie nicht gepusht.
  Git-Quellparent `336ce323e50dcfca94f36127a45bb6940644615d`.
- COS-022-Schlussprüfung, Gesamtpaket und tatsächliche CI-Auslieferung noch offen;
  kein Commit/Push und keine Betriebsaktivierung.
- Vorheriger Arbeitsstatus: aktiv; seit E-035 Vorprod (heger.earth/vorprod/reverse-aging/) und Prod (heger.earth/reverse-aging/), Fettstoffwechsel-Seite Fassung 1.0.
- Vorherige Statusaktualisierung: 2026-11-18T20:04:00+01:00; durch Claude im Auftrag Ernestos vom 2026-11-18; nur diese Statusquelle geändert, keine Veröffentlichung daraus abgeleitet.
- Vorheriges „Zuletzt erledigt“: 18.11.2026: E-035 umgesetzt – Workflow main → Vorprod, prod → live, veroeffentlichen.sh mit --freigeben. E-036: Repo und Seite bleiben öffentlich. Danach Freigabeprüfung angepasst: Bei reinen Doku-/Statuscommits gilt der zuletzt ausgelieferte, inhaltlich gleiche Commit (fee705f), auf Vorprod und Prod veröffentlicht.
- Vorheriger nächster Schritt: Kein offener Schritt – alles Beauftragte ist erledigt.
- Vorheriger Prüfstand: geprüft: Deployment-Tests (32/32) und Seitenbau in den Actions bestanden; Prod-Deploy 44303770351 am 18.11.2026 success, Live-Version fee705f bestätigt.
- Vorheriger Site-Stand: veröffentlicht: http://heger.earth/reverse-aging/ aus Commit fee705f (Branch prod), Action 44303770351 erfolgreich am 18.11.2026; Vorprod http://heger.earth/vorprod/reverse-aging/.

### Offene Entscheidung geschlossen, 17.11.2026

Mit der Freigabe der Fettstoffwechsel-Seite als Fassung 1.0 ist keine fachliche
Entscheidung mehr offen. Die früheren Angaben bleiben als Beleg erhalten: Werte von
WHO und EWGSOP2 am 2026-11-03 von Ernesto akzeptiert, Hinweis dazu in der Fußnote;
die Dosierungen auf Pfad A bleiben redaktionelle Vorschläge.

### Freigabe der Fettstoffwechsel-Seite als Fassung 1.0, 17.11.2026

Ernesto hat die am 16.11.2026 veröffentlichte Unterseite durchgesehen und für eine
Fassung 1.0 freigegeben. Am Text, an den 27 Nachweisen und an den Herkunftskennzeichnungen
wurde dabei nichts geändert. Die Dosierungsangaben auf Pfad A bleiben redaktionelle
Vorschläge ohne eigenen Beleg; die entsprechende Kennzeichnung in der Fußnote bleibt
bestehen. Eine spätere Fassung kann sie durch belegte Werte ersetzen.

### Rückweg zum Cockpit, 17.11.2026

Die Kopfleiste trägt links ein Signalzeichen, das auf http://www.heger.earth/cos/#/uebersicht
führt. Geändert wurden `site/build.mjs` und `site/styles.css`; `site/content.md`, die
Nachweise und die Herkunftskennzeichnungen blieben unberührt. Die fachliche Durchsicht
der Unterseite Fettstoffwechsel durch Ernesto bleibt offen und hält den Inhaltsstand
weiterhin auf Achtung.

### Übernommener Belegstand vor COS-018

Die folgenden Angaben sind unverändert übernommene Dokumentation, keine in COS-018 erneut ausgeführten Prüfungen.

- Bisheriger Arbeitsstatus: COS-014 abgeschlossen; Prüfkorrektur genau einmal veröffentlicht, Action erfolgreich und Live-Commit identisch.
- Bisherige letzte Statusaktualisierung: 2026-11-07T09:24:53+01:00.
- Bisheriges Feld „Zuletzt erledigt“: Prüfprinzip aus Rezepte b3467bd übernommen: gemeinsamer deploy-pruefen.mjs für Workflow und Veröffentlichungsskript; bestehende Weiterleitungen ohne Zugangsdaten, nur heger.earth/www.heger.earth und unveränderter Seitenpfad, strikter Live-version.json-Abgleich am geprüften Ziel. Genau ein neu freigegebener Lauf: Commit 77bec4ef16ace6eebfc0df34c1cba277f2c5a205, Action 42355308795 success, Live-Commit identisch. Keine Server-, URL-, Zertifikats-, Weiterleitungs- oder Inhaltsänderung.
- Bisheriges Feld „Inhaltsstand“: site/content.md ist der einzige Textquelltext: am 2026-11-06 lokal 58.002 Bytes und 37 Fußnotendefinitionen gezählt; site/hub.json enthält sieben Seiten mit Aufteilung und Kurzfassungen (Karten, Übungen, Tests). Inhalte bei dieser Statuspflege nicht verändert. A5-Bild, Sketchnote, 13 Workout-Grafiken, 9 Zeichnungen für Pfad A (pfad-a-*.png; Quellen in work/zeichnungen-pfad-a/, frühere Pfad-B-Zeichnungen archiviert in work/zeichnungen-pfad-b/) und Schrift Barlow Condensed (OFL) in site/assets; outputs/morgenroutine-a5.pdf; Designvorschlag in work/designvorschlag-2026-11-03/; Archiv der Recherchefassung in archiv/; Sicherungen in work/backup-2026-11-03-vor-zusammenfuehrung/ (u. a. *-vor-hub.*).
- Bisheriges Feld „Prüfstand“: 2026-11-07: 27 Offline-Tests bestanden; node --check, bash -n und Workflow-YAML-Prüfung erfolgreich. Build erfolgreich: 7 Seiten, 37 Nachweise (Build-Ausgabe: 187699 bytes). SHA-256-Vergleich bestätigt 31 unveränderte Quelldateien (Text, Hub, Styles, Seitenskript, Assets). GitHub-API bestätigt Action 42355308795 success für den vollen Commit, einschließlich Offline-Tests, Versionserzeugung, FTPS und Live-Prüfung. Skript bestätigt HTTP 200 nach einer bestehenden Weiterleitung und exakten Live-Commit; Live-HTML zusätzlich bytegleich mit lokalem Build (189416 Bytes).
- Bisheriges Feld „Site-Stand“: Erfolgreich veröffentlicht: Commit 77bec4ef16ace6eebfc0df34c1cba277f2c5a205, Action https://github.com/ernesto-earth/reverse-aging/actions/runs/42355308795 success. http://heger.earth/reverse-aging/ leitet unverändert nach https://www.heger.earth/reverse-aging/; version.json dort HTTP 200, Commit identisch und deployed_at 2026-11-07T08:24:00.046Z. Genau ein Lauf nach ergänzender Freigabe; abschließender Statusnachtrag nur lokal, kein weiterer Push.
- Bisherige Aktualisierung durch: Hermes, ausdrücklich bestätigter COS-Auftrag COS-014 am 2026-11-07.

### Lokale Belege

### Vollständige Erläuterungen zu den gekürzten Statusfeldern

Die Statusfelder wurden am 2026-11-06 für die bestehenden Übertragungsgrenzen gekürzt, ohne Code oder Abgleich auszuführen. Die bisherigen vollständigen Erläuterungen bleiben hier in derselben alleinigen Statusquelle erhalten. Der aktuelle Live-Deploy bleibt unbekannt; der lokale Git-Stand ist kein Veröffentlichungsnachweis.

- Bisheriges Feld „Zuletzt erledigt“: 2026-11-06: Projekt auf Hermes umgestellt (E-024): `veroeffentlichen.sh` (Build, Commit, Push, Action- und Seitenprüfung), `.hermes.md` mit Arbeitsablauf, README angepasst; Build lokal geprüft. Noch nicht über Hermes veröffentlicht. Davor 2026-11-05: Projektordner als einzige Quelle eingerichtet: README.md, .gitignore; Repo ernesto-earth/reverse-aging spiegelt den Ordner, Action baut aus site/ (node build.mjs --assets) und lädt nach heger.earth/reverse-aging; alter Git-Ordner der ChatGPT-Site aus site/ nach archiv/ verschoben. Davor 2026-11-03: Kraftplan umgebaut (E-015): Studioplan „Big 5“ und Heimvariante gestrichen; neuer Pfad A daheim mit Langhantel, Kurzhanteln, Klimmzugstange und Theraband an der Türschnalle in zwei Einheiten (9 Übungen, je eine Zeichnung); Calisthenics ist Pfad B; Big-5-Interview als Quelle unter Hintergrund. Zuvor: Pfad B (Heimvariante) wie Pfad C mit Bildkarten: fünf schlichte Strichzeichnungen (Start- und Endposition), Quellen in work/zeichnungen-pfad-b/. Zuvor: Routinen-Hub an den Designvorschlag angeglichen (Überblick am Handy mit Umschalter Heute/Woche/Quartal; Kraft mit Pfad-Reitern im Kopf, Steigerung und Seitenleiste nebeneinander; alle Details je Seite in einem aufklappbaren Block). Zuvor: Seite als Routinen-Hub mit sieben kurzen Unterseiten neu gebaut und veröffentlicht (E-014): Überblick, Morgen, Kraft, Bewegung, Ernährung, Tests, Hintergrund; Kopfleiste statt großem Titelbereich, Details aufklappbar, Quellen je Seite; Calisthenics-Stufen mit 13 Grafiken wiederhergestellt (waren bei der Zusammenführung verloren gegangen). Davor am selben Tag: Routinen und ReverseAging zusammengeführt (E-012/E-013).
- Bisheriges Feld „Site-Projekt-ID“: GitHub ernesto-earth/reverse-aging (früher Claude-Seite ca9209c0-c32c-443a-8845-5890a6693cd1, davor ChatGPT appgprj_6acc96d902008191acb23f0aa14bc8b8)
- Bisheriges Feld „Site-Version“: unbekannt (aktueller Live-Commit/Deploy nicht neu verifiziert); lokaler Git-HEAD a00392b ist kein Live-Nachweis. E-024-Anleitungen und Veröffentlichungsskript liegen teilweise nur lokal vor.

### Weitere lokale Belege

- Statusprüfung 2026-11-06: Die seit dem früheren Statuszeitpunkt neueren Dateien `.hermes.md`, `README.md` und `veroeffentlichen.sh` wurden vollständig gelesen. README ergänzt den Hermes-Veröffentlichungsweg; das Skript sieht Vorspulen, Build, `git add -A`, Commit, Push, Action-Abfrage und HTTP-Prüfung vor. `bash -n` erfolgreich; das Skript wurde nicht ausgeführt. Sein Ergebnistext allein ersetzt keinen erfolgreichen Deploy- und Inhaltsnachweis. Desktop-Modell gemäß E-026 vorerst extern, Cockpit-Ausführung weiterhin lokal; der Modellwechsel ist keine hier vorgenommene Änderung. Frühere Arbeits- und Abnahmeangaben oben bleiben historische Belege.
- `.hermes.md`, `veroeffentlichen.sh`
- `README.md`
- `.github/workflows/deploy.yml`
- `outputs/morgenroutine-a5.pdf`
- `work/pdfs/build_morgenroutine_a5.py`
- `site/content.md`
- `site/hub.json`
- `work/designvorschlag-2026-11-03/`
