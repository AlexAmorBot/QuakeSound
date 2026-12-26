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

The live map requests CARTO Dark Matter when `js/config.js` is present. That key is currently allowed only for the retired domain. Until the CARTO dashboard also allows `alexamorbot.github.io`, refused tiles fall back to Esri World Dark Gray so the map still draws. Do not paste the key in chat.

`scripts/check.sh` rejects a key outside `js/config.js` and rejects the old domain.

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
