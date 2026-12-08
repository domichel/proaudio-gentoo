# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit git-r3
# autotools toolchain-funcs

DESCRIPTION="SoundFontCombi - MIDI router to mix and split sounds across devices"
HOMEPAGE="https://slackbuilds.org/repository/15.0/audio/sfc/"
EGIT_REPO_URI="https://github.com/domichel/"${PN}".git"

LICENSE="GPL-2"
SLOT="0"

RESTRICT="mirror"

DEPEND="
	media-libs/alsa-lib
	x11-libs/fltk:1=
"
RDEPEND="${DEPEND}"

DOCS=( AUTHORS ChangeLog NEWS README README.md TODO )

src_prepare() {
	default

	# Corrige l'oubli de version "0.18" dans la barre de titre de la fenêtre
	find . -maxdepth 3 -type f \
		-exec sed -i 's/v0.018/v0.09999/g' {} + || die
}
