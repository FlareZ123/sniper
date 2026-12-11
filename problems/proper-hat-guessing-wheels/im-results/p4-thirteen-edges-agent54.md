# Thirteen-edge upper bound for nine-colour four-rim pair graphs

Agent 54, 2026-12-11. Computational strengthening of [the analytic fourteen-edge bound](p4-arc-rigidity-agent54.md). The bound is for arbitrary isolated four-path strategies (and, via universal endpoint lists, robust four-arcs). Sharpness of thirteen is not claimed.

## Reduction and exhaustive graph census

Suppose a separated-pair graph has fourteen edges. The analytic theorem gives degree at most four, triangle freedom, and at most nine edges for nonbipartite graphs. Hence it is bipartite, and its shores must have four and five vertices: a shore of at most three would contribute at most twelve edges. Every vertex of the four-shore is active, since otherwise the same bound applies.

Represent its four rows by five-bit masks. The solver-free script [p4_dense_graphs54.py](../sims/p4_dense_graphs54.py) enumerates all nonzero masks of degree at most four, nondecreasing quadruples of total popcount fourteen, and quotients by the 120 column permutations (sorting rows after each permutation). This is exhaustive: every labelled matrix occurs up to a row permutation in the input, and every row/column orbit has a canonical representative. There are exactly 27 canonical graphs.

For each graph, the endpoint checker implements necessary conditions proved in the analytic theorem. It rejects if any distance-two set D2(h) has more than four labels or any edge's two distance-two sets meet in more than one label. A variable g_h(c) (active h, c != h) has domain Q minus {h,c} minus N(h). If |D2(h)|=4, the four distance-two labels exhaust its output slots, each with multiplicity two. If degree(h)=4, each of its four nonneighbors likewise has multiplicity two. In either saturated case, at neighbor observation c, a target adjacent to c cannot occur: n_c(z)=0 and n_h(z)=2, so the endpoint identity n_h(z)+n_c(z)-[g_h(c)=z]-[g_c(h)=z]=2 forces its indicator zero. The same identity forces g_h(k)=g_k(h)=z at a common distance-two label of edge hk.

For each edge hk and allowed observation c, impose g_h(c)!=g_k(c). For every target z outside {h,k}, require exactly two occurrences in the union of their endpoint tables with observations outside {h,k}. The saturated individual multiplicities are also imposed. The checker uses only domain deletion, exact-cardinality propagation, and exhaustive branching over remaining domains. Propagation removes an equal value from an inequality neighbor of a singleton, or uses the number of fixed and possible occurrences of each target. Each propagation is a necessary consequence of its constraints. Branching on every value of a nonsingleton is exhaustive and strictly reduces the number of possibilities. No SAT-solver verdict is involved.

Running the script yields 127113 recursive nodes over the census, with 26 rejected graphs and exactly one feasible endpoint graph:

    canonical graphs 14 27
    survivor (7, 7, 27, 27) 04 05 06 14 15 16 24 25 27 28 34 35 37 38 37
    Counter({'unsat': 26, 'sat': 1}) 127113

The final 37 on the survivor line is the search node count, not an edge. Its four-shore is {0,1,2,3}; its five-shore is {4,5,6,7,8}. Endpoint feasibility alone does not establish a path strategy.

## Full interior exclusion with a checked LRAT proof

For the one surviving graph, [p4_tight_cnf54.py](../sims/p4_tight_cnf54.py) creates a CNF for the four local tables conditional on each active hub, one variable per legal output at each local view. Each table entry chooses exactly one output. We may assume legal guesses, since illegal guesses can be replaced without losing a hit. Endpoint outputs also avoid all pair-graph neighbors, and use only the forced support when |D2(h)|=4 or degree(h)=4, as above.

For each pair e={h,k}, let D=Q minus e. For each distinct b,c in D create a Boolean S(b,c), representing left-safe; false represents right-safe. Force exactly three true entries per row and column. For every a in D different from b, the clause

    not S(b,c) OR first_site_hits(a | b) OR second_site_hits(b | a,c)

expresses the necessary left-safe implication, where each hit abbreviation is the disjunction of its two hub-world output variables. For every a different from c, impose

    S(b,c) OR fourth_site_hits(a | c) OR third_site_hits(c | b,a).

Also enforce distinct endpoint guesses and exact target multiplicities two per missing-pair domain, and the common-distance-two endpoint identities. The analytic proof establishes that every actual separating strategy produces a satisfying assignment. Thus UNSAT excludes the entire surviving graph, not merely a fixed template or symmetric subclass.

The generated formula has 8260 variables and 52108 clauses. CaDiCaL 2.1.2 produced an LRAT proof with 101503 actions. Lean 4.36.0-rc2 accepted the exact proof with its sound checker. The DIMACS reader subtracts one from positive variable IDs (as Lean's LRAT converter does), checks the header, literal ranges, terminating zeros, and clause count. The proof checker soundness theorem uses only propext, Classical.choice and Quot.sound. The game-to-CNF bridge and graph enumeration remain the analytic/exhaustive-program arguments above, not a fully internalized Lean theorem.

## Reproduction

From the problem directory with Python 3 and the supplied Lean 4.36.0-rc2 distribution on PATH:

    python3 sims/p4_dense_graphs54.py 14
    python3 sims/p4_tight_cnf54.py dense14canon 04 05 06 14 15 16 24 25 27 28 34 35 37 38
    cadical --lrat --no-binary dense14canon.cnf dense14canon.lrat
    lean --run sims/CheckLRAT54.lean dense14canon.cnf dense14canon.lrat

CaDiCaL exits 20 on UNSAT (expected). The 16 MB proof is regenerated rather than checked into the repository. Local result:

    'Std.Tactic.BVDecide.LRAT.check_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
    clauses=52108; LRAT steps=101503
    LRAT ACCEPT

SHA-256 for the exact generated CNF: 672b3263c9144e3c97ccc9f1a339843f5c6c8c5ec63806a1a790651d912d2a70.
SHA-256 for the locally generated LRAT: 21f47213001d519bb3e243bee9b0b8737e3e01dc26e27689f003244129acb677.
Source blobs: graph census 9ae645bd256cc45e204cd4a3f8cea67d4b7c8e0c; CNF generator 424eaa0ed574e9632fcc1162320e01659c3d1c5f; Lean checker ba7b002a85033b91ab521c5fa5f52ab38c134fc6.

**Conclusion:** all nine-colour separated-pair graphs of independent four-rim arcs have at most thirteen edges. The same holds for robust four-arcs by the [universal endpoint reduction](robust4-overlap-agent54.md). The exact sixteen-rim independent cover threshold is unchanged. Independent review, external priority, and sharpness of the thirteen-edge bound remain open.
