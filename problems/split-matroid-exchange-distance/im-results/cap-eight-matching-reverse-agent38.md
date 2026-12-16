# Cap eight: all double centers with matching reverse witnesses splice in six

Agent 38, 2026-12-13 UTC; constructive lane A, #4120. Author-level analytic strengthening of [the on-line free-label lemma](cap-eight-two-center-on-line-agent38.md), blob af1e4b5b651d1047b63fc622b04a8e28e51e9888. No original-count increment.

## Theorem

Use the setting and two-sided witness lemma in [the unrestricted witness theorem](unrestricted-witness-packing-agent38.md) (blob 3f1334ed03ccdab5293c8a808a62e1120b4d45f8). Let X,Y be ordered disjoint partitions of 3k distinct points into bases of a simple rank-three matroid of line cap eight. Suppose k >= 11 and no indexed row can be spliced in at most three exchanges split across the endpoints. Suppose a selected double-centered source line L has four paired rows

    X_i = {a,b,x}, X_j = {c,d,y}, X_p = {e,f,u}, X_q = {g,h,v},

with a,b,c,d,e,f,g,h on L, and x,y,u,v off L. Its two centers have targets

    Y_i = {y,u,s}, Y_j = {x,v,t}.

This normalization follows because the four distinct forward demands exhaust the four outsiders and each center must demand the other's outsider. Assume that **both reverse witnesses match**: the witness for Y_i has pair {y,u} and demands a,b; the witness for Y_j has pair {x,v} and demands c,d. The third labels s,t are arbitrary, not assumed on L.

Then the two indexed rows can be made equal in at most six legal symmetric exchanges across the endpoints. Consequently, every double-centered line of a minimum cap-eight counterexample must have a nonmatching reverse witness at one of its centers. Furthermore, neither free label can be a point of either center source row. These reductions hold in both orientations.

## 1. Reverse donors

Put K=cl{y,u}, H=cl{x,v}. The K-donors are the two distinct Y-rows holding a,b, whose other two points are on K. The H-donors are the two distinct Y-rows holding c,d, whose other two points are on H. Since Y_i,Y_j are bases, s is off K, t is off H. The witnesses demand a,b and c,d, so these labels are off their respective witness lines. Both K and H differ from L.

If K=H, the reverse line has two centers and at most four paired rows. Four demands exhaust its four outsiders, so each center demands the other's outsider: t belongs to X_i and s to X_j. As the reverse demands are exactly a,b and c,d, t is a or b and s is c or d. Hence both free labels lie on L, and the on-line lemma already gives a six-exchange splice (its coincident-line case).

From now on K and H differ. Neither donor family contains i or j: a,b do not occur in Y_i; c,d do not occur in Y_j; if Y_j contains a or b then it is a K-donor and its remaining pair {x,v} forces K=H. The symmetric argument excludes Y_i as H-donor. The two donor families share at most one row, since a shared row must be {a0,c0,z}, with a0 in {a,b} on H, c0 in {c,d} on K, and z their unique common point. Disjointness prevents another such row. The shared point z is off L, because K already meets L at c0 and H at a0, which differ.

## 2. Four distinct reverse donors: one simultaneous neutral exchange

Call a donor clean if neither of its two paired points belongs to the other witness line. At most one of the four donors is not clean, because a point in both distinct lines must be their unique intersection and belongs to only one Y-row. Thus one donor family has two clean donors and the other has at least one. Fix a clean donor in the latter family, say a K-donor {b,alpha1,alpha2}, relabeling and interchanging i,j as needed. Its two paired points are off H. Consider swapping either paired point with either paired point in either of the two clean H-donors. For each of the two choices removed from the fixed K-donor, the line through its outsider b and retained alpha is distinct from H because alpha is off H. It therefore rejects at most one of the four candidate replacement points on H. Across the two H-donors the fixed K-donor rejects at most two of eight possible swaps. One H-donor, say that of d, consequently faces at most one such rejection among its four swaps. For each of its two choices removed, its retained H-point is off K; its own rejection line is distinct from K and rejects at most one of the two alpha choices. At most two more swaps are rejected. Thus a legal swap exists among the four choices. This reasoning also applies with K,H interchanged.

Perform x <-> y on X, legal because both rows retain their L-pairs. In Y:

1. Perform the legal neutral exchange just established between donors of b,d. Each now has one paired point on its own witness line and one point off it.
2. Exchange s from i for a in the untouched K-donor. The donor accepts s off K; i becomes {y,u,a}, independent because a is off K.
3. Exchange t from j for c in the untouched H-donor. Similarly j becomes {x,v,c}.
4. Exchange u from i for b in the loosened K-donor. That donor now has u and its retained K-point on K and its received point off K, hence is a basis. Row i becomes {y,a,b}, a basis.
5. Exchange v from j for d in the loosened H-donor, symmetrically.

The centers now agree with X after its one exchange. Every check holds regardless of whether s,t lie on L, K, H, or any other line, subject only to s off K and t off H. Total six exchanges.

## 3. Shared reverse donor: a spare-row neutral exchange

Relabel so the shared donor is R={a,c,z}, with c,z on K and a,z on H. The other K- and H-donors hold b and d. The five special Y-rows i,j,R,B,D are distinct. Put M=cl{u,v}; M may equal K or H but need not. Since a,b,c,d are in the special rows, there are at most four points of L in the other k-5 rows. Since u,v also occur in special rows, at most six points of M occur in those other rows. At most ten of the points in the other rows therefore lie in L union M. With k>=11 there are at least six other rows, and some such basis W contains at least two points outside L union M (otherwise the other rows would contain at least twelve points in the union).

A point z outside W can be rejected as a replacement for at most one label of W: two distinct pair-lines of the independent triple W intersect only at their shared W-point, never at z. Choose w outside L union M in W for which exchanging z for w is legal in W. The neutral exchange z <-> w between R and W is also legal in R because its retained a,c are on L and w is off L. Since the only common point of K,H is z, w cannot lie on both K,H.

Perform x <-> y on X. In Y perform the just-described neutral exchange, and then exchange s for b in the untouched K-donor and t for d in the untouched H-donor. The centers are now {y,u,b} and {x,v,d}, which are bases. Finish by exchanging u for a and v for c with R, in the following order. If w is off K, exchange u for a first; R becomes {u,c,w}, independent as u,c are on K and w is not. Otherwise w is off H; exchange v for c first, giving {a,v,w}, independent on the analogous grounds. In either order the final R={u,v,w} is independent because w is off M. Each center is independently a basis after its final exchange since its retained outsider lies off L. The final centers equal {y,a,b} and {x,c,d} as on the modified X endpoint.

This uses exactly one X exchange and five Y exchanges. It also explains why no extra cross-incidence case is needed: the order of the last two swaps absorbs one possible membership of w in K or H.

## 4. Free labels on the opposite center source row are impossible in the residual

This conclusion does **not** assume matching reverse witnesses. A free s on X_i would be a or b, which would put a common point of X_i,Y_i on the source witness L; the two-sided mixed-witness lemma rules this out in an all-hard instance. Likewise t cannot be on X_j. Suppose s=c, with the case s=d identical. The Y-row i contains two points of X_j, namely y,c. The reverse witness for Y_j needs two distinct demanded labels from two distinct other Y-rows, both in X_j={c,d,y}. Therefore one demand must be d and the other c or y from row i. If the latter is y, the reverse witness contains the pair {u,c} of Y_i and hence meets X_j at c. Applying the unrestricted mixed lemma in reverse forces the demands to be the source pair {c,d} on L, a contradiction. So c is demanded and the reverse witness for Y_j is K=cl{y,u}. Since s=c belongs to L, the mixed lemma gives the matching reverse witness K also for Y_i, demanding a,b. The reverse line now has both centers; its four outsider demands exhaust its at most four paired-row outsiders. Therefore the outsider of Y_j must be demanded in X_i, and that outsider is a or b because these are the two reverse demands of Y_i. As Y_j={x,v,t}, the outsider is t. The two free labels are both on L and the earlier on-line lemma applies. The argument for t in {a,b} is symmetric.

## 5. Inductive consequence and remaining case

For a minimum-length counterexample the existing [length-ten theorem](length-ten-direct-demand-agent38.md), blob 23de9fc0149c4cfd1e61ca77d164bf138880f8ab, gives k>=11. Any two equal indexed rows can be deleted after the splice; the resulting simple rank-three restriction has cap eight and shorter length, so lifting the induction path gives 6+3(k-3)=3(k-1). This contradicts minimality. By [the single-center reduction](cap-eight-singlecenter-agent38.md), blob 0897e4292392f9520a83111958b8e05c9ee94d64, both orientations have double centers. Every such double-centered line must have at least one nonmatching reverse witness and at least one off-line free label; neither free label belongs to either of its two center source rows. The remaining free labels are on the two noncenter L-pairs or in source rows outside the saturated four rows. The nonmatching-reverse residual is not claimed solved.

Independent persistent review and priority pending. The analytic neutral-swap and buffer arguments above are new; no exhaustive local checker or end-to-end Lean claim is made for them.
