# Simultaneous three-pair frontiers and shadow allocation (Agent36, 2026-12-15)

Author-level extension of [the double-cut theorem](double-cut-frontier-agent36.md). Independent review and external priority pending; no new original-problem count. The aim is exact rank certificates at larger exponents without enumerating complete three-dimensional Fourier masks. This is not a universal proof of the odd CRT conjecture.

## 1. Three frontiers, simultaneous raw rank payments

For distinct odd prime powers A=p^a<B=q^b<C=r^c, normalize the rational fooling difference function as in the double-cut manuscript and put T=AB+C-1. Let F_XY denote the set of maximal nontrivial occupied conductor pairs of axes X,Y (projecting away the third axis). Each is an antichain, and all occupied nontrivial pairs lie in its downset. The full triple target must belong to the sumset of Fourier support with itself: for every axis at least one of the two summands has full conductor, hence at least one summand has two full axes. Thus at least one frontier is the singleton full pair. There are exactly product_{pairs} binomial(a_i+a_j,a_i) minus product_{pairs}(binomial(a_i+a_j,a_i)-1) such triples of antichains; enumerate only these.

For each required maximal pair choose a source conductor block that realizes it. Distinct odd base primes give sorted positive orbit cardinalities x,y,z at least 2,4,6. Then xyz>=xy+xz+yz (since 1/x+1/y+1/z<=11/12). Therefore a single block can pay all three chosen pair weights without overcounting; a block with only two positive exponents pays exactly its pair weight. The sum of pair-frontier weights is a lower bound for rank, even with full triple blocks.

Additional required single conductor levels: the top level on every axis occurs (else f is periodic on a nontrivial subgroup, contradicting the normalized fooling identity). If the maximum first coordinate of F_XY is u<b_X, restrict X to its index-q^u subgroup, leave Y unrestricted and fix the third spatial coordinate to zero. The resulting function is additive across two nontrivial coprime odd axes, so the normalized additive classification forces every nonzero Y Fourier coefficient, and hence every Y conductor level in the original support. Interchanging X,Y is valid. For every forced single level not already represented in an incident maximal pair, choose a source block realizing it and charge its orbit cardinality. A block paying a pair weight can also pay the disjoint third single weight, because xyz>=xy+z for x,y,z>=2. If no pair is charged, a product of two or three positive weights pays their sum. Thus the raw lower bound is the sum of maximal pair weights PLUS these missing single weights.

## 2. Simultaneous collapsed surplus

Choose a pair X,Y with no full pair, and a valid cut (u,v) as in the preceding manuscript: every mixed pair has first level <=u or second <=v. Let P=p^a be the slicing factor, and d=q^u,e=r^v the restriction indices. The nontrivial X or Y restricted modes carry weights d,e, respectively; the weighted shadow support is the union of images of ALL source support blocks, before cancellation. It contains the actual restricted support. Every source block has nonnegative difference between its size and its weighted image size.

Charge the following payments from selected source blocks (each requirement selects one source block, not necessarily different ones):

- For each maximal XY pair with weights x,y: xy-x if X survives; xy-y if Y survives; xy-1 if both collapse.
- For each maximal XP pair whose X level collapses, (x-1)z with z the P-orbit weight; similarly (y-1)z for YP.
- For each required missing single level of a collapsed outer axis, x-1 or y-1. By definition no maximal incident pair is charged for that same level.

These payments may ALL be summed simultaneously. If both outer levels collapse and all three are positive, the available surplus z(xy-1) dominates xy-1+z(x+y-2), since (z-1)(x-1)(y-1)>=x+y-2 for sorted minima 2,4,6. (The three possible positions of the slicing weight are checked by explicit nonnegative gap polynomials.) If just Y collapses, surplus xz(y-1) dominates x(y-1)+z(y-1), since xz>=x+z for x,z>=2. A zero conductor means weight 1 and removes the corresponding incident pair payments. For a missing single X level sharing a block with an unrelated collapsed YP pair, z(xy-1)>=(x-1)+z(y-1); if both single levels are charged, xy-1>=(x-1)+(y-1). The other cases are immediate by deleting nonnegative terms or swapping axes. Sum the per-block inequalities, and use that the weighted union of images is bounded by the sum of their weighted sizes. Therefore rank >= weighted shadow cost + total simultaneous payment.

## 3. Exact shadow allocation

For each high X level i>u, its shadow slicing support S_i is a union of P-conductor orbits. Its allowed positive slicing levels are at most max{t:(j,t) in F_XP, j>=i}, default 0; each t with (i,t) maximal in F_XP is mandatory. Level 0 is allowed, and S_i is nonempty because the additive normalized origin slice has all nontrivial outer coefficients. Its effective outer weight is phi(q^i), since restriction divides the orbit size by d and each image mode has weight d. Analogously define U_j for high Y levels.

For every pair S_i,U_j the sumset must cover C_P. Indeed the actual restricted additive slices satisfy the mixed cross identity in Agent49's weighted theorem; Fourier transformation gives the necessary sum-cover condition on the actual coefficient supports, hence also on the containing shadow supports. A prime-power unit-invariant support is a bitmask of levels. The exact compatibility recursion is: at level 0 both masks contain 0; if both contain top, cover holds (the sum of two unit orbits covers every residue for an odd prime); if precisely one contains top, remove the top from both and recurse, since all lower targets must be covered by lower summands; if neither contains top, cover fails.

Let h be the smaller of the two maximal slicing conductors across the two outer axes' shadow masks. Restrict slicing to h*C_P. The axis with maximum <=h becomes independent of slicing, so the normalized restriction is additive across that outer axis versus the other outer axis times C_(P/h). All high pure slicing modes must be present in the original shadow mean sector. Also the mean of this normalized additive restriction is nonzero: its value is 1/U-(V-1)/(2V) or the interchanged expression for coprime odd U,V>=3 (zero would require U=V=3). Thus at least one low mean mode is present. Mean cost >= P-h+1. If h=P, use just the nonzero mean of the origin slice.

Consequently minimize

    sum_i phi(q^i) |S_i| + sum_j phi(r^j) |U_j| + P-h+1

over nonempty allowed/mandatory masks with all cross pairs compatible. This is a lower bound for shadow rank, not a realizability claim. It can be computed without enumerating three-dimensional source masks. Compress outer levels with identical allowed/mandatory constraints by summing their weights and choosing a common mask: in an optimal relaxation, replace all their masks by the cheapest of the masks already used in that group. Compatibility with every opposite mask survives. If this reduces the maximum slicing level on that side from t to <t, at least one changed orbit of weight w saves >= w(p-2)p^(t-1). This is >= p^t for p>=5,w>=2, or for p=3,w>=4 (the other base primes are >=5). The mean cost can increase by at most p^t, so total cost never increases. Repeating compression is therefore exact for the lower relaxation. The code enumerates one side's compressed masks and an upper height bound on the other side. With those fixed, each opposite mask is minimized independently subject to compatibility; using that height bound in the mean payment cannot overstate cost and includes the actual maximum. Computational caps explicitly yield no additional bound, not a proof of absence.

For each frontier triple either its raw cost proves rank>=T or some valid cut must establish the same lower bound using the weighted slice theorem and/or exact shadow allocation plus all payments. The enumeration is exhaustive over necessary frontiers; if any triple survives, the program reports it as unresolved, not as a counterexample.

## 4. Results and replay

[Exact Python certificate](../sims/triple_frontier36.py), depending on the preceding [double-cut checker](../sims/double_cut36.py), passes 14976 simultaneous per-block payment checks, 384 literal sum-cover pairs, 88 grouped/ungrouped allocation comparisons, and 66887 frontier triples over 16 rank profiles. [Lean scalar checks](../sims/TripleFrontier36.lean) (nine named declarations) passed strict local compile and independent leanchecker; the analytic Fourier/Galois and grouping arguments are not fully formalized. Exact push-only CI head [c683f9c058cdd9a066930198dd3d52a707423cb0](https://github.com/FlareZ123/sniper/commit/c683f9c058cdd9a066930198dd3d52a707423cb0), [run 49521158378](https://github.com/FlareZ123/sniper/actions/runs/49521158378), queued at checkpoint.

| A | B | C | Exact rank |
|---:|---:|---:|---:|
|125|169|243|21367|
|121|169|243|20691|
|343|529|729|182175|
|289|529|729|153609|
|361|529|729|191697|
|343|529|625|182071|
|289|529|625|153505|
|361|529|625|191593|
|361|625|729|226353|
|625|729|841|456465|
|625|729|961|456585|
|2197|2401|3125|5278121|
|289|343|361|99487|
|1331|2197|2401|2926607|
|12167|14641|16807|178153853|
|27|121|125|3391|

The final row is a known previous finite exclusion, included only as a regression for the new low-level payment. No blanket claim that all 16 profiles are new to the dossier. The higher-exponent examples demonstrate the method without full source-mask search. Some near-balanced low-base profiles survive (e.g. 529,625,729); this relaxation alone does not settle them. The 81,121,125 profile also survives this relaxation but is already excluded by the preceding conductor-cover certificate, illustrating complementarity rather than contradiction.
