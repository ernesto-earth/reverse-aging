#!/bin/bash
# veroeffentlichen.sh – baut, prüft und veröffentlicht die Seite dieses Projekts auf heger.earth.
#   ./veroeffentlichen.sh "Kurze Beschreibung der Änderung"   bauen, committen, auf main pushen → Vorprod prüfen
#   ./veroeffentlichen.sh --pruefen                           nur Deploy-Lauf des letzten Commits auf Vorprod prüfen
#   ./veroeffentlichen.sh --abgleichen                        nur neuere Commits vom Repo übernehmen
#   (E-045: reiner Inhalt – keine Code-Datei im Commit – geht dabei automatisch direkt live → Prod prüfen)
#   ./veroeffentlichen.sh --freigeben <commit>                geprüften main-Commit nach prod vorspulen → Prod prüfen
#
# E-035: main ist Vorprod (heger.earth/vorprod/<seite>/), prod ist live. Freigeben nur auf ausdrückliche
# Anweisung von Ernesto bzw. im freigegebenen Hermes-Auftrag. prod wird nie direkt bearbeitet oder erzwungen.
#
# Ablauf: neuere Commits vom Repo übernehmen (z. B. Änderungen über die Seite) → Build mit Prüfung →
# git add (nur was .gitignore erlaubt) → Commit → Push auf main → GitHub Action abwarten → Seite prüfen.
# Gedacht für Hermes (E-024), funktioniert genauso von Hand im Terminal.
# Zugangsdaten: Token aus der Cockpit-Ausführung (COS_GIT_TOKEN) oder aus der Token-Datei des Chief of Staff,
# sonst die normalen Git-Zugangsdaten des Macs. Der Token wird nie in Dateien geschrieben oder ausgegeben.

set -uo pipefail

# ---- Projektkonfiguration -----------------------------------------------------------------
PROJEKT="reverse-aging"
REPO="ernesto-earth/reverse-aging"                 # GitHub owner/name
SITE_URL="http://heger.earth/reverse-aging/"
ERWARTET_HTTP="200"        # 200 öffentlich, 401 bei Passwortschutz
BUILD_DIR="site"
BUILD_ARGS="--assets"
# ------------------------------------------------------------------------------------------

# ---- E-035: Stufe ---------------------------------------------------------------------------
STUFE="vorprod"; ZIEL_BRANCH="main"; FREIGABE=""
if [ "${1:-}" = "--freigeben" ]; then STUFE="prod"; ZIEL_BRANCH="prod"; FREIGABE="${2:-}"; fi
if [ "$STUFE" = "vorprod" ]; then
  SITE_URL="${SITE_URL/heger.earth\//heger.earth/vorprod/}"; export HEGER_PREFIX="vorprod/"
else
  export HEGER_PREFIX=""
fi

cd "$(dirname "$0")" || exit 1
say() { printf '%s\n' "$*"; }
stop() { say "ERGEBNIS: FEHLER – $*"; exit 1; }

msg="${1:-}"
[ -n "$msg" ] || stop "Bitte eine Beschreibung angeben: ./veroeffentlichen.sh \"Rezept Gulasch ergänzt\"  (oder --pruefen)"
nur_pruefen=0; [ "$msg" = "--pruefen" ] && nur_pruefen=1
[ "$msg" = "--freigeben" ] && msg="Freigabe"
nur_abgleich=0; [ "$msg" = "--abgleichen" ] && nur_abgleich=1

NODE="${NODE:-$(command -v node || true)}"
COS_NODE="/Users/ernesto/Documents/a.5. Projekte/Chief of Staff/.cos-runtime/bin/node"
[ -n "$NODE" ] || { [ -x "$COS_NODE" ] && NODE="$COS_NODE"; }
[ -n "$NODE" ] || stop "Node.js nicht gefunden."

git rev-parse --is-inside-work-tree >/dev/null 2>&1 || stop "Kein Git-Repository."
branch=$(git rev-parse --abbrev-ref HEAD)
[ "$branch" = "main" ] || stop "Nicht auf main (aktuell: $branch)."

# Token (nur über GIT_ASKPASS weitergeben)
git_opts=()
TOKEN_FILE="/Users/ernesto/Documents/a.5. Projekte/Chief of Staff/.cos-runtime/github-publish-token"
if [ -z "${COS_GIT_TOKEN:-}" ] && [ -r "$TOKEN_FILE" ]; then
  export COS_GIT_TOKEN="$(tr -d '[:space:]' < "$TOKEN_FILE")"
fi
if [ -n "${COS_GIT_TOKEN:-}" ] && [ -z "${GIT_ASKPASS:-}" ]; then
  ask=$(mktemp); printf '#!/bin/sh\ncase "$1" in Username*) echo x-access-token ;; *) echo "$COS_GIT_TOKEN" ;; esac\n' > "$ask"; chmod 700 "$ask"
  export GIT_ASKPASS="$ask" GIT_TERMINAL_PROMPT=0; trap 'rm -f "$ask"' EXIT
  git_opts=(-c credential.helper=)
fi
g() { git ${git_opts[@]+"${git_opts[@]}"} "$@"; }
# E-045: reine Inhaltsänderungen gehen direkt live – gemeinsamer Prüfer im Chief of Staff
INHALT_LIVE_SH="/Users/ernesto/Documents/a.5. Projekte/Chief of Staff/scripts/inhalt-live.sh"
[ -r "$INHALT_LIVE_SH" ] || stop "Gemeinsamer Inhaltsprüfer fehlt: $INHALT_LIVE_SH"
. "$INHALT_LIVE_SH"

# E-035: Freigabe – genau den geprüften main-Commit nach prod vorspulen, nie erzwingen.
if [ "$STUFE" = "prod" ]; then
  # Unter Hermes nur mit ausdrücklicher Freigabe des Auftrags (COS_RELEASE setzt der Runner).
  if [ "${COS_PUBLISH:-}" = "1" ] && [ "${COS_RELEASE:-}" != "1" ]; then stop "Freigabe nach prod ist für diesen Auftrag nicht erteilt – nichts freigegeben."; fi
  [ -n "$FREIGABE" ] || stop "Bitte den auf Vorprod geprüften Commit angeben: ./veroeffentlichen.sh --freigeben <commit>"
  g fetch -q origin main prod 2>/dev/null || stop "Repo nicht erreichbar – nichts freigegeben."
  FREIGABE_SHA=$(git rev-parse --verify -q "$FREIGABE^{commit}") || stop "Commit $FREIGABE unbekannt – nichts freigegeben."
  git merge-base --is-ancestor "$FREIGABE_SHA" origin/main || stop "Commit ${FREIGABE_SHA:0:7} liegt nicht auf main – nur auf Vorprod geprüfte Stände werden freigegeben."
  git merge-base --is-ancestor origin/prod "$FREIGABE_SHA" || stop "prod ist kein Vorgänger von ${FREIGABE_SHA:0:7} – nichts erzwungen, bitte klären."
  if [ "$(git rev-parse origin/prod)" = "$FREIGABE_SHA" ]; then
    say "== prod steht bereits auf ${FREIGABE_SHA:0:7}."
  else
    say "== Freigabe: $(git rev-list --count origin/prod.."$FREIGABE_SHA") Commit(s) von main nach prod:"
    git log --oneline origin/prod.."$FREIGABE_SHA"
    g push -q origin "$FREIGABE_SHA:refs/heads/prod" 2>push.err || { e=$(tail -2 push.err); rm -f push.err; stop "Freigabe-Push abgelehnt ($e) – nichts erzwungen."; }
    rm -f push.err
    say "== prod → ${FREIGABE_SHA:0:7} vorgespult."
  fi
  nur_pruefen=1
fi

if [ "$nur_pruefen" = 0 ]; then
  # E-035: Abgleich vor Arbeitsbeginn nur mit sauberer Arbeitskopie.
  if [ "$nur_abgleich" = 1 ] && [ -n "$(git status --porcelain)" ]; then
    git status --short | head -10
    stop "Arbeitskopie nicht sauber – erst klären (committen oder verwerfen), dann abgleichen."
  fi
  # Neuere Commits vom Repo übernehmen (z. B. Bearbeitungen über die Seite), nur als Vorspulen
  if g fetch -q origin main 2>/dev/null; then
    hinter=$(git rev-list --count HEAD..origin/main 2>/dev/null || echo 0)
    vor=$(git rev-list --count origin/main..HEAD 2>/dev/null || echo 0)
    if [ "$hinter" -gt 0 ]; then
      if [ "$vor" -gt 0 ]; then
        # E-035: lokale Commits auf den neuen Stand setzen; bei Konflikt nichts erzwingen.
        git rebase -q --autostash origin/main 2>merge.err || { git rebase --abort >/dev/null 2>&1; e=$(tail -2 merge.err); rm -f merge.err; stop "Konflikt beim Einarbeiten neuerer Änderungen aus dem Repo ($e). Nichts verändert – Ernesto bzw. Claude klären."; }
      else
        git merge -q --ff-only origin/main 2>merge.err || { e=$(tail -2 merge.err); rm -f merge.err; stop "Neuere Änderungen aus dem Repo ließen sich nicht übernehmen ($e). Nichts veröffentlicht."; }
      fi
      rm -f merge.err
      say "== $hinter neuere Änderung(en) aus dem Repo übernommen."
    fi
  else
    say "Hinweis: Repo nicht erreichbar, Abgleich übersprungen."
    [ "$nur_abgleich" = 1 ] && stop "Repo nicht erreichbar."
  fi
  if [ "$nur_abgleich" = 1 ]; then
    say "ERGEBNIS: abgeglichen – Stand $(git rev-parse --short HEAD) ($(git log -1 --format=%s))"; exit 0
  fi

  if [ -n "$BUILD_DIR" ]; then
    say "== $PROJEKT: Build ($BUILD_DIR)"
    ( cd "$BUILD_DIR" && "$NODE" build.mjs $BUILD_ARGS ) || stop "Build fehlgeschlagen – nichts veröffentlicht."
  fi

  git add -A
  if git diff --cached --quiet; then
    say "ERGEBNIS: nichts zu veröffentlichen (keine Änderungen gegenüber dem letzten Commit)."
    exit 0
  fi
  say "== Geänderte Dateien:"
  git diff --cached --name-status

  git -c user.name="${GIT_AUTHOR_NAME:-$(git config user.name || echo Hermes)}" \
      -c user.email="${GIT_AUTHOR_EMAIL:-$(git config user.email || echo hermes@macstudio.local)}" \
      commit -q -m "$msg" || stop "Commit fehlgeschlagen."
  sha=$(git rev-parse HEAD)
  say "== Commit ${sha:0:7}: $msg"

  pushed=0
  if g push -q origin main 2>push.err; then
    pushed=1
  else
    # E-035 Punkt 4.3: neuere Commits einarbeiten, Prüfung wiederholen, einmal erneut pushen.
    if g fetch -q origin main 2>/dev/null && git rebase -q origin/main 2>/dev/null; then
      sha=$(git rev-parse HEAD); say "== Neuere Commits aus dem Repo eingearbeitet, Commit jetzt ${sha:0:7}."
      if [ -n "$BUILD_DIR" ]; then
        ( cd "$BUILD_DIR" && "$NODE" build.mjs $BUILD_ARGS ) || stop "Build nach dem Einarbeiten fehlgeschlagen. Commit ${sha:0:7} liegt lokal, nichts gepusht."
      fi
      g push -q origin main 2>push.err && pushed=1
    else
      git rebase --abort >/dev/null 2>&1
    fi
  fi
  if [ "$pushed" = 0 ]; then
    err=$(tail -3 push.err); rm -f push.err
    stop "Push abgelehnt ($err). Commit ${sha:0:7} liegt lokal; Ursache klären (Zugang oder Konflikt), nicht erzwingen."
  fi
  rm -f push.err
  say "== Push erfolgreich."
  inhalt_live   # E-045: reiner Inhalt → sofort auf prod, Prüfung unten dann gegen Prod
else
  sha=${FREIGABE_SHA:-$(git rev-parse HEAD)}
  say "== Prüfe Commit ${sha:0:7} ($(git log -1 --format=%s "$sha"))"
fi

# E-035: Reine Doku-/Statuscommits lösen keinen Seiten-Deploy aus (Pfadfilter im Deploy-Workflow).
# Als ausgeliefert gilt dann jeder Commit vom letzten seitenrelevanten Commit bis einschließlich $sha.
SEITEN_PFADE=(site/ .github/workflows/deploy.yml deploy-pruefen.mjs test-deploy-pruefen.mjs)
deploy_sha=$(git log -1 --format=%H "$sha" -- "${SEITEN_PFADE[@]}")
[ -n "$deploy_sha" ] || stop "Kein seitenrelevanter Commit für den Live-Abgleich gefunden."
# Commits mit genau demselben Seitenstand wie $sha (bis 100 zurück, neueste zuerst) – z. B. wenn eine Änderung
# zurückgenommen wurde und deshalb nie live ging: dann ist der früher ausgelieferte, gleiche Stand richtig.
seiten_stand() { git ls-tree -r "$1" -- "${SEITEN_PFADE[@]}" | git hash-object --stdin; }
gleicher_stand() { local ziel c; ziel=$(seiten_stand "$sha")
  for c in $(git rev-list --first-parent -n 100 "$sha"); do [ "$(seiten_stand "$c")" = "$ziel" ] && echo "$c"; done; }
erlaubt=$( { echo "$sha"; git rev-list --ancestry-path "$deploy_sha..$sha"; echo "$deploy_sha"; gleicher_stand; } | awk 'NF && !s[$0]++' | paste -sd, -)
[ "$deploy_sha" = "$sha" ] || say "== Seit ${deploy_sha:0:7} keine Änderung an der Seite; live darf ${deploy_sha:0:7} oder ein späterer Commit bis ${sha:0:7} sein."

# Den Deploy-Workflow für genau diesen Commit abwarten (öffentlich auch ohne Token).
token="${COS_GIT_TOKEN:-${GITHUB_TOKEN:-}}"
api_headers=(-H "Accept: application/vnd.github+json")
[ -z "$token" ] || api_headers+=(-H "Authorization: Bearer $token")
deploy="kein erfolgreicher Deploy nachgewiesen"
deploy_ok=0
for i in $(seq 1 40); do
  [ "$nur_pruefen" = 1 ] && [ "$i" = 1 ] || sleep 10
  json=$(curl -fsS --max-time 20 "${api_headers[@]}" \
    "https://api.github.com/repos/$REPO/actions/workflows/deploy.yml/runs?head_sha=$sha&branch=$ZIEL_BRANCH&per_page=1" 2>/dev/null) || continue
  st=$(printf '%s' "$json" | "$NODE" -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{try{const r=(JSON.parse(s).workflow_runs||[])[0];console.log(r?[r.status,r.conclusion||"-",r.id].join(" "):"")}catch{process.exitCode=1}})') || continue
  if [ -z "$st" ]; then [ "$i" -ge 6 ] && break; continue; fi
  read -r r_status r_conclusion r_id <<< "$st"
  if [ "$r_status" = "completed" ]; then
    deploy="Action-Lauf $r_id: $r_conclusion"
    [ "$r_conclusion" = "success" ] || stop "Deploy $deploy – https://github.com/$REPO/actions/runs/$r_id"
    deploy_ok=1
    break
  fi
  deploy="Action-Lauf $r_id läuft noch"
done
# Kein Lauf für diesen Commit und seit deploy_sha nichts Seitenrelevantes geändert: kein Deploy nötig.
if [ "$deploy_ok" = 0 ] && [ "$deploy_sha" != "$sha" ] && [ "$deploy" = "kein erfolgreicher Deploy nachgewiesen" ]; then
  deploy="keine Action ausgelöst (nur Dateien außerhalb der Seite geändert)"; deploy_ok=1
fi
[ "$deploy_ok" = 1 ] || stop "Deploy nicht bestätigt: $deploy. Commit ${sha:0:7}; nichts erneut starten."
say "== Deploy: $deploy"

if ! check=$("$NODE" ./deploy-pruefen.mjs "$erlaubt" "$SITE_URL" 2>&1); then
  stop "Seiten-/Versionsprüfung fehlgeschlagen ($check). Commit ${sha:0:7} ist gepusht."
fi
say "== Live-Abgleich: $check"
deployed_at=$(printf '%s' "$check" | "$NODE" -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>console.log(JSON.parse(s).deployed_at))') || stop "Prüfergebnis nicht lesbar."
live_commit=$(printf '%s' "$check" | "$NODE" -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>console.log(JSON.parse(s).commit))') || stop "Prüfergebnis nicht lesbar."

say "ERGEBNIS: $( [ "$INHALT_LIVE" = 1 ] && echo "LIVE (reiner Inhalt, E-045) – " )veröffentlicht – Commit ${sha:0:7}, deployed_at $deployed_at, $deploy, $SITE_URL HTTP $ERWARTET_HTTP am geprüften Ziel, Live-Commit ${live_commit:0:7}$( [ "$live_commit" = "$sha" ] && echo " stimmt überein" || echo " inhaltlich gleich (seither nur Dateien außerhalb der Seite geändert)")"
