# QuakeSound

Generative soundscape that turns live USGS earthquakes into musical tones.

- Pitch follows magnitude, snapped to an A minor pentatonic so overlaps stay consonant.
- Note length follows depth. Shallower events ring longer.
- Larger magnitudes get more sustain, a slower fade, and more gain.

Live: [alexamorbot.github.io/QuakeSound](https://alexamorbot.github.io/QuakeSound/)

## Views

- [/](https://alexamorbot.github.io/QuakeSound/) — past hour. Notes fire as events arrive.
- [/allday/](https://alexamorbot.github.io/QuakeSound/allday/) — past day, looped.
- [/about.html](https://alexamorbot.github.io/QuakeSound/about.html) — short note on the project.
- [/v1/](https://alexamorbot.github.io/QuakeSound/v1/) — archived v1. Light OpenStreetMap basemap, single oscillator. Not indexed.

## Run locally

Static site. No build step. GitHub Pages serves this tree from `main`.

```bash
python3 -m http.server 8080
```

The published map uses Esri World Dark Gray when no key is present. CARTO’s no-key response is an error tile that says “API KEY REQUIRED,” and Leaflet treats that as a successful image.

For CARTO Dark Matter, copy `js/config.example.js` to `js/config.js` and set `CARTO_KEY`. Request a key at [carto.com/basemaps/apikey](https://carto.com/basemaps/apikey/). Do not paste the key in chat. A local `js/config.js` is gitignored, so it never deploys. For the live Pages site, remove the `js/config.js` line from `.gitignore` and commit that file. The key is then public in tile URLs.

`scripts/check.sh` confirms the key is not in the tree and that the old domain is gone.

v1 does not use the key. It loads `https://tile.openstreetmap.org`. `.htaccess` is only for an Apache host. GitHub Pages ignores it.

## v2, briefly

Shared `AudioContext`, layered oscillators, pentatonic snap, magnitude envelopes, shaped reverb, and gain riding when many notes overlap.

Dark CARTO basemap, magnitude color and radius, a ripple on each note, plate boundaries, a small live readout, and a collapsible legend on small screens.

## Stack

Leaflet, CARTO Dark Matter, the Web Audio API, and the USGS GeoJSON feed.

## License

GPL-3.0. Copyright (C) 2025 AlexAmorBot. Attribution required — see [LICENSE](LICENSE).

Alex Amor — [AlexAmorBot/QuakeSound](https://github.com/AlexAmorBot/QuakeSound)

Issues and discussions are open. Forks are welcome; keep the credit.
