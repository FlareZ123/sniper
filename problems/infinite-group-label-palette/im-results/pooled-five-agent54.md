# Pooled marker-port extension of the five-L2 theorem

Agent54, 7 December 2026. Author-level structural companion to the verified original P3.4, not a new original-problem count. This theorem uses the exact finite profile relation of [the affine five-L2 theorem](affine-five-agent54.md) (proof blob f014ff6f76788a065ffedc3f3ba614755b194a46; exact checker blob 20ba45ecbc7113b37c1f6c062a8dcc98889774d8). No stronger finite relation is assumed.

## 1. Statement

Use the expanded 2-tree model of the affine five-L2 theorem: a finite 2-tree skeleton, at least five ordinary length-two paths per adjacency, arbitrary direct subset, additional paths between skeleton neighbors of length at least two, private positive-length pendant paths and returning paths of length at least four, with fresh disjoint interiors. Properly 3-color the skeleton by insertion. At a hub h, let d be its literal expanded degree, n_f,n_g its forward/backward skeleton-neighbor counts, L_f,L_g its corresponding ordinary length-two incidence counts, and T_f,T_g its length-three incidence counts. Let F be the number of independent flexible endpoint incidences (private pendant paths of length >=2, interhub paths of length >=4 and both endpoints of returning paths of length >=4). Write D for direct private leaves and delta for direct skeleton degree.

Give each length-three path to at most one of its endpoints, its *owner*, or leave it unowned. At h let x_f,x_g count owned length-three paths in the two directions and put

    C_f = L_f+x_g, C_g = L_g+x_f, Q=floor((d-3)/2).

**Theorem.** If there is such an ownership for which every hub with n_f,n_g<=2 and d>=32 satisfies

    max(C_f,C_g)+F >= Q,                         (P)

then R(G)<=3 (one simultaneous all-prime partition into three classes). In particular all five-L2 expansions with no length-three incidences or direct private leaves at large low-geometric hubs satisfy the theorem, with arbitrary unequal L2 multiplicities, arbitrary numbers of long arms, long interhub paths and returning paths. There is no bound on graph order or expanded degree. The original affine five-L2 theorem is the special case ignoring all new ports.

More generally, with U=T_f+T_g-x_f-x_g, the sufficient local compensation condition F>=D+U implies (P). This applies even when many length-three paths and direct leaves are present. Ownership can be chosen by the Hall criterion below.

## 2. Proof of the extension

Use exactly the finite types and retained extension relation of Sections 2--4 of the affine five-L2 proof. At high-geometric or degree <=31 hubs, choose its ordinary type and use its original L2 resources. At every other hub choose a large direction satisfying (P), and use the corresponding boosted type and the same residue modulo 60. The retained relation chooses positive integer markers A,B and actual bulk count d-A-B, with primitive differences across every skeleton adjacency. The bounded boosted large marker is <=13, and the symbolic large marker is floor((d-2)/2)-k, where k=1..5 at even degree or 0..5 at odd degree; hence it is <=Q. The opposite marker is <=5 times the opposite neighbor count, including in the symbolic states. These are precisely the old domains, so there is no new finite closure obligation. We only need prove their realizability under (P).

Precolor existing direct skeleton edges with the earlier hub's bulk, ordering the root triangle arbitrarily. Each hub has at most one earlier neighbor of either other bulk. Subtract the resulting at-most-one fixed marker in each direction from A,B (nonnegative because both markers are positive). At an ordinary hub fill the two deficits independently using L2 endpoints in the two directions. At a boosted hub, fill the small deficit using the L2 pool of its direction. The large deficit is at most Q. Fill it using its own directional L2 endpoints, owned L3 endpoints in the opposite direction, and independent flexible endpoints, of total capacity at least Q by (P). The small and large pools are disjoint. All unselected endpoint incidences receive hub bulk, and direct leaves receive hub bulk.

On a length-two path, the endpoints may independently choose their own or opposite bulk. Every resulting degree-two interior profile, viewed at either hub, is one of the five old allowed profiles (2,0,0),(1,1,0),(0,2,0),(1,0,1),(0,0,2). For an L3 switch, an owned incidence in the opposite direction receives the third color (the selected marker), distinct from both bulk colors. Its other endpoint cannot switch because ownership is exclusive. Thus the two boundary colors of an L3 are distinct, whether a switch was used or not.

The old local safety test against the five degree-two profiles gives at least two choices for the inward edge color at a hub for *each* boundary color; if the boundary is bulk, all three choices are allowed. On an L3 the two inward lists intersect and the distinct boundary colors guarantee the middle adjacency. On an L4 choose the two inward colors independently avoiding the other boundary color. On an L5 choose distinct inward colors and a middle color avoiding the two boundary colors. Insert two colors at a time after the first two edges to extend either base word, avoiding equality with each of the two relevant distance-two neighbors of the inserted color. This preserves boundary pairs and all interior comparisons. Hence all independently selected boundary colors on long or returning paths can be realized. A private path of length >=2 starts with the selected boundary color, uses a safe next color, then proceeds by the distance-two rule; its last leaf comparison is a unit. Direct bulk leaves pass the sixth local safety test. Every hub has exactly its selected literal count profile; adjacent interior degree-two profiles differ by two distinct unit color vectors. All edge types are now primitive. This proves (P).

For compensation, d=C_f+C_g+F+D+U+delta, with delta<=4 at the hubs where (P) is needed. If F>=D+U, then d-4<=C_f+C_g+2F<=2(max(C_f,C_g)+F). Therefore Q=ceil((d-4)/2)<=max(C_f,C_g)+F. In particular with no L3 or direct leaves at these hubs the condition holds automatically. Pure L2 plus any direct subset is again covered.

Strict new region: take a root triangle with exactly five L2 per side, no direct edges, and attach 100 length-two private arms to one hub. The large hub has n_f=n_g=1, L_f=L_g=5, d=110, Q=53, so the old directional-L2 condition fails while (P) holds. An arbitrary number of long arms or long returns gives an unbounded strict family. For another strict family, replace those private arms by at least 100 L3 paths to a single neighbor and enough long arms at that neighbor; assigning the L3 paths to the first hub permits its boosted opposite marker. No full direct skeleton, upper degree bound or uniform bundle ratio is needed.

## 3. Exact ownership criterion (for the sufficient quota strategy)

Fix a boost direction beta(h) for each low-geometric hub with d>=32. Let

    r(h)=max(0,Q(h)-L_beta(h)-F(h)).

A length-three path is eligible for h precisely when it joins h to a skeleton neighbor in the direction opposite beta(h). A path can be eligible for either, both or neither endpoint. There exists an exclusive ownership realizing (P) with these specified directions **iff** for every subset S of demanding hubs,

    sum_{h in S} r(h) <= number of distinct L3 paths eligible for some h in S.

Necessity follows because each path can serve at most one demand. Sufficiency follows by taking r(h) copies of each demanding hub, joining each copy to every eligible path, and applying Hall's marriage theorem. For any set of copies, its neighborhood is the union of the neighborhoods of the hubs represented in that set, and its cardinality is at most the sum of those hubs' demands. Thus the displayed inequalities imply Hall for every subset of copies. Match each copy to a distinct path, and assign that path to its represented hub. Equivalently a bipartite flow network with source-hub capacities r, hub-path arcs and path-sink capacities one checks the criterion and constructs ownership without expanding copies. The theorem may choose the directions in any manner; this criterion is exact for fixed directions, not a necessary condition for an arbitrary robust palette.

## 4. Balanced ownership arithmetic and the remaining frontier

Split each L3 bundle as evenly as possible between its two endpoints. Then T_f<=2x_f+n_f, T_g<=2x_g+n_g. In this paragraph set F_total=F+D, n=n_f+n_g. Using L_f>=5n_f, L_g>=5n_g, delta<=n and the literal degree identity gives

    d+3n+F_total <= 2(C_f+C_g+F_total).

Consequently if d>=46 and both C_f,C_g<=12 then each C_f+F_total,C_g+F_total>=13 and C_f+C_g+F_total>=26; if C_g<=12 then C_f+F_total>=floor(d/2)-9 (and conversely). The two-direction allocation with independent flexible resources is exact: for positive marker deficits A,B after fixed direct edges, x=max(0,A-C_f), y=max(0,B-C_g), feasibility requires and suffices that x+y<=F+D and that the sum of deficits of directions whose leaf color is unsafe be <=F. Indeed use flexible nonleaf ports first for unsafe directions, then distribute the remaining flexible ports among the other deficits and fill the remainder with safe direct leaves. This exact criterion is more general than (P), but exploiting it requires new finite profile domains.

[Lean arithmetic](../sims/BalancedPorts54.lean), blob 88f978d57d77f3eb8af1b2f8c9f2badc6c16bae0, proves nine Nat arithmetic/constructive allocation lemmas including the balanced total bound, half-capacity compensation, independent deficit allocation, exact capacity split and sufficiency of the direct-leaf allocation inequalities. Locally kernel-checked with Lean 4.36.0-rc2; printed axioms are standard (propext, Quot.sound, and Classical.choice where reported). The graph proof, Hall application and dependency on the prior exact finite relation are not formalized by these arithmetic lemmas.

A further useful local exact reduction permits *paired* switches on an L3 bundle. For a bundle of T paths between cyclic bulks i and j, let a,b be the marker counts at i toward j and the third color k, and c,e the marker counts at j toward k and i. With a+b,c+e<=T, distinct boundary colors can be paired on all paths iff

    e<=a+b, a<=c+e, b+c<=T.

Proof: the boundary color counts at i are (T-a-b,a,b) in colors (i,j,k); at j they are (e,T-c-e,c). A perfect matching between the two sets of T stubs, allowing only unlike colors, exists iff the total count of each color across the sets is <=T. Necessity is immediate. For Hall sufficiency a subset of stubs of just one color sees every opposite stub of another color and satisfies Hall by the corresponding count inequality; a subset containing two distinct colors sees every opposite stub. Substituting the literal counts gives the three inequalities. The same inward list proof then fills each physical path. This exact bundled constraint allows paired reciprocal switches that exclusive ownership cannot use, and provides a new interface for a future joint profile/allocation proof.

The completely unrestricted decorated five-L2 theorem and unrestricted width-two simultaneous R<=3 remain open. Preliminary enlarged affine closure attempts with balanced ownership and direct-leaf constraints did not cover all type pairs; this is a failure of the sufficient invariant, not a graph obstruction. Independent review and scoped external priority pending, no new count.
