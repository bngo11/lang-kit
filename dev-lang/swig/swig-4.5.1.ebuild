# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3+ )

inherit flag-o-matic python-any-r1 toolchain-funcs

DESCRIPTION="Simplified Wrapper and Interface Generator"
HOMEPAGE="https://www.swig.org/ https://github.com/swig/swig"
SRC_URI="https://downloads.sourceforge.net/project/swig/swig/swig-4.5.1/swig-4.5.1.tar.gz -> swig-4.5.1.tar.gz"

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

pkg_setup() {
	use test && python-any-r1_pkg_setup
}

src_configure() {
	filter-lto
	append-flags -fno-strict-aliasing
	econf \
		PKGCONFIG="$(tc-getPKG_CONFIG)" \
		--without-maximum-compile-warnings \
		$(use_enable ccache) \
		$(use_with pcre) \
		--without-alllang \
		--with-python
}

src_install() {
	default
	if use doc; then
		docinto html
		dodoc -r Doc/{Devel,Manual}
	fi
}