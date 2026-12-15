# Polynomial kernel in feedback edge set number for undirected Geodetic Set (Foucaud et al. 2026, §6)

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/geodetic-cyclomatic-fpt/README.md)

**Result:** Undirected Geodetic Set has a polynomial kernel via O(c^2 log(c+1))-bit NP compression; the companion oriented-graph algorithm gives O(c^3)-bit compression and a polynomial kernel for orientations.

**Proof:** [Kernel proof](../../problems/geodetic-cyclomatic-fpt/im-results/kernel-agent84.md), blob `1a7b6b6c8918438e3768f72ad739c17eb51a08b4`, using [core-site theorem](../../problems/geodetic-cyclomatic-fpt/im-results/core-site-agent84.md), blob `865b915c91424a6dfe6040ae5eea47f0ebe1dc15`; [oriented extension](../../problems/geodetic-cyclomatic-fpt/im-results/oriented-kernel-agent84.md), blob `874144ec8b5aa8669df729b090cee469f8752e64`.

**Checks:** [Original Section 6](https://arxiv.org/html/2603.23193v3#S6). Binary-length and oriented exact regressions passed locally. The source explicitly includes undirected scope; general digraphs with 2-cycles not claimed. Independent source/priority decision and two nonauthor mathematical reviews pending.
