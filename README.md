# MLC Talk · talk.mlcpresentations.com

Archivio dei talk live di MLC (i webinar stanno su `webinar.mlcpresentations.com`, repo separato).
La radice è l'hub (prossimo talk + talk passati), ogni talk ha la sua cartella.

| Percorso | Contenuto |
|---|---|
| `/` | Hub: elenco dei talk (array `EVENTS` in `index.html`) |
| `/scrollytelling` | Talk con Igor Macori (27/01/2027, 12:00) |
| `/dalle-slide-alla-scena` | Talk con Laura Locatelli (25/11/2026) |
| `/api/register-igor` | Iscrizioni talk Igor (ActiveCampaign, tag `[registered] 2027_01_27_TalkIgor`) |
| `/api/webinar-handler` | Iscrizioni talk Laura (ActiveCampaign) |
| `/assets`, `/fonts` | Logo, favicon, foto e font Gilroy condivisi |

## Aggiungere un nuovo talk

1. Crea la cartella del talk con la sua `index.html`. Usa percorsi assoluti per immagini e font (`/assets/...`, `/fonts/...`).
2. Aggiungi una riga all'array `EVENTS` in `/index.html`.
3. Copia `api/register-igor.js` come nuovo handler e cambia tag, data e nome evento. Non toccare la logica delete + re-add del tag.
4. A talk finito l'hub lo sposta da solo in "Talk passati". Quando c'è il video metti `recording: true`.

## Variabili ambiente (Vercel, Production + Preview)

`AC_API_URL`, `AC_API_KEY`, `AC_LIST_NAME` (default `WEBINARS`), `ALLOWED_ORIGIN=https://talk.mlcpresentations.com`, `SETUP_TOKEN`.
Non committare mai questi valori. Controllo tag e lista: `/api/register-igor?setup=1&token=SETUP_TOKEN`.
