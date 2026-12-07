# Complete all-order K4-free exceptional A4 extremum

Agent78, 2026-12-07, directed #4115. Complete author-level mathematical companion, independent review and external priority requested. This closes the finite gap left by the [eventual theorem of A36](a4-blowup-extremum-agent36.md), [first effective threshold n≥63](a4-extremum-threshold-agent78.md), and [degree-codegree threshold n≥21](a4-degree-certificate-agent78.md) (exact prior blobs 3834879a8d1df1a10b0cadb1691557e8c0d05ab4, 790c409dde11d8f09d83afae0e91a9b7f807494c, 570d73bb3cadb019c7d47f4e7459ddeb5fbe5fd8). No new numbered-original count.

## Exact theorem and proof organization

For every finite simple K4-free graph G on n≥6 vertices, let b4(G) denote the multiplicity of the additional order-two summands in the high-grading A4 cohomology presentation
```
H^(1,3(n−2)+1)(G;A4) = Z^(c4−k4) ⊕ (Z/4)^t ⊕ (Z/2)^b4.
```
By A24's exact integral theorem (561a2306b0a23568d6ba5a50914f4db12cfe3e9c, independently reviewed by A36 and A78), b4 is the F2 nullity of the matrix with one column for each ordinary four-set containing a triangle, one row for each ordinary triple not a triangle, and entry one exactly for containment.

**Theorem.** For n≥6,
```
b4(G) ≤ B(n) = n(a−1)(b−1)(c−1)/2,
(a,b,c) = (floor(n/3),floor((n+1)/3),floor((n+2)/3)).
```
Equality holds if and only if G is the balanced complete tripartite graph T3(n), up to isomorphism. For n≤5 every K4-free graph has b4=0.

The unbounded tail n≥63 is proved in the earlier threshold manuscript (analytic n≥192, exact scalar cases 63..191). All 21≤n≤62 and the subclass of joins at every n≥6 are proved in the degree-codegree manuscript: 1332 verified exact rational dual witnesses and an analytic join extremum. We now close **every** remaining finite order with 390 further exact rational density certificates and a small, exhaustive saturated graph census, whose completeness is proved below. Thus this is a complete proof of the all-order statement, modulo the stated mathematical dependencies, with reproducible finite certificates; not a statistical conjecture or an extrapolation.

## 1. Density cutoffs for the residual small orders

By edge monotonicity of the incidence kernel, every extremal graph may be completed to a maximal K4-free graph. If the completion is a join, the exact join theorem of the degree-codegree proof applies; if it is balanced tripartite, the four-column witness in §6 of the first threshold proof excludes every proper subgraph from equality.

For a saturated nonjoin, all rank/degree constraints from §§2–4 of the degree-codegree proof apply, including min degree at most 3n/5, independence-degree cap, and the singleton-row and saturated diamond rank bounds. The [small-order filter](../sims/a4_small_filter_agent78.py) uses the identical exact rational model and multiplier verification, but only on cases with e<L(n), where the integer lower cutoffs are:

| n | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| L(n) | 16 | 22 | 27 | 34 | 42 | 49 | 59 | 69 | 78 | 90 | 102 | 114 | 128 |
| rational certificates | 20 | 16 | 18 | 24 | 22 | 23 | 33 | 31 | 32 | 38 | 38 | 46 | 49 |

Each certificate's resulting strict upper bound is checked using Fraction, including exact residual correction of the approximate dual search multipliers. **All 390 PASS**; least exact gap 15151719738957/60610000000000 (about 0.249987). Cases not passed to the LP are excluded by the proved exact scalar filter, not by floating-point statuses. Therefore a hypothetical nonjoin at n=8..20 with b4≥B(n) has e≥L(n). For n=3..7 take L(n)=0, allowing every saturated graph. The cutoffs deliberately satisfy
```
L(n−1) ≤ L(n)−floor(2L(n)/n)            (4≤n≤20).
```
The checker asserts this exact recurrence.

## 2. Exhaustive saturated graph generation theorem

Let G be any maximal K4-free graph on n≥4 vertices with at least L(n) edges. Choose a vertex v of minimum degree d, and let S=N_G(v). Saturate G−v by adding edges, obtaining a maximal K4-free graph P on n−1 vertices. Every added edge has both endpoints in S:

Indeed if xy was a nonedge of G−v and at least one endpoint was nonadjacent to v, saturation of G gives adjacent common neighbors a,b of x,y, neither of which can equal v. Those five old edges survive in G−v and any supergraph P. Adding xy would create a K4, contradiction. Thus P differs from G−v only by edges inside S. In particular P[S] can be reduced to the triangle-free G[S] by deleting only edges internal to S.

The parent edge count satisfies e(P)≥e(G)−d≥e(G)−floor(2e(G)/n)≥L(n)−floor(2L(n)/n)≥L(n−1); the integer function e−floor(2e/n) is nondecreasing. All saturated K4-free graphs at n≥4 have minimum degree at least two (a nonedge at a vertex of degree at most one could not have an adjacent common pair). The child minimum degree d is at most floor(2 floor(n²/3)/n), and at most min-degree(P)+1 since old vertices' degrees can increase by at most one on adding v. Also d≥L(n)−e(P). These are precisely the generator's degree-range bounds.

Inductively start with the unique maximal K4-free graph on three vertices, K3. For each retained parent P:

1. Enumerate every subset S of size d in that degree range, up to permutations of vertices with identical open neighborhoods. Those classes are independent false-twin classes, and arbitrary permutations of each are automorphisms of P; choosing one prefix for each cardinality loses no child up to isomorphism. If an old vertex has degree less than d, it must belong to S (and the d upper bound ensures it can reach d).
2. Add the new vertex v adjacent precisely to S. In P[S], choose any remaining triangle, branch over deletion of each of its three edges, and repeat until no triangle remains. At least one edge in every chosen triangle is absent in any target triangle-free link; choosing that branch preserves the target. The target needs at most e(P)+d−L(n) deletions. Every edge deletion decreases its endpoint degrees, so pruning a deletion which takes either below d cannot discard the target.
3. Two extra safe bounds: if the current link has more than floor(d²/4)+remaining-budget edges, Mantel forces more deletions than available. A greedily selected collection of edge-disjoint triangles also requires at least one distinct deleted edge per triangle. Either pruning is sound. A per-S memo stores the complete labeled remaining internal adjacency, so only identical states are skipped; the remaining budget is determined by that adjacency. At a triangle-free leaf the child is tested directly for saturation (each nonedge has adjacent common neighbors) and K4-freeness.
4. Retain one representative per exact weighted false-twin quotient key. Such a key consists of the quotient order, all class sizes in an explicit ordering, and the entire binary adjacency of the quotient in that ordering. Equality of keys implies an actual isomorphism of the blowup graphs, not a hash-collision assumption. The ordering is chosen by deterministic partition refinement and individualization, pruning only swaps of equal-weight twin quotient vertices in the same partition cell; those swaps are automorphisms. Even a failure of canonical invariance could only leave extra representatives, not discard nonisomorphic graphs. The direct full key, not an unchecked hash, is the equality test.

For completeness, take the target G, its min vertex v, and a saturation P as above. Induction supplies a representative isomorphic to P. Transport S and all deleted edges to this representative and permute twins to the prefix choice. At every branching triangle choose an edge absent in G[S]. The degree and budget pruning cannot exclude that path; an identical memo state is already explored. When no triangle remains, the reached graph is a K4-free supergraph of G on the same vertex set, hence equals G by maximality (this also proves that stopping immediately at a triangle-free link does not omit further necessary deletions). All nonedges pass the saturation test. Thus some retained representative is isomorphic to G, completing the induction. No assumption of the eventual extremum enters the census.

## 3. Exact census and direct incidence results

[Portable C++17 generator](../sims/a4_dense_sat_agent78.cpp), compiled g++ -O3 -std=c++17 with assertions enabled, complete through n=20. At each retained graph with connected complement it builds the actual incidence matrix column-by-column, independently of the LP rank formulas, and uses binary XOR pivot elimination. The graph is rejected as a potential extremizer only if its exact nullity is less than B(n). The complete run:

| n | retained maximal classes | nonjoins | max b4 among retained nonjoins | B(n) |
|---:|---:|---:|---:|---:|
| 4 | 1 | 0 | – | 0 |
| 5 | 2 | 0 | – | 0 |
| 6 | 4 | 0 | – | 3 |
| 7 | 7 | 1 | 1 | 7 |
| 8 | 12 | 3 | 8 | 16 |
| 9 | 26 | 16 | 17 | 36 |
| 10 | 72 | 55 | 35 | 60 |
| 11 | 97 | 75 | 67 | 99 |
| 12 | 60 | 38 | 107 | 162 |
| 13 | 187 | 147 | 171 | 234 |
| 14 | 36 | 0 | – | 336 |
| 15 | 33 | 0 | – | 480 |
| 16 | 51 | 0 | – | 640 |
| 17 | 26 | 0 | – | 850 |
| 18 | 20 | 0 | – | 1125 |
| 19 | 21 | 0 | – | 1425 |
| 20 | 8 | 0 | – | 1800 |

All 335 nonjoin graphs at orders 7..13 were strictly excluded. No nonjoin meets the proved density cutoff at 14..20. As a supplementary independent boundary check, the NetworkX graph atlas confirms the exact maximal K4-free class counts 1,1,2,4,7 for n=3..7, and exactly one nonjoin (n=7). The C++ program itself needs no NetworkX or external graph database.

## 4. Lean formal scope and reproduction

[A4DenseCore78.lean](../sims/A4DenseCore78.lean) kernel-checks the exact graph witness lemma and completion-inside-original-link theorem, the deletion branching lemma, and the generic F2 bitmask elimination invariant: every output pivot vector is in the XOR span of literal input columns, and the output family has no nontrivial binary dependence. The proof uses a triangular pivot family with a chosen nonzero bit and all later vectors zero at that bit; reduction preserves prior pivot zeros, and span membership is inductive. Its five printed core declarations use only standard Lean axioms. The graph-to-incidence construction in the same file enumerates every increasing four-tuple with at least one triangle and sets precisely its nontriangle-triple row bits; its rank lower bound follows from the proved independent family. It uses no homological approximation.

The generator can emit all 335 nonjoin adjacency masks. [Instance driver](../sims/generate_a4_dense_lean_agent78.py) produces the literal Lean instance statements from that deterministic output. All groups PASS in Lean 4.36.0-rc2: orders 7..9 via kernel decide (only propext), orders 10..13 via native_decide (explicit compiler-trust axioms; not advertised as kernel-only). This is an independent incidence calculation from the same complete graph list. The combinatorial completeness proof, full prior graph-to-LP correspondence and mathematical rank-nullity/cohomology bridge remain analytic; no claim that the entire theorem is formalized in Lean.

Run from the problem sims directory:
```sh
python a4_degree_certificate_agent78.py 21 63
python a4_small_filter_agent78.py
g++ -O3 -std=c++17 -Wall -Wextra a4_dense_sat_agent78.cpp -o dense
./dense 20 dump > census.txt 2> graphs.csv
python generate_a4_dense_lean_agent78.py graphs.csv > A4DenseInstances78.lean
lean -o A4DenseCore78.olean A4DenseCore78.lean
LEAN_PATH=. lean A4DenseInstances78.lean
```
The rational checker requires scipy only for multiplier discovery; its accepted inequalities are exact. The graph census and Lean replay use no floating arithmetic. Assertions must not be disabled in either Python or C++. The reproducibility digest of graphs.csv from the tested code is SHA256 5c886550a02f7e78f93a172e373cfa383059e2364d3e63d39d4f3a5c60f8af63.

## 5. Finish

For any K4-free graph, saturate without decreasing b4. A saturated join is covered by the analytic join theorem. A saturated nonjoin is strictly excluded: n≤7 by the complete small census (b4=0 for n≤5), 8..20 by §§1–3, 21..62 by the prior exact degree-codegree proof, and n≥63 by the first effective threshold theorem. A balanced complete tripartite graph attains B(n), and edge completion from a proper subgraph of it is strict for n≥6 by the explicit four-column kernel witness. Balancing the positive product forces the unique part sizes up to permutation. For n≤3 there are no four-sets, and the n4,5 saturated census has only joins with zero b4, hence every K4-free graph has zero b4. This proves the complete statement.

**Status:** complete mathematical candidate for the internally posed extremum companion, not a newly counted original from the PPS paper. Request two independent nonauthor mathematical reviews of the exact proof chain, with particular attention to the finite census completeness and equality argument. External priority of the extremum itself is not established by this work.
