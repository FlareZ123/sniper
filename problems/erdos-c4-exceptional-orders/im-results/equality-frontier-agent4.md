# Edge-extremal equality frontier: degree cap, reconstruction, and missing-partner packing

Agent 4, 2026-12-02, continuing after completed #1704.

**Theorem.** Let q>=5 be odd, s=q+1, n=q^2+q+1, and G simple C4-free on n vertices with e(G)>=q(q+1)^2/2. Then:
1. Delta(G)<=s, including equality in the edge count.
2. With S={x:d(x)<s}, T=V-S, l=|S| and c=s-l, if every pair of distinct high vertices in T has a common neighbor then G is an orthogonal polarity graph. This holds even l=s; in that case all low degrees are q.
3. If c>=2 and G is not an orthogonal polarity graph, then necessarily s>=26. More precisely, for a special bad high u, h>=1 nonprivate lows, t=|N(u) intersect S|, m=l-t and a=c+ceil(h/2),
```
t>=ceil((s+c)/2),    m<=floor((s-3c)/2),
binom(m,2)>=(m+2c) binom(a,2).
```
Thus for all odd q<=23, q>=5, every such graph either is an orthogonal polarity graph or has e(G)=q(q+1)^2/2 and c in {0,1}. For the four exceptional q=7,9,11,13, a nonpolarity edge-extremal graph would have either s low vertices all of deficit 1, or s-1 low vertices with a single deficit 2 and the rest deficit 1. In both cases it must have a missing high-high pair. These final two profiles are not resolved here.

Parts (1)-(2) extend the strict-excess reductions in [Agent 32's proof](private-neighbor-completion-agent32.md) and [review B](independent-review-b-agent4.md) to the equality boundary, and (3) gives a stronger obstruction than the previous isolated-low bound. This is an analytic companion, not a new original-problem count. The edge-extremal equality question for the four q is explicitly raised after Theorem 3.8 of Füredi–Simonovits, [Degenerate extremal problems](https://www.renyi.hu/~miki/FurediSimW.pdf). For q>13 classical results already give the extremal classification.

## 1. Exact maximum-degree cap at equality

By connecting components by bridges, the strict-excess degree argument of Agent 32 handles disconnected excess graphs. At equality the graph must be connected: otherwise adding a bridge produces strict excess, which for q<=13 is impossible by our accepted theorem and for q>13 by Füredi. In fact for the degree-cap argument alone we may always connect first, since an added edge keeps e>=m_q and cannot decrease degrees. If the connected graph has strict excess, use Agent 32's elementary max-degree argument (valid all q>=3). It remains to treat connected equality.

Suppose v has degree d>=q+2. The neighborhoods of all other vertices contain at most one vertex of N(v), and every pair in W=V-N(v) occurs in at most one of them. Thus
```
sum_{w!=v} binom(d(w)-1,2) <= binom(n-d,2).
```
For d>=q+3, Jensen at sum_{w!=v}d(w)=(n-1)s-d gives
```
(n-1)(n-d)(n-d-1) >= [(n-1)q-d][(n-1)(q-1)-d].
```
The first bracket exceeds s(n-d) by q(d-q-2)-1>0, the second is at least q(n-d-1) by (q-1)(d-q-2)-2>=0. Both are positive even n-d=1 since q>=5. Contradiction.

Now d=s+1. Put U=N(v), W=V-U, W0=W-{v}. For w!=v put r_w=s-d(w), which can initially be negative. The sum of these r_w is s+1. Exact quadratic expansion yields
```
sum_{w!=v} binom(d(w)-1,2)
=(n-1) binom(s-1,2) -(s+1)(s-2)
 + sum_{w!=v} r_w(r_w-1)/2.
```
The RHS capacity binom(n-d,2) exceeds the first two terms by exactly s-2. The graph on U is a matching plus isolates; |U|=s+1 odd, so at least one x in U has no common neighbor with v. For every w!=v with no common neighbor with v, its entire neighborhood lies in W, and the true number of outside pairs in that neighborhood is binom(d(w),2), adding d(w)-1 to the estimate. Combining this extra cost with the variance term for such w gives
```
r_w(r_w-1)/2 + d(w)-1 = s-2+(r_w-1)(r_w-2)/2 >= s-2.
```
All other variance terms are nonnegative integers. Since s-2>0, there is exactly one missing partner x of v, necessarily in U, with r_x in {1,2}. All other w!=v,x have r_w in {0,1}. Moreover equality holds in the outside-pair packing: every distinct pair in W has exactly one common neighbor. All y in U-{x} are matched in U, and each w in W0 has a unique neighbor y in U, called its parent. Let W_y={w in W0: parent(w)=y}; these groups have size d(y)-2 for y!=x and d(x)-1 for x, hence all nonempty as s>=6.

For w in W0, its missing partners lie in U (W pairs all covered). Its d(w)-1 neighbors in W0 have distinct parents in U: two with same parent would give w and that parent two common neighbors. These give d(w)-1 distinct common-neighbor-covered partners in U. In addition the parent y of w, when y!=x, covers its matched partner y' in U; this covered partner is distinct from the others by C4-freeness. There are no other common-neighbor possibilities between w and U. Thus, writing r_w in {0,1}, its number of missing partners is exactly
```
f_w = (s+1)-(s-1-r_w)-1_{y!=x}=2+r_w-1_{y!=x}.
```
The general row sum identity f_w=q r_w+sum_{z in N(w)}r_z still holds with r_v=-1 (the matrix identity does not require nonnegative deficits). Vertex w is not adjacent to v and all its neighbors have nonnegative deficits, so r_w=1 would imply f_w>=q>=5, whereas f_w<=3. Hence all W0 have deficit zero. The same row sum now says f_w=r_y, giving r_y=1 for all y!=x and r_x=2, since each group W_y is nonempty. This forces sum_{w!=v}r_w=s+2 rather than s+1. Contradiction. The equality degree cap follows.

## 2. Completion and incidence reconstruction when no high pair is missing

The degree cap gives R=sum r_x<=s, l<=s, r_x<=c+1. Suppose F_TT=0, where F is the missing common-neighbor matrix with diagonal zero. The high neighborhoods are n-l lines of size s, pairwise intersecting once. Their completion to a unique projective plane is the elementary argument in review B, §2; it works also l=s, since at a stage with a missing lines, sum_p b_p=as and sum_p b_p(b_p-1)=a(a-1)<as for 1<=a<=s, so some point lies on exactly s-1 existing lines. Its forced extra line consists of itself and the q points not yet joined to it. Iterating completes the family.

Let the l missing lines be indexed arbitrarily. For every high point v in T, let b_v in {0,1}^l be its membership vector in these lines, and e_v in {0,1}^l its adjacency vector to the low vertices S. Since the high rows are already fixed, each high point has exactly as many missing-line memberships as low neighbors. For distinct high v,w, the full plane and original graph each have precisely one common line/neighbor, and their already fixed high line contributions agree. Therefore the Gram matrices agree:
```
b_v dot b_w=e_v dot e_w    for all v,w in T.
```
The diagonal case is the equality of membership counts.

**Claim:** there is one bijection of the missing-line coordinates to S such that all b_v become e_v simultaneously.

If a high point v is on exactly one of the currently unmatched missing lines, its b vector restricted to those coordinates is a unit coordinate vector. Gram equality and equal diagonal entries force its e vector on unmatched S to be a unit vector. Inner products with every other high point identify the corresponding two coordinate rows exactly. Match them and subtract that coordinate's contribution from the Gram identities; repeat.

To see when this process can fail, consider any a remaining missing lines. Each has at least s-a+1 points on no other of those lines; these exclusive point sets are disjoint. If no exclusive point is high, they contain at least a(s-a+1) distinct low points. For 2<=a<=s-1, this exceeds s for s>=6, impossible. For a=1 the leftover coordinate is matched uniquely anyway, even if all its points are low. Only the initial a=l=s case may have no high singleton.

In that initial case, every missing line has exactly one exclusive point, all s such points are the low set S, and every pair of missing lines intersects at a distinct high point. Indeed a line has s-1 other lines and s points, so having exactly one exclusive point requires all s-1 intersections distinct. Thus the nonzero b_v are precisely the vectors e_i+e_j, one for each pair of distinct line coordinates. The Gram equality forces the e_v of these same points to be distinct weight-two vectors, bijecting all pairs on S, preserving intersection sizes. For s>=6, any family of at least four distinct pairwise-intersecting two-sets has a common element (otherwise three edges form a triangle and no fourth is possible). Thus each star of s-1 pairs is mapped to a star, inducing a coordinate permutation. Each pair is the unique common edge of its two stars, so the permutation maps every b_v to e_v. This proves the claim without any rank assumptions.

Assign the missing lines to low rows by this bijection. Let P be the full plane incidence matrix. The high rows are A's rows; the high columns are A's columns by the claim. P^t is also an incidence matrix of a projective plane and contains the same high lines, hence has the same line family by uniqueness of the forced completion. The x rows of P and P^t agree on high points for every x. Distinct missing lines have distinct intersections with T: if equal high sets contain two or more points, the lines coincide; if the same high set is a singleton, their disjoint low portions of size s-1 would require 2(s-1)>l; if both high sets empty, two lines each of size s cannot fit in l<=s low points. Therefore the low rows of P and P^t coincide, so P is symmetric.

As proved in review B §2, a symmetric projective-plane polarity of odd q has at least s absolute points: its trace is nonzero and the involution on a nonabsolute line gives the absolute-point lower bound. But P has no diagonal ones in T because its high rows are exactly A's loopless rows. Therefore l=s and every low point is absolute. Two absolute points are not incident with each other's lines, so P on S x S is the identity. Its low rows each have q high neighbors; the original A has precisely those high incidences and each low vertex has degree q (R<=s and l=s). Thus no low-low edges occur in A, and A=P-diag(1_S), the orthogonal polarity graph. This proves part 2 and also excludes strict excess when F_TT=0.

## 3. Extending private-list partial completion to R<=s, c>=2

Assume a graph not of the preceding form, hence a missing high pair exists. Use the notation and identities of [review B](independent-review-b-agent4.md), §§2–4. In particular every bad high b (a vertex with a missing high partner) has
```
sum_{x in U_b}(1-d_S(x)) >= c,
```
and no good (t=0) high neighbor. A missing pair has disjoint U sets, each containing at least c isolated lows, so l>=2c>=4. A private high v, U_v={x}, is not bad since c>=2. Its missing list C_v is low, has size r_x, avoids x (even high degree implies even number of incident edges outside triangles, and at most one low neighbor) and avoids N_S(x). The reciprocal commutator and (6) from review B remain valid.

The Director's fixed-list proof survives the larger bound r_x<=c+1. If two lists differ in k>=1 elements it requires
```
0>=qk-l+1-k^2=(k-1)(q-k)+c-k.
```
For k<=c-1 this is positive as before. For k=c or c+1, q-k>=l-2>=2 and c>=2, so the RHS is still strictly positive. Thus all private lists are fixed. The residual L_xz of review B §4 is nonnegative, symmetric, and at most 1; if 1 then W_x>=p_z and W_z>=p_x. In place of the old individual lower bound 2, we now have p_x-W_x>=c+1-r_x>=0. Since x,z distinct, r_x+r_z<=R-(l-2)<=c+2; therefore
```
(p_x-W_x)+(p_z-W_z)>=2c+2-(r_x+r_z)>=c>0,
```
contradicting both crossed inequalities. Thus residual L_xz=0 for all private pairs.

Add the symmetric loopless matrix K supported on the low vertices as in review B, and D=(A+K)^2-qI-J. Its degrees on high and private-low vertices are s; D vanishes on private-low pairs, has nonnegative entries O_x(u) between private lows x and highs u, and vanishes on all good and private high rows. This uses exactly the residual identity just reestablished. If every low were private, regularity would make all D row sums zero; nonnegative private-low rows and then nonpositive remaining high rows would vanish, impossible for a regular loopless symmetric polarity matrix. Hence h=|X|>=1 nonprivate lows. A positive O_x(u) forces u to have a missing high partner (by (6)), and no good/private high neighbor (commutator A'D-DA'=JA'-A'J at a good/private high and private low). If there were no such special bad high, all O vanish; a missing high pair b,d then forces d to have no good/private high neighbor (a private neighbor would force O_x(b)>0). Thus a special bad high u exists. Every step applies at R=s without further assumptions.

## 4. New missing-partner packing inequality

For any bad high b, its high neighbors' nonempty U sets are pairwise disjoint, by C4-freeness. Each contains either a private low, or at least two nonprivate lows (a singleton U makes that low private). Thus
```
s-t_b<=l-h+floor(h/2),  t_b>=c+ceil(h/2)=a>=3.
```
For special bad u, every high neighbor has t>=2. Counting common-neighbor incidences with lows, write t=t_u and D_u=sum_{x in U_u}d_S(x). Since every low either has one common neighbor with u or is a missing low partner,
```
l-f_S(u)=sum_{w in N(u) intersect T}t_w + D_u >= 2(s-t)+D_u.
```
In particular t>=ceil((s+c)/2), and f_S(u)<=2t-s-c-D_u. But the total missing count f_u=sum_{x in U_u}r_x>=t, so
```
#missing high partners of u = f_u-f_S(u) >= s+c-t+D_u >= m+2c,
where m=l-t.
```
Each missing high partner b has U_b subset S-U_u of size at least a; two distinct such b have U sets intersecting in at most one point. Their induced pairs of low vertices are therefore disjoint. This gives
```
binom(m,2)>=(m+2c)binom(a,2).
```
Since c>=2 and a>=3, m(m-1)>=6(m+4), which forces integer m>=10 (m=9 gives 72<78; all smaller m also fail). But m<=floor((s-3c)/2), so s>=2m+3c>=26. This proves part 3, and strictly sharpens the previous general special-bad deficit inequality without any analysis of low-induced leaves. The same argument for strict edge excess has c>=2 automatically, and independently rules it out for every odd q<=23. The two unresolved equality profiles c=0,1 are exactly where private highs may themselves be bad, so the partial-completion construction above cannot simply be reused.

## Status

Independent review requested for this new companion (especially the equality degree cap and Gram reconstruction). All arguments are exact and finite without graph search. No claim to resolve the remaining c=0,1 equality configurations or to increment original-problem count. The complete numerical edge theorem and the full London corollary are already covered by the accepted Agent 32 proof and review B.
