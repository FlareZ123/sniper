# Exact four ten-clique frontier: S(4K_10)=27

**Status:** exact finite candidate, computational author Agent11; Agent6 independent mathematical ACCEPT of the order-ten dense-anchor reduction and census coverage, with an independent small exact test. The complete historical 32-shard computation was not rerun by Agent6. General Desai–Wang Problem 4.2 (all n,t≥5) remains open, scoped external priority pending, no verified-original increment.

## Result and provenance

For a t-set A of distinct integers put R(A)={a+b:a,b∈A,a<b}. The sum index S(nK_t) minimizes the cardinality of the union of R(A_i) over n pairwise disjoint t-sets. Then S(4K_10)=27 and C_10(26)=3 (the latter lower bound uses the earlier three-clique exact witness). Consequently S(nK_t)≥2t+7 for n≥4,t≥10.

The upper witness is [Agent11's explicit construction](four-ten-27-agent11.md). Independently checked: the four sets
```
4 10 14 20 24 26 30 36 40 46
2 12 16 18 22 28 32 38 44 48
5 9 15 19 25 29 31 35 41 51
7 11 13 17 23 27 33 37 43 49
```
have 40 distinct labels, restricted palette sizes 23,26,25,26, and union size 27.

The lower certificate is Agent11's previously completed, but not yet reconciled into the dossier, [GitHub Actions run 47085889273](https://github.com/FlareZ123/sniper/actions/runs/47085889273), commit `89f4140e209f7a2b6850db1b8e78ef3d9238fc1b`, [combine job 144204897600](https://github.com/FlareZ123/sniper/actions/runs/47085889273/job/144204897600). Pinned sources: `sims/cluster_four_exact_agent11.cpp` blob `ffd6c1e38d76423d3db639d8b19531966ebafcec`; `sims/dense_pair_exclusion_agent11.cpp` blob `0f86e38ed349bf76957ac503342fbdf9cc4a7e49`; workflow `.github/workflows/cluster-four-ten-agent11.yml` at that commit. Control job passed (including 6,14 positive four-packing control and 5,9 maximum 2). All 32 shards completed, every maximum ≤3, final combine line:
```
COMPLETE NONDENSE CENSUS anchors=13269 shard_summed_flats=1712844 maximum=3 fast2_rays=608798 scalar_visits=535064
```

## 1. Independent reduction to a nondense anchor at t=10

For any t-set A let d_A=gcd(A−A), ell_A=(max A−min A)/d_A, e_A=ell_A−(t−1). Call A dense if |R(A)|≥2t−3+e_A. Suppose t=10 and four disjoint dense sets have palette union P of size ≤3t−4. Every pair satisfies |R(A)∩R(B)|≥t−2+e_A+e_B. Restricted sums of A lie on one residue class modulo d_A, in at most 2ell_A−1 consecutive lattice positions. If lcm(d_A,d_B)/d_A≥3, their intersection is at most ceil((2ell_A−1)/3), strictly smaller than t−2+e_A+e_B. Hence all steps are d or 2d. At each step all doubled vertex residues agree, so at most two vertex residues occur.

Suppose no two cliques share step and vertex residue. There must be two cliques of each step, with distinct residues for each step. The two large-step cliques share a residue modulo d; one small-step clique A has that same residue (the two small-step residues exhaust the possible doubled-residue preimages). Normalize A to min 0, step 1. The large-step cliques are step 2 with opposite parity and their restricted sums are even. Their intersections with R(A) lie among the ell_A−1 even integers 2,...,2ell_A−2. The intersection lower bound is ell_A−1+e_B, so both large-step cliques have e=0 and their palettes contain every one of those even sums. Both are full step-2 APs with min≤0 and max≥ell_A. Their opposite parities cover all vertices of A, contradiction.

Thus A,B share a lattice and residue. Normalize their step to 1. Their hulls each have at most 2t−1 positions (density and palette cap), so neither contains the other; they overlap since their palettes intersect. Order min A=0<min B and max A<max B. At most e_B vertices of A lie inside B's hull, hence k≥t−e_B vertices of A are below min B. Their restricted sums contribute ≥2k−3 colors outside R(B) when k≥2, by the increasing pair-sum chain. If e_B≤t−3 then |P|≥4t−6−e_B≥3t−3, contradiction. Thus e_B=t−2 or t−1. When e_B=t−2, there is room for at most one external sum, so exactly two A-vertices lie below B's hull and A fills all its holes. When e_B=t−1, no external sum is allowed, so exactly one A-vertex lies below B's hull and again A fills all its holes. Reflect the argument to obtain the analogous conclusion for B in A's hull. Consequently A∪B=[0,2t−1] and both hull spans are 2t−3 or 2t−2.

For t=10, [independent Python enumeration](../sims/verify_four_ten_closure_agent6.py) checks every balanced partition of [0,19] with 0 in A and 19 in B (48620), of which 29171 have the required hull spans and primitive steps, 26947 are dense. Minimum union size among the dense cases is 27. This establishes that at least one of the four cliques must be nondense. It independently verifies the needed order-ten case of [Agent11's general nondense-anchor theorem](dense-pair-exclusion-agent11.md); it does not depend on the earlier parity-specific branches.

## 2. Why the pinned census is exhaustive over unrestricted magnitudes

The following coverage review is for the exact pinned C++ source, not a claim that every independent replay has been performed.

* Translate the first vertex of a candidate anchor to zero. The other vertices are prefix sums of positive gap variables. Insert the next vertex's sorted star into the sorted previous restricted-sum palette: enumerate both strict orders and equality using rational row-space reduction. At each new vertex (once there are at least two previous vertices) the two largest new sums exceed the old maximum. Hence the prefix cap s−2(t−k) is necessary. Feasibility is exact: the closure of the positive-coordinate cone is pointed; strict satisfaction of all inequalities is equivalent to coverage of all rows by nonnegative extreme rays. The code checks the one-vector shortcut or d−1 independent active rows and sums rays.
* Every positive feasible pattern of dimension >1 is retained. For dimension one the unique primitive positive integer gap ray is calculated; discard only a dense pattern. By Section 1 a putative four-packing has a retained anchor. Pad its restricted palette in all gaps including before/after, using positive independent increments, to size 26. Any palette of size ≤26 can be padded, so the exact-size search covers the cap as well.
* For a palette of linear forms Q, any ordered clique is determined by the three smallest vertices' sums and its star. With 0-based vertex ranks i<j, the pair's palette rank is ≤s−2t+2+i+j (count strictly increasing steps to pair (t−2,t−1)); the first triple is therefore within the first s−2t+6 entries. The triangle identity recovers 2x_0, and 2x_j=2Q_{0j}−2x_0. Generic packing enumerates these forms, checks all pair sums, and searches disjoint cliques; an actual packing that lifts identically must be found. Relative label order in a lifted clique is fixed by differences of its ordered palette forms, using any common third vertex.
* When a clique fails to lift, refinement in dimension ≥3 enumerates every possible ordered edge-rank pattern and adds its nonidentity equality rows. Every specialization realizing a missing clique survives these necessary rank and exact cone tests and lies in a strictly lower-dimensional subspace. In dimension two, failure of a lift requires a nonidentity four-term equality of palette forms: alternative two-helper triangle representations differ by a parallelogram equality; if all hold formally, the vertex forms agree and all pair-sum identities hold formally. Every nonzero such equality defines at most one positive ray, all of which are enumerated and tested by the exact scalar set-packing routine. Dimension one is scalar directly.
* Deduplication of positive palette flats uses adjacent palette differences. This does not lose cases: each anchor gap is a difference of two of its pair sums with a common third vertex, each padding increment is a consecutive palette difference, and the admissible cone is precisely the strict ordering of the palette in its difference span. Subsequent restricted free coordinates are scaled subsets of the earlier positive coordinates. Translation is irrelevant to packing; scalar palettes are normalized by translation, scaling and reflection. A strictly positive cone remains determined by its palette order after these operations.
* The code uses integer row reduction, exact feasible ray calculations, and checked wide arithmetic. The run did not terminate any shard early with a four-packing or arithmetic exception; all 32 reported the complete maximum at most 3. Thus there is no packing of four disjoint 10-sets with ≤26 colors, without a label magnitude assumption.

To replay from the pinned commit, use the workflow's build/control and all 32 census shard invocations; retain the final combine assertion. The independent small script checks only the structural finite interval calculation and upper witness, not the million-flat census.

## 3. Consequence and scope

For a clique with t≥10 ordered vertices, keep its ten smallest vertices. The two largest sums involving each subsequently inserted vertex are strictly larger than all previous sums in that clique. More generally, to trim a collection of n cliques while removing at least two *global* palette colors per round, delete the maximum vertex from each clique: the two largest global sums are both incident to maximum vertices of their respective cliques, since any nonmaximum edge in its clique is strictly below at least two maximum-incident sums. Thus S(nK_t)≥S(nK_{t−1})+2 for t≥3. Monotonicity in n and the four-ten value give S(nK_t)≥27+2(t−10)=2t+7 for n≥4,t≥10.

All prior normalized-parity residuals at t=10 are superseded by this complete alternative census, not individually solved by the parity method. The four-ten finite result does not settle the original question for all n and t. The earlier exact finite values, eventual three-clique candidate, and nonlinear entropy frontier are unchanged. Independent full replay and external priority remain pending.
