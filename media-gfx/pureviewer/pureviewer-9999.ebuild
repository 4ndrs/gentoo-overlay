# Copyright 2026 PureViewer contributors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.95.0"

inherit cargo desktop git-r3 xdg

DESCRIPTION="Wayland image viewer with gallery navigation and optional HEIC support"
HOMEPAGE="https://github.com/4ndrs/pureviewer"
EGIT_REPO_URI="https://github.com/4ndrs/pureviewer.git"

LICENSE="GPL-3+"
# Bundled Rust dependencies, MozJPEG and fonts
LICENSE+=" Apache-2.0 BSD CC0-1.0 IJG ISC MIT OFL-1.1 UbuntuFontLicense-1.0 Unicode-3.0 ZLIB"
SLOT="0"
IUSE="+heif video"

DEPEND="
	dev-libs/wayland
	heif? ( >=media-libs/libheif-1.17:=[de265] )
	x11-libs/libxkbcommon
"
RDEPEND="
	${DEPEND}
	media-libs/libglvnd
	|| ( sys-apps/xdg-desktop-portal gnome-extra/zenity )
	video? (
		media-video/mpv:0/2[libmpv]
		x11-misc/xdg-utils
	)
"
BDEPEND="virtual/pkgconfig"

src_unpack() {
	git-r3_src_unpack
	cd "${S}" || die
	cargo_live_src_unpack
}

src_configure() {
	local myfeatures=()
	use heif && myfeatures+=( heic )
	use video && myfeatures+=( video )
	cargo_src_configure --locked --no-default-features
}

src_install() {
	dobin "$(cargo_target_dir)/pureviewer"
	dosym pureviewer /usr/bin/pview
	if use heif; then
		domenu pureviewer.desktop
	else
		domenu packaging/linux/no-heic/pureviewer.desktop
	fi
	doicon -s 512 pureviewer.png
	einstalldocs
}
