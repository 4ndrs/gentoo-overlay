# 4ndrs Gentoo overlay

This overlay builds the following applications from source.

- [AniTrack](https://github.com/4ndrs/anitrack) tracks anime on AniList.
  Choose a versioned release or the live build.
- [PureViewer](https://github.com/4ndrs/pureviewer) displays images on
  Wayland. Both the versioned release and the live build support HEIC by default.
- [PureStitch](https://github.com/4ndrs/purestitch) stitches anime camera pans
  into PNGs from the terminal or mpv. Choose 0.2.0 or the live build.

All live ebuilds fetch the upstream default branch and Cargo dependencies
during unpack, then build with the checked-in Cargo.lock. AniTrack and PureViewer
also install desktop launchers and icons.

## Register and sync

Run these commands as root with Git and app-eselect/eselect-repository installed.

```sh
eselect repository add 4ndrs git https://github.com/4ndrs/gentoo-overlay.git
emaint sync -r 4ndrs
```

For each application you want, add the matching keyword entry below
to `/etc/portage/package.accept_keywords` or to a file inside that directory.
Run the corresponding `emerge` command as root.

## AniTrack

Choose one build. Both use slot `0` and install the same executable,
desktop entry and icon. Quit AniTrack before switching.

Both builds require Rust 1.96 or newer. Enable at least one of the
`wayland` (default) or `X` USE flags for your desktop. Slint can render in
software without Vulkan. Signing in requires a running Secret Service provider.

### AniTrack release

The [0.6.1 source archive](https://github.com/4ndrs/anitrack/releases/tag/v0.6.1)
includes all locked Cargo dependencies. Portage builds it offline after fetching
the archive. On stable amd64, accept the release with this entry.

```text
=media-video/anitrack-0.6.1::4ndrs ~amd64
```

When switching from live, remove the `9999` keyword entry first. Portage
considers the switch a downgrade because 9999 sorts above 0.6.1.

```sh
emerge --ask =media-video/anitrack-0.6.1::4ndrs
```

### AniTrack live

To follow the upstream default branch, opt in to the live build.

```text
=media-video/anitrack-9999::4ndrs **
```

```sh
emerge --ask =media-video/anitrack-9999::4ndrs
```

## PureViewer

The 0.29.0 release requires libheif. The live build enables HEIC decoding
by default with the `heif` USE flag. To drop the libheif dependency and
omit HEIC and HEIF from **Open With**, add this entry to
`/etc/portage/package.use` or a file inside that directory. The `video`
flag works independently.

```text
=media-gfx/pureviewer-9999::4ndrs -heif
```

For HEIC decoding, enable `de265` on `media-libs/libheif`. If disabled,
add `media-libs/libheif de265` to `/etc/portage/package.use` or a file
inside that directory. For the file picker, configure a portal with a
file chooser backend or install Zenity.

Choose one build. Both use slot `0`, so switching replaces the installed
build. Both install `pureviewer` and its `pview` symlink. The launcher and
icon make PureViewer available in **Open With** and leave existing file
associations unchanged.

Both builds are image-only by default. For experimental video playback,
add these entries to `/etc/portage/package.use` or a file inside that
directory. The `video` flag requires libmpv 2 and `x11-misc/xdg-utils`.

```text
>=media-gfx/pureviewer-0.24.0::4ndrs video
media-video/mpv libmpv
```

To use video after rebuilding, turn on **Settings → Experimental → Video
playback** in PureViewer. Save, quit and reopen the app.

### Versioned release

The [0.29.0 release](https://github.com/4ndrs/pureviewer/releases/tag/v0.29.0)
requires Rust 1.95 or newer. On stable amd64, add this keyword entry or
replace the old keyword entry when upgrading.

```text
=media-gfx/pureviewer-0.29.0::4ndrs ~amd64
```

Quit PureViewer before upgrading. If switching from live, remove the
PureViewer `9999` keyword entry first. Portage treats that switch as a
downgrade. Use this command for new installs and upgrades from earlier releases.

```sh
emerge --ask =media-gfx/pureviewer-0.29.0::4ndrs
```

### Live source

To follow the upstream default branch, opt in to this exact live ebuild.

```text
=media-gfx/pureviewer-9999::4ndrs **
```

Install or rebuild the live package.

```sh
emerge --ask =media-gfx/pureviewer-9999::4ndrs
```

## PureStitch

Both builds install `/usr/bin/pstitch` and an optional mpv helper. They share
slot `0`. Use one of the following keyword entries and commands.

### PureStitch 0.2.0

The [testing release](https://github.com/4ndrs/purestitch/releases/tag/v0.2.0)
includes the locked Rust dependencies for offline compilation. If switching
from live, remove the 9999 keyword entry first and expect a downgrade.

```text
=media-video/purestitch-0.2.0::4ndrs ~amd64
```

```sh
emerge --ask =media-video/purestitch-0.2.0::4ndrs
```

### PureStitch live

Follow the upstream default branch with this keyword entry and command.

```text
=media-video/purestitch-9999::4ndrs **
```

```sh
emerge --ask =media-video/purestitch-9999::4ndrs
```

### Make a stitch

Run `pstitch episode.mkv 12:33.500 12:37.200` with your own file and times.
The CLI and mpv helper save PNGs in `~/Pictures/PureStitch/` using Unix
microsecond filenames. Existing files are protected. See the
[save settings](https://github.com/4ndrs/purestitch/blob/v0.2.0/README.md#saving-stitches)
to change the directory or use video names.

For mpv, enable `javascript` on `media-video/mpv` and install
[PureMPV](https://github.com/4ndrs/PureMPV#installation). As your normal
user, link the packaged helper once so it follows package upgrades.

```sh
mkdir -p ~/.config/mpv/scripts
ln -s /usr/share/purestitch/pstitch-helper.js ~/.config/mpv/scripts/pstitch-helper.js
```

If you already installed a copy, keep it or move it aside before linking.
Restart mpv with PureMode on. Press **Ctrl+E** at each end of a pan,
optionally select a crop with **C**, then press **Ctrl+J**. With
[pwebm-helper](https://github.com/4ndrs/pwebm-helper) and
[pwebm](https://github.com/4ndrs/pwebm) installed, use the same marks
with **Ctrl+O** for WebM and **Ctrl+Shift+O** for MKV.
Remove the symlink if you uninstall PureStitch.

## Update

Run `emaint sync -r 4ndrs` as root to refresh the ebuilds. Syncing alone
leaves installed applications unchanged.

- For [AniTrack live](#anitrack-live), [PureViewer live](#live-source) or
  [PureStitch live](#purestitch-live), repeat
  the corresponding `emerge` command to fetch and rebuild the latest source.
- For releases, update the version-specific keyword entry when a new
  release is available. Review the upgrade with
  `emerge --ask --update media-video/anitrack::4ndrs`,
  `emerge --ask --update media-gfx/pureviewer::4ndrs` or
  `emerge --ask --update media-video/purestitch::4ndrs`.

## Maintain

Update the live ebuilds when dependencies, build steps or installed files
change. Live builds need no version bump for upstream commits or tags. From
this checkout with a Gentoo repository available, run the relevant checks.

```sh
pkgcheck scan --exit error media-video/anitrack
pkgcheck scan --exit error media-gfx/pureviewer
pkgcheck scan --exit error media-video/purestitch
```

For a versioned AniTrack update, verify the release source against the signed
tag and SHA256SUMS. Check Cargo.lock, the vendor directory, Rust requirement
and licenses. Copy the versioned ebuild to the new version and run
`ebuild media-video/anitrack/anitrack-0.6.1.ebuild manifest` with that version.
Repeat the package scan and check the offline build and launcher icon.

For a versioned PureViewer update, verify the published source archive
against the approved revision and SHA256SUMS. Check the crate list and
licenses against the released Cargo.lock. Run
`ebuild media-gfx/pureviewer/pureviewer-0.29.0.ebuild manifest` with the
new version and repeat the package scan. Test installation from a
registered checkout before publishing build changes.

For PureStitch updates, verify the release checksums and signed tag, compare
the vendored dependencies to Cargo.lock and regenerate the Manifest.
Check that both builds install the same helper path and run the CLI tests.

The ebuilds use GPL-2. AniTrack, PureViewer and PureStitch use GPL-3.0-or-later.
AniTrack 0.6.1 and live executables use GPL-3.0-only under Slint’s GPL terms.
