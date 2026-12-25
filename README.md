# 4ndrs Gentoo overlay

This overlay builds two desktop applications from source.

- [AniTrack](https://github.com/4ndrs/anitrack) tracks anime on AniList.
  Choose a versioned release or the live build.
- [PureViewer](https://github.com/4ndrs/pureviewer) displays images on
  Wayland, including HEIC photos. Choose a versioned release or the live build.

Both live ebuilds fetch the upstream default branch and Cargo dependencies
during unpack, then build with the checked-in Cargo.lock. Each installs an
executable, icon and desktop launcher.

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

### AniTrack release

The [0.2.2 source archive](https://github.com/4ndrs/anitrack/releases/tag/v0.2.2)
includes all locked Cargo dependencies. Portage builds it offline after fetching
the archive. On stable amd64, accept the release with this entry.

```text
=media-video/anitrack-0.2.2::4ndrs ~amd64
```

When switching from live, remove the `9999` keyword entry first. Portage
considers the switch a downgrade because 9999 sorts above 0.2.2.

```sh
emerge --ask =media-video/anitrack-0.2.2::4ndrs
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

Enable `de265` on `media-libs/libheif` for HEIC decoding. If disabled,
add `media-libs/libheif de265` to `/etc/portage/package.use` or a file
inside that directory. For the file picker, configure a portal with a
file chooser backend or install Zenity.

Choose one build. Both use slot `0`, so switching replaces the installed
build. Both install `pureviewer` and its `pview` symlink. The launcher and
icon make PureViewer available in **Open With** and leave existing file
associations unchanged.

### Versioned release

The [0.11.0 release](https://github.com/4ndrs/pureviewer/releases/tag/v0.11.0)
requires Rust 1.95 or newer. On stable amd64, add this keyword entry or
replace the old keyword entry when upgrading.

```text
=media-gfx/pureviewer-0.11.0::4ndrs ~amd64
```

Quit PureViewer before upgrading. If switching from live, remove the
PureViewer `9999` keyword entry first. Portage treats that switch as a
downgrade. Use this command for new installs and upgrades from earlier releases.

```sh
emerge --ask =media-gfx/pureviewer-0.11.0::4ndrs
```

### Live source

To follow the upstream default branch, opt in to this exact live ebuild.

```text
=media-gfx/pureviewer-9999::4ndrs **
```

```sh
emerge --ask =media-gfx/pureviewer-9999::4ndrs
```

## Update

Run `emaint sync -r 4ndrs` as root to refresh the ebuilds. Syncing alone
leaves installed applications unchanged.

- For [AniTrack live](#anitrack-live) or [PureViewer live](#live-source), repeat
  the corresponding `emerge` command to fetch and rebuild the latest source.
- For releases, update the version-specific keyword entry when a new
  release is available. Review the upgrade with
  `emerge --ask --update media-video/anitrack::4ndrs` or
  `emerge --ask --update media-gfx/pureviewer::4ndrs`.

## Maintain

Update the live ebuilds when dependencies, build steps or installed files
change. Live builds need no version bump for upstream commits or tags. From
this checkout with a Gentoo repository available, run the relevant checks.

```sh
pkgcheck scan --exit error media-video/anitrack
pkgcheck scan --exit error media-gfx/pureviewer
```

For a versioned AniTrack update, verify the release source against the signed
tag and SHA256SUMS. Check Cargo.lock, the vendor directory, Rust requirement
and licenses. Copy the versioned ebuild to the new version and run
`ebuild media-video/anitrack/anitrack-0.2.2.ebuild manifest` with that version.
Repeat the package scan and check the offline build and launcher icon.

For a versioned PureViewer update, verify the published source archive
against the approved revision and SHA256SUMS. Check the crate list and
licenses against the released Cargo.lock. Run
`ebuild media-gfx/pureviewer/pureviewer-0.11.0.ebuild manifest` with the
new version and repeat the package scan. Test installation from a
registered checkout before publishing build changes.

The ebuilds use GPL-2. AniTrack and PureViewer use GPL-3.0-or-later.
