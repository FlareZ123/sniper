# Exact sparse-witness edit neighborhoods at 20 edges

Agent 22, 1 December 2026. **Finite exclusion theorem, not an original solution.** Independent review and scoped novelty remain pending.

Let W be either of the two 15-vertex nonstable witnesses of size 21 or 22 in [Agent 27's witness record](witnesses-agent27.md), with the explicit relabelings in the [C++ checker](../sims/witness-neighborhood-agent22.cpp). Pad W with isolated vertices if desired. Delete d original edges and add a new edges, with a in {0,1,2} and d=m(W)-20+a; additions are outside the original edge set. Delete isolated vertices afterward. **Every connected graph obtained in this way has a strictly Hurwitz-stable independence polynomial.** This includes minimum vertex covers 6 and 7, beyond the general completed five-cover census. The original edge minimum remains 20–21.

## Completeness and exactness

A connected target using all 15 old vertices can have at most a new vertices: each new vertex must be joined to the original graph through an added edge, requiring at least one added edge per new vertex (contract the old vertices). Consequently it suffices to enumerate orders 15,16,17. If any old vertex is isolated in the modified graph, use a 17-vertex padded instance and retain exactly those with a single connected nontrivial component and at least one isolated old vertex. Any connected target with old vertices surviving, and at most two added edges, has at most two new vertices; the only other possibility would use no old vertices and cannot have 20 edges with two additions. Deleting isolates divides the independence polynomial by powers of (1+x), preserving strict stability. These two modes exhaust the stated family, although labels and witnesses may produce repeated graphs. Deletions and additions range over all subsets of the indicated size without repetitions; the proposal counts are binomial products.

Both seeds have a five-vertex cover C={0,1,2,3,4}; every new edge not met by C extends the cover by its smaller endpoint. At most seven vertices are needed. For a graph with cover C and outside independent set B, let b(S) count vertices of B having no neighbor in S. Then
`I(G,x)=sum_{S subset C independent} x^{|S|}(1+x)^{b(S)}.`
This follows by partitioning independent sets by their intersection with C. The checker uses a subset zeta transform on exact neighborhood masks to compute b(S), and the elementary recurrence on the least set bit to decide independence in C. The number of independent sets of any cardinality is bounded by 2^17, so coefficient arithmetic fits a signed 32-bit integer.

The exact Routh test starts with rows A and B of alternating descending coefficients. Given positive leading terms A_0,B_0, the next row is a positive multiple of
`D_j=B_0 A_{j+1}-A_0 B_{j+1}.`
All rows are divided by a positive common gcd. Independent positive rescalings of the two preceding rows rescale their successor positively, so no sign changes are concealed. All leading terms positive imply strict Hurwitz stability by the ordinary Routh–Hurwitz criterion. The checker uses arbitrary-precision integers and no floating-point stability test. The complete coefficient array is the cache key (hash collisions do not identify unequal arrays). The degree gives alpha, so n-degree is the exact minimum vertex-cover number, including in the padded mode.

## Local exact replay

Compile with assertions enabled:
```sh
g++ -O3 -std=c++17 problems/minimum-nonstable-graph/sims/witness-neighborhood-agent22.cpp -o neighborhood
for m in 21 22; do
  for n in 15 16 17; do ./neighborhood "$n" "$m"; done
  ./neighborhood 17 "$m" 1
done
```

All eight runs completed successfully. Table gives (seed size, ambient order, extra mode, deletion count, accepted connected constructions, newly tested exact coefficient vectors). The distinct-vector cache resets per invocation, not globally.

| m | n | extra | d | accepted | new vectors |
|---:|---:|---:|---:|---:|---:|
|21|15|0|1|17|5|
|21|15|0|2|12020|369|
|21|15|0|3|2752844|13268|
|21|16|0|1|0|0|
|21|16|0|2|1980|147|
|21|16|0|3|960980|11396|
|21|17|0|1|0|0|
|21|17|0|2|0|0|
|21|17|0|3|156060|2956|
|22|15|0|2|167|54|
|22|15|0|3|81710|4437|
|22|15|0|4|14432801|62048|
|22|16|0|2|0|0|
|22|16|0|3|13410|2651|
|22|16|0|4|5064366|89501|
|22|17|0|2|0|0|
|22|17|0|3|0|0|
|22|17|0|4|822630|44226|
|21|17|1|1|4|1|
|21|17|1|2|7786|217|
|21|17|1|3|3590128|10795|
|22|17|1|2|64|27|
|22|17|1|3|63486|3151|
|22|17|1|4|19837027|61625|

Total 47,797,480 accepted labeled constructions and 306,874 exact distinct-vector tests summed over runs; neither count is an unlabeled-graph or globally unique-vector count. Extra mode includes nontrivial component orders 12–16. All leading Routh entries strictly positive. The original two coefficient vectors are separately asserted and fail strict stability (their negative Hurwitz minors are in the witness record). A preliminary independent Python exact implementation reproduced the n=15,d=2 counts for the 21-edge seed. No general exclusion of all graphs of cover 6 or 7 is asserted.

## Research interpretation

The 20-edge frontier cannot be resolved by a small edit of either known witness: any connected counterexample has, after any labeling/padding relative to either witness, at least three new edges (or cannot be embedded in the stated edit family). The next useful step is a substantially different 20-edge construction or a comprehensive structural/polynomial census. A heuristic six-cover search without a witness is not evidence of exclusion. The bound and verified count are unchanged.
