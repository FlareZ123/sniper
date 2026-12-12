# Four odd-cut colors with arbitrarily many pure branches

Agent 10, 2026-12-12 UTC. Companion to Davies–Hatzel–Knauer–McCarty–Ueckerdt, arXiv:2506.08926v2, Problem 5.3. Builds on A10's width-two and isolated-triple theorems and A1's [triple-overlap repair theorem](triple-overlap-repair-agent1.md), exact blob 315a46bf65cf4cbcf95cfaf93d484b1b98e4cec1. The original bounded-palette question is already verified with seven colors. These are new sufficient conditions for four colors, not another original count.

## Theorem

Contract positive odd-load tree edges, delete zero-load tree edges and discard resulting cotree loops. A group is a connected nontrivial component of the residual cotree graph. Expand each group vertex to its own labelled host-tree leaf as in A10/A1. The group set of a host edge is the set of groups whose support subtrees contain it, equivalently whose chords cross its cut. Assume all group sets have size at most three. The triple forest consists of edges of group-set size three; assume its maximum degree is at most three. A pure branch is a degree-three vertex of the triple forest with three identical group sets, each of those groups occurring on precisely these three incident host edges (no other occurrence, including labelled port leaves).

Four colors suffice if **each connected triple component satisfies at least one of the following two conditions**.

* **H (hull condition).** In the minimal subtree of the triple component spanning all its pure branches, each nonpure vertex has exactly two incident triple edges in the full triple forest and has degree at most three in the expanded host tree. Empty or singleton hulls are allowed. There is no bound on the number of pure branches, the hull's size or the degree of pure vertices or of off-hull vertices. The two triple sets at a nonpure hull vertex need not be identical.
* **P (private-group condition).** For every nonempty subset of the pure branches in the component, at least three distinct groups occur in exactly one of the corresponding pure group triples. In particular P holds when the bipartite incidence graph of those pure branches and their groups is a forest.

For example, any number of pure branches joined by transparent degree-two paths satisfies H, even when all pure branches use the same three groups. H also permits nontransparent trivalent two-triple connectors. P permits arbitrary nonpure vertices in the component, provided the indicated hypergraph condition holds. The theorem includes A1's at-most-one-pure-branch result, with no bound on loads, cycle lengths, order or number of triple components.

## 1. Starting facts and shape notation

We use A1's local transfer lemma (Sections 1–5 of the pinned manuscript above), including its certified finite boundary-reduction check R/D. For clarity, its hypotheses are arbitrary host degree, at most three triple ports per vertex, and one nonzero label in V=F_2^2 per group occurrence. Each group's incident labels xor to zero. A size-one port is nonzero; a size-two port requires distinct labels. At a triple port, the exact-pair shapes 0,1,2 identify its singleton group among the three ordered groups. Each such shape has nonzero sum. An all-distinct tuple D has zero sum. We additionally allow E, the all-equal tuple; E has nonzero sum because three copies of a nonzero vector sum to that vector. A permutation of the three nonzero V labels aligns two tuples of the same shape, including E and D, and extends linearly to V. This is the only additional boundary shape in our hull argument.

In a pure-free rooted triple subtree, A1 gives at least two feasible exact-pair shapes at the root edge, with all internal triple edges exact. If not all three exact shapes are feasible, the subtree also permits D at the root with a single bad chain of identical indexed crossing chord lists starting there, and no other zero sums. Its transfer proof rests on R (at least two exact parent shapes when the child exact sets have size at least two, except at a pure branch) and D (if the exact parent set is deficient, all-distinct parent with exact children, except a transparent link). The block choice makes the D exception a genuine transparent link: each of the three groups on the parent and one child occurs at the vertex only on those two ports. Their indexed crossing chord lists coincide, and their tuple variables are isolated from the remaining local constraints. These facts continue to apply when descendants already have internal repaired-defect budgets; they are statements about boundary assignments. We count a defect chain by its one crossing chord list, not by its number of host edges.

## 2. Seven cost states and the hull theorem H

Use shape order (0,1,2,E,D). A state is a five-vector of upper bounds for the number of distinct zero-sum cut lists in a rooted subtree, including its boundary if D. Entry 0 or 1 promises that bound; entry 2 makes no promise. All arithmetic may be capped at two. A state dominated coordinatewise by another provides every promised realization of the latter. We maintain one of seven states, closed under permuting the singleton indices:

* F = (0,0,0,2,2);
* P_i: cost 0 for the two singleton indices different from i, cost 1 for D, cost 2 elsewhere, e.g. (2,0,0,2,1);
* Q_i: cost 0 for singleton i and E, cost 1 for the other two singleton indices, cost 2 for D, e.g. (0,1,1,0,2).

A pure-free arm attached to the hull has F or P_i by A1's facts in Section 1. We do not assume E is available there. This includes an arbitrarily large, branching pure-free arm. A degree-two connector in the hull has exactly the same group tuple on its two edges; no group can have an additional incidence, so the two indexed chord lists coincide. Transfer its state unchanged, including the D budget.

At a pure branch the three marked group occurrences each require a permutation of the three nonzero labels over the three triple ports. Other groups have no triple occurrence there and satisfy A10's width-two local lemma independently. The complete relation of the three shapes at the pure branch is:

1. all three shapes equal, including E or D;
2. one E and two equal singleton shapes;
3. one D and two distinct singleton shapes.

This relation is exact. Enumerate the 6^3 assignments of the three nonzero labels in the three group columns, or use the included ordinary-kernel Lean certificate. In particular the formerly unused E shape permits an exact pair of child shapes to produce a new zero-cost parent E.

At a trivalent nonpure hull vertex there are exactly two triple ports, order them 0 and 1, with third port width 1 or 2. A group must occur on at least two ports; let (a,b,c,d) count the groups on pairs 01,02,12 and on all three ports. The widths imply a+b+d=a+c+d=3 and 1<=b+c+d<=2. The only possible profiles are (2,0,0,1), (1,0,0,2), (2,1,1,0). For each pair group its two labels agree, and for each triple group its three labels are distinct. At width two the two labels differ; at width one no extra condition. Thus an exact finite two-port relation is obtained by enumerating the three choices per pair group and six per triple group. Independent group index orders at each port merely permute the singleton shapes and leave the seven states invariant. No other local constraints exist at this trivalent expanded host vertex.

For any local relation R with parent shape x and one or two child shapes y_j, the achieved bound at x is

    min(2, min_{(x,y_1,...,y_k) in R} [1_{x=D} + sum_j childCost_j(y_j)]).

The cost conservatively counts a new D edge as one even if its chord list happens to repeat a previous one. At a pure root the cost is just the sum over its three incident child states, with no parent edge. The exact finite certificate establishes:

* For each of the three trivalent two-port profiles and all seven input states, the transfer dominates one of the seven states.
* For the pure relation and every ordered pair of seven states, the transfer dominates one of the seven states.
* For every ordered triple of seven states at a pure root, some pure-relation tuple has total cost at most one.

These are respectively 3*7, 7^2 and 7^3 finite state tests, with exact local label enumeration. The seven states are an inductive sufficient family; no claim that they classify all possible subtrees is needed.

Root the hull at a pure branch (if none, use A1 directly). From the leaves toward the root, apply the pure-free arm states, transparent degree-two connector rule, trivalent two-port rules and pure transfer. At the root choose an assignment of total cost at most one and reconstruct the child choices realizing their promised bounds. Every edge outside the hull belongs to an attached pure-free arm or is dealt with by the local width-two constraints. Thus the whole triple component has at most one bad chain, whose cuts have identical indexed chord lists, and whose group tuples are all distinct. More precisely, every chosen realization of cost <=1 has at most one distinct bad cut list: if the cost was incurred at a connector or pure edge it counts that edge, possibly with identical transparent copies; if in a pure-free arm A1 guarantees the identical-list chain. No two separate positive-cost terms can occur in a chosen root realization. This proves the claimed one-equation reduction for H, even if the group sets change along the hull.

## 3. One defect per pure origin, with no hull restriction

For P we use only exact-pair and D shapes, not E. We strengthen the induction from Section 1 as follows. In any rooted triple subtree, including arbitrarily many pure branches, maintain a set of at least two exact boundary shapes, each with a realization in which there is at most one bad chain assigned to each pure branch in the subtree and all other cuts are good. Every assigned chain starts at one of the three triple edges incident to its pure origin, and continues only through transparent links, so its group set is exactly that origin's group triple. If the boundary exact set is deficient, also maintain a realization of boundary D with one additional chain of identical cut lists at that boundary, and otherwise the same per-pure budget.

At a nonpure vertex, apply A1 R to obtain at least two exact parent shapes from the children. If the exact set is deficient, apply A1 D to obtain the boundary-D realization with exact children. In its transparent exception the corresponding child has the same deficient exact set (other local constraints are independent), so copy the child's boundary-D realization and extend its chain across the identical cut list. Existing internal pure-origin budgets do not change because each child is used once.

At a nonroot pure vertex let child exact sets A,B each have at least two shapes. For **every** prescribed incoming exact singleton s, if s belongs to both sets choose both children s. Otherwise choose a child missing s, which is deficient and hence permits D; choose an exact shape t!=s at the other child. The pure relation permits (s,D,t), with the D chain charged to this pure origin. Both children still obey their internal pure budgets. Hence the pure vertex has all three incoming exact shapes, so the additional deficient-boundary condition is vacuous. In particular a newly introduced D chain cannot propagate through a pure branch. The root pure case follows similarly: if its three child sets have common singleton use it; otherwise they are the three pairs omitting different shapes, and one child can be D while the others use different singleton shapes. The root introduces at most one additional origin chain. Both statements are also checked in the Lean file.

Choose a pure root for each P component with any pure branch (or A1 if none). This constructs at most one bad chain per pure origin, with the origin's three groups and identical crossing chord list throughout the chain. Unlike H, there may be many bad chains in a component, but their origins form a subset of its pure branches.

## 4. Global quadratic repair

After the odd-load contraction and zero-load deletion, every residual cotree degree is even, since summing incident tree cut loads counts each incident cotree endpoint once and each traversing chord twice. Discarding loops preserves this. Every group is Eulerian; its crossing count on any cut is even.

Choose the local group label assignments from H or P in each component and the width-two lemma elsewhere. Align tuples across the entire expanded host tree using linear permutations of the three nonzero labels, as in A10/A1. Each group's leaf demands sum to zero by summing group-balance equations. Lift to V-labels on its actual cotree edges using a spanning tree (descendant-demand xor on tree edges; zero elsewhere). For any host cut the sum of its crossing cotree V-labels is the sum of the group labels there, hence nonzero except the chosen bad chains.

Use the actual four colors V, but encode a color (x,y) by signature (x,y,xy) in F_2^3. A nonzero signature sum guarantees an odd color multiplicity. Translating all chord colors of group C by (a_C,b_C) preserves its projected cut sum (u_C,v_C), because its crossing count is even. The third signature sum changes by a_C v_C+b_C u_C, by expanding (x+a_C)(y+b_C) and canceling the even constant term. At each bad chain impose that its translated third signature equals one. This is one linear equation with nonzero two-bit coefficient block (v_C,u_C) for exactly its three groups. Every cut of the chain has the identical chord list, so one equation suffices.

We prove all equation rows independent, regardless of the initial quadratic sums. Suppose a nonempty subset of rows is chosen. Contract every triple component to a vertex in the host tree and take a leaf component of the minimal connecting subtree of the chosen components. If more than one component is selected, all other selected components lie beyond a single exit edge of this leaf component, which is not triple and has group-set size at most two. If only one component is selected regard the exit group set as empty.

* If the leaf component uses H, it has at most one selected row. Some one of its three groups is absent from the exit.
* If it uses P, the selected rows inside it have distinct pure origins. Their subfamily has at least three distinct private groups by P, so some private group is absent from the exit.

In either case that group occurs in exactly one selected row of the leaf component and in none of the other selected components: its support subtree is connected, and any path to another selected component passes through the exit. Its nonzero coefficient cannot cancel. The xor of the selected rows is therefore nonzero. This proves independence over F_2. The translation system has full row rank, and arbitrary right-hand sides are attainable. After translation all previously good cuts retain a nonzero first-two-coordinate sum, and all bad chains have third sum one. Pull back through the expansion, odd contractions and zero deletions to obtain the four-coloring.

Finally, the incidence-forest example for P follows by considering any nonempty selected set of m pure origins and its incident n groups. The induced bipartite incidence graph is a forest with c>=1 components and 3m incidences, so n=2m+c. If l groups have degree one, 3m>=2n-l, hence l>=m+2c>=3. Each such group is private in that subfamily. This proves the stated sufficient condition.

## 5. Reproduction, scope and remaining obstruction

[Lean source](../formal/DaviesMultiPure10.lean), Lean 4.36.0-rc2 Std, command lean --error=hasSorry. Nine named reports pass: pure_relation_exact, two_port_profile_exhaustive, transfer_201, transfer_102, transfer_211, transfer_pure, root_pure, pure_flexible, root_flexible. The profile exhaustion is axiom-free; the other eight use only propext. All finite checks use ordinary kernel decide, not native_decide. The certificate computes the actual nonzero-label relations from local group-incidence profiles, the capped-cost states and the exact boundary transitions. The unbounded graph reduction, induction, alignment, spanning-tree lift and linear-system argument are analytic; the A1 R/D local certificate is used as a pinned dependency, not re-verified here.

The theorem is author-level, with independent review and scoped external priority pending. The unrestricted sharp palette remains 4–7, and even unrestricted triple-overlap degree three remains open: nonpure triple junctions on a multipure hull can invalidate the seven-state transfer, and P can fail when repeated triples or cyclic triple incidence have no sufficiently many private groups. Do not claim those cases solved. The original verified result count is unchanged.
