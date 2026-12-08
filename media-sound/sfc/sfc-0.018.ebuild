# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools toolchain-funcs

DESCRIPTION="SoundFontCombi - MIDI router to mix and split sounds across devices"
HOMEPAGE="https://slackbuilds.org/repository/15.0/audio/sfc/"
SRC_URI="https://ponce.cc/slackware/sources/repo/"${P}".tar.gz"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64 ~x86"

RESTRICT="mirror"

DEPEND="
	media-libs/alsa-lib
	x11-libs/fltk:1=
"
RDEPEND="${DEPEND}"

DOCS=( AUTHORS ChangeLog NEWS README TODO )

src_prepare() {
	default

	# Corrige l'oubli de version "0.17" dans la barre de titre de la fenêtre
	find . -maxdepth 3 -type f \
		-exec sed -i 's/v0.017/v0.018}/g' {} + || die
	eautoreconf
}

src_compile() {
	emake \
	CXX="$(tc-getCXX)" \
	CFLAGS="${CFLAGS}" CXXFLAGS="${CXXFLAGS} $(fltk-config --cxxflags)" \
	LDFLAGS="${LDFLAGS}"
}

src_install() {
	# Si le Makefile supporte DESTDIR et PREFIX=/usr, sinon fallback manuel
	if grep -q "DESTDIR" Makefile src/Makefile 2>/dev/null; then
		emake DESTDIR="${D}" PREFIX="/usr" install
	else
		dobin sfc
	fi

	# Installe uniquement les fichiers de documentation existants
	local doc
	for doc in "${DOCS[@]}"; do
		[[ -f "${doc}" ]] && dodoc "${doc}"
	done
}
