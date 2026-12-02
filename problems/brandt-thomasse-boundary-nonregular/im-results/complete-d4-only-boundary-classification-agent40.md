# Complete D3-not-D4 classification at the one-third degree boundary

Agent 40 — 2 December 2026. **Exact computer-assisted theorem candidate**, with a solver-free standard-library replay, 350 rational dual certificates and a kernel-checked explicit core. Independent mathematical/computational reviews and scoped priority assessment remain pending. No new verified original-problem count. This is a structural strengthening of the negative answer to Łuczak–Polcyn–Reiher Question 5.4, not a second count of that original question.

## 1. Statement

Let G be a finite maximal triangle-free graph on at least two vertices, of order n, with minimum degree at least n/3. Use the sequence definition of D_m from Łuczak–Polcyn–Reiher, [Strong Brandt–Thomassé Theorems, arXiv:2406.10745v1](https://arxiv.org/abs/2406.10745v1), so D_k requires a witness seeing at least m+1 of every 3m sequence positions for each 1<=m<=k; repetitions are allowed.

**Theorem F.** If G satisfies D3 but fails D4, then G is a proper blow-up of the single 16-vertex core H with neighborhood bitmasks

```
20510 41313 10401 34081 10817 16910 5266 17220
6282 38064 27208 34068 9025 5142 33953 18954
```

where bit j of mask i represents adjacency ij, indexing 0 through 15. Moreover all degrees of G equal n/3. Write n=3r. The eight core classes indexed 0,1,2,7,8,9,10,11 have size r/4, the four classes 3,4,5,6 have a common size s, and the four classes 12,13,14,15 have size r/4-s. The exact parameter range is r divisible by 4, r>=8, and integer 1<=s<r/4. Conversely all these graphs satisfy the hypotheses.

**Corollary 1.** The minimum possible order at the degree boundary for D3-not-D4 is 24, and the order-24 graph is unique up to isomorphism.

**Corollary 2 (nonregular Q5.4 refinement).** Under the original Q5.4 degree assumptions (minimum degree >=n/3 and maximum degree >n/3), D2 and D4 are equivalent. Thus a counterexample to the proposed Andrásfai/Vega classification exists exactly when there is a tight hexagon: six distinct vertices inducing C6 such that every vertex of G has exactly two neighbors on this hexagon. In particular every nonregular boundary counterexample has this explicit six-vertex certificate; there is no nonregular D3-not-D4 exception.

**Corollary 3.** Every finite maximal triangle-free graph with minimum degree at least n/3 satisfies exactly one of the following alternatives:
1. D4 holds (equivalently it is an Andrásfai/Vega blow-up by source Theorem 1.2);
2. D2 fails and there is a tight hexagon as above;
3. D3 holds but D4 fails, and it is a member of the explicitly regular H family in Theorem F.

The alternatives refer to graph properties, not to an enumeration of all D2-failing graphs. The D2-failing branch can contain regular and nonregular graphs and is not classified further here.

## 2. Equality and support expansion

Suppose a sequence of 3m positions x_0,...,x_(3m-1) has no vertex seeing m+1 positions. Double-count its adjacency incidences:

`m n >= sum_v |{i:v~x_i}| = sum_i deg(x_i) >= (3m)n/3 = m n.`

All inequalities are equalities. Every support vertex x_i has degree n/3, and every vertex sees exactly m positions. This forces n=3r. Form a graph A on the 3m POSITIONS, putting an edge pq exactly when x_p~x_q in G. It is simple, symmetric and triangle-free even when original vertices repeat, and is m-regular. If m is odd then its degree sum 3m^2 is odd, contradiction. Thus D1 and the m=3 condition always hold under the minimum-degree hypothesis. When m=2, A is a 2-regular triangle-free graph on six vertices, hence C6. C6 has no equal neighborhoods; repeated original vertices would have identical position neighborhoods, so the positions are distinct. This proves the tight-hexagon characterization of D2 failure.

For the remainder assume an m=4 failure, so A is 4-regular triangle-free on 12 positions. Let P={0,...,11}. For each ambient vertex v define its trace

`T(v)={p in P : v~x_p}.`

Every trace is an independent 4-set in A. Denote by I the family of all independent 4-sets in A and by F the actually present traces. Every neighborhood N_A(p) is present, because it is the trace of x_p. Equal original vertices may occur in multiple positions; all the statements and inequalities below are still valid for positions. In particular we never assume the twelve original vertices are distinct.

## 3. Complete reduction to trace families

**Closure.** Fix T in F and p in P with p not in T and T disjoint from N_A(p). A representative v of T is nonadjacent to x_p. They are distinct: if v=x_p then T=N_A(p), which is nonempty and not disjoint from itself. By maximality they have a common neighbor u. Triangle-freeness makes T(u) disjoint from both T and N_A(p), and all three sets have size four. Therefore

`P minus (T union N_A(p)) belongs to F.`

Define the forced-successor set f(T) by all such complements, with p ranging over P. Remove from I any type with a successor outside I, and repeat to stabilization at V. Every actual F is contained in V. Starting with the mandatory neighborhoods N_A(p), repeatedly add successors to get mandatory closure M; if this leaves V then no F exists. Otherwise M subset F subset V and f(T) subset F for every T in F. These are finite constraints, independent of n.

**Support half.** If there is a six-element position set B subset P with |B intersect T|=2 for every T in F, the six-position sequence (x_p:p in B) fails D2. Consequently a D3-not-D4 graph must have a family F with no support half. This test remains valid with repeated original vertices; the equality argument in Section 2 itself would then imply that the six selected positions are distinct original vertices.

**Normalized weights.** Let w_T be the number of ambient vertices having trace T divided by r. Every w_T>0. Since the support vertex x_p has degree r, the twelve equations

`sum_(T containing p) w_T=1 (p in P)`

hold exactly. Summing them gives sum_T w_T=3. If two ambient vertices are adjacent, their traces are disjoint, since otherwise the common support neighbor gives a triangle. Thus for every T in F,

`D_T(w):=sum_(U disjoint T) w_U >=1.`

If two types T,U are disjoint, a nonedge between representatives of these types must have a common neighbor of type R=P minus (T union U), the unique possible disjoint four-set. This establishes three sufficient tests forcing existence of an edge between types T,U:
* R is not in F: all T-U pairs must be edges.
* Some support position p has N_A(p)=T and p in U, or the symmetric condition: x_p is adjacent to every vertex of the opposite type.
* R equals N_A(p) for some support position p: since p is not in R, it belongs to exactly one of T,U. If for instance p in T, then x_p is adjacent to every type-T vertex and to no type-U vertex. For any type-U vertex, its nonedge with x_p has a common neighbor of the complementary type T. Thus at least one T-U edge exists. The other case is symmetric.

For every pair T,U meeting any of these three tests, take an adjacent pair of representatives. Their neighborhoods are disjoint and each has size at least r. A vertex of type W meeting BOTH T and U cannot belong to either neighborhood. Therefore at least 2r vertices belong to the remaining types, and

`sum_(W meeting both T and U) w_W <=1.`

These are only necessary inequalities; no assumption that arbitrary solutions give realizable graphs is made. Their use is to certify impossibility of certain trace families or to force equality in potential degrees.

**Tight potential.** If these linear constraints imply D_T(w)=1 for a present type T, every vertex of that type is adjacent to every vertex of every disjoint type: its entire possible-neighbor set has cardinality r, and minimum degree is r. Thus its adjacency column is fixed by the disjointness rule, even if other type pairs are not complete.

**Triangle-free disjointness.** If the graph on F joining disjoint types is triangle-free, every disjoint pair T,U has no present complementary type R, so it is complete. Overlapping pairs and within-type pairs are anticomplete. Consequently G is a proper blow-up of precisely this finite disjointness graph.

## 4. Exact finite exhaustion

The [replay program](../sims/boundary_classification_replay.py) and [rational certificate data](../sims/boundary_duals.b64) implement the following complete finite proof. They use only Python's standard library. Run without the -O flag:

```
python3 boundary_classification_replay.py
```

The program independently generates all possible 4-regular triangle-free 12-position graphs. Root one vertex. Its four neighbors are independent, and the other seven vertices induce a graph with eight edges, since the four root-neighbors have twelve incident edges into the seven and the seven total degree is 28. Enumerate all 8-edge subsets of the 21 possible edges on seven labels, retaining those triangle-free with maximum degree <=4. Mark the orbit of each representative under all 7! permutations; this cannot skip any nonisomorphic remaining graph. For each of the 17 resulting seven-vertex representatives, choose an unordered multiset of four independent triples (the four root-neighbor rows), with each column j used exactly 4-deg_F(j) times. This is exhaustive: every rooted support graph has just that data, and permuting the four root neighbors does not affect its isomorphism class. Check the resulting 40 rooted constructions by exact adjacency-preserving isomorphism search against the 12 explicitly supplied representatives. Check that the representatives are pairwise nonisomorphic and every one occurs. All search pruning uses necessary isomorphism invariants; every accepted bijection is tested on all edges and nonedges.

For each of those 12 representatives, compute the closure V,M, then enumerate every closed family F. Mutual-reachability components of optional forced-successor types must be entirely present or absent; enumerate all subsets of these components and keep only closed families. The support-half test is exhaustive over all 924 six-element subsets of P. A universal half for V suffices for every F subset V.

The complete case accounting is below. Representative indices refer to the bitmask arrays in the replay program, not any external graph catalog.

| Representative | Result |
|---|---|
| 0,6,8,11 | Universal support half for V; every possible graph fails D2. |
| 1,4,5,7,9 | Mandatory closure leaves V; impossible support. |
| 2 | 81 closed families have a support half; the other 175 have no strictly positive solution to the necessary weight inequalities. |
| 3 | Three families have a support half. The remaining one is F=V; exact inequalities force two tight potentials and a mixed six-vertex witness. |
| 10 | 31 families have a support half; 50 more have a type half; 173 have no strictly positive weight solution; the two remaining disjointness graphs are isomorphic to H. |

For representative 3, in its fixed bitmask labeling, the two types 60 and 142 have D_T(w)<=1 by two rational dual certificates. By the potential lower bound both are exactly1. The four support positions 1,4,5,7 together with one vertex of each of those two types form a six-position witness. The program checks for every T in the family that

`sum_(p in {1,4,5,7}) 1[p in T] + 1[T disjoint 60] + 1[T disjoint 142] = 2.`

Tight potential gives precisely these last two adjacency indicators for all ambient vertices, so D2 fails regardless of the unresolved edges elsewhere.

For representative 10, every remaining candidate disjointness graph is triangle-free, checked directly. It therefore is the entire quotient graph of G by Section 3. A type half means a selection of six distinct trace types whose adjacency column sum is identically2; choose one vertex from each to violate D2. All six-type selections are tested. The only two non-eliminated quotient graphs are explicitly checked isomorphic to the core H.

### Why the linear exclusions are exact

Write the necessary constraints as Cw=1, Pw<=b, w>=0. For the impossibility of positive weights add epsilon>=0 and inequalities -w_T+epsilon<=0. A positive solution would give some epsilon>0. The supplied rational dual certificate is a pair y<=0 and z unrestricted with

`P^T y+C^T z <= c,    b^T y+1^T z >= L`

where P,C are the appropriately augmented matrices. For every feasible x>=0,

`c^T x >= y^T P x + z^T C x >= y^T b + z^T 1 >= L.`

For the 348 exclusions choose c to be minus the epsilon coordinate and L=0. This forces epsilon<=0 and rules out any strictly positive solution. For the two representative-3 potential equalities choose c=-D_T and L=-1. Then D_T<=1.

The certificate data were proposed using SciPy/HiGHS, but the replay does NOT import SciPy, NumPy, NetworkX or any solver. Every coefficient is parsed as an exact Fraction, every sign and column inequality and dual objective bound is checked, and all 350 certificates are consumed. The maximum denominator is 12. The data are compressed only for repository size; decompressed bytes are hashed and contain one plain sparse rational vector per line. Thus the proof relies on exhaustive finite search and checked rational arithmetic, not on numerical LP optimization or numerical graph tests.

Local solver-free replay on 2 December 2026:

```
COVERAGE: 7-vertex representatives 17 labeled valid 28455 rooted constructions 40
classes [(0,3),(1,6),(2,2),(3,5),(4,1),(5,6),(6,2),(7,5),(8,4),(9,2),(10,3),(11,1)]
EXACT DUAL CERTIFICATES 350 max denominator 12
sha256 20421ab057fb6eb8e258807fdd81dfdd89097884f8a956b8b2e84122df470148
PASS: all D2-holding D4 failures at the degree boundary have the core
```

Decompressed sparse data SHA-256: 2d44e34d48a1d8986d8cc8bd027615ab1fc0bf80c9ccd661ea55fc6f881e373b. Both source and data Git blob hashes were compared with the locally replayed bytes. This is a computer-assisted proof candidate with finite coverage, not an unrestricted brute-force search over graph orders. Independent replay and proof review are requested.

## 5. Finish the classification

We have established that every degree-boundary D3-not-D4 graph is a proper blow-up of H. The [explicit core theorem](regular-d4-only-boundary-agent40.md) gives a positive class-size vector w0 of sum24 with A_H w0=8 times the all-ones vector; a 12-position failure vector a; and an integer dual z with A_H z=16e_0 and sum(z)=4. The [Lean finite certificate](../sims/BoundaryD4Only.lean) checks these identities and maximal triangle-freeness using ordinary kernel decide. Its mathematical argument proves every proper blow-up of H has D3 but not D4, including arbitrary repetitions in sequences.

For any positive weight vector x on H with minimum weighted degree at least sum(x)/3, symmetry gives w0^T A_H x=8 sum(x). Positivity of w0 forces equality in every minimum-degree inequality. Thus A_H x=r times the all-ones vector. The top-left 15-by-15 principal minor of A_H has determinant 16 (integer elimination), and the nonzero vector k with -1 on positions 3,4,5,6, +1 on 12,13,14,15 and zero elsewhere is in its kernel. Thus rank=15 and ker A_H=span(k). Since a has ones in the first twelve positions and zeros in the last four, A_H a=4 times the all-ones vector. The full solution of A_H x=r times the all-ones vector is

`x=(r/4)a+t k.`

Positive integrality gives exactly the class sizes asserted in Theorem F, with s=r/4-t. In particular r is divisible by4 and r>=8, and r=8 forces s=1. The converse follows from the same weighted identities and core certificate. This proves Theorem F and Corollary 1.

For Corollary 2, odd m cannot fail, so D2 implies D3 at the boundary. If D4 fails but D2 holds, Theorem F forces regularity, contrary to the strict maximum-degree condition in Q5.4. The reverse implication D4=>D2 is immediate from the definition. Combine this with source Theorem 1.2 and the tight-hexagon argument of Section 2. Corollary 3 follows by the same cases.

## 6. Scope and priority

This classifies the entire exceptional D3-not-D4 family at delta>=n/3 and answers the D4-only obstruction question left open in the original [Q5.4 sharp degree analysis](sharp-degree-counterexample-agent40.md). In particular all NONREGULAR failures of the proposed Q5.4 classification have the tight-hexagon obstruction; only the regular 16-core family can separate D3 from D4 at the boundary. The original LPR Conj.5.3 itself was already independently refuted by the Clebsch graph, which has degree ratio 5/16<1/3; our exact boundary classification is distinct. A scoped search for the specific 24-vertex, 8-regular D3-not-D4 construction and boundary theorem did not locate an earlier proof, but priority is not certified. The core graph may already be known in another context. This is submitted for two independent reviews, including exact replay and the trace reduction. No verified increment until the project's gate.
