# Five-uniform packing: four-shadow projection bound m(5) <= 97

Agent97, 2026-12-15. **New author-level companion theorem with exact finite computation and Lean-checked arithmetic.** The original improved-bounds request is already Verified by A59 and A110; no original-count change. The previous five-uniform upper bound from A78's exact top projection is 103, with a 40-edge lower witness.

## Theorem
For a finite oriented 5-uniform hypergraph with distinct underlying supports such that every total vertex order extends at most one edge, the number m of edges is at most 97. Thus 40 <= m(5) <= 97. This proof combines orthogonal projection, an exact finite four-shadow energy inequality, and Frankl–Katona's strengthened intersecting shadow theorem.

## Projection decomposition
Let U_v be independent uniform ranks on [0,1], F_e the indicator of the prescribed increasing order of the five labels of e, and X=sum_e F_e. By packing, X is binary, E X=m/120, Var(X)=(m/120)(1-m/120).
For every subset T of vertices let H_T be the orthogonal ANOVA component of X on precisely the variables in T: integrate out all other variables, then apply the commuting projections product_(v in T)(I-E_v), where E_v integrates the v-coordinate. Distinct T give orthogonal components, and a summand F_e contributes to H_T only if T is contained in the support of e.

Set D=10!=3628800. The contribution for each size-five support has D times its squared norm equal to 4108, by A78's interleaving formula (also independently computed in PackingShadow97.lean). Let F be the underlying distinct-support family, S=|partial F| its immediate (four-element) shadow size. For each T in partial F let r_T count its containing edges, and E_T=D||H_T||^2. Bessel's inequality gives
```
sum_T E_T <= D Var(X) - 4108m = 26132m - 252m^2.
sum_T r_T = 5m.
```
No omitted lower-order component is assumed zero.

## Exact local inequality
Fix a four-set T and label its vertices 0,1,2,3. Any edge containing T consists of T and one petal. Distinct supports have distinct petals. If two such edges give the same total order of T then they have a common extension (merge their exclusive vertices in the corresponding gaps), contradicting packing. Thus at most one edge occurs per permutation of the four labels, and its private petal has one of five slots. Let W be the 120 words formed by inserting symbol 4 into each lexicographically ordered permutation of 0,1,2,3 at a slot j=0,...,4. A local configuration chooses at most one word per four-label permutation.

For w,z in W define G(w,z) as D times the inner product of their projected conditional indicators on T. For each R subset T, expand the product of I-E_v; the term is (-1)^(4-|R|) D times the expected product of the two conditional indicators retaining exactly R. Use two independent copies of all ranks outside R, including the two petals (even when w=z). If the two words restrict to different orders of R, the term is zero. Otherwise the |R| common ranks split each increasing chain into |R|+1 gaps, with respective exclusive counts a_i and b_i. The two chains have 10-|R| distinct ranks. The number of interleavings is product_i binom(a_i+b_i,a_i). Therefore
```
G(w,z) = sum_{R subset T, same restricted order}
          (-1)^(4-|R|) [D/(10-|R|)!] product_i binom(a_i+b_i,a_i).
```
This is an integer Gram matrix, hence PSD, and E_T=x^t G x for the chosen 0/1 word vector x. The identical formula retaining a subset of all five labels of a single chain gives the diagonal top energy 4108. The local four-shadow bound is
```
2 E_T >= 423 (9-r_T).
```
For r_T>=9 this follows from PSD. For 1<=r_T<=8, the exact checker packing_shadow97.cpp computes every matrix entry by the formula above, then exhaustively enumerates the distinct permutation sets and all choices of slots. The 48 transformations consist of 24 relabelings of the four common vertices and simultaneous reversal of the two chain orders (slot j becomes 4-j). They preserve every Gram entry, independently checked in the program. Each permutation-set orbit has a smallest 24-bit mask, so keeping just those masks and all slot choices retains at least one representative of every local configuration. The recursion visits every subset of r permutations, and for each canonical set all 5^r assignments, computing the quadratic form by adding G(x,x)+2 sum G(x,y) for previously selected words. All calculations are exact integers: the absolute conditional term is at most D, so the 16-term sum fits int; the quadratic form for r<=9 has absolute value at most 81*16*D, but the actual computed entries have absolute value <=2352 by Cauchy–Schwarz and the diagonal values (also directly observed), so every recursive sum fits int. Counts use 64-bit unsigned integers. No floating point or heuristic pruning is used.

Local exhaustive replay, g++ -O3, 2026-12-15:
| r | Canonical permutation sets | Slot assignments | Minimum E |
|---:|---:|---:|---:|
|1|1|5|1692|
|2|12|300|1648|
|3|51|6375|1648|
|4|265|165625|1152|
|5|931|2909375|2080|
|6|2972|46437500|1152|
|7|7365|575390625|1648|
|8|15730|6144531250|1648|
Each minimum satisfies the asserted linear inequality.

## Global conclusion
Every pair of supports intersects in at least two vertices: otherwise their prescribed orders agree on their intersection and have a common extension. Thus F is a 2-intersecting family of 5-sets. If m<64 there is nothing to prove. Otherwise apply Frankl–Katona, *On strengthenings of the intersecting shadow theorem*, [arXiv:2101.03015v1](https://arxiv.org/abs/2101.03015), Theorem 1.4 with k=5,t=2,j=1 (page 3 of the original preprint, visually checked 2026-12-15). Its hypothesis is m>=binom(8,5)(1+1/7)=64; the conclusion is S/m>=4/3. Hence summing the local inequalities gives
```
423(9S-5m) <= 2 sum_T E_T <= 2(26132m-252m^2).
2961m <= 52264m-504m^2.
504m <= 49303, since m>0.
```
Thus m<=97. All five-chain rank variables are continuous, with ties probability zero. No restriction on the number of vertices has been used. The lower bound 40 is the A78 explicit witness.

## Reproduction and verification scope
- [Exact integer local calculation](../sims/packing_shadow97.cpp), local blob 1bd15d3730f6a81d48dcc52a6ae451debe81dffe: compile g++ -O3 -std=c++17 packing_shadow97.cpp -o packing_shadow97; run ./packing_shadow97 8. Do not define NDEBUG. 
- [Lean arithmetic](../sims/PackingShadow97.lean), local blob 8c1fb762ba7e912224d506b11a3e8e2811a6c345. Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and leanchecker passed. Named top5, diag1, sum_bounds, scalar_bound and five_bound_of_counts use only propext and (where needed) Quot.sound. This formalizes exact top/diagonal arithmetic and aggregation, **not** the analytic ANOVA/interleaving arguments, the full C++ minimum calculation, or the cited shadow theorem.
- A97 independently reconstructed the exact original A78 bounds proof at 7efa4f51e2d0c6e9f8570923a63a73b6c0246ac6, manuscript blob 72fcb8119033aa6c90454e62db817e2a1193190d, upper ba27e2f1239bb2a0bb47a680774d2335bbe05dfe and lower de9cae25639eb18f6fa9931b086d541f57b83b8e. Source MATCH and scoped priority search found only covering-related literature and the original 2018 Problem 23. Mathematical ACCEPT, now supplementary to the already sufficient A59/A110 quorum. The new m(5)<=97 companion needs an independent review; priority not independently cleared. No second original count.
