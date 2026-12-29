# AutoLastZ Releases

Public version manifest and changelog for **AutoLastZ**, a bot for the PC client of *Last Z: Survival Shooter*. The app
reads this repo on start-up to show *New version available* and to download and install the update; each installer is
an asset of the matching GitHub Release.

## Contents

| File | Purpose |
|---|---|
| [`versions.json`](versions.json) | Machine-readable: latest version, minimum supported version, download link, SHA-256, size, changelog link. The app fetches it from `https://raw.githubusercontent.com/0xphuong/autolastz-releases/main/versions.json`. |
| [`CHANGELOG.md`](CHANGELOG.md) | Mirror of the app's changelog (Keep a Changelog format). |
| [Releases](https://github.com/0xphuong/autolastz-releases/releases) | Installers `AutoLastZ-Setup-<version>.exe` (Inno Setup, per-user install, no admin rights needed). |
| [`publish.sh`](publish.sh) | Release script: creates the GitHub Release with the installer, then updates `versions.json` + `CHANGELOG.md`. |

## Download and install

Download the latest installer from [Releases](https://github.com/0xphuong/autolastz-releases/releases/latest) and run
`AutoLastZ-Setup-<version>.exe`. Installing over an older version is fine; your `config.json` is kept.

On AutoLastZ 2.10.0 or later the app announces new versions by itself — click the notice to download and install (the
app closes and reopens). You can also use *Check for updates* in the app, or the command line:
`AutoLastZ.exe update --download`.

## `versions.json`

```json
{
  "schema_version": 1,
  "products": {
    "autolastz": {
      "latest": "2.10.0",
      "minimum": "2.7.0",
      "released_at": "2026-10-20",
      "download_url": "https://github.com/0xphuong/autolastz-releases/releases/download/v2.10.0/AutoLastZ-Setup-2.10.0.exe",
      "sha256": "…",
      "size": 61132592,
      "changelog_url": "https://github.com/0xphuong/autolastz-releases/blob/main/CHANGELOG.md#2100--2026-10-20"
    }
  }
}
```

- `latest` newer than the running version → the app offers the update. `minimum` newer than the running version → the
  app also warns that the running version is no longer supported.
- The app only runs the installer when the downloaded file matches `sha256` and `size`.

## Publishing a new version (maintainers)

On a machine where `gh` is logged in as `0xphuong`, after the app repo's `build\build.ps1` has produced
`dist\AutoLastZ-Setup-<version>.exe`:

```bash
./publish.sh 2.10.0 /path/to/AutoLastZ-Setup-2.10.0.exe
```

The script creates Release `v2.10.0` with the installer **first**, and only then writes `versions.json` /
`CHANGELOG.md` and pushes — so the app never sees a download link before the file exists.
