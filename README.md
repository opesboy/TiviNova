# TiviNova

A skin for Enigma2 receivers by **OpesBoy**, with its own designer: TiviNova Studio.
HD, Full HD and WQHD. Python 2 and Python 3.

## Install

```
wget -qO /tmp/tivinova.sh https://raw.githubusercontent.com/opesboy/TiviNova/main/install.sh && sh /tmp/tivinova.sh
```

The script picks the package for the receiver: `.ipk` (opkg) or `.deb` (dpkg).

Then choose **TiviNova** in the skin settings of the receiver and restart the GUI.

## Features

- **TiviNova Studio**: choose every part of the skin with a preview
  - 14 info bars, 11 channel lists, 4 menus, 7 plugin browsers, 6 detail screens, 5 volume displays
  - 10 Arabic and 12 English fonts, colours, clocks, live TV window
  - save your own designs
- **Movies & Series on TV**: what is on now and in the coming days on your bouquet, with pictures, rating and search in the guide
- Repeats, record timers for one programme or a whole series, recordings with posters
- Posters, backdrops and title logos for the programmes of the guide, Arabic and English
- HD skins with their own light pictures for weak receivers
- Posters and backdrops on or off, together or one by one
- Movies & Series on TV on or off in the menus
- 2560x1440 for the pages of DreamOS too
- Weather beside the clock in five styles: ring, icon, pill, bar, long bar (Studio > Weather), right or left, always or for some seconds
- Clock designs: ring, hands, flip, large, calendar; right or left
- Art for the programmes of Arab channels: dubbed series, English names of Arabic works, film titles in Arabic letters
- TiviNova on the front display, from 240 x 80 on, also with DreamOS
- Your own TMDb, OMDb and TheTVDB keys from a text file, `tivinova-keys.txt`, on HDD, USB or in /tmp (`tmdb = ...`, `omdb = ...`, `tvdb = ...`): it is read by itself and stays where it is
- Running text in the InfoBar: what the programme is about
- Plugin browser icons: one style, mixed or original
- 24 ready colour mixes, 32 background colours, colours for the accent, names and titles, headings, bars and surfaces
- Your own picture, or one from the image search, as poster or backdrop
- IPTV: the download speed in the InfoBar, in five styles
- Colours of their own for the SNR and AGC bars, one colour or the spectrum
- Six looks for the front display
- Satellite and frequency of the channel in every InfoBar and channel list
- Weather: temperature, lowest and highest of the day, humidity and wind
- Support for images with a plugin browser grid of their own
- Encryption, picture and sound of the channel in every InfoBar
- Pictures of their own for sports and Holy Quran channels
- Trailers (with TiviMate E2)
- Weather and a skin for the front display
- Online update from inside the skin
- A keyboard of its own in 40 languages: keeps your words, suggests titles
- Posters of their own for the talk shows and programmes of Arab channels
- TMDb language of your choice: for the search, the posters, logos and descriptions
- Interface in 14 languages

## Images

OpenATV, OpenPLi, OpenViX, OpenBH, teamBlue, OpenHDF, OpenDroid, HD Satelit, VTi and DreamOS.

## Remove

Choose another skin first, restart the GUI, then:

```
opkg remove enigma2-plugin-skins-tivinova
dpkg -r enigma2-plugin-skins-tivinova      # images with dpkg
```

## Credits and licence

Skin and code: GPL-2.0-or-later. Fonts keep their own licences.
Based on the structure of Aglare-FHD by MNASR, with thanks to Lululla, Madhouse, digiteng, kitte888 and kiddac.
Details are in `Legal/NOTICE.txt` inside the package.

This product uses the TMDB API but is not endorsed or certified by TMDB.
