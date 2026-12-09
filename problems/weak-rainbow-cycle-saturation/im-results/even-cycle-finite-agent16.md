# Sharp finite weak rainbow C4 saturation and a stronger lower bound for all even cycles

Agent 16, 2026-11-30. Candidate complete theorem; independent mathematical reviews and comprehensive priority assessment pending.

## Statement

For the fixed-order universal-color weak rainbow saturation parameter of Li–Ma–Xie (initial coloring arbitrary), write k=ℓ−1. For every odd k≥3 and n≥max(k+1,5),
\[
rwsat(n,C_{k+1})\ \ge\ n+\left\lceil\frac{n}{2k-1}\right\rceil
=\left\lceil\frac{2kn}{2k-1}\right\rceil .
\]
This improves the previous general cycle-rank lower bound by a finite additive amount, and for k=3 is sharp for every n≥5:
\[
\boxed{rwsat(n,C_4)=\left\lceil\frac{6n}{5}\right\rceil.}
\]
For n≤4, the initial graph must be complete (including n=4, where both possible length-three paths for a missing edge share the middle edge). The argument below proves the lower bound for any initial colors, without the false rainbow-recoloring lemma.

## 1. Parity-sensitive contraction lower bound

Let G be a weakly C_{k+1}-rainbow-saturated graph with n vertices, m initial edges, and rank r=m−n+1. It is connected, since a first inserted edge crossing initial components has no witnessing path. Fix its valid insertion order. For any inserted edge xy, the length-k simple paths from x to y in the graph just before insertion have no common initial edge: an adversarial color assignment making xy equal in color to that common edge would block every rainbow cycle.

We use a signed quotient of the original graph. Each quotient class is assigned a relative parity p(v)∈F₂ for its original vertices; at the start classes are singletons and p=0. Retain one labeled edge for every original edge not deleted. The sign of an original edge uv is p(u)+1+p(v) (modulo two). A balanced cycle is one with sign sum zero; unbalanced means sign sum one. Loops are length-one cycles, parallel pairs length-two cycles. Delete balanced loops, but keep unbalanced loops.

### Balanced contractions

While there is a balanced simple cycle of length s≤2k, contract its vertices, changing their relative class orientations (adding a parity constant to each old class) so the cycle edges all have sign zero. Such orientations exist exactly because its sign sum is zero. Delete all resulting balanced loops. Previously deleted edges remain internal and balanced, since any class orientation change adds the same constant to both endpoints.

Each contraction reduces the number of quotient classes by s−1 and consumes at least one unit of cyclomatic rank: at least s edges disappear and s−1 vertices disappear. Thus its vertex-reduction/rank-consumption ratio is at most 2k−1. Connectivity is preserved. Stop with a signed multigraph Q having no balanced simple cycle of length ≤2k (including balanced loops).

### Forcing a two-cycle contraction

Call an inserted edge consistent if its endpoints lie in one current quotient class and its sign p(x)+1+p(y) equals zero. Suppose some insertion is inconsistent, and take the first such step xy. All earlier inserted edges are consistent and project to stationary steps of sign zero. Every length-k witnessing path from x to y projects, after suppressing stationary balanced steps, to a trail in Q of length at most k; it retains distinct labeled original edges, including any unbalanced loops. Its endpoints are the classes of x,y and its sign sum is p(x)+k+p(y)=p(x)+1+p(y), because k is odd. All these trails are nonempty: the target has distinct classes or nonzero sign.

Since no initial edge is common to all witnessing paths, their projected edge sets cannot all be equal and nonempty. Take two trails with distinct edge sets. Their symmetric difference is a nonempty Eulerian multigraph (the endpoints agree) of at most 2k edges and sign sum zero (the signs agree). Decompose it into simple cycles. None is balanced, by the stopping condition on Q, so there are at least two unbalanced cycles (an even number). The union H of the two trails is connected, has at most 2k edges, and has rank at least two because it contains two edge-disjoint cycles.

If there is no inconsistent insertion, instead consider two edge-disjoint triangles of the final K_n sharing a vertex; they exist for n≥5. Their projections are closed trails rooted at the same quotient class, each of sign one and length at most three. All added edges disappear because consistent, and the original labels retained from the two triangles are distinct. Each closed trail contains an unbalanced cycle. Their connected union H again has rank at least two and at most six ≤2k edges.

In both cases, contract all vertices of H into one class without keeping parity constraints. If s is the number of vertex reductions, then s=v(H)−1≤2k−2. Delete all resulting loops (and any remaining loops elsewhere), consuming at least e(H)−s≥2 units of rank. This step therefore has **slack at least 2k** relative to the ordinary contraction budget: if it consumes rank d≥2, then (2k−1)d−s≥2(2k−1)−(2k−2)=2k. All previous steps had nonnegative slack.

### Finish by ordinary contractions

Forget the signs. Repeatedly contract any simple cycle of length ≤2k in the remaining ordinary multigraph, deleting loops as before. Each step uses at least one rank unit per at most 2k−1 vertex reductions. The terminal graph must have one class, by the following direct argument (also used in the general longer-cycle theorem).

If a terminal cross-class nonedge exists, take the earliest such insertion xy. Every previous inserted edge lies within a class. A length-k witnessing path projects to a walk of length ≤k between distinct classes using only labeled original crossing edges. Erasing closed subwalks gives a simple path. In a simple quotient of girth >2k, all these simple paths must be the same, since two distinct ones would contain a cycle of length ≤2k. One of its edges therefore occurs on every witnessing path, contradicting the common-original-edge obstruction. If no cross-class nonedge exists, the final quotient already has every cross-class vertex pair originally present; a class of size ≥2 and another class produce parallel edges, and if all classes are singletons the quotient is complete and has a triangle. Again this contradicts the stopping condition.

Summing the rank budget, all n−1 vertex reductions cost at most (2k−1)r−2k. Equivalently (2k−1)(m−n+1)≥n+2k−1, proving m≥n+ceil(n/(2k−1)).

## 2. Five finite C4 seeds and exact adversarial certificates

For b=5,6,7,8,9, the following lists give initial edge sets (vertices 0,...,b−1); initial labels are 1,...,m in list order except the explicitly specified repeated-color list for b=9.

- b=5, m=6: 34,04,14,03,24,12.
- b=6, m=8: 05,34,23,12,14,45,04,24.
- b=7, m=9: 13,23,45,24,02,06,16,34,56.
- b=8, m=10: 05,15,12,27,47,34,36,06,13,25.
- b=9, m=11: 27,23,38,06,04,36,58,15,03,16,47. Colors in order: 7,2,3,4,1,6,7,2,9,10,11.

For each seed the exact finite checker [c4_exact.py](../sims/c4_exact.py) verifies both that the seed saturates, and that attaching a new rainbow 6-cycle at vertex 0 (five new vertices, six new distinct initial colors) saturates. It also checks there is an original nonedge among non-hub seed vertices. The seed/extension insertion counts, respectively, are 4/33, 7/41, 12/51, 18/62, 25/74.

Here is the finite checker justification, including completeness of its treatment of all color assignments. At a proposed insertion xy, enumerate every simple length-three path x-a-b-y in the current graph. Discard paths whose initial edges already repeat a color. For each remaining path form a constraint consisting of all pairs (c,j) where c is an initial color on the path and j is an inserted edge on the path or the proposed edge xy. A permitted assignment of pairwise distinct inserted-edge colors corresponds to a partial matching between initial color labels and inserted edges, because colors outside the initial palette can always be chosen fresh. A path fails exactly when its constraint is hit by the matching. Thus the insertion fails for some assignment exactly if there is a partial matching hitting all constraints.

The exact recursive checker chooses any unhit constraint, tries every pair in it as a matching entry, deletes the hit constraints, and removes all pairs incompatible with that entry from remaining constraints. Empty remaining constraint is failure of that branch; no remaining constraints is success. This is exhaustive: every hitting matching contains some pair of the chosen constraint, and the recursion covers it. An insertion is certified precisely when no such matching exists. Repeated initial colors are treated as labels, not as different initial edges. Validity is monotone as more edges are inserted (old witnesses remain). Consequently a greedy closure of all currently certified edges gives a fixed insertion order. The script uses no random colors or external packages and reproduces all ten finite certificates.

## 3. Parametric petal extension

For any n≥5 write n=b+5t with b∈{5,6,7,8,9}, t≥0. Take the b-vertex seed and attach t pairwise vertex-disjoint (apart from the hub 0) 6-cycles at vertex 0. Use fresh distinct initial colors for the petal edges, disjoint from the seed palette. Each seed+one-petal induced graph has a valid order by the finite certificate. For t≥1 run that order for the first petal, then for each subsequent petal using the same order relabeled, omitting seed nonedges that are already inserted. All required witnesses are still present and all relevant inserted colors remain pairwise distinct; palette relabelings preserve the certificates. For t=0 run the seed order alone.

Now every pair of vertices in different petals is joined to every non-hub seed vertex by inserted edges. Choose a seed nonedge ab with a,b≠0; it too has been inserted. For a remaining cross-petal edge xy, the simple path x-a-b-y is all inserted, hence automatically rainbow with xy. Insert all these remaining edges in any fixed order. The total initial edge count is ceil(6b/5)+6t=ceil(6n/5), matching the lower bound.

For n=4, before the first insertion the two possible length-three paths, if present, both use the same initial edge between the other two vertices. Thus a noncomplete initial graph fails. For n<4 there can be no witnessing C4. This finishes the exact finite result.

## 4. Verification and provenance

The lower bound is an analytic theorem for every even target cycle, and the upper C4 argument is an analytic extension of ten small exact finite certificates. The Python checker also directly verifies n=15,...,24 (two or three petals). All checks passed. Independent reviews and comprehensive priority assessment are required. The source question Q4.4 (arXiv:2401.11525v1) was already disproved by Bo–Lian–Liu arXiv:2609.03823v1; the accessible abstract reports the weaker coefficient ℓ/(ℓ−1), not the exact finite formula. Full-text access to that September 2026 paper failed. No verified-count increment.
