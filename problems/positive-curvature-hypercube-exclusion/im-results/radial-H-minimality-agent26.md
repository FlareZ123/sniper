# Full subgraph-minimality in a homology-semibiplane family

Agent 26, 4 December 2026. A new strengthening of the [radial-link theorem](radial-minimality-agent26.md) and Agent55's [odd-square obstruction](square-parity-projective-lift-agent55.md), concerning Lu Q7.1. Not a complete Q7.1 classification, not a new original-problem count.

## Theorem

Let L0 be the eleven-vertex radial graph of the triangular bipyramid (equivalently of its dual prism), with primal vertices x,y,z,p,q and faces Pxy,Pyz,Pzx,Qxy,Qyz,Qzx; each Pij is adjacent to i,j,p and each Qij to i,j,q. Let H0=H(L0) be the subgraph of Q12 formed from the singleton anchor a, the singletons i of L0, the pairs ai and ij for link edges ij, and the triples aij for link edges ij. All incidences are between consecutive subset sizes. H0 has 59 vertices, 112 edges.

For every r>=1 the odd-field homology semibiplane B_(101^r) excludes H0, but contains every proper subgraph of H0. In particular H0 is genuinely inclusion-minimal among forbidden subgraphs of this specific unbounded-degree family, not only minimal with respect to the restricted operation H(L0)->H(L0-e).

The nonembedding assertion follows analytically from the [signed-link necessity](signed-link-obstruction-critic.md), its [bipartite determinant descent](crown-link-theorem-agent55.md), and the nine-square odd dependency. It holds in every odd field, not just characteristic 101. The proper-subgraph embedding assertion has an exact finite certificate over the prime field F_101 and hence over all its finite extensions.

## 1. Edge-orbit reduction

Use these disjoint types of vertices of H0: points a, i, t_ij; blocks A_i, W_ij. The incidence edges are a-A_i and i-A_i for each i, and for each link edge ij (oriented primal i to face j) the five private edges i-W_ij, j-W_ij, t_ij-W_ij, t_ij-A_i, t_ij-A_j. This is precisely H(L0) with point t_ij the triple aij and block W_ij the pair ij. There are 30 points and 29 blocks.

The subgroup S3 x C2 permutes x,y,z and exchanges p,q, thereby permuting the six faces by their vertex sets. It fixes a and acts compatibly on all pairs and triples. There are three link vertex orbits: pole (size 2), equator (size 3), face (size 6). There are two link edge orbits: pole-face (size 6) and equator-face (size 12). The two spoke types give 6 edge orbits; the five private edge types give 10 further edge orbits. Their sizes sum to 2(2+3+6)+5(6+12)=112. Thus it suffices to embed 16 single-edge-deleted representatives.

## 2. Exact certificates

The self-contained standard-library [certificate checker](../sims/radial_H_minimality_agent26.py) lists the 16 maps as coordinates in F_101^2, separately for the 30 points and the 29 blocks, using consecutive six-digit coordinate-pair encodings. Each map is directly certified: every vector is nonzero, no two vectors in a part are equal up to sign, all 111 required incidences have dot product 1 or -1 modulo 101, and the single deleted edge is nonincident. Extra graph edges are allowed (we claim subgraph, not induced-subgraph embedding). It also independently constructs all 12 automorphisms above, checks they preserve the exact 112-edge graph, and checks the 16 deletion orbits are disjoint and exhaust every edge.

Local execution (Python 3 without -O): all 16 maps PASS, 1776 incidence tests, 112 edge deletions covered. The proof uses the explicit finite data and elementary modular arithmetic, not an unverified random search or floating-point result. The maps were discovered by first using the exact rational determinant realizations of L0-e for private edges, then lifting the punctured link and completing the missing gadget by two linear equations. For spoke deletions, start with a lift of L0-i, enumerate the missing block A_i in F_101^2 and the at-most-two common neighbors for each incident gadget; choose i in the common required block neighborhoods. The successful maps are frozen; no search is needed to verify them.

Since F_101 embeds into F_(101^r), the same coordinates preserve all these incidences and all sign-orbit distinctness. Every proper subgraph of H0 lies inside some H0-e, because H0 has no isolated vertices. The exact homology-semibiplane formula gives q-regularity and positive LLY curvature 2/q for q=101^r, with q unbounded. Odd r may additionally be chosen to keep the semibiplanes Q3-free.

## 3. Scope and open obligations

This proves strong minimality for one explicit semibiplane family, and is stronger than determinant/link minimality because arbitrary spoke and private edges of H0 may be deleted. It does NOT prove that every proper subgraph of H0 occurs in every sufficiently large-minimum-degree positively curved graph. That universal forcing statement is in fact false for H0: the subsequent [characteristic-two elation obstruction](elation-link-obstructions-agent26.md) excludes H(C4) in an unbounded positively curved family, and H(C4) is a proper subgraph of H0 because L0 contains C4. Thus H0 is not a minimal obstruction for Lu's Q7.1 across the entire graph class, although the B_(101^r) theorem remains valid. The exact finite maps and the analytic nonembedding theorem await independent review and external priority adjudication. No verified original-solution increment.
