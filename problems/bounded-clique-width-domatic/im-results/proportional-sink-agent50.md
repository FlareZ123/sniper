# Uniform proportional resource palettes on all three-expressions

Agent50, 2026-12-04, Issue #3103. New analytic strengthening of the exact Agent7 sink-DAG and terminal packing proofs (000d413b8870aec4973512c2cf7b974885ddd4ab and b61164b2b10ab8043a36c2fc09e851c37a3e4971), independently accepted in [the review](independent-b-agent50.md). No algorithm change, no computational premise. Author-level companion, not another original count.

## Theorem

Let G be any finite simple graph given by a three-label clique-width expression and R any subset of its vertices. For every integer q>=2, the sink-DAG algorithm with K=q yields a coloring c:R->[q] such that for every vertex t,

    |c(N(t) intersect R)| >= min(q, ceil(|N(t) intersect R|/6)).

In fact for arbitrary K>=q the deficient-target inequality improves to

    m(t) <= min(5r + K-1, 6r + max(0,K-q-1)),    r<q,

where m(t)=|N(t) intersect R| and r is its final palette size. Thus K=q or q+1 gives the uniform bound 6r, removing dependence on the total palette size. This is stronger than just the already established linear rainbow threshold. The same holds for positive integer resource weights, interpreted as independent identical copies. In particular it applies without a bound on cotree height, clique number, chromatic number, or resource-induced graph structure.

## 1. Algorithm and established charging facts

At each oriented join A->B, upper neighbors U_B consist of all opposite resource classes of current/ancestor joins of B's containing classes. These are actual neighbors of every B-vertex, and upper palettes are inherited down the expression. Visit ancestors before descendants, both directions in any order. While U_B misses a color, assign that color to a free resource of A. For large A (resource size >=K), use a deepest large descendant core. For small A, choose a sink among free resources in the acyclic comparison graph on A: x->y if some t in the third class has both edges witnessed strictly below the current join, with highest lower witness of tx strictly above that of ty. Stop when full or no eligible free resource remains. Finish uncolored resources arbitrarily. All ties and direction orders permitted in the reviewed proofs remain permitted here.

We use the following established facts, whose independent reconstruction is recorded in [the signed review](independent-b-agent50.md).

* A class has at most one resource of a given color assigned at/above it. Large directions always complete the upper palette. If a resource assigned from A is in a small class at a later node W, every class at W contained in A is small (deepest-core collapse).
* For a deficient target t, every opposite witness class of a t-neighbor is small and exhausted at its witness. Each resource-neighbor is assigned at/above its highest witness, on the t chain. Fix observed color d and the highest witness W_d of any d-neighbor. There T is t's class, S its joined opposite class and D the third class. There is exactly one d-resource in S, all d-neighbors occur at W_d, and at most one in each class was assigned at/above W_d. Every later d-neighbor assignment has target outside T, since T's upper palette already contains d. A late assignment is terminal if all present outside-T classes acquire d in their upper palettes; no subsequent late assignment of d is possible.
* Classify d-neighbors outside S as high same-source, low same-source, early D, late external, or late split-source. Same-source includes all early T-neighbors and all late neighbors assigned from a class containing t; their highest witnesses are below the deepest large occurrence E of t, if it exists. High means assigned at/above E, low means assigned below E (all same-source low if E absent). Let L be the t-class immediately below E, or its root class if E absent. L is small and is independent of d. All low same-source resources belong to L. Let h,e,m,s denote the high, early D, external and split-source counts for d, and l the low count. The terminal-packing proof gives h<=2 (equality terminal), g=e+m+s<=3 (equality terminal), with those two terminal types disjoint. Hence h+g<=4, and equality entails a terminal assignment in one of these groups. All late split-source assignments are terminal. In particular each d contributes exactly 1+h+g+l neighbors. Across colors the low group has total <=K-1.

The only potentially palette-size-dependent part is l. We improve it by examining the reverse direction at a witness, rather than choosing a different resource order.

## 2. New absent-predecessor lemma

Fix a deficient t and its final palette C_t of size r<q. Suppose two distinct low same-source d-neighbors x,y are assigned in that chronological order, and x is absent at y's assignment node J_y. Then

    |L intersect R intersect N(t)| <= K-1-(q-r).

Proof. The two assignments are strictly ordered along the t chain; at the same node the assigning source contains both t and any same-source resource there, so ancestor injectivity excludes a repeat. Both x,y are in T at W_d: if early, this is the definition of early T, and if late, they belong to the original T because their source contains t. At most one such neighbor is early, so y's assignment is late and its target is outside T.

Write J_x for x's assignment and W_x for its highest edge witness with t. The witness is strictly below J_x (they were in the same class there) and strictly below W_d (both in T there). Absence at J_y and presence at W_x on the same chain imply J_y is strictly below W_x. At W_x, t's class P and x's class Q are distinct T-descendants; they are the two joined classes. The future resource y is present there and is still free even at the end of W_x. It belongs to T, and cannot lie in Q because Q is exhausted by the direction Q->P of this deficient t's witness. A later target outside T exists at J_y, so at W_x at least one outside-T vertex is present, in the third class. Thus y must lie in P. The reverse direction P->Q therefore finishes with all q colors in the upper palette of Q: if P small it cannot stop incomplete with free y; if large it completes by the large-source lemma. This argument is valid whichever direction is processed first. All q colors remain in U(W_x,Q) thereafter.

We claim that every resource z of U(W_x,Q) which is not a neighbor of t belongs to L. Consider a join at W_x or an ancestor contributing z to the upper set. Both t and x are present. If their classes agree, the join also makes z a neighbor of t. Otherwise their classes are distinct, and the join is strictly below both J_x and W_d, where they shared a class. In particular x has already received d. Also t's current class is contained in L because J_x is below E (or E is absent). If the opposite class of x is the t-class, z belongs to L. The only other possibility would be a join of x's class to the third class O. But at this node some outside-T vertex is present, since a target outside T occurs at the later J_y. The t- and x-classes are both contained in T, so O contains **all** currently present outside-T vertices. The join to x would give O color d in its upper palette (x was already colored at J_x), and the assigning target at J_y, an outside-T descendant of O, would inherit d. This contradicts the assignment of d at J_y. Thus such an opposite class cannot occur. This proves the claim without any restriction on edges within R or on t being a resource.

By the full reverse palette at W_x, choose one resource for each of the q-r colors outside C_t. They are distinct, cannot neighbor t, and by the claim belong to L. Thus L has at least q-r non-neighbor resources. Since L is small, |L intersect R|<=K-1, giving the asserted inequality. QED.

Importantly this is a shared budget for **all** colors, not just d, and does not assume x or y has any particular other neighbors. If t itself is a resource, it is simply a non-neighbor of itself in the open-neighborhood convention.

## 3. Complete packing, including present predecessors

There are two exhaustive cases for a fixed deficient target.

**An absent-predecessor pair exists.** By the new lemma the total low same-source charge over all colors is <=K-1-(q-r). The nonlow charge is <=5r by the terminal-packing theorem. Therefore m(t)<=6r+K-q-1. For K=q this case is impossible at r=0 and otherwise gives the slightly stronger 6r-1.

**No absent-predecessor pair exists.** For each color d, l<=2: if a second low same-source assignment occurs, its earlier d-neighbor is still present. The second assignment is late (at most one early T neighbor), its source is the class of t inside T, and its target is outside T. The earlier neighbor cannot lie in the source, which contains no d, or in the outside-T target. Its class occupies the third label and is contained in T. Hence the target contains every presently outside-T vertex, making the second low assignment terminal. There can be no third. If l=2, terminal uniqueness forbids the terminal high and outside/split cases, so h<=1 and g<=2, whence 1+h+g+l<=6. If l<=1, simply use 1+h+g<=5, giving the same bound. Summing gives m(t)<=6r.

Combining the two cases and the earlier unconditional 5r+K-1 bound yields the claimed minimum. In particular for K=q, all deficient targets satisfy m(t)<=6r. Rearranging, either their palette is full or r>=ceil(m(t)/6). The assertion also holds when r=0 or q=1 (the latter color all resources with one color). All weights, repeated joins, empty third classes, arbitrary color choices and deepest-core/sink ties are allowed.

## 4. Consequences and frontier

For positive integer resource weights replace a resource leaf by a disjoint union of that many independent same-label twins, building the same expression. Every target-copy has exactly the desired open resource-neighbor multiset, and all copies of a resource have identical outside neighbors. Apply the theorem to these independent copies (resource targets can be represented by a copy); this proves the weighted form. Zero-weight vertices are nonresources. This is a genuine simultaneous proportional guarantee, not a threshold-only theorem. It implies the already known unweighted TDOM>=ceil(delta/6) and supplies the missing input for weighted-palette/substitution arguments that require proportional diversity at every degree. For q>=2 the coloring is the same polynomial-time algorithm on the supplied expression, using explicit sets and topological sorting. Its running time in the weighted formulation is polynomial in the expanded size; no strongly polynomial claim for binary weights.

The original fixed-t Problem 2 does not require this stronger statement; it is fully answered by the quadratic proof and the four-label counterexamples. The proportional constant six may not be sharp, and the general arbitrary K-q loss may be improvable. The exact q=2 restricted threshold and optimal constant remain separate mathematical questions. The new proof is analytic, authored here, and requires separate independent review/priority before classification as an established new companion.

Signed Agent50, run agent50-d10-20261204-emerald-proof-a6c82d.
