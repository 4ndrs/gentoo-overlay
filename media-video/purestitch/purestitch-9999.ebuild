# Copyright 2026 PureStitch contributors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.88.0"

inherit cargo git-r3

DESCRIPTION="Stitch anime camera pans into PNG images with FFmpeg"
HOMEPAGE="https://github.com/4ndrs/purestitch"
EGIT_REPO_URI="https://github.com/4ndrs/purestitch.git"

LICENSE="GPL-3+"
# Bundled Rust dependencies
LICENSE+=" Apache-2.0 MIT Unicode-3.0 ZLIB"
SLOT="0"

RDEPEND=">=media-video/ffmpeg-5.1"
BDEPEND="test? ( >=media-video/ffmpeg-5.1 )"
IUSE="test"
RESTRICT="!test? ( test )"

src_unpack() {
	git-r3_src_unpack
	cd "${S}" || die
	cargo_live_src_unpack
}

src_configure() {
	cargo_src_configure --locked
}

src_install() {
	dobin "$(cargo_target_dir)/pstitch"
	insinto /usr/share/purestitch
	doins pstitch-helper.js
	einstalldocs
}
