# 4ndrs Gentoo overlay

This overlay provides live source ebuilds for two desktop applications.

- [AniTrack](https://github.com/4ndrs/anitrack) tracks anime on AniList.
- [PureViewer](https://github.com/4ndrs/pureviewer) displays images on
  Wayland, including HEIC photos.

Both live ebuilds fetch the upstream default branch and Cargo dependencies
during unpack, then build with the checked-in Cargo.lock. Each installs an
executable, icon and desktop launcher.

## Register and sync

Run these commands as root with Git and app-eselect/eselect-repository installed.

```sh
eselect repository add 4ndrs git https://github.com/4ndrs/gentoo-overlay.git
emaint sync -r 4ndrs
```

For each application you want, add only its exact live keyword entry below
to `/etc/portage/package.accept_keywords` or to a file inside that directory.
Run the corresponding `emerge` command as root.

## AniTrack

```text
=media-video/anitrack-9999::4ndrs **
```

```sh
emerge --ask =media-video/anitrack-9999::4ndrs
```

## PureViewer

```text
=media-gfx/pureviewer-9999::4ndrs **
```

Enable `de265` on `media-libs/libheif` for HEIC decoding. If disabled,
add `media-libs/libheif de265` to `/etc/portage/package.use` or a file
inside that directory.

```sh
emerge --ask =media-gfx/pureviewer-9999::4ndrs
```

Run `pureviewer` or `pview` in a Wayland session. For the file picker,
configure a portal with a file chooser backend or install Zenity. The
launcher and icon make PureViewer available in **Open With** and leave
existing file associations unchanged.

A [versioned package](https://github.com/4ndrs/gentoo-overlay/issues/1)
is planned. Live and release builds share slot `0`, so switching replaces
the installed build. To switch to a release once available, remove the
`9999` keyword entry, accept the release keyword if needed, and emerge
the exact release version. To return to live builds, use the entry and
command above.

## Update

Run `emaint sync -r 4ndrs` as root to refresh the ebuilds. To fetch the
latest upstream code and rebuild on demand, repeat the `emerge` command
under [AniTrack](#anitrack) or [PureViewer](#pureviewer). Syncing alone
leaves the installed applications unchanged.

## Maintain

Update the live ebuilds when dependencies, build steps or installed files
change. Ordinary upstream commits and tags need no overlay update. From
this checkout with a Gentoo repository available, run the relevant checks.

```sh
pkgcheck scan --exit error media-video/anitrack
pkgcheck scan --exit error media-gfx/pureviewer
```

Test installation from a registered checkout before publishing build changes.

The ebuilds use GPL-2. AniTrack and PureViewer use GPL-3.0-or-later.
