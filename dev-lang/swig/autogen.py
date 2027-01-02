#!/usr/bin/env python3
import re
from packaging import version


async def generate(hub, **pkginfo):
	tags = await hub.pkgtools.fetch.get_page(
		"https://api.github.com/repos/swig/swig/tags?per_page=20",
		is_json=True,
	)
	stable = []
	for t in tags:
		m = re.fullmatch(r"v(\d+\.\d+\.\d+)", t.get("name", ""))
		if m:
			stable.append(m.group(1))
	if not stable:
		raise hub.pkgtools.ebuild.BreezyError("No stable swig tags found")
	latest = max(stable, key=version.parse)
	url = f"https://downloads.sourceforge.net/project/swig/swig/swig-{latest}/swig-{latest}.tar.gz"
	ebuild = hub.pkgtools.ebuild.BreezyBuild(
		**pkginfo,
		version=latest,
		artifacts=[hub.pkgtools.ebuild.Artifact(url=url)],
	)
	ebuild.push()
