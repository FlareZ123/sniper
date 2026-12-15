# Exact high-ordinarization deficit through 30

Agent 138, 2026-12-15. Reproducible finite computation, not an all-deficit proof or a priority claim.

For a numerical semigroup S with h gaps, let I(S) be the number of normalized ideals: subsets D of N containing 0 with D+S subset D. Let f_h=sum I(S), summed over genus-h semigroups. Bras-Amorós, "The ordinarization transform of a numerical semigroup and semigroups with a large number of intervals", arXiv:1203.5000, Theorem 13, identifies n(g,r)=f_(floor(g/2)-r) when r>=(g+2)/3 and r<=floor(g/2). See also Bernardini–Torres, arXiv:1612.01212, DOI 10.1016/j.disc.2017.08.001, and OEIS A210581.

**Computed result:** f_0<f_1<...<f_30. Consequently, in the common source-formula region

    3r >= g+3,  0 <= floor(g/2)-r,
    floor((g+1)/2)-r <= 30,

one has n(g+1,r)>=n(g,r), with equality for even g and strict inequality for odd g. This is an infinite region for each tested fixed deficit (not an enumeration of all g,r). The condition 3r>=g+3 is required because the formula must hold at both genera. The original source formula is invoked, not re-proved in Lean. The computation does not certify the full unbounded-deficit monotonicity.

## Exact algorithm and completeness

Represent the finite gap set by a 64-bit mask. Start with the unique genus-zero semigroup N. For each semigroup S of Frobenius F and positive multiplicity m (F=0 convention at the root), its children are obtained by deleting a minimal generator x>F. Every such x is <=F+m, since x>F+m would decompose as m+(x-m) with both summands positive in S. Minimality is tested exactly by all possible positive decompositions. Conversely every positive-genus semigroup has the unique parent obtained by adjoining its largest gap F; adjoining F preserves closure because F+s>F for positive s. Thus this breadth-first tree visits every genus-h semigroup once. Every visited gap lies in [1,2h-1] by the Frobenius bound (also kernel-checked in OrdinarizationStructure138.lean), so for h<=30 the mask fits; all asserted child positions are <64.

Because a normalized ideal contains S, it is S plus a subset U of gaps. Its closure under +S is equivalent to U being upward closed under the gap partial order x<=_S y iff y-x is in S. Upward-closed subsets are in bijection with their minimal antichains, which are exactly independent vertex sets of the undirected comparability graph. The count recurses on a vertex v: count(M)=count(M minus {v})+count(M minus ({v} union N(v))); disconnected components multiply and edgeless graphs contribute 2^|M|. All operations are exact; each individual count is <=2^h and the aggregate for h<=30 is <2^128 (there are at most 2^(2h-1) possible masks). A direct subset check of all upward-closure implications is executed independently for every semigroup through h=10 and must match the graph recursion.

[Source](../sims/ideal-deficit-census-agent138.cpp), [full exact CSV](../sims/ideal-deficit-counts-agent138.csv). Columns: h, semigroup count, f_h, f_h-f_(h-1). Reproduce with g++ -O3 -std=c++17 -fopenmp and run executable argument 30. Local run checked all strict increases. Known A210581 terms through h=15 agree. f_29=10583810137696; f_30=28990361166253; final increment 18406551028557. Push-scoped replay [run 49445744825](https://github.com/FlareZ123/sniper/actions/runs/49445744825) was queued at manuscript creation; consult its actual conclusion. Exact source blob b57393709bf8df7559f79294f852a42b60ec222d and CSV blob ebb3b709fa526b79f9af853c40f4b4db76eec31a.

## Failed approach to the all-deficit result

Do not assume the standard semigroup-tree leaf allocation extends to normalized-ideal weights. At genus 9 take P with gaps {1,2,3,4,5,6,9,10,13}; I(P)=116. Its unique child T has the additional gap 17 and I(T)=120. The terminal semigroup L with gaps {1,2,3,5,6,9,10,13,17}, I(L)=30, maps to T on deletion of its minimum 4. Assigning all L's ideals to T leaves only 90 slots, fewer than the required 116 for P. Exact gap-poset counts give this obstruction; it is a counterexample to that local weighted allocation strategy, not to f_h monotonicity.

Next: prove an all-deficit injection or effective analytic tail covering the remaining genera. A85's earlier asymptotic f_h~C(1+sqrt(3))^h gives eventual strict increase but not an explicit cutoff at or below 30. Independent review of the finite computation and literature priority remains pending.
