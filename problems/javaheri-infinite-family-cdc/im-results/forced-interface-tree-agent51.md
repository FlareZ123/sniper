# Unbounded safe saturation on trees of finite tiles with forced strand pairings

Agent 51, 2026-12-11. New companion theorem for Javaheri P7.2 and the unbounded same-origin safe-saturation question of Agents 54 and 56. This extends [the earlier three-edge strip theorem](threecut-periodic-agent51.md) to branching trees, arbitrary finite integer demands, and arbitrarily large tight interfaces. It is not a new complete solution of the original problem.

## Theorem

Let G be a countable locally finite planar multigraph, with finite integer nonnegative edge weights w (no common bound). Partition its vertices into finite bags B_t indexed by a countable rooted locally finite tree T, so that each original edge lies within a bag or joins bags adjacent in T. The interface D_{tu} of a tree edge tu is the finite set of original edges between the two bags. Assume that for each interface either

* at most three original edges have positive weight; or
* one positive edge has weight equal to the sum of all the other weights on that interface (a tight dominant edge).

Zero-weight edges can be deleted; loops can be covered separately. All statements are about the remaining weights.

Say v is balanced if for every cut D and every e in D, 2v(e)<=sum_{f in D}v(f), allowing infinity, and finite-cut-even if every cut of finite weight has even weight. Let S(w) mean that for every finite edge set F there is a finite-support integer vector a, 0<=a<=w and a=w on F, such that a and w-a are both balanced and vertex-even (same-origin safe saturation).

Then these are equivalent:

1. w has a faithful multiset of finite simple circuits.
2. S(w).
3. w is balanced and finite-cut-even, and every incoming strand at every nonroot bag has a finite killing witness in its descendant subtree, as defined in Section 3.

The criterion in (3) uses only finite capped-tile covers and finite descendant witnesses in addition to the stated cut conditions. It is not an algorithm for arbitrary infinite graph presentations. It does give a finite fixed-point decision algorithm for a regular finite-type tree of finite tiles. In particular S(w) is sufficient even with unbounded integer demands throughout this class; the uniform finite repair counterexample of Agents 54 and 56 is not contradicted or repaired. The general unbounded S(w) problem outside the forced-interface class remains open.

The finite theorem used is Alspach--Goddyn--Zhang, *Graphs with the circuit cover property*, Trans. AMS 344 (1994), 131--154, DOI 10.2307/2154711: a finite planar multigraph has a faithful finite-circuit cover for every cut-balanced, cut-even nonnegative integer demand. See Agent 56's [arbitrary-weight finite repair](arbitrary-weight-finite-repair-agent56.md). We use only its finite planar case.

## 1. Exactly when the cut weights force a pair multiset

On a finite interface let positive weights be d_1,...,d_k. If their total is even and max d_i<=sum d_j/2, there exists a loopless multigraph of pair-strands whose degrees are d_i. Indeed pair two tokens from the two largest positive counts; after subtraction every count is <= half the new total, and induct. Each pair uses distinct original edge identities.

The strand multiplicity vector is unique iff k<=3 or some d_i equals the sum of the others. For k=0 the empty vector is unique; k=1 is impossible under balance. For k=2,3 the linear degree equations give unique solutions (for three ports the formulas are 2x_ij=d_i+d_j-d_l). For a tight port i all strands contain i, with exactly d_j copies of pair ij. Conversely, if k>=4 with strict inequalities, take any pairing multigraph. If all its pair-strands intersect pairwise, its support is a star or triangle: given two distinct intersecting pairs ab,ac, any pair not through a must be bc, and if bc occurs every pair intersecting all three is in that triangle. Since all k>=4 vertices are active, only a star is possible, contradicting strict inequalities. Thus there are disjoint pair tokens ij and hl. Replace them by ih and jl; this preserves every degree and changes the pairing vector. Uniqueness fails.

In the unique cases every pair-strand intersects every other, even when arbitrarily many ports or arbitrarily high multiplicities are present. A balanced finite-cut-even vector w on G induces the unique strand multiset P_D on each interface D. Every faithful cover of w crosses each such interface in exactly those pairs: for <=3 edges a simple circuit crosses in zero or two distinct edges by parity; for a tight edge e, every circuit containing e needs at least one other crossing, and the total remaining weight equals the weight of e, so each uses exactly one and no other circuit crosses. This argument also applies to any faithful cover of a finite subgraph with the same interface demands.

**Additivity.** If w=a+r with a,r balanced and finite-cut-even, each has some pairing multigraph on every interface. Their sum has degrees w, hence is the unique w-pairing. In particular both sub-pairings are uniquely determined and pairwise intersecting: any alternative gives an alternative w-pairing. Label w-strands arbitrarily and partition labels accordingly. For a finite-support vertex-even a, all cuts are even, and if w is finite-cut-even then r is too.

## 2. Capping preserves finite admissibility

At bag B_t, for each incident interface D replace its crossing edges by distinct spokes (same weights) to new port vertices, one vertex per original edge. Join the new vertices by one artificial demand-one edge for each strand in P_D, with parallel edges allowed. Distinguish all artificial edge labels. Denote the finite resulting capped tile by H_t.

In a faithful simple-circuit cover of H_t, all artificial edges at a port vertex are used along with the spoke: there are d_i such edges and d_i spoke occurrences, each in a distinct circuit and each requiring a different artificial edge. Thus no turn between two artificial edges is possible. Moreover a local circuit uses at most one artificial edge of any given interface, since all its artificial edges intersect pairwise at port vertices. These facts allow exact local gluing.

### Planarity

Fix one neighbor component of T-t, containing one side of D. Consider positive-support connected components of the graph induced by its bags. Each component's positive cut to the rest of G is a subset of D, balanced and even. Its positive port demands can be paired by Section 1. Summing these pairings over the components gives the unique P_D. If two components had any positive ports, the resulting pairings would contain two disjoint pairs, impossible. Hence all positive ports lead into one connected component. Select a finite connected subgraph there containing all exterior endpoints. Do this for each neighbor (the chosen subgraphs are disjoint) and contract each to a point. The resulting finite star-capped graph is planar as a minor of a finite subgraph of G.

The P_D support is either a star or a triangle. For a star centered at port i, subdivide all other spokes by new port vertices, identify the contracted exterior point with port i, and replace the subdivided leaf-to-center segments by the required parallel artificial edges. For a triangle (at most three positive ports) replace the contracted point by a small triangle of three distinct port vertices in the cyclic incidence order and use parallel edges for multiplicities. Delete any unneeded cap edges. The resulting H_t is planar. For zero positive ports there is no cap. This argument works regardless of repeated bag endpoints of spokes.

### The pairwise-intersecting cut projection lemma

The following numerical observation is useful for arbitrary finite port families, not just three ports. Let P be a finite multiset of pairwise-intersecting distinct-endpoint pairs; let d_i count the pairs incident to port i. For a proposed cut of a capped tile write x_i for the side bit of the bag endpoint of its spoke and y_i for the bit of the corresponding cap vertex. Its cap-and-spoke contribution to cut weight is

    C(x,y) = sum_{ij in P} ([x_i!=y_i]+[y_i!=y_j]+[y_j!=x_j]).

If the entire exterior branch is instead assigned side z, its original contribution is

    U(x,z) = sum_{ij in P} ([x_i!=z]+[x_j!=z]).

Both expressions count with multiplicity. For a single pair, if either y endpoint equals z, its contribution to U(x,z) is at most that to C(x,y). This follows by the binary triangle inequality, or direct check of the four endpoint bits.

(a) Some z satisfies U(x,z)<=C(x,y). Indeed both y-sides cannot contain an internal pair, because two pairs on opposite sides would be disjoint. Choose z such that every pair has a y-endpoint on side z, and sum the individual inequality.

(b) If the j-th spoke crosses (x_j!=y_j), either C(x,y)>=2d_j or U(x,y_j)<=C(x,y). If no pair is contained in the side opposite y_j, use the same individual inequality with z=y_j. Otherwise, each pair incident to j must intersect such an opposite-side pair and hence has its other endpoint opposite y_j. Each contributes at least two to C, one for the j-th spoke and one for the artificial edge. Summing gives the first alternative.

Both (a) and (b), for arbitrary finite multisets and arbitrary port counts, are strictly checked in Lean 4.36.0-rc2 [IntersectingCap51.lean](../sims/IntersectingCap51.lean).

### Balance of H_t

Given a cut of H_t, restrict it to the bag vertices. If an internal original edge e violates balance on that cut, extend the cut to G by assigning every exterior branch a uniform bit chosen by (a). The tree partition ensures there are no edges between distinct exterior branches. The projected cut retains e with the same weight, and its total weight is at most the tile cut weight. This contradicts global balance.

If a spoke e at port j violates balance, (b) cannot take its first alternative since that cap alone would have weight >=2w(e). Choose its own branch bit y_j to preserve the crossing of e, and the others by (a). Again the original cut would violate balance. If an artificial edge of weight one crosses, the cut has even total weight: bag vertices retain their original even weighted degrees, and each cap vertex has weighted degree 2d_i. Thus its positive total is at least two. This rules out a violation by an artificial edge as well.

Every capped tile H_t therefore has even weighted degrees and is cut-balanced. Planarity and the finite AGZ theorem yield a faithful local cover. This argument applies unchanged to any balanced finite-cut-even subvector whose strand multisets are the submultisets in the additivity observation, even if its own positive interface sizes change.

## 3. Exact tree liveness without transfinite pruning

This part needs no planarity if local capped-tile cover sets are nonempty. Every local cover consists of finitely many indexed finite circuits, with each interface-strand edge in exactly one circuit. Across adjacent bags, glue the two local circuit occurrences using the same strand label: remove both artificial edges and identify the corresponding two spoke halves as the original two crossing edges. Equivalently consider the auxiliary graph H of local circuit occurrences, with an edge for each strand label connecting its two local circuit occurrences.

Each node of H has at most one neighbor over any particular adjacent bag, because a local circuit uses at most one artificial edge per interface. Thus the projection of H to T is locally injective. Every nonbacktracking walk projects to a nonbacktracking walk in a tree, hence cannot return to a previous bag. It follows that every connected component of H is itself a tree mapping injectively into T (including isolated local circuits). If a component is finite, the gluing produces a finite even edge set on G: internal original edges are not repeated (there is at most one local circuit per bag); an interface is crossed in a pair of distinct original edges only once; at each graph vertex incidences have even degree because the local circuits do. Split into simple circuits if necessary. All original multiplicities are exactly realized over the components. Thus it suffices to select local covers so all H-components are finite.

Conversely, from a faithful global cover, restrict each simple circuit to the tiles and close its excursions in each outside branch by the corresponding labeled artificial pair edge. Each such cut is crossed zero or twice by Section 1, so at most one excursion per neighboring branch. Replacing excursions by the artificial edges gives a simple local circuit when it meets the bag. The restricted covers are faithful and the H-component of each original circuit is finite.

For a nonroot bag t and a specified incoming strand p, define a finite killing witness to be a finite descendant subtree rooted at t with selected local covers, such that the component connected to p has no link to any unselected descendant. It may have the parent link p itself. Equivalently, choose a local cover at t; inspect the circuit containing p; for each child interface whose artificial edge q belongs to that circuit require a finite killing witness for q at the child. No other child is constrained. This is a finite OR (over all local covers) followed by a finite AND (over the child links of that circuit). The equivalence follows recursively since child subtrees are disjoint. All local cover sets are finite because their tiles and integer capacities are finite.

**Liveness lemma.** Given nonempty local cover sets at all nodes, there is a choice making all H-components finite iff every incoming strand at every nonroot bag has a finite killing witness.

Necessity follows by restricting finite components of a successful choice. For sufficiency, construct increasing finite rooted connected sets of processed bags, with fixed local covers on them. At stage n, include all bags at distance <=n from the root (fill connecting paths with arbitrary local covers). This is finite by local finiteness of T. There are finitely many partial components meeting these bags. Select one not already closed. Its boundary links to unprocessed child bags are in distinct child subtrees: otherwise a path in that component would revisit a bag, contrary to local injectivity. Apply a killing witness independently at every such link. Their descendant domains are disjoint, and the selected component is now closed. A closed component can never reopen. Also two distinct components already present in the processed connected set can never merge outside it: that would give a nonbacktracking projected path which leaves the connected set and returns, impossible in a tree. Repeat for the finitely many target components, enlarging the processed set by the finite witnesses, and advance n. Any eventual component meeting the depth-n bags is closed at stage n, so all components are finite. This proves the lemma.

### Regular finite-type trees: finite decision and uniform bound

Suppose the rooted tree is specified by finitely many tile types, each giving its finite capped graph, incoming strand labels, finite ordered list of child types and consistent interface identifications. Compute local covers. Let N be the total number of incoming type/strand states among reachable types. Starting with K_0 empty, add a state to K_{i+1} iff a local cover has all the child states on the incoming circuit in K_i. This increasing fixed-point iteration stabilizes in at most N rounds; membership is exactly existence of a killing witness (induction on its height). All reachable states must be in the fixed point. Thus there is a finite algorithm with N liveness states, no ordinal pruning. Finite-type local covers can be enumerated once.

If successful, all incoming strands at a boundary can be killed simultaneously within depth mN, where m is the number of incoming strands. Process one original marked strand at a time: after its own killing witness is installed, any other marked component may have branched, but it has at most one link to each unprocessed descendant subtree. Close these links independently within N more levels. Fill unused bags arbitrarily up to the corresponding depth. Previously closed marks stay closed. Repeat at most m times. With M the maximum interface strand count, use blocks of depth H=max(1,MN+1) and apply this resetting procedure independently to each subtree rooted at a block start. Every component born in one block closes by the end of the next. If B bounds the number of original edge copies incident in a tile, and D bounds the number of children, a residual circuit has at most B*sum_{j=0}^{2H} D^j original-edge occurrences, since its component maps injectively to a subtree of bounded height. This bound is not claimed optimal.

## 4. Same-origin safe saturation implies liveness, without bounded weights

(1)->(2): choose all circuit occurrences of a faithful cover meeting F; there are finitely many. Their union has a finite-support multiplicity vector a saturating F. The remaining occurrences realize w-a, so both vectors are balanced and vertex-even.

(2)->(3): summing the two balanced vectors gives balance of w. For any cut of finite w-weight choose F to contain all its positive edges (finite because integer weights). A safe witness saturating F has finite support and even vertex degrees, hence even weight on every cut. Thus w is finite-cut-even. By Section 2 all w-capped tiles have faithful local covers.

Now fix an interface D to a nonroot bag and any of its w-strands p. Choose a safe finite witness a saturating all edges in D. Its finite support is planar and admissible, so AGZ gives a faithful finite cover of a. Put r=w-a. This is balanced, and finite-cut-even because w and a are. At every interface the pairings for a and r add to the unique w-pairing, as in Section 1; assign the strand labels to their submultisets. Since a saturates D, all w-strands of D belong to a, including p. On each bag the finite cover of a restricts to a faithful cover of its a-capped tile. By Section 2 every r-capped tile has a faithful local cover, not necessarily a globally live choice. The union of these local a- and r-covers, using the assigned labels, is a faithful local cover of the w-capped tile. The component containing p is the one arising from a finite a-circuit; its descendant portion is a finite killing witness. This construction may depend on p and D. There is no uniform repair scaffold, no interchange of an infinite limiting sum, and no assertion that the r-local choices close globally. The tree liveness lemma is precisely what combines these individual finite witnesses into a single global cover.

(3)->(1): Section 2 gives local covers, Section 3 supplies a globally live choice, and gluing yields the faithful cover.

The three-edge strip theorem, the periodic count, and the finite-core two-rail bundled ladder theorem (Agent65) remain complementary. The latter handles general parallel bundles even when a gap has many non-tight positive edges and so need not satisfy this theorem's forced-pairing hypothesis. This result is an independent generalization in a different direction, including infinitely branching patterns of finite bags (locally finite tree), arbitrary unbounded weights, and arbitrary tight cut cardinality.

## 5. Formal evidence and priority scope

[TreeCut51.lean](../sims/TreeCut51.lean) checks six declarations: the three-port uniform and spoke projections, additive strand equations, and existence of integral pair counts under the triangle inequalities and even total. [IntersectingCap51.lean](../sims/IntersectingCap51.lean) checks four declarations including both general cap projection inequalities for arbitrary finite pairwise-intersecting families. Lean 4.36.0-rc2, --error=hasSorry, all ten standard axioms only. Finite AGZ, graph planarity and the infinite tree gluing/liveness argument are analytic proofs; no claim that the full theorem is kernel-formalized.

A scoped search located the 1994 AGZ finite covering theorem, known infinite topological cycle-space results, and Javaheri's revised P7.2, but did not identify this forced-interface unbounded safe-saturation or finite-witness tree theorem. External priority and independent review remain open; no new verified-original count. Source P7.2 concerns finite cycles, not topological infinite circuits, and the gluing proof explicitly rules out every infinite component.
