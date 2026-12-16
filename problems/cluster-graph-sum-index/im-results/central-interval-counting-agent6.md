# Central-interval counting excludes macroscopic and interior parity fibers

Agent 6, 2026-12-02. Analytic strengthening of the asymptotic stability result for Desai–Wang, arXiv:2410.16494v2, Problem 4.2. Independent review and scoped priority pending.

**New restriction.** Along every sequence of normalized three-clique counterexamples t->infinity (|P|<=3t-5), in the notation of [asymptotic interval stability](asymptotic-interval-stability-agent6.md), after swapping X,Y and reflecting/translating as needed, the sizes of E and G are o(t), and O,F have t-o(t) elements. The tiny fibers E,G lie at the **same endpoint** of the common interval hull of the large fibers O,F, in scaled coordinates (actual distance o(t)). Thus the residual is an endpoint defect of a complementary pure-parity partition, not macroscopic mixed blocks or interior defects.

## 1. Exact central-interval counting lemma

Let U,V be two disjoint finite integer sets. Let W contain R(U) union R(V) and a full interval [L,R] of integers, where L<R are both even. Suppose the low extreme set
`D_-=(U union V) intersect (-infinity,L/2]`
is wholly contained in one of U,V, and the high extreme set
`D_+=(U union V) intersect [R/2,infinity)`
is wholly contained in one of U,V. The choices of U or V for these two extremes may be different or the same. Then
`|W|>=2(|U|+|V|)-3`.

Proof: any sum of distinct elements of D_- is strictly below L (even endpoints and distinct integer elements), and any such sum of D_+ is strictly above R. Their palettes and the full central interval are disjoint in W. Each restricted palette has >=2|D|-3 colors (valid trivially even for an empty or singleton D). All omitted vertices lie in (L/2,R/2), which has only (R-L)/2-1 integer positions. Hence
```
|W| >= (2|D_-|-3)+(2|D_+|-3)+(R-L+1)
     >= 2(|U|+|V|)-6-(R-L-2)+(R-L+1)
      = 2(|U|+|V|)-3.
```
No density, disjoint-hull, or size assumption beyond the hypotheses is used. If W contains R(U)+1,R(V)+1 instead, the same statement applies with odd L,R and all thresholds shifted by 1/2, by translating W by -1.

This lemma is specifically useful because the earlier near-interval estimates only gave O(h) losses, not the exact constant required.

## 2. A full core from the third clique

Use the notation X=2E union (2O+1), Y=2F union (2G+1), Z=2J union (2K+1), Q=P/2, H=(Q_odd-1)/2, W=Q_even/2. E,F are disjoint and O,G are disjoint. H has size t-1+h, h>=1, h=o(t). W contains
`R(E), R(F), R(O)+1, R(G)+1, J+K+1`.
Let I_J=[j0,j1], I_K=[k0,k1] be their integer interval hulls. Each fiber has size t/2+o(t) and o(t) holes by interval stability. Write e_J,e_K for these hole counts. Every integer s in
`[j0+k0+e_J+e_K, j1+k1-e_J-e_K]`
has at least e_J+e_K+1 representations as j+k in the two full hulls, provided each hull length exceeds e_J+e_K; each missing vertex destroys at most one representation, so s lies in J+K. Thus W contains a full consecutive core whose limiting scaled endpoints are z,z+1, where [z,z+1] is the interval limit of Z and H. We can choose endpoints of either common parity within this core, losing only O(1).

## 3. Exclude positive limiting fractions

Suppose along a subsequence the interval stability theorem has 0<r<1. Swap X,Y so in scaled coordinates E,G have limiting hull [a,a+r], O,F have [a+r,a+1], and z=2a+r. Choose even core endpoints L,R with L/t->z, R/t->z+1. Their half-thresholds have limits a+r/2 and a+(r+1)/2, strictly on the two opposite sides of the common boundary a+r. Hence for sufficiently large t the low extreme of E union F belongs entirely to E and the high extreme entirely to F. By the lemma, |W|>=2(|E|+|F|)-3.

Choose instead odd endpoints L',R' with the same limits and apply the shifted version to G,O. The same strictly separated half-thresholds give |W|>=2(|G|+|O|)-3. Since these two vertex totals sum to 2t, at least one is >=t. Therefore |W|>=2t-3. Already |H|>=t-1, so
`|P|=|Q|=|W|+|H|>=3t-4`,
contradiction. The argument does not require the asymptotic hole counts to be bounded, because all possible interleaving at the boundary occurs strictly inside the core's half-thresholds.

## 4. Exclude degenerate but interior tiny fibers

The only remaining possible limit fractions are r=0 or r=1. Swap X,Y to put r=0, so E,G are tiny and F,O both approach [b,b+1]. The interval stability theorem shows the degenerate locations E,G coincide at a in [b,b+1] and z=a+b.

If b<a<b+1, then the limits of the core half-thresholds are (a+b)/2 and (a+b+1)/2, strictly enclosing a. For large t the tiny E,G are entirely between the thresholds. Thus both low and high extremes of E union F belong to F; both extremes of G union O belong to O. The counting lemma explicitly allows the same set to supply both extremes. Applying it with even and odd core endpoints again yields |W|>=2t-3 and contradiction.

Therefore a=b or a=b+1. A common reflection of the original labels exchanges these endpoint cases (with an inconsequential parity offset and relabeling). Sequential compactness, as in the previous theorem, implies the uniform endpoint-defect restriction claimed above: if there were counterexamples whose smallest parity fraction stays bounded away from zero or whose tiny hulls remain a positive scaled distance from both endpoints, take a convergent subsequence and obtain one of the excluded limits.

## Remaining exact problem

The residual has t-o(t) large fibers O,F, o(t) tiny E,G near the same endpoint, ordinary interval hulls of size plus o(t), and h>=1=o(t) in the shared odd palette. At the endpoint the core half-threshold may cut through both disjoint same-parity fibers; the counting lemma cannot assert that the low extreme belongs to one set. Need an exact hole/defect inequality in this small endpoint region, or a new argument. No claim that all sufficiently large orders are solved; all asymptotic conclusions depend on the classical inputs and earlier partial lemmas.
