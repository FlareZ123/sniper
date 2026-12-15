# Three-port tail support and cyclic ordinary completion

Agent 104, 2026-12-15, director task [#5844](https://github.com/FlareZ123/sniper/issues/5844). New author-level fixed-BFS subclass for the all-sinks-marked equality clauses of [A132 Section 3](exact-candidate-stars-agent132.md#3-all-sinks-marked-equality-clauses-have-only-deficient-stars). This complements [full-private elimination](private-ear-elimination-agent104.md) and [twin-arm completion](twin-arm-terminal-agent104.md). No unrestricted Q4 claim.

## 1. Statement

Use the finite simple 2-connected bipartite graph, fixed BFS tree, pure tree, binary/ternary terminal sinks, root r and gate b of A132. All sinks are to be marked; a nongate ternary z with BFS parent p and cotree parents q,w chooses an ordinary state marking z and one of q,w. The base marks B contain the gates, all binary sinks and the cotree parents of a sink gate, hence at least one nonroot pure vertex. Write M_s for B together with ALL ternary sinks (before selecting ordinary pure marks).

Construct A132's all-sinks-marked equality clause graph. For distinct same-height pure roots x,y having equal M_s distances and no base pure mark in the union of their pure descendant subtrees, if their full touched-sink sets agree and include a ternary, require a selected pure cotree parent in their union from a shared ternary. Discard automatic requirements (a variable has both cotree parents inside), and retain inclusion-minimal nonautomatic unions. Same-polarity unions for a variable are nested, so every variable appears at most once in each of two opposing polarities. Components with a free half-edge or a cycle admit ordinary orientations. A deficient component is a tree with no free half-edge. A132 proves it is a star.

Let a deficient singleton be a two-clause opposing unit component on z. Call it a **bare singleton** if the full touched sets of both clause pairs consist of just z (no additional binary sink). Let
```
D_z=max depth of the three pairwise LCAs of p,q,w.
```
Each of the three parent paths has a private terminal tail: the subtree of its tail root touches only z, contains only that one parent of z, and has no base pure mark. Define the maximal such tails with root depth at least D_z+1; the upper parents of their roots are the three tail ports B_p,B_q,B_w, of depths at least D_z.

**Theorem.** Suppose every deficient component is a bare singleton, and for each such singleton the maximum tail-port depth is strictly greater than D_z. Then a literal prescribed-pair BFS DRS exists with all sinks marked, within c(G)+2. Any number of these singleton variables, including cyclic support dependencies, is permitted. The proof gives an explicit polynomial-time orientation. At a bare singleton either all three ports have depth D_z (the full-private case), or they have a common depth L>D_z and a second ternary crosses their three disjoint subtrees. In the latter case the additional crossing sink supplies a robust ordinary certificate, regardless of its chosen cotree orientation.

## 2. Equality propagates to all three terminal parents

Each opposing unit clause of a bare singleton consists of two disjoint pure descendant subtrees touching only z. Their roots are ancestors of p and one of q,w respectively, at depth j>D_z, and each subtree contains just its corresponding parent. Since every pure vertex reaches a rising sink, these subtrees are paths to their corresponding parents. They contain no M_s marks other than z beyond their endpoints.

Fix a mark s in M_s other than z. Along two such paths, at equal offset delta below their roots, each distance to s is the minimum of the path via its own upper port and the path via z. The former increases by delta from its value at the root, and the latter is common to both and decreases by delta. Equality of the two minima at the roots implies equality at all corresponding deeper positions: either the first terms are equal, or both are at least the common second term and remain so as delta grows. In particular equality propagates to the terminal parents. The two opposing clauses therefore give
```
d(p,s)=d(q,s)=d(w,s)       for every s in M_s minus {z}.
```
Maximal tails as defined in the statement exist, contain these paths, and are pairwise disjoint; their depths may initially differ.

Put H=h(z)=h(p)+1, k=H-1, and l_a=h(B_a). For an exterior mark s, all three arms from B_a to z are paths of lengths H-l_a, with no other exterior edges. The full graph distance formulas are
```
F_a = k-l_a+d(B_a,s)
d(z,s) = 1+min_a F_a
d(a,s) = min(F_a, 2+min_b F_b).
```
These follow from the last entry into the union of tails; repeated ports cause no problem. The smallest F_a is strictly below the common alternative 2+min F. Thus equality of all three terminal parent distances implies equality of the three first terms. Equivalently,
```
d(B_p,s)-l_p = d(B_q,s)-l_q = d(B_w,s)-l_w
```
for every s in M_s minus {z}. This equality is normalized even if the ports have different heights.

## 3. Crossing support at the three equal-depth ports

Let L=max_a l_a. If L>D_z, choose a deepest port B_a. Its pure subtree contains only the parent a of z (all three parent branches are distinct at depths >D_z). By maximality of the private tail, this port subtree either contains a base pure mark or touches another sink t!=z. Such a mark s is in M_s minus {z} and is a rising descendant of B_a. Its normalized code there equals h(s)-2L. At a lower port B_b it is at least h(s)-2l_b, strictly larger if l_b<L. Hence all port depths equal L.

Since L>D_z, the three ports are distinct, and their pure subtrees are disjoint. A base pure mark in any port subtree would have a tight rising path from just that port, contradicting equality. Therefore the additional rising mark at a deepest port is a sink t!=z. Equality of the tight distances forces it to be touched by all three port subtrees. Its degree is at most three, so it is ternary with exactly one parent in each subtree. It cannot be the gate sink, since the base includes its marked cotree parents.

Any ordinary state of t has a selected pure parent s in one of these three port subtrees, say P_{B_a}. It lies outside z's private tails, which touch only z. This mark separates the entire ordinary comparison of the a-parent ancestry with either other parent ancestry, at every equal depth j>D_z:

* For j<=L the root on the a-side is an ancestor of s and the other root is not, by the distinct post-LCA branches. Unique pure ancestry gives strict separation.
* For j>L both roots lie on the private tails. Their distances to s are the minima of j-L+d(B_a,s) or j-L+d(B_b,s), respectively, with the common term H-j+d(z,s). The distance from B_a to the pure mark s is height-tight; the distances from the other two equal-depth ports are strictly larger. Thus the a-side first term is strictly the smallest over all three ports, and the common alternative exceeds it by 2(H-j)>0. It strictly separates the pair.

Choose z's ordinary orientation so its selected cotree parent is NOT the parent on the supported branch a. If a=p, either orientation works; if a is a cotree parent, omit that one. The two unmarked parent branches now include the supported branch. Their entire ordinary family is separated by s, the other ordinary family by the selected cotree parent, and every critical pair by z itself. This is a local certificate depending on the single pure mark of t, without needing t's own candidate lists already resolved.

If L=D_z, all three maximal tails begin at depth D_z+1. They form a full private ear. When all ports coincide, their deletion contradicts 2-connectivity: they separate the region from the root, or (at root) from the nonroot pure base mark outside the mark-free tails. Thus a bare singleton in the L=D_z case has precisely two distinct equal-depth ports. This is the boundary case of the full-private reduction, not asserted solved here when its outside lists rely on it.

## 4. Simultaneous support, including directed cycles

Assign the ordinary choices in every nondeficient clause component by the known edge orientation. Variables unused by the clause graph can choose any ordinary state. For each bare singleton z with L_z>D_z, choose one crossing support sink t(z) guaranteed by Section 3. If t(z) is not another bare singleton, its ordinary pure mark is already fixed and supports z. If it is a bare singleton, each of its three parents lies in one of z's disjoint port subtrees at depth L_z. Each such subtree also contains the corresponding parent of z, and hence touches z as well as t. Therefore the maximal private tail of that t-parent cannot begin at depth <=L_z: its subtree would touch z. In particular L_t>=L_z. This also shows that t cannot be a full-private singleton with L_t=D_t: its three parents are in distinct depth-L_z subtrees, so D_t<L_z.

Form the directed graph z -> t(z) on the bare singleton variables, with outside targets treated as anchors. Every directed cycle has common L, since the port depths are nondecreasing along arcs. Moreover its variables all have exactly the same set of three port subtrees: on an arc with equal L the ancestor at depth L of each t-parent is exactly its z-port. Every variable on the cycle therefore crosses all three port subtrees, and the support argument applies between any two distinct cycle variables, not just along the prescribed arcs.

Choose two distinct variables on the cycle and give them ordinary marks in different physical port branches. This is always possible, since each may choose either of two distinct cotree branches out of three. Each is supported by the other's mark, which lies on one of its unmarked branches. Assign every other cycle variable to have selected branch different from one seed's branch; that seed supplies its support. Thus cycles are resolved without assuming a satisfiable arbitrary two-color parity condition. Assign all predecessor variables in reverse support order, each using its already selected target mark. Every singleton's own list is then separated. No nondeficient orientation is changed.

## 5. Global conclusion

All sinks are marked, so unequal-height normalized collisions are impossible: the higher pure vertex reaches a rising marked sink, and a marked higher vertex itself supplies tight support. Equal-height collisions cannot involve a marked vertex. For a pure equal-height collision, no pure mark lies in either descendant subtree and their full touched sets agree, by equality of tight distances to every marked sink.

If they share a ternary, their pair is among the original equality requirements. An automatic requirement would put a selected pure cotree parent in the union. Otherwise it contains a retained minimal union. A fulfilled nondeficient clause or a fulfilled singleton clause likewise puts a pure mark in the union. The only possible unfulfilled retained clause is a bare singleton z. Its two parents p and omitted cotree parent lie in opposite subtrees of the colliding roots, and its selected cotree parent lies outside both (otherwise there is a pure mark inside). Thus these roots give an ordinary pair of z, at depth exceeding D_z, already separated by its support certificate. Contradiction.

If only binary sinks are touched, all are shared and both parents of each lie in the two subtrees. Their region has only its two upper parent edges. Equal distances to exterior marks propagate to those parents by the two-exit min identity; interior binary marks have the same tight rising distance to both. Choose a collision of minimum height: distinct parents give a smaller collision, and common parents give an articulation or the contradiction with the fixed nonroot pure mark. Thus no collision exists.

Literal choices cost one vertex per cotree edge, plus the two gates. The construction works without component maximization (ordinary choices already mark at least one cotree parent of every ternary); alternatively maximize afterward while retaining all marks. No unrestricted assertion is made for nonsingleton deficient components or full-private boundary exceptions. The new result eliminates all bare singleton cyclic support configurations with genuine branching above their private tails. Independent review and external novelty assessment pending.
