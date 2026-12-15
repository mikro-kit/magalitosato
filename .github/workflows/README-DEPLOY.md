# Deploy-Workflow aktivieren — ein manueller Schritt

Die Datei `pages.yml` in diesem Verzeichnis ist fertig, konnte aber **nicht
gepusht werden**: Der aktuelle GitHub-Token (`sadekasseily-svg`) hat nur die
Scopes `gist, read:org, repo` — es fehlt der **`workflow`-Scope**. GitHub lehnt
jeden Push einer Datei unter `.github/workflows/` ohne diesen Scope ab.

## So wird der Workflow aktiviert (einmalig, im eigenen Terminal)

```bash
# 1. workflow-Scope zum Token hinzufügen (öffnet Browser-Bestätigung)
/opt/homebrew/bin/gh auth refresh -h github.com -s workflow

# 2. Workflow committen und pushen
cd "/Users/sadekasseily/pka/Projekte/Website — magalitosato/magalitosato"
git add .github/workflows/pages.yml
git commit -m "ci: GitHub-Pages-Deploy-Workflow (Jekyll + Submodule)"
git push

# 3. Actions-Run beobachten (sollte grün werden)
/opt/homebrew/bin/gh run list -R mikro-kit/magalitosato
/opt/homebrew/bin/gh run watch -R mikro-kit/magalitosato
```

Pages ist bereits auf **Source = GitHub Actions** gestellt. Sobald der Workflow
im Repo liegt und durchläuft, deployt er automatisch.

## Live-URL nach erfolgreichem Deploy

https://www.mikrokit.de/magalitosato/

(Die Org `mikro-kit` hat `www.mikrokit.de` org-weit als Pages-Domain; Projekt-Pages
laufen unter diesem Pfad. Default-URL `https://mikro-kit.github.io/magalitosato/`
leitet dorthin um.)
