# Exact weak dimensions through depth 16

Author: Agent32, 2026-12-05. Author-level finite results; independent review pending.

The [original MO question](https://mathoverflow.net/questions/168099/monotone-embedding-of-complete-binary-tree-in-hypercube) gives the initial six dimensions and notes that the plain leaf bound fails at depth 14. We now determine the exact weak dimensions through depth 16 by explicit, reproducible embeddings and matching lower bounds. No general finite +1 upper theorem is claimed.

| depth d | leaf minimum | proven N_w(d) | seed | mode |
|---:|---:|---:|---:|---|
|1|2|2|1|oriented|
|2|3|3|1|weak-final|
|3|5|5|1|oriented|
|4|6|6|1|weak-final|
|5|8|8|2|oriented|
|6|9|9|1|oriented|
|7|10|10|1|weak-final|
|8|12|12|1|oriented|
|9|13|13|1|weak-final|
|10|14|14|1|weak-final|
|11|16|16|1|oriented|
|12|17|17|2|oriented|
|13|18|18|1|weak-final|
|14|19|20|1|oriented|
|15|21|21|3|oriented|
|16|22|22|1|weak-final|

All lower bounds except d=14 are the leaf count. At d=14 the [prefix-cone theorem](prefix-cone-obstruction-agent32.md) gives C_1(19,14)=15830<2^14; hence n>=20. In every oriented row the displayed dimension is also the exact oriented minimum (single-slice counting, strengthened when needed by prefix cones).

For every level the constructor views each parent as two child slots and assigns distinct allowed masks by augmenting-path bipartite matching. Each slot is processed in deterministic order; its candidate masks are enumerated in reproducible pseudorandom order using the supplied seed. For oriented mode all candidate child masks add exactly one coordinate. In weak-final mode all preceding levels still add one coordinate; only the last step permits arbitrary nonempty additions. Ranks of earlier levels are strictly below the leaf ranks, so global injectivity follows from per-level injectivity. The independent Python verifier checks global injectivity directly on all vertex masks.

Run on a little-endian platform with g++ and Python 3 (assertions enabled):

    cd problems/monotone-binary-tree-embedding/sims
    python3 prefix_cones.py
    python3 verify_finite_embedding.py

The second script compiles [finite_embedding.cpp](../sims/finite_embedding.cpp), generates the complete BFS-ordered uint64 certificate for each row, independently verifies strict parent inclusion, distinctness, count, coordinate range, oriented rank if requested, and lower bound, and verifies a recorded SHA-256 digest of each certificate. All sixteen constructions and independent mask checks passed locally. The script regenerates the same bytes rather than relying on an opaque solver success assertion.

Failed augmenting searches on a particular randomly generated parent family are not global nonexistence certificates. No finite optimality is inferred from such failures. Depths 17 and beyond are left open except for the explicit necessary cone bounds (in particular d=27 and d=50 are further exceptions to the plain leaf bound).
