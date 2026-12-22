# 4ndrs Gentoo overlay

This Gentoo overlay packages two desktop applications.

- [AniTrack](https://github.com/4ndrs/anitrack) tracks anime on AniList.
  Its live ebuild builds the latest source from the default branch.
- [PureViewer](https://github.com/4ndrs/pureviewer) displays images on
  Wayland. Its versioned ebuild awaits the 0.1.0 release and Manifest.

## Register and sync

Run these commands as root with Git and app-eselect/eselect-repository installed.

```sh
eselect repository add 4ndrs git https://github.com/4ndrs/gentoo-overlay.git
emaint sync -r 4ndrs
```

## AniTrack

Add the following line to `/etc/portage/package.accept_keywords` or to a
file inside it if it is a directory.

```text
=media-video/anitrack-9999::4ndrs **
```

Install with `emerge --ask =media-video/anitrack-9999::4ndrs`. Portage
fetches the upstream default branch and Cargo dependencies during unpack.
It builds from source using the committed CSS and Cargo.lock. The package
installs the executable, icon and desktop launcher.

## PureViewer

Wait for the upstream release and the overlay Manifest before installing
PureViewer 0.1.0. Then sync with `emaint sync -r 4ndrs`.

On stable amd64, add this entry to `/etc/portage/package.accept_keywords`
or a file inside that directory.

```text
=media-gfx/pureviewer-0.1.0::4ndrs ~amd64
```

Enable `de265` on `media-libs/libheif` for HEIC decoding. If disabled,
add `media-libs/libheif de265` to `/etc/portage/package.use` or a file
inside that directory. Install with the following command as root.

```sh
emerge --ask =media-gfx/pureviewer-0.1.0::4ndrs
```

Run `pureviewer` or `pview` in a Wayland session. For the file picker,
configure a portal with a file chooser backend or install Zenity. The
launcher and icon make PureViewer available in **Open With** and leave
existing file associations unchanged.

## Update

Run `emaint sync -r 4ndrs` as root to refresh the ebuilds. Installed
applications stay unchanged until you run `emerge`.

- **AniTrack** — Run `emerge --ask =media-video/anitrack-9999::4ndrs`
  again to fetch and rebuild the latest source.
- **PureViewer** — When the overlay adds a newer release, update any
  version-specific keyword entry to match the new version. Run
  `emerge --ask --update media-gfx/pureviewer::4ndrs` to review and
  install the upgrade.

## Maintain

Edit `media-video/anitrack/anitrack-9999.ebuild` when dependencies, build
steps or installed files change. Ordinary upstream commits and tags need
no overlay update. Run `pkgcheck scan --exit error media-video/anitrack`
from this checkout with a Gentoo repository available. Test installation
from a registered checkout before publishing build changes.

For PureViewer, verify the release source against the approved revision
and SHA256SUMS. Check the ebuild's CRATES and licenses against the
released Cargo.lock before generating the Manifest. From the overlay root
run `ebuild media-gfx/pureviewer/pureviewer-0.1.0.ebuild manifest` and
`pkgcheck scan --exit error media-gfx/pureviewer`. Test the package in an
isolated Gentoo environment before publishing.

The ebuilds use GPL-2. AniTrack and PureViewer use GPL-3.0-or-later.
