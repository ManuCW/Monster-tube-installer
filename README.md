# Monster Tube Installer

App Android che installa (o aggiorna) con un tocco il plugin **Monster Tube** su
[Volumio](https://volumio.com), il lettore musicale gratuito per Raspberry Pi e piccoli server.

## Cosa fa il plugin Monster Tube

Aggiunge a Volumio una nuova sorgente musicale, gratuita e senza account:

- **Risultati subito sotto la lente** – cercando con la lente di Volumio, album, brani e
  Internet Archive compaiono direttamente, senza dover aprire una cartella.
- **Album da YouTube Music** – cercando un artista con la lente di Volumio compaiono i suoi
  album. Riproducendo un album, tutte le tracce vanno in coda e i tasti avanti/indietro
  passano da un brano all'altro.
- **Brani da YouTube** – i singoli video, con l'audio in AAC 128 kbps (oppure Opus ~160 kbps,
  da scegliere nelle impostazioni del plugin).
- **Internet Archive** – album gratuiti e legali da archive.org, **prima quelli in FLAC**;
  per ogni album viene scelto da solo il formato migliore disponibile.
- **Qualità sotto il titolo** – nel player di Volumio compare il formato del brano
  (es. `flac Lossless`, `mp3 160 kbps`, `aac 44.1 kHz 128 kbps`).

## Cosa fa l'app

1. **Cerca Volumio** sulla rete Wi-Fi (oppure scrivi l'indirizzo a mano).
2. **Accende da sola l'SSH** di Volumio (come la pagina `/dev`).
3. **Installa o aggiorna** il plugin, che è già dentro l'app, e controlla `yt-dlp`.
4. **Richiude l'SSH** per sicurezza e mostra l'avviso **"SSH chiuso"**.
5. Riavvia Volumio: poi in **Plugin → Plugin installati** basta attivare Monster Tube.

Utente e password di serie di Volumio: `volumio` / `volumio`.

## Scaricare l'APK

Ogni modifica viene compilata da GitHub Actions: l'APK aggiornato è nella pagina
**Releases** (`MonsterTubeInstaller_VERSIONE_DATA_ORA.apk`).
Installalo sul telefono o sul tablet con il gestore file normale.

## Come è fatto il repository

- `MonsterTubeInstaller_VERSIONE_DATA_ORA.zip` – il progetto Android completo
  (con il plugin in `app/src/main/assets/volumio-monster-tube.zip`).
- `.github/workflows/build-apk.yml` – compila lo zip più recente e pubblica l'APK;
  la versione dell'APK viene presa dal nome dello zip.

## Vedi anche

[Volumio-Telecomando](https://github.com/ManuCW/Chiamalo-Volumio-Telecomando) – app a parte
che fa da telecomando per Volumio (play, pausa, avanti, indietro, volume) con vibrazione ai tocchi.
