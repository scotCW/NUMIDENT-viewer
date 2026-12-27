# NUMIDENT Viewer

A native macOS app for searching the National Archives' public-use NUMIDENT files
(NUMSS5, NUMCLM, NUMDEATH) directly from their text files, with no import or database.
It runs on Apple Silicon and Intel, including Intel Macs using OpenCore Legacy Patcher.

![The main window after a last-name search, with a banner for missing files](docs/screenshots/main-window.png)

![The person view, which gathers every record for one SSN](docs/screenshots/person-view.png)

The screenshots use synthetic data from `numident-gen`, not real records.

## Mac compatibility

The app comes in two universal builds (arm64 and x86_64) from the same code:

- **macOS 13 or later:** the main build.
- **macOS 12 Monterey:** for Macs whose last supported macOS is Monterey, such as the
  Mac Pro (Late 2013) without OpenCore Legacy Patcher. It works the same way, except the
  results table has no double-click, and its right-click menu acts on the selected row.

It has been run on:

| macOS | Build | Mac | Architecture |
|-------|-------|-----|--------------|
| 26 Tahoe (26.7) | 13+ | MacBook Pro, M3 Pro | arm64 |
| 15 Sequoia (15.8) | 13+ | MacBook Pro, M3 Pro | arm64 |
| 14 Sonoma (14.8), through OpenCore Legacy Patcher | 13+ | Mac Pro (Late 2013) | x86_64 |
| 12 Monterey (12.7) | 12 | Mac Pro (Late 2013) | x86_64 |

macOS 13 Ventura is supported but untested, and so is macOS 27. macOS 11 and earlier
can't run either build. The app doesn't need
Rosetta on Apple Silicon, so Apple's phase-out of Rosetta doesn't affect it. If you run
it on a version or Mac not listed, please say so in an issue.

## Data files

The data files are not included, and the app works with whichever of them you have. NARA
released them, but this project doesn't know of a current official download. The files used
to develop the app came from [sortedbyname.com](https://sortedbyname.com/sources/numident.html).
This project is not affiliated with that site and has not vetted it. It currently publishes
CSV files rather than the `.txt` files the app reads, so CSV files must be converted first
with `numident-cli convert`. See [the Swift README](swift/README.md#convert-csv-files).

## Repository

- [`swift/`](swift/README.md): the app, with build and usage instructions.
- [`go/`](go/README.md): an earlier implementation, now deprecated.
- [`gramps-forms/`](gramps-forms/README.md): Gramps forms for NUMIDENT sources.
- [`docs/nara/`](docs/nara): NARA's record layouts.

The code is licensed under the [Unlicense](LICENSE). See [NOTICE.md](NOTICE.md) for the
files that are not original to this project. This project is not affiliated with or
endorsed by SSA or NARA.
