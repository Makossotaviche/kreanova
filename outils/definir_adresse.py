"""Inscrit l'adresse publique du site pour le référencement.
Usage : python outils/definir_adresse.py https://votre-site.netlify.app
Peut être relancé si l'adresse change."""
import datetime, json, pathlib, re, sys

if len(sys.argv) != 2 or not re.fullmatch(r"https://[A-Za-z0-9.-]+(/[A-Za-z0-9._~/-]*)?", sys.argv[1]):
    sys.exit("Usage : python outils/definir_adresse.py https://votre-site.netlify.app")

url = sys.argv[1].rstrip("/") + "/"
racine = pathlib.Path(__file__).resolve().parent.parent
page = racine / "index.html"
html = page.read_text(encoding="utf-8")

bloc = (f'<!-- adresse:debut -->\n  <link rel="canonical" href="{url}">\n'
        f'  <meta property="og:url" content="{url}">\n  <!-- adresse:fin -->')
html, n = re.subn(r"<!-- adresse:debut -->.*?<!-- adresse:fin -->", bloc, html, flags=re.S)
if n != 1:
    sys.exit("Repères « adresse » introuvables dans index.html.")
html = re.sub(r'(property="og:image" content=")[^"]*', rf"\g<1>{url}assets/images/apercu-partage.png", html)

def donnees(m):
    d = json.loads(m.group(2))
    d["url"] = url
    d["image"] = url + "assets/images/apercu-partage.png"
    return m.group(1) + json.dumps(d, ensure_ascii=False) + m.group(3)

html = re.sub(r'(<script type="application/ld\+json">)(.*?)(</script>)', donnees, html, flags=re.S)
page.write_text(html, encoding="utf-8")

jour = datetime.date.today().isoformat()
(racine / "sitemap.xml").write_text(
    '<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n'
    f"  <url><loc>{url}</loc><lastmod>{jour}</lastmod></url>\n</urlset>\n", encoding="utf-8")
(racine / "robots.txt").write_text(f"User-agent: *\nAllow: /\n\nSitemap: {url}sitemap.xml\n", encoding="utf-8")
print("Adresse enregistrée :", url)
