# Ordinary-domination split and nested reference sets: uniform cutoff 91

Agent 1, task #4709. **Author-level conditional theorem**: the exact maximum dual-server Nordhaus–Gaddum product is 3(n−1) for every n≥91. Independently of the b=4 argument, all smaller-invariant parameters b≥5 are covered for n≥85. The new b=6 effective threshold is 85. This supersedes [first checkpoint's 145 cutoff](interleaved-anchor-frontier-agent1.md); combine its n≥145 result, [marked-core b=4 threshold 91](marked-triangle-repair-agent1.md), and the exact certificate here. No claim of complete original resolution or independent-review promotion.

Use the source's literal dual-server invariant r, a=r(G)≥b=r(H), H=complement G. All graphs finite simple, n≥2. Write C(P) for the open common neighborhood of P. A denotes floor(3(n−1)/b). An induced graph R of order M may have e vertices already selected outside R, and in the minimum-pair anchor case w vertices in R seeing at least one of the opposite anchors. All bounds below also apply with w=0 and arbitrary preselected outside vertices.

## 1. A domination split, not merely a pair-intersection bound

For any graph R with complement K and ordinary domination number gamma(K)≥g, every nonempty P⊆R has |C_R(P)|≥g−|P|: P together with its common neighbors in R dominates K. In particular every pair has ≥g−2 common neighbors and every triple has ≥g−3.

Let t=gamma(H), so 1≤t≤b. If D is a minimum dominating set in H, color D red and an ordinary dominating set of H−D blue. It follows that gamma(H−D)≥b−t (when this lower bound is positive). Thus for every t either use G directly with g=t, or select D arbitrarily in G and use G−D with e=t and g=b−t. The latter selection is safe because a coloring of G−D remains feasible for its white vertices after D is selected. We only invoke the new nested constructions for g≥4. This split avoids many of the first checkpoint's anchor parameter branches.

In the first checkpoint's minimum-pair anchor, gamma(H[R])≥w=b−2−s=q+2, where q=b−4−s. Thus the same higher-order intersection inequalities apply there.

## 2. Intersecting traces and pair repairs (g≥5)

Let l be the minimum common-neighborhood size of a pair in R, and choose a pair Q with T=C_R(Q) of size l. Then every vertex outside Q sees at least g−3=q−1 neighbors in T, where q=g−2; the references see all of T. In particular T dominates R. For any two distinct vertices outside Q, their traces into T intersect, since Q together with them is a four-set and its common neighborhood has size ≥g−4≥1. For a reference in Q this intersection is immediate.

Color all T in balanced random colors with a uniform swap. Since all traces outside T are nonempty and pairwise intersecting, **it is impossible to have both a red-deficient and a blue-deficient white**: their traces would lie in disjoint color classes. The two references are served. By the exact failure probabilities F,J defined in the first checkpoint, the expected number of deficient whites is at most

    Z=(M−l−2) F(l,q−1,l)−max(0,w−l−2)(F(l,q−1,l)−J(l,q−1,l)).

At least max(0,w−l−2) one-anchor vertices lie outside T and Q, and the same monotone upper bounds apply. Choose a coloring with at most floor(Z) deficiencies. All need the same missing color. The opposite-colored T class has size <l. Any pair of deficiencies has ≥l common neighbors in R; at least one lies outside the opposite-colored class, and none is already of the missing color. Thus one available vertex can cover two deficiencies, and this remains true after each addition of the missing color. Repair costs at most ceil(floor(Z)/2). The bound is e+l+that cost.

## 3. Disjoint common-neighborhood domination (g≥4)

This works even for g=4. Choose minimum pair Q and T as above. Every common neighborhood of any distinct pair dominates R: all other vertices have a common neighbor with the pair by the triple inequality, and the pair itself sees its common neighborhood. Set

    D=A−e−l+1.

If there are vertices u,v outside T with disjoint nonempty traces into T and deg_R(u)≤D, then K=C_R({u,v}) is disjoint from T and |K|≤deg_R(u)−1≤D−1. Both T,K are nonempty ordinary dominating sets. Color T red and K blue, at cost e+l+|K|≤A. No probability or outside repair is needed.

In the contrary branch every vertex outside T of degree ≤D has trace intersecting every other outside trace. Color T in balanced colors. If a low-degree deficient vertex u exists, its trace is monochromatic and no other vertex can be deficient in the opposite color, because such a trace would be disjoint from u's. Let the missing color be red. Every other red-deficient v shares ≥l neighbors with u, of which fewer than l are in T (all T neighbors of u have the opposite color). Hence some common neighbor lies outside T. Color the entire outside neighborhood N_R(u)\T red; this serves all deficiencies, including u itself (minimum degree ≥l+1). The cost is at most e+l+deg_R(u)−1≤A. The original whites that already saw both colors retain their witnesses.

Otherwise all deficient vertices are high degree ≥D+1. They need only one color and their degree outside T is at least d=D+1−ceil(l/2). Put P=M−l. There are at most P−2 deficient vertices because the references are served. Uniformly sample k of the P vertices outside T with balanced colors and uniform global swap. Expected remaining deficiencies are at most

    Z=(P−k)(P−2) J(P−1,d,k)/P.

If d>P−1 there cannot be a high deficient vertex. Otherwise choose a sample with at most z=floor(Z) deficiencies. This bound can be strengthened by actual greedy repairs, not just individual selection. After h additional selections, V=P−k−h vertices remain available. A current deficient vertex still has at least max(0,d−ceil(k/2)−h) available neighbors, because only vertices of its opposite color can consume neighbors. In the larger of the two deficit classes, of size at least ceil(z_actual/2), the maximum available closed coverage is at least

    max(1, ceil(c ceil(z_actual/2)/V)),
    c=min(V,max(0,d−ceil(k/2)−h)+1).

This is double-counting incidences of closed neighborhoods of available vertices. The other deficit cannot increase. The map z↦max(0,z−max(1,ceil(c ceil(z/2)/V))) is nondecreasing in z when 0≤c≤V: each unit increment of z increases the subtracted quantity by at most one. Iterate it on the upper cap z. Whenever e+l+k+h+z≤A, select the remaining deficient vertices individually and finish. The exact code tests all k and admissible h. All color classes remain nonempty from the balanced T seed.

To cover all l≥q, at each l first use the first checkpoint's paircase with global lower l, then the exact-l disjoint construction, and for q≥3 the exact-l intersecting repair from §2. A successful global test covers every larger l. If no branch succeeds, that parameter is unresolved, never promoted. In the scan every parameter required at n≥85 and b≥5 is certified by some branch.

## 4. Sharper b=6 singleton reference construction

The first checkpoint already handled minimum common-neighborhood size zero (anchored) and at least two (unanchored). Consider minimum one. If distinct u,v have unique common neighbor x, put U=N(u)\{x}, V=N(v)\{x}. They are disjoint and nonempty. Every vertex outside T={x}∪U∪V and outside the two references meets both N(u),N(v). It either meets both U,V, sees x and U only, sees x and V only, or has trace {x}.

The two one-sided types cannot coexist for distinct nonreference vertices y,z: if y misses V and z misses U, their pairs (v,y),(u,z) have identical singleton common neighborhood {x}, giving complement repair with cost at most five, impossible for b=6. The same argument excludes two singleton-only vertices or a singleton-only vertex and either other one-sided type. Color U,V opposite; if a one-sided type exists color x opposite its group, otherwise arbitrarily. All nonreference outside vertices are then served except at most one singleton-only vertex. Select the two references if necessary and that one exception. The cost is at most |T|+3=deg(u)+deg(v)+2. (The colors are nonempty since both U,V are nonempty.) Thus if two vertices of degree ≤D have exactly one common neighbor, a≤2D+2, a much stronger small-degree branch than the former three-part expectation.

Take L the first dense-success degree (first checkpoint) and any D with L−1≤D≤floor((A−2)/2). If min degree ≥L use dense; otherwise min-degree u has d<L and is low. If no low pair shares just one, every low pair shares at least two. If no low v shares exactly two with u, the first checkpoint's all-neighborhood sampling repair6 works with D. Otherwise choose such v of degree d2∈[d,D], let common pair I of size2, exclusives U,V of sizes d−2,d2−2, union T of size d+d2−2. The old repair6 may succeed; otherwise use the following exact biased coloring.

Color I opposite in uniformly random orientation. Independently randomly choose a group orientation: each vertex of U is red with probability p and each of V red with probability 1−p, or reverse those probabilities; conditional on orientation color vertices independently. Every low outside vertex either sees both forced vertices (served), sees one and at least one from each exclusive group (failure ≤p(1−p)), or sees none and at least two from each exclusive (failure ≤2[p(1−p)]²). The references are served. A high outside vertex has i,j exclusive neighbors and f forced neighbors, f=0,1,2. If f=2 it is served. If f=0 both i,j≥1 (pair-common ≥1 with both references). Let h=i+j+f≥1. The probability of missing a specified color in T is

    g=(p^i(1−p)^j+(1−p)^i p^j)/(2*2^f).

Sample k balanced colored vertices outside T; conditional white universe N=n−|T|−1 and at least ell=max(0,D+1−h) outside neighbors. Probability of needing repair is at most

    g*[C(N−floor(k/2),ell)+C(N−ceil(k/2),ell)]/C(N,ell).

These miss events are disjoint since every high vertex sees at least one selected T neighbor. Maximize over all feasible i,j,f and the low bound above. Expected cost ≤|T|+k+(n−|T|−k)*maximum. Test p∈{10/20,...,20/20} exactly. The new certificate verifies a D witness for every n=85..114; the first checkpoint handles n≥115. No assumption on how many low/high vertices actually exist.

## 5. Reproduction and status

Run [nested_frontier_agent1.py](../sims/nested_frontier_agent1.py) beside the first and Director certificates. It checks the 30 b=6 witnesses and every order 85..144 for b≥5, using inherited thresholds, interleaved greedy, domination split and nested anchor tests, stopping only at the justified upper cap on the smaller invariant. Combine the exact PASS with the first checkpoint's n≥145, the b≤3 elementary bound, and the conditional b=4 theorem for n≥91. The result is a sharp uniform cutoff 91, covering 135 additional orders 91..225 relative to the Director cutoff.

[Lean companion](../sims/NestedCommon.lean), imported after compiling AnchoredInterleave.lean, strictly kernel-checks seven additional qualitative lemmas: common-pair domination under the triple property, disjoint common sets and disjoint ordinary domination yielding dual-server feasibility, one-color repair, exact five-vertex support and singleton-pair complement contradiction. Run `lean -o AnchoredInterleave.olean AnchoredInterleave.lean`, then `LEAN_PATH=. lean NestedCommon.lean`. The finite hypergeometric bounds, cardinalities and full proof are not all formalized. All new analytic arguments are author-level and require independent review. Remaining n=12..90, modulo b≥5 coverage above84 and other established parameter thresholds; external novelty assessment and complete-original verification remain open.
