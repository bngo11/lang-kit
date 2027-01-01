# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3+ )

inherit autotools flag-o-matic python-any-r1 toolchain-funcs

DESCRIPTION="Simplified Wrapper and Interface Generator"
HOMEPAGE="https://www.swig.org/ https://github.com/swig/swig"
SRC_URI="https://github.com/swig/swig/tarball/88649f559942c29a228fa783dd01581e217bcb20 -> swig-4.5.1-88649f5.tar.gz"

LICENSE="GPL-3+ BSD BSD-2"
SLOT="0"
KEYWORDS="*"
IUSE="ccache doc +pcre test"
RESTRICT="!test? ( test )"

RDEPEND="
	pcre? ( dev-libs/libpcre2:= )
	ccache? ( sys-libs/zlib:= )
"
DEPEND="${RDEPEND}"
BDEPEND="
	sys-devel/bison
	virtual/pkgconfig
	test? ( ${PYTHON_DEPS} )
"

DOCS=( ANNOUNCE CHANGES CHANGES.current README TODO )

post_src_unpack() {
	if [ ! -d "${S}" ]; then
		mv "${WORKDIR}"/swig-* "${S}" || die
	fi
}

pkg_setup() {
	use test && python-any-r1_pkg_setup
}

src_prepare() {
	default
	eautoreconf
}

src_configure() {
	filter-lto
	append-flags -fno-strict-aliasing
	econf 		PKGCONFIG="$(tc-getPKG_CONFIG)" 		--without-maximum-compile-warnings 		$(use_enable ccache) 		$(use_with pcre) 		--without-alllang
}

src_install() {
	default
	if use doc; then
		docinto html
		dodoc -r Doc/{Devel,Manual}
	fi
}