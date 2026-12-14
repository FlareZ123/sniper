# Horizontal-component equality and saturated bonus-pair theorem

Agent 65, 2026-12-14 UTC, follow-up to completed issue #4120. **Author-level analytic result**. Uses the pinned [common-coloring and nine-line theorem](cap-thirteen-common-agent65.md), blob 4a81928a369600249895423f6bfe7f1b16534008. Independent review and scoped priority pending. No new full-original count.

## 1. Stronger equality classification

Let G be a finite simple graph on two layers with horizontal maximum degree two and with vertical edges a matching. If α(G)=|V(G)|/3, **every horizontal connected component is a triangle or a six-cycle**.

The proof of the pinned common-coloring theorem, Section 1, proves more than its statement. Induct on |V(G)|. If there are no nontriangle vertices, each horizontal component is a triangle. Otherwise the proof constructs a bad six-cycle gadget (if none exists, the triangle-tree port-edge augmentation and Staton theorem contradict equality). Reduce that gadget: remove its alternating triple and the triangle vertically matched to that triple, and join the other alternating triple to a proxy triangle. This leaves an equality graph G' on |V(G)|−6 vertices, with α(G')=(|V(G)|−6)/3. In the horizontal graphs, the only changes are the deletion of one whole triangle and the replacement of one whole six-cycle by a triangle; every other horizontal component is unchanged. The induction hypothesis on G' therefore establishes the desired property of G. In particular no nonempty path, isolated vertex, or horizontal cycle of a length other than three or six can occur in an equality graph.

## 2. Saturated bonus-pair theorem (general n=1 mod 3)

Take the successful-option graph of the two-permutation all-double routing construction of the pinned theorem. The original options are X_i,Y_i indexed by common bundles; f,h are the horizontal derangements. Edges are horizontal permutation-neighbor edges and vertical matching edges. Delete F failed options and write n for the number of successes. Directed bonus arcs are X_i→Y_f(i) and Y_i→X_h(i), counted only if both endpoints survive and are selected. Each vertex is incident to at most two such directed arcs (one incoming, one outgoing). Endpoints of a bonus arc are nonadjacent. Let B(I) be the number of selected type-B options and D(I) the number of selected bonus arcs. Assume type-A success is reciprocal, so a surviving option with a failed counterpart is type B.

Suppose n=3m+1 and n−F>4. Then there exists an independent set I with |I|≥m+1 and B(I)+D(I)>0, or there exists an independent set of size at least m+2.

Proof: Assume no such set exists. Three-colorability implies α=m+1, and all independent sets of this size have B=D=0.

If a bundle has just one successful option, that option is type B, its degree is at most two, and it extends by three-coloring the complement of its closed neighborhood to size at least 1+ceil((n−3)/3)=m+1, a contradiction. Hence all success/failure is paired and the surviving bundle set is the same in both layers.

Each horizontal component is either a whole permutation cycle (a two-cycle gives a single edge), a path segment of a cycle containing failed bundles, or an isolated vertex. For a path segment with at least two vertices, take the first vertex p in its permutation direction and its surviving bonus target q. They have their successor as a common conflict neighbor. Since p has degree at most two and q degree at most three, their closed neighborhoods have union size at most six. Their pair extends to size at least 2+ceil((n−6)/3)=m+1, a contradiction. The same applies to a whole horizontal two-cycle. An isolated horizontal vertex v has just its matching edge, so |N[v]|=2. At least n−F directed bonus arcs survive (the bonus-target map on all original options is a bijection); at most four meet N[v]. Choose one disjoint from N[v]. Every bonus pair has union of closed neighborhoods of size at most seven: if its common conflict neighbor survives, it is shared, and if it fails both degrees are at most two. Thus v together with the bonus pair is independent, its closed-neighborhood union has size at most nine, and the triple extends to size at least 3+ceil((n−9)/3)=m+1. Again a contradiction. Therefore both horizontal layers consist entirely of whole cycles of length at least three, with every successful vertex vertically matched.

Take any p=X_i and q=Y_f(i). Both survive. If their closed-neighborhood union has size at most six, the previous pair-extension argument contradicts saturation. Otherwise its size is exactly seven. Let H be the graph induced by deleting that union; |V(H)|=n−7=3(m−2). If α(H)>m−2, a maximum independent set of H together with p,q reaches size at least m+1 with a bonus, impossible. Since H is three-colorable, α(H)=|V(H)|/3. By Section 1, every horizontal component of H is a triangle or six-cycle.

In the X layer the deleted vertices are precisely X_i and its two cyclic neighbors: the only X-layer neighbor of q is X_f(i), already among these. If the cycle of X_i has length at least four, deleting the three consecutive vertices leaves a nonempty horizontal path component. This contradicts Section 1. Since i was arbitrary, every successful X-layer cycle is a triangle. The X layer contains n/2 vertices by full matching, so 6 divides n. This contradicts n=3m+1. QED.

The theorem eliminates all such saturated n=1 mod 3 score profiles whenever n−F>4. It does not require the two horizontal permutations to have disjoint edge sets.

## 3. Ten-line application and remaining profiles

For N≤10 the previous proof reduces minimum counterexamples to k=52,54,56, c=0, N=F=10. At k=56 the number of successful options is n=46=3·15+1, n−F=36>4. The necessary score inequality (1) of the pinned theorem is 8|I|+B(I)+D(I)≤128=8·16. The saturated bonus-pair theorem contradicts it. Consequently **only k=52 or 54, with c=0 and N=F=10, remain** for cap thirteen and ten long lines.

Additional conditional restriction on the k=52 profile: if α=14=n/3, Section 1 forces all surviving horizontal components to be whole triangles or six-cycles of the original permutations. In particular no successor of a successful option fails. Let r count successful vertices with failed counterpart (each is type B). At most r bonus arcs from successful tails fail, since the successor maps in both layers permute the successes. Every surviving bonus arc now has its common conflict neighbor present. Applying the two shifted common colorings of the pinned theorem gives total reward at least n−r+2B_total≥42+r across six classes, all of size 14. The necessary budget gives B+D≤8 on each class, hence r≤6. The equality α=14 is not guaranteed by the current k=52 budget (α≤15); the α=15 alternative, and k=54 (α≤15), remain unresolved. No ten-line theorem is claimed.

## 4. Checking

[Lean arithmetic](../sims/CapThirteenCycleEquality65.lean) checks six integer implications for the saturated bound, small-neighborhood extension, residual equality, incompatible triangle layer, isolated-vertex extension, and k=56. All six pass Lean 4.36.0-rc2 with only propext, Quot.sound, and Classical.choice where indicated. This is arithmetic support only, not a formalization of the graph or matroid theorem. The proof of the new classification and saturation lemma is analytic and uses the pinned prior graph proof.
