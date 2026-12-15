# Twin-arm terminal theorem and dual-Horn reduction

Agent 104, 2026-12-15, director task [#5844](https://github.com/FlareZ123/sniper/issues/5844). New author-level partial theorem, strictly extending the [private-ear elimination](private-ear-elimination-agent104.md) on the same-cotree-port side. It uses [A132's exact candidates](exact-candidate-stars-agent132.md) and [independent component certificates](local-components-agent132.md). No unrestricted Q4 claim.

## 1. Definition and results

Use the graph, root, fixed BFS tree, gate, pure tree P, terminal binary/ternary sinks, cotree components, normalized distances, free isolated triples V_z={z,q,w}, and fixed marks M_* as in the private-ear paper. All binary sinks are marked; there is a nonroot pure fixed mark; every cotree component has at most one omitted vertex. Other ternary candidate lists may have been independently resolved by fixed endpoint choices. Write p for the BFS parent, q,w for the two cotree parents, k for their common depth, and A=lca(q,w), d=h(A).

Call an isolated free variable z a **twin-arm variable** if the two child subtrees of A containing q and w respectively each touch only z and each contains just its corresponding parent of z. These subtrees are necessarily private pure paths (each pure descendant must reach a sink). In particular p is outside both paths. Their lengths agree, their common port is A, and the two arm interiors are disjoint from the corresponding interiors of every other twin-arm variable. All three pairwise LCA depths are at most d, so D_z=d. No privacy or degree condition on the p-side subtree beyond the original graph assumptions is imposed.

**Theorem C (unconditional twin-arm terminal).** Suppose every remaining free isolated ternary is a twin-arm variable. Choose an ordinary state {z,w} or {z,q} at every such variable, arbitrarily except that if a fixed pure mark lies on one of its twin arms, omit that arm's cotree parent. Then the resulting marks form a doubly resolving set, of size at most c(G)+2 for literal endpoint selections. More generally the theorem applies whenever the non-twin candidate lists are independently resolved by the other marks. It permits arbitrary p-side branching, interleaving depths and cyclic dependencies. Distinct-cotree-port full private ears can first be assigned their parent states and included in the independent certificates (their critical lists are empty).

**Theorem D (mixed exact dual-Horn reduction).** In the general isolated residual, fix arbitrary legal states of the non-twin variables. The feasibility of completing the twin variables can be decided in polynomial time by a dual-Horn Boolean formula. Thus the exact CSP has an algorithm exponential only in the number of non-twin variables, with a polynomial twin completion at every leaf. This is a feasibility decision, not a claim that every non-twin assignment admits a completion.

## 2. A failed ordinary pair forces a private BFS-parent tail

Let all twin variables use the ordinary states of Theorem C, let M be the final marks, and suppose z has an unresolved candidate. Its critical list is separated by z and its marked cotree-parent ordinary family is separated by that parent. Relabel so w is marked and q omitted. Thus a failed pair must be x=anc(p,j), y=anc(q,j) at a depth d<j<=k, with equal distances to M. Let X=P_x, Y=P_y. These disjoint pure subtrees contain no marked pure vertex, since a rising route to a pure descendant has unique ancestry. If a fixed pure mark had been on either twin arm, the prescribed orientation and height-tight ancestry would separate the two ordinary families, so neither arm contains such a fixed mark.

Y is a private path to q, touching only z. Every marked sink touched by X must also be touched by Y, by equality of the tight rising distance to it. Hence X touches no marked sink except z.

Suppose X touches an omitted non-twin ternary t. Its cotree parents q_t,w_t are marked, so t is touched only through its BFS parent p_t. Put k_t=h(t)-1. The distance from x to q_t is k_t-j+2: the walk via t has that length, there is no tight pure ancestry to q_t, and bipartite parity excludes an intermediate value. Thus a shortest y-to-q_t walk has exactly one decreasing step. A noninitial pure down-step immediately backtracks. The only possible sink at the end of a rising prefix from y is z; descending from z reaches p in X, q in Y, or w, the leaf of the other private twin arm. A subsequent rising pure path cannot reach external q_t from X or Y (which contain no marked pure vertex), nor from w (a pure leaf distinct from q_t, since the free cotree triple is isolated). Hence the down-step must be first. The same argument applies to w_t. Both q_t,w_t descend from parent(y), while neither descends from x or y. Consequently x,y form the equal critical pair of t at depth j: e_t<j<=d_t+1, the common ancestor at j-1 is parent(y), and y is an offshoot child of it containing neither cotree parent. This contradicts independent separation of t's list. The argument includes omitted fixed full-private ears, whose critical lists are empty.

All other twin sinks are marked, and binary sinks are marked. Thus X touches only z, contains only p as its parent, and is a private pure path to p. This conclusion requires no assumption about the deeper structure of the original BFS-parent side.

## 3. Unequal-port normalization forces full privacy below the cotree LCA

Let H=h(z)=k+1 and let M_0=M minus V_z. Suppose the p-side subtree rooted at anc(p,d+1) touches another sink or contains a pure mark of M_0. Choose the largest l in [d+1,j-1] such that B=anc(p,l) has either property. The interval is nonempty because X has neither property. The child subtree of B toward p is then a private path to p, with no M_0 pure mark. Together with the two twin arms and z it forms a three-arm region with exactly two ports B,A, now of possibly unequal heights l>d. The two ports are distinct, and the interiors contain no M_0 mark. Indeed the private subtrees touch only z, and any fixed pure mark on a twin arm would have prevented the ordinary failure.

For any s in M_0, first-exit/last-entry through these ports gives, exactly,
```
d(z,s) = min(H-l+d(B,s), H-d+d(A,s))
d(x,s) = min(j-l+d(B,s), H-j+d(z,s))
d(y,s) = min(j-d+d(A,s), H-j+d(z,s)).
```
The common second term in the last two expressions is 2(H-j) plus the smaller of their first terms. Since H-j>0, unequal first terms would imply unequal distances to x,y. Equality therefore forces
```
d(B,s)-l = d(A,s)-d        for every s in M_0.
```
This is **normalized port equality even when the ports have different heights**.

If P_B contains a pure mark or touches a marked sink other than z, such a rising mark s belongs to M_0, and the normalized code at B equals h(s)-2l whereas the code at A is at least h(s)-2d. Since l>d, contradiction.

Otherwise P_B touches an omitted non-twin t through its BFS parent, with both marked cotree parents external. For k_t=h(t)-1, the distance from B to each cotree parent is k_t-l+2 by the one-down route, ancestry and parity. Normalized equality at A would require distance k_t-2l+d+2 to each. The height bound k_t-d forces l-d<=1. Thus l=d+1 and both distances from A are tight; A is a pure ancestor of both cotree parents. The pair B,A is the unequal critical pair of t at l (e_t<l<=d_t+1), because B contains its BFS parent and neither cotree parent. Its independent certificate contradicts normalized equality. This rules out the other property too.

Hence the entire p-side subtree rooted at depth d+1 touches only z and contains no M_0 pure mark. The originally arbitrary BFS-parent side has become a full private ear at precisely the post-LCA depth, as a necessary condition of an ordinary failure.

## 4. The boundary contradiction, now allowing other nonprivate twin variables

Let B=anc(p,d), with A the common cotree port. If A=B, all three arms attach to the same vertex. Its deletion disconnects them from the root (when it is not r), or from the nonroot pure fixed mark outside the arms (when it is r). The latter mark exists, since the failure precludes any fixed interior pure mark. Thus A and B differ. Now the same three-arm formulas with l=d give ordinary port equality d(A,s)=d(B,s) for every s in M_0.

Use the closed two-port propagation of the [private-ear theorem, Section 3](private-ear-elimination-agent104.md#3-proof-of-the-all-private-terminal), with the following important extension. At each step, the distinct equal-height pure roots x',y' have equal M_0 distances; their subtrees contain all three parents of z in total and each contains at least one. Neither root can lie in a private twin arm of another variable t, since that arm touches only t. If a marked twin t other than z were touched, equality to it would force it to be shared. At least one subtree must then contain a cotree parent of t. Being rooted outside the twin arms, it must contain their common port and both cotree parents, including the marked one. But no subtree contains an M_0 pure mark. This excludes every other marked twin even when its BFS-parent side is not private.

Marked non-twin ternaries are excluded by their independent ordinary candidate certificates, as in the earlier two-port proof: sharing without a marked pure descendant must place the BFS and unmarked cotree parents in the separate subtrees, with the marked cotree parent external. Any omitted non-twin is excluded by the one-down minimum-height argument of that proof. More explicitly, choose a minimum-height touched omitted t, whose marked cotree parents are external. Equal distances to each force a one-down shortest walk from the other root. A noninitial pure descent backtracks; a shared binary descent stays in the two subtrees; descent from z stays in them (all its parents are inside); no other marked ternary is touched. Lower omitted sinks are excluded by minimality, higher ones cannot reach the target with one descent, and an equal-height different omitted sink cannot have that marked target as cotree parent (one omission per F component), or as BFS parent (then all its parents would be marked). Both descents must be first, giving an equal critical candidate of t, already independently separated.

Thus only z and shared binary sinks are touched; all their parents are in the two subtrees. Together with their sinks the subtrees form a region whose only exits are the two upper parent edges. For exterior marks, equal root distances force equal parent distances (the two-exit min identity); interior binary marks have the same tight rising distance to both parents. Propagate upward, retaining all three parents of z in the union and at least one in each side until the upper parents coincide. Their deletion then disconnects the region from the root or the outside nonroot pure fixed mark, contradicting 2-connectivity.

This contradiction proves that no ordinary pair of any twin variable fails. All critical pairs are separated by their marked sinks. The independently resolved lists remain resolved, and the exact candidate theorem yields Theorem C.

## 5. Exact dual-Horn completion

For Theorem D, fix legal choices of all non-twin triples and retain the independent component marks. For each twin triple whose arms contain a fixed pure mark, choose the ordinary state omitting the supported arm. This loses no feasible solution: the two cotree parent distance coordinates agree for every vertex exterior to the twin arms by the arm-swapping automorphism; retaining one and the sink dominates all three types on exterior pairs. On an own ordinary pair the fixed arm mark covers the omitted family and the selected cotree parent covers the other, while z covers critical pairs. For any other mixed candidate, its interior vertex is a pure child in one twin arm at the same height as an exterior vertex; the fixed mark or selected parent on that arm separates by pure ancestry. Thus every other candidate remains separated after the replacement. (All non-twin variable parent marks are exterior.)

For a twin triple with no fixed mark inside, the graph automorphism swapping the two paths fixes every outside mark and every other triple pointwise. It takes one ordinary state to the other and preserves DRS feasibility; the drop state is unchanged. Therefore restrict it, without loss, to the two states
```
O_z=true : {z,w}      (ordinary)
O_z=false: {q,w}      (drop).
```
Fix all common w marks. For every candidate pair not already separated, include positive literal O_z if z distinguishes it and negative literal not O_z if q distinguishes it; discard tautologies (both literals from one variable). A negative literal is possible only when the pair meets the twin arm interiors of that variable, since exterior distances to q and w agree and w is already marked.

Every ordinary pair of a variable consists of ancestors of its own parents. A private twin arm of another variable cannot contain any such ancestor, because the arm touches only its own sink. An own ordinary pair of a twin variable has just one vertex on a twin arm. The first critical vertex and unequal critical partner are also ancestors of parents, and critical pairs of a twin variable itself do not enter its own twin arms (their depths are at most d+1, and equal critical partners cannot be ancestors of either cotree parent). Only an equal critical offshoot partner may enter some other twin arm. Consequently every candidate pair meets the twin interiors of **at most one remaining variable**. Each clause therefore has at most one negative literal: it is dual-Horn, including pure positive clauses and possible empty contradictions.

For completeness, solve it by starting all O_z=true. When a clause is false, either it has no negative literal, in which case every remaining feasible assignment would violate it, or it has a single negative literal not O_z, so O_z must become false. Iterate. Each variable changes at most once. Inductively every forced false value is false in every satisfying assignment: all positive literals of the failed clause have already been forced false. Thus termination without contradiction gives a satisfying assignment, and contradiction proves no completion for the fixed non-twin choices. Standard incidence counters implement the propagation in time linear in the formula size. The exact candidate theorem proves equivalence to literal DRS feasibility, not just satisfaction of a sufficient surrogate.

One can combine this with full private-ear elimination: the replacement boundary pair of a full private ear is exterior to every other twin arm (each boundary port is ancestor of a parent of that ear). Such extra conditions therefore contribute only positive literals on the remaining twin variables. In particular the reduction remains exact when branching only over non-twin non-eliminated variables.

## Scope

All-order graph proof is prose; exact candidate theorem and the independent certificate hypotheses are explicit. The new unconditional class is strictly broader than the preceding private-ear case on the same-cotree-port side: the BFS-parent subtree may touch arbitrarily many other sinks. The dual-Horn reduction applies to the mixed case, but does not itself settle feasibility for unrestricted non-twin variables. No original count change. Independent mathematical review and external priority pending.
