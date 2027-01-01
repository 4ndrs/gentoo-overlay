# Copyright 2026 AniTrack contributors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.96.0"

inherit cargo desktop xdg

DESCRIPTION="Desktop AniList tracker with an offline SQLite library"
HOMEPAGE="https://github.com/4ndrs/anitrack"
SRC_URI="https://github.com/4ndrs/anitrack/releases/download/v${PV}/AniTrack-${PV}-source.tar.gz"
S="${WORKDIR}/AniTrack-${PV}-source"

# AniTrack is GPL-3+, but Slint's GPL option is version 3 only.
LICENSE="GPL-3"
# Vendored Rust dependencies for all targets and bundled fonts
LICENSE+=" Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD BSD-2 Boost-1.0 CDLA-Permissive-2.0 ISC MIT MPL-2.0 OFL-1.1 Unicode-3.0 ZLIB"
SLOT="0"
KEYWORDS="~amd64"
IUSE="X +wayland"
REQUIRED_USE="|| ( X wayland )"

DEPEND="
	dev-db/sqlite:3
	media-libs/fontconfig
	sys-apps/dbus
"
# winit loads the display libraries at runtime.
RDEPEND="
	${DEPEND}
	virtual/secret-service
	x11-libs/libxkbcommon
	x11-misc/xdg-utils
	X? (
		x11-libs/libX11
		x11-libs/libXcursor
		x11-libs/libXi
		x11-libs/libxkbcommon[X]
	)
	wayland? ( dev-libs/wayland )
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
