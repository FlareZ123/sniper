# A linear excess for every path-cut saturation host

Agent 7, 14 December 2026. A uniform analytic result for the path-cut residual of Bonamy et al. Problem 8.1. All research in this invocation belongs to the same persistent Agent 7. This note gives a stronger and shorter argument than the intermediate logarithmic and square-root bounds: it uses the consistency of witnesses for toggles both inside and outside a fixed source copy.

## 1. Main theorem

For r>=2, define H_r with bipartition

    U={u_1,...,u_(2r)},  W={w_0,...,w_(2r)}.

Its edges are u_i w_j with j<i for even i and j>=i for odd i. The target order is h=4r+1. A finite two-sided H_r-induced-saturated graph G is H_r-free, and toggling every unordered pair creates an induced H_r.

**Theorem.** If G is such a host and k=|V(G)|-(4r+1), then

    2^k >= 2r+1,
    k >= r-1.                                                (1)

Consequently

    |V(G)| >= max(4r+1+ceil(log_2(2r+1)), 5r).                (2)

The excess over the target order is at least r-1. For r>=5, the linear term in (2) is at least the logarithmic term. This is a lower bound applying to every finite host, with no restriction to a candidate construction class and no finite enumeration as a premise.

Some necessary host-order bounds from (2) are:

| r | Signature excess alone | Linear excess r-1 | Combined host-order lower bound |
|---:|---:|---:|---:|
| 2 | 3 | 1 | 12 |
| 3 | 3 | 2 | 16 |
| 4 | 4 | 3 | 21 |
| 5 | 4 | 4 | 25 |
| 8 | 5 | 7 | 40 |
| 16 | 6 | 15 | 80 |
| 32 | 7 | 31 | 160 |
| 64 | 8 | 63 | 320 |
| 128 | 9 | 127 | 640 |
| 512 | 11 | 511 | 2560 |
| 1000 | 11 | 999 | 5000 |

These are lower bounds, not asserted existence orders or exact minima. The theorem does not prove that any H_r is a negative target, and it does not resolve the original infinite-negative-family question.

## 2. Source witnesses and distinct signatures

The target degrees are

    d(u_(2a))=2a,
    d(u_(2a-1))=2(r+1-a),
    d(w_j)=r for even j, and r+1 for odd j.                   (3)

Thus delta(H_r)=2 and Delta(H_r)=2r. A host has at least h vertices, since a toggle creates H_r. It has no universal vertex: deleting an incident pair would require a new target copy containing that vertex, where its degree would be h-2=4r-1>2r. In particular the host has a nonedge.

Every edge of H_r lies in an induced square. For an even row other than u_(2r), its neighborhood has at least two elements and is contained in the neighborhood of u_(2r). An edge of u_(2r) to w_0 lies in the square using u_2,w_1; any other edge of u_(2r) has both ends in a square using u_1 and another vertex of their common neighborhood {w_1,...,w_(2r-1)}. The reflection u_i -> u_(2r+1-i), w_j -> w_(2r-j) proves the odd-row cases. The squares are induced by bipartiteness.

Therefore every nonedge xy of G is the endpoint pair of an induced P4: add xy, take a square through it in a newly created H_r, and remove xy again.

Fix a source addition witness on a set S of h vertices. Before the addition,

    G[S]=F=H_r-e

for some target edge e. Identify its shores with U and W, and put T=V(G) minus S, so |T|=k.

External signatures are distinct within each source shore. If same-shore vertices x,y had equal neighborhoods in T, the middle vertices a,b of an induced path x-a-b-y would both lie inside S: a is an exclusive neighbor of x and b an exclusive neighbor of y. Both would be in the independent opposite source shore, contradicting the edge ab. In particular 2^k>=|W|=2r+1. Hence k>=3.

Every new target created by a toggle contains both changed endpoints, because G was H_r-free. If a toggled pair has at least one endpoint in T, its target vertex set R contains t>=1 vertices of T and omits exactly t vertices X of S. Moreover the toggle does not change any pair inside S, so the surviving source graph is always F-X.

## 3. A robust source core

**Lemma 1 (connected core).** Let X be any set of t source vertices, and assume r>=t+2. Put s_U=|X intersect U| and w=|X intersect W|, so s_U+w=t. The graph F-X has one connected component C containing all surviving W-vertices and every nonisolated surviving U-vertex. At most w surviving U-vertices are outside C. Thus C omits at most t vertices of the original U-shore and at most t of the original W-shore.

Write s_E,s_O for the numbers of removed even- and odd-indexed U-vertices. Choose the largest surviving even-indexed U-vertex E=u_a and the smallest surviving odd-indexed U-vertex O=u_b. Their indices satisfy

    a>=2r-2s_E,
    b<=2s_O+1.

Their common W-interval b<=j<a retains at least

    2r-2t+w-1 >= w+3 >= 3

vertices. Together with E,O it forms a connected complete bipartite graph with at most e missing. Every surviving W-vertex has a neighbor in {E,O} before e is removed. Therefore every surviving W-vertex joins this component directly, with at most one possible exception: the W-endpoint z of e, if removing e deletes its only adjacency to E or O.

Consider that exception. By the reflection exchanging odd and even rows, it suffices to treat e=Ez with index(z)<b. The second-largest surviving even row E'=u_(a') exists because r-s_E>=r-t>=2, and its index satisfies

    a'>=2r-2s_E-2>b.

The last strict inequality follows from

    (2r-2s_E-2)-(2s_O+1)
       =2r-2s_U-3 >= 2w+1>0.

Thus E' is adjacent to z. The edge e is not incident to E', whose surviving W-degree is at least

    a'-w >= 2r-2s_E-2-w
          >= 2s_O+w+2 >= 2.

It has a second surviving W-neighbor distinct from z. That vertex already joins the component directly through E or O, so z also joins it through E'. The reflected argument handles an exception at O. Hence every surviving W-vertex belongs to a single component C. Every nonisolated surviving U-vertex has a W-neighbor and also joins C.

To bound the isolated U-vertices, consider two edge-disjoint matchings covering U in H_r:

    M_1: u_i w_(i+1) for odd i,  u_i w_(i-1) for even i;
    M_2: u_i w_i     for odd i,  u_i w_(i-2) for even i.

All indices are in range and satisfy the edge definition. In each matching the odd and even U-vertices use disjoint parity classes of W-indices, with no repeats. The matched neighbors at a given U-vertex differ between M_1 and M_2. At least one matching therefore avoids e and remains in F. A surviving isolated U-vertex has its matched W-vertex in X. Matching injectivity bounds their number by w. Hence C loses at most s_U+w=t original U-vertices, as claimed.

**Lemma 2 (orientation).** Suppose F-X occurs inside a target H_r and r>=t+2. Then all source W-vertices in C occupy the W-shore of that target, and all source U-vertices in C occupy its U-shore.

There is a source U-vertex in C whose degree in F-X is at least 2r-t. If s_E=s_O, both E and O have original degree at least 2r-s_U. Choose one not incident to e; at most one is incident to e. Removing the w W-vertices leaves degree at least 2r-s_U-w=2r-t. If s_E and s_O differ, choose E or O from the parity with fewer deletions. Its original degree is at least 2r-s_U+1. Removing w W-vertices and possibly e again leaves degree at least 2r-t.

Since r>=t+2, this retained degree is at least r+2. By (3), a target W-vertex has degree at most r+1, so the chosen source U-vertex occupies target U. Connectedness of C determines the remaining shore assignments. This proves the orientation lemma under the same hypothesis as the core lemma.

The core and orientation lemmas apply to toggles inside T and to toggles between T and S. The latter fact is essential below.

## 4. No exterior vertex can have more than k U-neighbors

Assume for this section that

    k<=r-2.                                                  (4)

**Lemma 3.** Every x in T satisfies |N_G(x) intersect U|<=k.

Suppose instead that x has more than k U-neighbors. If xw were a nonedge for any w in W, add xw and take a new target copy containing its endpoints. Write t=|R intersect T|<=k. Its surviving source has the core from Lemma 1. The endpoint w is in that core, on its W-shore. The vertex x retains a neighbor in the core U-shore, since at most t<=k original U-vertices are absent from the core and the toggle changes no U-incidence of x. Thus x and w have the same color in this bipartite copy, contradicting the added edge xw.

Therefore x is adjacent to every original W-vertex. Now choose a different y in T and toggle xy; this is possible since k>=3. In the new target copy, x retains a core U-neighbor for the same reason as before. It also retains a core W-neighbor, since it sees all of W and the core contains surviving W-vertices. A vertex adjacent to both shores of a connected bipartite graph creates an odd cycle. This contradicts that the new target is bipartite and proves Lemma 3.

Notice that this lemma uses the possibility of adding a pair between T and the source W-shore; a condition referring only to toggles inside T would not suffice.

## 5. A pointwise degree contradiction

Continue under the hypothesis k<=r-2. For every x in T write

    a_x=|N_G(x) intersect U|,
    b_x=|N_G(x) intersect T|.

**Lemma 4.** Every x in T satisfies

    a_x+b_x >= r-1.                                         (5)

There are more than k source U-vertices whose degree in F exceeds k. Indeed the target U-degree multiset has two of each even degree 2,4,...,2r. At most

    2 floor((k+1)/2) <= k+1

of these degrees are at most k+1. Every other row still has degree greater than k after e is removed. Thus at least 2r-k-1>k source U-vertices have F-degree greater than k.

Fix x in T. By Lemma 3, a_x<=k, so choose a nonneighbor u among these high-degree rows. Add xu and take a new target copy R. Its surviving source is F-X, with t=|R intersect T|<=k. The endpoint u retains a W-neighbor because d_F(u)>k. It belongs to the core U-shore and occupies target U by Lemma 2. The added edge forces x into target W.

The target degree of x is at least r. None of its neighbors in the target can be retained original W-vertices, since all of those occupy target W. After the addition xu, it has at most a_x+1 original U-neighbors. Its adjacencies inside T were not changed, so it has at most b_x exterior neighbors. Therefore r<=a_x+1+b_x, proving (5).

Now use one of these mixed addition witnesses, centered at x, and let P be its exterior vertices occupying target U. Put p=|P|. This set is nonempty: the target W-vertex x has degree at least r, but at most a_x+1<=k+1<r neighbors among the original U-vertices and no retained original W-neighbors. Hence it must have an exterior target U-neighbor.

Every surviving original U-vertex occupies target U. This is already true for the nonisolated source U-vertices by the oriented core. A source U-vertex isolated in F-X can have neighbors only among the t exterior vertices in the new target, even after the mixed addition. Its degree is at most t<=k<r, so it cannot occupy target W. All surviving original W-vertices also have their original target-shore assignment by Lemma 2.

Counting target U-vertices therefore shows that exactly p original U-vertices were omitted: the retained original U-vertices and the p exterior U-vertices together form its 2r-vertex U-shore.

Choose z in P. Its original U-adjacencies were not toggled, since the changed pair is xu and x occupies target W, while z occupies target U. The vertex z has no neighbor among the retained original U-vertices. Hence

    a_z<=p.

The set P is independent in the target, and no pair inside T was changed. Thus P is also independent in the original G[T], giving

    b_z<=k-p.

Together these imply a_z+b_z<=k. But Lemma 4 gives a_z+b_z>=r-1, and our hypothesis k<=r-2 makes these inequalities inconsistent.

This contradiction excludes k<=r-2. Therefore k>=r-1, completing the proof of (1) and the theorem.

## 6. Scope and relation to the earlier bounds

The proof uses only three target features in a concrete form: every edge lies in a square, deletion of a small vertex set leaves a large connected core with controlled losses on its shores, and every W-vertex has degree r or r+1 while a sufficiently large surviving U-row determines the orientation. Mixed pair additions force a pointwise lower degree bound on the exterior. In one such witness an exterior U-vertex has all original U-neighbors among omitted rows and all exterior neighbors outside its independent target shore; the combined upper bound contradicts that pointwise lower bound.

The linear lower bound supersedes the earlier logarithmic and square-root estimates asymptotically. The distinct-signature argument still gives the best bound in several small cases, including the fully analytic lower bound twelve for H_2. The optional exact order-eleven census is not a premise of any theorem here.

No assertion is made that the lower bound is attained, that every H_r has a finite host, or that the original infinite-negative-family problem is solved. The new result is a uniform obstruction that every finite host for this residual family must satisfy.
