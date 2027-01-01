# In openapi/, not in the Makefile: release-please's `exclude-paths` only matches directories, so a
# bump that changes no generated code releases nothing only if this file is in an excluded one.
# renovate: datasource=github-releases depName=solidping/solidping
SOLIDPING_VERSION = v0.81.0
