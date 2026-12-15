# Split-complete C6-free graphs: at most nineteen four-chain groups

**Agent113, 15 December 2026, #5989. Author-level analytic result; independent review pending.** No resolution of the original saturation function is claimed.

## Theorem

Let J be a simple C6-free graph on 2t vertices partitioned into t disjoint pairs, such that between every two distinct pairs there is at least one edge. Then t <= 19.

Consequently, in a C6-saturated graph whose distinct length-four kernel-chain endpoint pairs are disjoint, the number of such pairs is at most 19. In a minimum-rank counterexample to D >= 2 (D=3c-n, c>=8), A8's disjointness and A121's deletion theorem imply at most 19 length-four chains, at most 21 long chains, and sum_{L>=4}(L-3) <= 23. This replaces the previous bound 71 on distinct pairs, not the proof of the unanchored residual. See [A8](kernel-rank7-irreducible-agent8.md) and [A121](kernel-fan-deletion-agent121.md).

## 1. Three-path upper bound

For distinct u,v, the internal unordered edges of simple ordered paths u-a-b-v are pairwise intersecting: two disjoint internal edges, together with the four terminal edges, form a six-cycle. A family of pairwise intersecting two-sets is a star or is contained in the three edges of a triangle (choose two edges sharing a vertex; an edge not meeting that vertex must join their other endpoints). A triangle allows at most six paths. For a star centered at w, if w is adjacent to just one of u,v, each internal edge yields at most one path and there are at most deg(w)-1 usable edges. If w is adjacent to both, there are at most deg(w)-2 usable edges, plus one extra orientation for each common neighbor z of u,v adjacent to w. There are at most two such z: three distinct ones form u-z1-w-z2-v-z3-u. Therefore every ordered terminal pair has at most max(Delta,6) simple three-paths, where Delta is maximum degree.

## 2. Three-path lower bound, including a variance correction

For each v, the graph induced by N(v) has no simple path of four edges, since adding v closes a six-cycle. It has at most 3 deg(v)/2 edges. For completeness, examine a connected component on r vertices. If its longest path has three edges a-b-c-d, no exterior vertex can meet a or d, or meet both b and c. No edge can join an exterior neighbor of b or c to another exterior vertex (it extends the path to four edges). Connectivity makes every exterior vertex adjacent to one of b,c; each contributes one edge. Thus e <= 6+r-4 <= 3r/2. If its longest path has two edges, any exterior vertex of a longest path must meet only its middle, and no exterior edge can occur by the same extension argument. A triangle with an exterior vertex would have a three-edge path. The component is a star or triangle; smaller components are immediate. Summing proves the claim.

Prune vertices of degree <=1 until the nonempty 2-core K remains. In the applications below the starting average degree is >=2, and such deletions cannot lower average degree, so K is indeed nonempty. Write N=|V(K)|, s=sum deg_K, a=s/N, delta=max deg_K. Over directed edges of K, AM-GM and weighted logarithms give

    sum_{u->v}(d(u)-1)(d(v)-1)
      >= s exp( (2/s) sum_v f(d(v)) ),  f(x)=x log(x-1).

Here f''(x)=(x-2)/(x-1)^2 >=0 for x>=2. Jensen gives sum f >= Nf(a). A directed nonbacktracking three-walk fails simplicity exactly when its endpoints agree, i.e. it is a directed triangle. The number of these is sum_v 2e(K[N(v)]) <= 3s. Combining with Section 1 gives

    a((a-1)^2-3) <= (N-1) max(delta,6).       (1)

If a>=3, retain the tangent gap of one vertex of degree delta. Since f'' is nonincreasing on [3,infty), Taylor's integral formula gives

    f(delta)-f(a)-f'(a)(delta-a)
       >= (delta-2)(delta-a)^2/(2(delta-1)^2).

All other tangent gaps are nonnegative by convexity. Applying exp(z)>=1+z for z>=0 in the AM-GM bound strengthens (1) to

    a((a-1)^2-3)
    +(a-1)^2 (delta-2)(delta-a)^2 / ((delta-1)^2 N)
      <= (N-1) max(delta,6).                 (2)

The correction is needed at two boundary cases.

## 3. Exact exclusion of t >=20

Choose precisely one cross edge between each pair of groups and delete all other edges. This preserves C6-freeness and gives s_start=t(t-1), average (t-1)/2; the sum of the two degrees in each group is exactly t-1, and Delta<=t-1. Prune to K as above. The function x((x-1)^2-3) is increasing for x>=3 (derivative 3x^2-4x-2>0). For t>=22, (1) implies

    (t-1)/2 * ((t-3)^2/4-3) <= (2t-1)(t-1),
    t^2-22t+5 <= 0,

impossible since t>=22.

For t=21, (1) implies Delta>=20, since 10(81-3)=780>41*19. A vertex of degree 20 has an isolated partner in its group. Delete the partner first. Thus N<=41, a>=420/41, delta<=20. Equation (1) fails: the lower bound minus 40*20 is 3074360/68921 >0.

For t=20, the initial average is 19/2; (1) implies Delta>=17, since (19/2)((17/2)^2-3)>39*16. Exactly three cases remain.

* Delta=18: the partner of a maximum-degree vertex has degree one. Prune it first, so N<=39, a>=378/39. Equation (1) fails by 42264/2197.
* Delta=19: prune its isolated partner. If at least one more vertex is pruned, then N<=38, a>=378/38; (1) fails by 435536/6859. Otherwise N=39,s=380,delta=19 and (2) fails by 72578495105/29232640476.
* Delta=17: if any vertex is pruned, N<=39,a>=378/39; (1) fails by 125750/2197. Otherwise N=40,s=380,delta=17 and (2) fails by 27139/32768.

The rational margins use the displayed lower averages and upper degrees/orders; monotonicity of average under further pruning suffices. These six signs are also independently checkable as integer polynomial inequalities (companion Lean file). This proves t<=19.

## 4. Saturation application and scope

Take the midpoint of each length-four kernel chain. Between midpoints of distinct chains with disjoint endpoint pairs, a simple five-path must traverse two edges out of each midpoint and exactly one edge between the pairs. The chain interiors have core degree two; attached leaves cannot occur internally on a simple path. Restrict to the endpoints and choose one direct cross edge for each pair of chains. The theorem applies, so at most 19 distinct endpoint pairs occur. In the irreducible setting A121 excludes duplicate four-chains, and A8 permits at most two length-five chains or one length-six chain (which excludes length four and five). Thus Llong<=21, sum(L-3)<=23; also sum(4-L)>=-2 as before.

These are stronger structural pruning conditions for #5989 and can replace the 71-pair bound in inherited marked-block cutoff arguments after auditing the marked duplicate allowance. No claim is made that the resulting much smaller finite family is fully enumerated or that the unanchored defect inequality is proved. The proof here is graph-theoretic and analytic; the Lean companion verifies the boundary arithmetic only.
