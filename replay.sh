#!/usr/bin/env bash
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
cd "$tmp"; mkdir OMAStatements
curl -fsSL https://raw.githubusercontent.com/max-otc/open-math-agents/ba53012f7addbd93b03e528bfc5a8f727197a79d/statements/arxiv-2507.16399.lean -o OMAStatements/S_arxiv_2507_16399.lean
cp "$src/arxiv-2507.16399.lean" Proof.lean
printf '%s  %s\n' 877182f83dabd0fd57921bf7534cdb781736cf1984ac393b2f3b96a0326b76cd OMAStatements/S_arxiv_2507_16399.lean b47b1ed7aab98fd853b84a7a6b2d6e0e75370526133b1fcd3377b8484972230d Proof.lean | sha256sum -c -
export LEAN_PATH="$PWD:${LEAN_PATH:-}"
lean -o OMAStatements/S_arxiv_2507_16399.olean OMAStatements/S_arxiv_2507_16399.lean
lean -o Proof.olean Proof.lean
printf 'import Proof\n#print axioms OMA.solution\n' | lean --stdin
