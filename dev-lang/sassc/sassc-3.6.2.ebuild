# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools

DESCRIPTION="A libsass command line driver"
HOMEPAGE="https://github.com/sass/sassc"
SRC_URI="https://github.com/sass/sassc/tarball/66f0ef37e7f0ad3a65d2f481eff09d09408f42d0 -> sassc-3.6.2-66f0ef3.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="*"

RDEPEND=">=dev-libs/libsass-3.6.0:="
DEPEND="${RDEPEND}"

DOCS=( Readme.md )

post_src_unpack() {
	if [ ! -d "${S}" ]; then
		mv "${WORKDIR}"/sass-* "${S}" || die
	fi
}

src_prepare() {
	default
	[[ -f VERSION ]] || echo "${PV}" > VERSION
	eautoreconf
}