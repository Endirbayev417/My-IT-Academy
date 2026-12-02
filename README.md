# 🎓 MY IT ACADEMY

8 aylıq IT oqıw platforması (Karakalpak tilinde): IT tiykarları, Python, Web, Database, Cybersecurity, AI hám final proyekt.
*8-month IT learning platform in Karakalpak: fundamentals, Python, web, databases, cybersecurity, AI, final project.*

## Imkaniyatlar
- 8 ay, 52 tema: túsindirme, mısal, kod, test, tapsırma
- Audio túsindiriw (browser Text-to-Speech)
- Python kodın saytta isletiw
- Dashboard: progress, test nátiyjesi, oqıw waqtı
- Dark mode, telefonǵa beyimlesken
- Ixtiyariy login hám progress saqlaw (Supabase)

## Iske qosıw
Ápiwayı statik sayt, build kerek emes. `index.html` di brauzerde ash yamasa lokal serverde iske qos:

    python3 -m http.server 8000

## GitHub Pages arqalı baskalarǵa kórsetiw (biypul)
1. Repository → **Settings → Pages**
2. Source: **Deploy from a branch**, Branch: `main`, folder: `/ (root)`
3. Save. 1–2 minuttan soń sayt: `https://<username>.github.io/<repo>/`

## Login (Supabase) sazlaw
1. supabase.com'da project jarat, SQL Editor'de `supabase.sql` di Run et
2. `index.html` basındaǵı `SB_URL` hám `SB_KEY` ǵa Project URL hám **anon** key di jaz
3. `service_role` key di hesh qashan repository'ge qoyma

## Licenziya
MIT — `LICENSE` faylına qara.

## Premium: ustazǵa soraw
- Oqıwshı Premium bolsa, hár sabaqta ustazǵa soraw jaza aladı, juwap sol sabaqta kórinedi.
- Siz (admin) 👤 betinde «Ustaz paneli» arqalı sorawlarǵa juwap beresiz hám oqıwshıǵa Premium beresiz.
- Sazlaw: `supabase.sql` ishinde `SENIN_EMAILIN@gmail.com` di óz emailińizge ózgertip Run etiń; `index.html` basında `ADMIN_EMAIL` hám `PREMIUM_CONTACT` di toltırıń.
- Supabase → Authentication → Email: «Confirm email» di qosıń (admin email jalǵan dizimnen ótpesin dep).

## Qosımsha
- **Ay imtihanı**: Sabaqlar bette hár ay janında 📝 túyme, sol aydaǵı sorawlardan 10 tosınnan.
- Test juwap variantları hár ret aralastırıladı.
- `sw.js` arqalı sayt internetsiz de ashıladı (aldın bir ret kirgen bolsańız).
