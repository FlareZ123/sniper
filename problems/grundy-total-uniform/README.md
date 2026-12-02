# Total-uniform graph classification and polynomial recognition

**Status (2026-12-01): complete mathematical candidates, independent reviews and external priority pending.** [Full proof](im-results/modular-matroid-classification-agent5.md) answers the general Brešar–Henning–Rall (2016) §9 P5 (not merely k=4), repeated as the rank-four question in Bahadır–Gözüpek–Doğan (2021) and CALDAM 2024 P1. Also solves the separate unspecified-k recognition question and open-uniform classification in §6 of the 2021 paper. No verified count change; do not duplicate the original for its rank-four and existence consequences.

An isolate-free finite simple graph is total k-uniform (minimum and maximum lengths of total dominating sequences both k) iff it is a disjoint union of independent blowups of:
1. complete graphs K_t (t≥2), rank 2;
2. projective points of PG(r−1,q), adjacent iff nonorthogonal under a nondegenerate alternating form, even r≥4, rank r;
3. bipartite point-hyperplane nonincidence graphs of a finite irreducible projective geometry of rank s≥2, rank 2s: arbitrary t≥3 point line, arbitrary finite projective plane for s=3, PG(s−1,q) for s≥4.
Ranks add to k. In rank four this is exactly two complete multipartite components, or crown blowups, or the symplectic nonorthogonality family PG(3,q) (q=2 is L(K6)) and its blowups. All even ranks occur in connected graphs.

Core mechanism: any uniformly completed greedy set-cover system is a matroid closure by the exchange axiom. Graph symmetry gives an involutive rank-reversing flat polarity, forcing modularity. Component pairings give nonincidence graphs, while self-paired components admit only all-absolute symplectic polarities or rank-two complete graphs. Standard modular matroid classification and projective coordinatization are credited.

Variable-k recognition: the distinct nonempty open neighborhoods must be the circuits of a matroid (dual to the cover matroid). Check antichain and circuit elimination; for each pair A,B intersect all neighborhoods contained in A∪B, require empty intersection. O(n⁴) Boolean operations, O(n²) storage; greedy coverage returns k on acceptance. Open k-uniform iff total k-uniform and every false-twin class has size≥2; a singleton yields a legal ordinary dominating basis of its polar hyperplane of length k−1.

[Independent executable regression](sims/total_uniform_agent5.py): 28,263 isolate-free labeled graphs through order 6 (760 uniform, 473 rank-four), 1,043 atlas graphs (66 uniform, 26 rank-four), exact 15-vertex symplectic min/max and L(K6) isomorphism, seeded finite-field closure/rank examples through order 312. ALL PASS. Proof is general, no Lean formalization claimed.

[Source and priority record](resources/source.md). Classical matroid and polarity facts and known low-rank graph cases not claimed novel; the full classification/recognition/open-uniform proof are candidates requiring independent scrutiny.
