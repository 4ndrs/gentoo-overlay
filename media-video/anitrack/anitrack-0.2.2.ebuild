# Copyright 2026 AniTrack contributors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.89.0"

inherit cargo desktop xdg

DESCRIPTION="Desktop AniList tracker with an offline SQLite library"
HOMEPAGE="https://github.com/4ndrs/anitrack"
SRC_URI="https://github.com/4ndrs/anitrack/releases/download/v${PV}/AniTrack-${PV}-source.tar.gz"
S="${WORKDIR}/AniTrack-${PV}-source"

LICENSE="GPL-3+"
# Vendored Rust dependencies and embedded assets
LICENSE+=" Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD BSD-2 CDLA-Permissive-2.0 ISC MIT MPL-2.0 Unicode-3.0 ZLIB"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-db/sqlite:3
	dev-libs/glib:2
	dev-libs/openssl:=
	net-libs/libsoup:3.0
	net-libs/webkit-gtk:4.1
	sys-apps/dbus
	x11-libs/gtk+:3
	x11-misc/xdotool:=
"
RDEPEND="
	dev-libs/libayatana-appindicator
	${DEPEND}
	virtual/secret-service
	x11-misc/xdg-utils
"
BDEPEND="virtual/pkgconfig"

src_prepare() {
	default

	# Use the release's locked vendor tree with cargo.eclass's offline registry.
	rm .cargo/config.toml || die
	mv vendor/* "${ECARGO_VENDOR}"/ || die
}

src_configure() {
	cargo_src_configure --locked
}

src_install() {
	dobin "$(cargo_target_dir)/anitrack"
	domenu packaging/linux/anitrack.desktop
	doicon -s scalable packaging/icons/anitrack.svg
	dodoc LICENSE THIRD-PARTY-NOTICES.txt
	einstalldocs
}
