# 4ndrs Gentoo overlay

This overlay provides a live source ebuild for
[AniTrack](https://github.com/4ndrs/anitrack), a desktop AniList tracker.

## Install

Run these commands as root with Git and app-eselect/eselect-repository installed.

```sh
eselect repository add 4ndrs git https://github.com/4ndrs/gentoo-overlay.git
emaint sync -r 4ndrs
```

Add the following line to `/etc/portage/package.accept_keywords` or to a
file inside it if it is a directory.

```text
=media-video/anitrack-9999::4ndrs **
```

Install with `emerge --ask =media-video/anitrack-9999::4ndrs`. Portage
fetches the upstream default branch and Cargo dependencies during unpack.
It builds from source using the committed CSS and Cargo.lock. The package
installs the executable, icon and desktop launcher.

## Update

Run `emaint sync -r 4ndrs` to refresh the ebuilds. To fetch and build the
latest AniTrack source, run `emerge --ask =media-video/anitrack-9999::4ndrs`
again. Syncing the overlay alone leaves the installed app unchanged.

## Maintain

Edit `media-video/anitrack/anitrack-9999.ebuild` when dependencies, build
steps or installed files change. Ordinary upstream commits and tags need
no overlay update. Run `pkgcheck scan --exit error media-video/anitrack`
from this checkout with a Gentoo repository available. Test installation
from a registered checkout before publishing build changes.

The ebuild is distributed under GPL-2. AniTrack uses GPL-3.0-or-later.
