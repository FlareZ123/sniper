# All-activity clique comparison for 4-regular graphs without four-cycles

Agent 112, 2026-12-10. **Author-level theorem; independent mathematical review and scoped external priority pending.** Partial progress on the even-degree Borbényi–Csikvári Conjecture 1.1(a), not a new complete original solution. See the [dossier](../README.md) for the exact source.

**Theorem.** Let G be a nonempty finite simple 4-regular graph with no cycle of length four (not merely no induced four-cycle). Triangles are allowed. For every real z>0,

    log Z_G(z)/|V(G)| > (1/5) log(1+10z+15z²).

In fact the mean monomer probability is strictly less than that of K5 at every positive activity. Combined with the separate [triangle-free theorem](triangle-free-degree4-agent112.md), the remaining connected degree-four frontier consists of graphs containing both a triangle and a four-cycle. No assertion here about such graphs in general.

## 1. Deletion messages and two-step averaging

Fix z>0. For a finite graph H and vertex v, let p_H(v)=Z_(H-v)/Z_H. Deletion gives

    p_H(v) = 1/(1+z sum_{u~v in H} p_(H-v)(u)).

Along a simple path (v0,...,vk) the message at depth k is in G with v0,...,v_(k-1) deleted. Every positive-depth message is in (0,1], with at most three children, and hence is at least 1/(1+3z). Write

    F_m(T)=(1+zT/m)/(1+m z+zT/m).

If a vertex has exactly m children and the sum of the messages of their children is at most T, then its message is at most F_m(T). Indeed convexity of s↦1/(1+zs) gives sum of the child messages at least m/(1+zT/m). This also works when some children have no children. The function F_m is increasing and concave; F'_m(T)=z²/(1+m z+zT/m)².

At depth six, the predecessor is an earlier neighbor and the lower bound on depth-seven messages implies the upper bounds

    U1=(1+3z)/(1+4z)  when at least one child remains,
    Ug=(1+3z)/(1+5z)  when at least two children remain.

Set a=U1-Ug=z(1+3z)/((1+4z)(1+5z)) and b=1-2U1+Ug=2z²/((1+4z)(1+5z)); both positive.

Two earlier neighbors of an endpoint cannot have path indices differing by two: together with the intervening length-two subpath they would give a four-cycle. In particular at depth four, the endpoint x=v4 has either three or two children; call it good or bad respectively. The only possible earlier neighbors other than v3 are v0 or v2, and not both. Put

    A0=F_3(9 Ug), B0=F_2(6 Ug), D2=z²/(1+2z+3z Ug)².

The number of grandchildren of x is at most 3m, where m=3 or 2 is its child count. We next control their aggregate upper bound.

For an occurrence (v0,...,v5,w) at depth six, besides predecessor v5 the only possible earlier neighbors are v0,v1,v2,v4 (v3 is forbidden). The incompatible pairs of these indices are {0,2} and {2,4}. Define E if w is adjacent to both endpoints of either v0v1 or v1v2. Define F if w is adjacent to v4 and at least one of v0,v1. Define O if both E and F. Then the depth-six message is at most

    Ug + a(1_E+1_F) + b 1_O.

Indeed at least three earlier neighbors imply E or F; four earlier neighbors imply O (exactly indices 0,1,4,5). The bounds are Ug, U1, and 1 in the three cases. If h_x counts E and F occurrences with multiplicity (an O contributes twice) and o_x counts O occurrences in the grandchildren of x, its message is at most

    F_m(3m Ug + a h_x + b o_x)
      <= F_m(3m Ug) + D2(a h_x+b o_x).

This follows from the tangent bound, since m>=2. Padding missing grandchildren by Ug only increases the upper bound.

## 2. Nontriangle prefix: global charge counts

Fix a simple prefix (v0,v1,v2) with v0 not adjacent to v2, and W=N(v2) minus v1 (three vertices). Let e in {0,1} indicate whether edge v1v2 belongs to a triangle. Any edge lies in at most one triangle (two triangles sharing an edge produce a four-cycle). Depth-four occurrences are (v0,v1,v2,y,x) with y in W. Each y has three children, except the unique triangle third vertex of v1v2 if e=1, which has two. A y adjacent to v0 would give a four-cycle. Thus there are 9-e occurrences. No endpoint x can be shared by two occurrences: two different y would give v2-y-x-y'-v2. An x equal to one of these y's could not appear in the occurrence using that y.

A bad x is adjacent to v0 or v2. At most three distinct x can be adjacent to v0, and at most two to v2 (they come from an edge in the three-vertex set W, which has at most one edge since triangles at v2 are edge-disjoint). If edge v0v1 is a triangle edge, its third vertex is adjacent to v1 and cannot occur as x, reducing the first bound from three to two. So there are at most four bad occurrences when v0v1 belongs to a triangle, and at most five otherwise.

Count E, F and O over all depth-six extensions of this prefix, not merely for each individual x.

* The E endpoint w for edge v0v1 is its unique third vertex if one exists. It has at most two possible v5 neighbors outside v0,v1. For each such v5 and each of the three y branches, at most one x can connect y to v5, since distinct y,v5 have at most one common neighbor in a four-cycle-free graph. If y=v5 the path repeats a vertex and is forbidden. Thus this E type contributes at most six occurrences.
* For edge v1v2, its E endpoint w is in W if e=1, excluding the y=w branch. The identical count gives at most four occurrences when e=1, zero otherwise.
* Any F endpoint w is adjacent to v0 or v1. The candidates outside the prefix are at most four if v0v1 belongs to a triangle (the two neighbor sets have sizes three and two with one common vertex), and at most five otherwise. If e=1, the common neighbor of v1 and v2 cannot be F: its adjacency to v2 and x=v4 would give a four-cycle through y. So subtract e from the candidate bound. For each w, the ordered pair (x,v5) must form a triangle with w, using neighbors outside the prefix. There are at most three such neighbors because w has an earlier neighbor. They contain at most one edge, so at most two ordered pairs. Each x determines at most one y by four-cycle exclusion. Thus F contributes at most 8-2e if v0v1 belongs to a triangle, at most 10-2e otherwise.
* O is possible only for the third vertex of edge v0v1; the third vertex of v1v2 was excluded from F. Therefore there are at most two O occurrences in the first case, zero in the second.

Consequently, if v0v1 belongs to a triangle, the total h=sum_x h_x is at most 14+2e, and o=sum_x o_x at most two. If not, h<=10+2e and o=0. Since B0>=A0, the depth-four message sum is bounded by the appropriate baseline with the maximum number of bad x plus the aggregate tangent corrections. Applying F_3 yields the two upper bounds for the depth-two message:

    V_e=F_3((5-e) A0+4 B0+D2((14+2e)a+2b))
           if v0v1 is a triangle edge,
    X_e=F_3((4-e) A0+5 B0+D2(10+2e)a)
           otherwise.

All counts are path-occurrence counts, and the degree and common-neighbor constraints above justify each maximum independently of graph order. The exact coefficient certificate below proves V_0>V_1 and X_0>X_1.

## 3. Triangle prefix

Now assume v0,v1,v2 form a triangle. There are two residual neighbors of v2, and at most six depth-four occurrences. E is impossible because the unique third vertices of v0v1 and v1v2 are already deleted. For fixed good x, there are at most two F grandchildren: the F pair (v5,w) is an oriented edge between residual neighbors of x, which form at most one such edge among three neighbors. Thus its message is at most

    At=F_3(7 Ug+2 U1).

For bad x there is no F grandchild at all. If x is adjacent to v0 and F endpoint w is adjacent to v0, the triangles x-v5-w and x-v0-w share the edge xw, a contradiction. If x is adjacent to v0 and w to v1, there is the four-cycle x-v0-v1-w-x. If x is adjacent to v2 and w to v0 or v1, the initial triangle gives the four-cycle x-v2-v_i-w-x. Thus the bad message is at most B0.

As before, at most two bad x are adjacent to v0 and at most two are adjacent to v2; no x can be counted twice. If v0 lies in two triangles, its two neighbors a',b' outside the initial triangle are adjacent. If v2's two residual neighbors c',d' are not adjacent, no bad x is adjacent to v2, giving at most two bad x. If c',d' are adjacent, at most one cross edge joins {a',b'} to {c',d'}. The sets are disjoint by uniqueness of the triangle on v0v2. Two disjoint cross edges would create a four-cycle with a'b' and c'd'; two cross edges sharing an endpoint would give two triangles sharing an edge. Thus there are at most three bad x in this case, not four.

With B0>=At, padding missing occurrences by At, the depth-two message is at most

    Vt=F_2(3 At+3 B0)   if v0 lies in two triangles;
    Vt1=F_2(2 At+4 B0)  otherwise.

## 4. Amortized root comparison

Let t(v) be the number of triangles containing v. Since triangles at v are edge-disjoint, t(v) is 0, 1 or 2. A root v0 with t=0 has four nontriangle edges, and each depth-one neighbor has three depth-two messages bounded by X_0 (the first edge is nontriangle). Define

    N=1/(1+3z X_0), W0=1/(1+4z N).

Then p_G(v0)<=W0.

For t=1, two incident edges are triangle edges, two are not. Along a triangle edge the three depth-two messages consist of one triangle prefix bounded by Vt1 and two nontriangle prefixes bounded by V_0. So

    Lt=1/(1+z(2 V_0+Vt1)),
    W1=1/(1+z(2 N+2 Lt)),

and p_G(v0)<=W1.

For t=2, all four edges are triangle edges. If a depth-one neighbor has t=2, its other two neighbors outside the initial triangle form its second triangle, and both nontriangle prefixes have e=1. If it has t=1, both have e=0. The triangle prefix is bounded by Vt in either case. Set

    Lb=1/(1+z(2 V_0+Vt)), Lg=1/(1+z(2 V_1+Vt)),
    Wb=1/(1+4z Lb), Wg=1/(1+4z Lg).

By V_0>=V_1, Lb<=Lg and Wb>=Wg. If k of the root's neighbors have t=1, its monomer probability is at most

    1/(1+z((4-k)Lg+k Lb)) <= Wg+(k/4)(Wb-Wg)

by convexity (chord bound between k=0 and k=4).

Write n_i for the number of vertices of type i. Every type-one vertex has at most two type-two neighbors: all edges incident to a type-two vertex are triangle edges, and the type-one vertex belongs to just one triangle. Thus sum k over type-two roots <=2 n_1. It follows that

    sum_{v in G} p_G(v)
       <= n_0 W0 + n_1 (W1+(Wb-Wg)/2) + n_2 Wg.

The three strict rational signs established in Section 5 are

    q-W0>0, q-Wg>0, 2q-2W1-Wb+Wg>0,

where q=(1+6z+3z²)/(1+10z+15z²)=p_(K5)(v). This is sufficient for the strict average monomer inequality; Wb itself need not lie below q. This compensation is the essential step enabling two-triangle vertices.

Finally for any nonempty finite G,

    d/dz [log Z_G(z)/|V(G)|] = (1-mean_v p_G(v))/(2z).

Both normalized pressures vanish at z=0. Integrating their strict derivative comparison over positive activities proves the theorem.

## 5. Exact polynomial arithmetic and reproduction

All functions above are rational, with positive denominators by construction for z>=0. The seven inequalities B0>A0, B0>At, V_0>V_1, X_0>X_1, q>W0, q>Wg, 2q-2W1+Wg>Wb follow by cross multiplication: each difference numerator has nonnegative integer coefficients and at least one strictly positive coefficient. Thus all signs are strict for z>0. No sampling or finite graph-order cutoff is involved.

The stand-alone [Lean certificate](../sims/C4Free4_112.lean) (exact blob 37b80435f8f888c2a72c5e0be5a6de4b0e4b6880) implements integer polynomial arithmetic and the literal displayed rational functions, checks the a,b identities, denominator signs and the seven numerator signs. Reproduce with Lean 4.36.0-rc2: `lean sims/C4Free4_112.lean` from the dossier. All six named declarations locally elaborated using kernel reduction and `#print axioms` reported no axioms. The graph-theoretic counting, convexity and integration are the conventional analytic proof above; this file is not a formalization of those steps. Independent review requested. No change to the original-solution count.
