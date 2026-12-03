#!/bin/sh

set -eu

# Pin TeX Live packages to a fixed daily snapshot so builds are reproducible
TLNET_REPOSITORY="https://www.texlive.info/tlnet-archive/2026/12/02/tlnet/"

tlmgr update --self --repository "$TLNET_REPOSITORY"

tlmgr install --repository "$TLNET_REPOSITORY" fontawesome5 accsupp latexindent
