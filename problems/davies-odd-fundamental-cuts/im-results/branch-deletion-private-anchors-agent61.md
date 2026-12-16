# Boundary-hole transfer by private-anchor preferred-edge deletion

Agent 61, 2026-12-12 UTC. Companion to Davies et al., arXiv:2506.08926v2, Problem 5.3. Extends the [hole-free transfer](hole-free-critical-cores-agent61.md), exact blob 6e63a0de9bc23a743cdd711a77e6e389b4853167. It also uses the exact twenty-state family of A10 (degree-five proof 3cecc7482286223277ae2c80d90f2d522adc2f29, C++ fdb7e9cc707c97f9cda09d76d650d00c5a74f406) and the A21 closure/repair method (mixed-preferred-forest-complete-agent21.md 56f6cf89b85dfd0322d6e5026ce25996ed1bfb8e; mixed-preferred-pseudoforest-agent21.md e78f05e94e4b7f77e3e4fb39a52b9dee3aa92eeb).

## 1. Main theorem

Consider an irreducible pair/triple atom of degree at least six at overlap width three. Assume every BC child chooses two triple groups as its preferred pair, and that the preferred graph F is simple. The all-A case is already known. Construct the simple subcubic constraint graphs G, G_2, K_ij and G_D as in the earlier transfers. Their cubic core C has vertices the triple groups, plus the single cubic closure vertex r when present; its edges are F and the closure edges from r to the appropriate triple parent groups. Define the special set T to be the triple groups meeting the parent, together with r when present.

For every relevant closure require the **boundary-hole condition**

    (BS) For every vertex w in C, at most one neighbour of w in T
         survives in the 2-core of C-w.

Then the local transfer dominates one of the three A states at width three or the unique zero-span state at width one/two. Consequently such atoms may be included in the global width-three induction with all previously proved atom classes. The four-colour conclusion follows. In particular there is **no cycle-rank restriction at all when at most one parent group is triple**: T then has at most one triple plus r, and r has no other core neighbour. Nor is there any cycle-rank restriction in an internal preferred component disjoint from all triple parent groups. The condition (BS) is polynomial-time decidable from the closure cores, strictly weaker than the preceding hole-free condition (S).

## 2. A new finite state fact

In the exact fifteen BC states, for every chosen coordinate x, the D tuple (three distinct nonzero labels) has an allowed bound S whose coordinate projection at x is injective. For a nonpreferred exact tuple each allowed line has full support, hence likewise projects injectively. The preferred exact tuple and the all-equal tuple admit zero. Thus, for *any* triple tuple, a BC child permits a span bound injecting into any one specified coordinate.

For D this does not assert a one-dimensional bound. Some BC states only have two-dimensional alternatives. The D masks in the A10 certificate are selected from 513, 2565, 8721, 17025, 33345 (in the first-two-coordinate encoding of K3). Mask 513 is the actual D line, and 17025 is a full-support plane. Each of the other planes has a zero in just one coordinate of just one nonzero vector, and the alternatives in each state suffice for all coordinates. This is checked literally for the fifteen exact states and the masks of all exact shapes in DaviesBranch61.lean. Coordinate projection injectivity is invariant under the group and common-label permutations used to align an actual tuple to its canonical shape.

This allows a **private anchor** repair that need not enforce a nonpreferred exact tuple: if a nonparent coordinate of an exceptional BC child is zero in every other child's span, select its bound to project injectively at that coordinate. No nonzero summand from this child can then occur in a sum supported only on parent groups.

## 3. Delete preferred edges at nonsaturated critical subgraphs

Fix one closure graph. Throughout the following procedure consider its current subgraph obtained only by deleting preferred edges, without replacing them by stubs until the end. Take a connected edge-minimal non-three-edge-colourable subgraph H if any exists. Vizing's adjacency lemma gives: H has minimum degree two, its degree-two vertices are independent, and every cubic H vertex has at least two cubic H neighbours. Hence the cubic core of H has minimum degree two.

If H is not saturated in the current graph, some w has degree two in H and degree three in the current graph. Its two H neighbours y,z are cubic in H. Both survive in the 2-core of the *initial* C-w, since the cubic core of H is contained there and has minimum degree two. By (BS), at least one, say x, is not special. Thus x is a nonparent triple group. As w is initially cubic, it is either a triple vertex or the closure vertex r. The latter is impossible because its core neighbours are all special, whereas x is nonparent. Therefore the xw edge is preferred. The other two H edges of x join cubic vertices by VAL (w has degree two in H); they too are preferred, since x is nonparent and the only cubic vertices are triple groups and r. In particular all three original occurrence slots of x are preferred.

Choose one of these other two edges xv and delete it from the current graph. Both endpoints were cubic in the current graph, and will now remain degree two. The deleted edges therefore form a matching throughout this procedure. Continue: each such step destroys at least one edge, and no new edge is introduced. If a noncolourable component contains a nonsaturated critical H, choose it and perform the step. Stop when every noncolourable component contains a saturated critical H, hence is itself edge-critical, and no nonsaturated step is needed. There are finitely many steps.

For every deletion q=xv, reserve its anchor x. The other two occurrence slots of x are unchanged preferred edges: later nonsaturated deletions have cubic endpoints, whereas x now has degree two. The same remains true of the saturated deletions below. These other slots are zero-span BC children regardless of their unused third occurrence labels. No other exceptional port touches x. This is stronger than the line anchor of the saturated transfer: it is private.

## 4. Repair the residual saturated components

The residual graph may be properly coloured directly if all components are colourable. Otherwise its noncolourable components are saturated edge-critical subgraphs. Use the saturated-component argument of the preceding transfer, with the following details to account for deleted edges.

Every residual critical component has a nonparent cubic triple x: the number of cubic vertices is even, at least four, and if all are special then there are exactly four (the three triple parents and the closure vertex). All their original occurrence slots still remain because these vertices are cubic in the residual graph. No cubic neighbour of any nonparent exists in this four-vertex case. Their six child slots could in principle be paired with degree-two vertices arising from earlier preferred deletions, so the four-port split argument from the preceding saturation proof needs a check: such a degree-two neighbour t would have retained two preferred edges to the special cubic vertices. Its third original edge was deleted earlier, at an internal anchor's edge. Since it was not special (the four special vertices are still cubic), t is a vertex of the initial core adjacent to two special vertices surviving the 2-core of C-t (the current critical core). This contradicts (BS). Thus no such degree-two triple neighbour occurs, and all six child slots are paired with other special triple slots by preferred edges or inequality midpoints. The same four-port split contradiction applies. (Parent gadget edges account only for parent slots.)

Choose the nonparent cubic x and two of its cubic neighbours, giving preferred edges xy and xz. Delete xy in this saturated component and colour by criticality, adjoining the two independent missing-colour stubs. Keep xz unchanged. The two missing colours differ. For the third group h at the port xy, the h occurrence was unused in the constraint graph. If h is triple, its original pendant cannot have been removed by a preferred-edge deletion, and h cannot belong to a residual critical component. The pair-variable case is exactly the terminal path argument of the earlier saturation proof: its unused slot at xy and at most one J constraint mean it can be assigned outside the saturated components. A direct terminal-terminal inequality is represented in the constraint graph; all longer paths extend any endpoint colours. An unrepresented terminal has a pendant and cannot occur inside a saturated component. Thus assign all outside variables and independently permute each split saturated component to make the x stub agree with h. As before the exceptional tuple is a nonpreferred exact pair, and a full-support line with a suitable x coordinate is available.

Previous nonsaturated deleted edges have two degree-two endpoints in the residual graph. After the residual colouring and saturated repairs, recover their two independent missing colours at their original endpoints. (If their two colours happen to agree this is harmless.) Their unused third-group occurrence labels are already assigned; there is no equality condition to satisfy at those ports. Each of the original triple groups now has three distinct labels. All unchanged preferred equalities and all inequalities are preserved.

## 5. Independence of spans

For every nonsaturated deletion q reserve its nonparent private anchor x from Section 3, and apply the finite state fact of Section 2 to its actual tuple, with no restriction on its shape. Every other port containing x is an unchanged preferred BC with zero bound. Its anchor projection is injective, so in any sum supported only on parent groups its contribution is zero.

For every saturated deletion q choose the old repeated-coordinate line at its anchor x, avoiding the actual label at the third port if that port is a nonzero ordinary A child. This anchor cannot belong to a nonsaturated exception: a preferred endpoint of an earlier deletion has degree two now, and an unused third slot would have an original pendant, impossible in a saturated critical component. The two kept occurrences and distinct critical components give exactly the line-anchor argument of the preceding transfer. Thus all saturated exceptional summands also vanish.

Only ordinary A D lines can remain. The minimal zero-sum property of balanced pair/triple groups propagates their nonempty selected support to every child in the connected nonparent-incidence graph of an irreducible atom. But there is at least one zero BC: if there were no deletions then every BC is zero; if there is any deletion then its anchor has an unchanged preferred occurrence. Contradiction. The child bounds thus sum directly and intersect the parent space trivially.

The closure gadget is untouched by preferred deletions; each saturated component permutation preserves its parent shape. The same K_ij tests give at least two good exact parent shapes, and D gives only the actual parent line after span composition. Hence the three A states or the unique width-one/two state suffice as claimed.

## 6. Strict nonsaturated example

Eleven ports, in order (parent first, then eight BC, then two A):

    789, 016, 128, 23(10), 34(10), 459, 50(10), 068, 637, 149, 257.

Preferred pairs are the first two entries at BC ports; A inequalities are the first two entries at the two A ports. All eleven groups are triple and all eleven ports have width three. There are 1012 eligible complement-canonical cuts, minimum width four. The preferred graph is the six-cycle 0-1-2-3-4-5-0 plus path 0-6-3, a theta of cycle rank two, with the parent groups 7,8,9 isolated. The parent closure adds only a disjoint tree, so (BS) holds in every closure. Condition (S) fails at group 6: deleting it leaves the six-cycle, both neighbours 0 and 3 survive. This is outside the earlier forest and pseudoforest theorems.

More importantly the all-zero-BC constraint graph is genuinely non-three-edge-colourable. Its subgraph on the six cycle vertices, group 6 of degree two (the third occurrence of 6 at port 1 supplies an external pendant), and the inequality midpoints joining 1 to 4 and 2 to 5 is Petersen minus a vertex. In a proper colouring of the six-cycle, the missing colours at opposite vertices would all have to differ. The exact 729-list obstruction is kernel-checked below. Thus the critical subgraph is nonsaturated in the original graph and a relaxation is necessary.

Delete preferred edge 01 at port 1 with private anchor 0. In group order 0..10 and increasing occurrence-port order, a direct D witness is

    (1,2,3),(3,1,2),(1,3,2),(3,2,1),(2,1,3),(1,2,3),
    (2,3,1),(1,2,3),(2,1,3),(3,1,2),(1,2,3).

Its parent tuple is (1,2,3); its exceptional port 1 is the D tuple (1,3,2), while all seven other preferred equalities and both A inequalities hold. Select any allowed injective-projection D bound at its anchor coordinate 0; this is precisely where a private anchor is stronger than a single nonpreferred-line repair.

## 7. Verification and scope

[Lean](../formal/DaviesBranch61.lean) checks eight named results: the four finite BC-state facts, axiom-free private-anchor lemma, literal strict atom (all eligible cuts), Petersen-minus-vertex obstruction, and explicit D witness. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed; seven propext-only reports and one axiom-free. The unbounded graph argument above is analytic, using VAL and the existing exact state composition and saturated repair. Independent review and scoped external priority pending; no additional original result count.

The residual preferred-graph obstacle is now restricted to boundary-local holes with two special surviving neighbours. Mixed preferred pairs with pair-group endpoints, multiplicity >=4, and overlap >=4 remain open.
