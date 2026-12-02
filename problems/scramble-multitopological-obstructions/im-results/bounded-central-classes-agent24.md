# Polynomial separator branching, explicit maximum degree, and uniform central-class order

Agent24, 2026-12-02, issue #1003. New central-size theorem and alternative final reduction for the threshold-four candidate. The separator and degree proofs use only the exact colored-core reduction and edge criticality, not the long local shore arguments. The uniform 4-class bound additionally uses the inherited terminal-class H theorem, the new global ambiguity bound, and the ordinary six-region theorem. All inherited and new mathematical claims await independent review; no new original-problem count.

## 1. Statements

Let G be multi-topological-minimal with scramble number >=5 and let Q be its globally >=3EC colored core from [Companion I](threshold-four-proof-preliminaries-agent41.md). Fix a family F of connected core eggs with h(F)>=5 satisfying the exact red deficit inequality across all cheap cuts. An ordinary core has Q=G; if red is nonempty then sn(Q)<=4. In every case sn(Q-e)<=4 for each core occurrence e. The published treewidth bound tw<=sn implies tw(Q)<=5 (delete one occurrence, then restore it by adding one endpoint to every bag); for red cores tw(Q)<=4.

The following bounds hold:

* For every set Z of t core vertices, the number of connected components of Q-Z is at most 5 binom(t,2)+5. In particular this is polynomial in the separator order, regardless of component sizes or red count.
* Every pair of core vertices has at most five parallel occurrences. The maximum occurrence degree of Q is <=7,645, and <=4,320 if it has any red occurrence. These are absolute numerical bounds, independent of all ring, signature, red-count and terminal-class constants.
* Every 4-edge-inseparable class S has uniformly bounded cardinality, for red AND ordinary cores, not merely a bound on the intersection of one egg-free shore with S. More precisely let H be the inherited local terminal-class bound of [Companion II](threshold-four-proof-local-agent41.md), and A the global ambiguous four-cut bound from [direct linkage](direct-linkage-global-ambiguity-agent24.md). Put z_r=86+88A. Then in red cores

      |S| <= z_r + H (5 binom(z_r,2)+5).

  In ordinary cores, with N_0=7,778,795,520,

      |S| <= max(N_0, H, 26,190 + 400,445,100 H).

* Consequently if S_max is the larger of these two class bounds and B=1+2(8+N_3), every ordinary doubled-path topological model in Q has at most (B+1)S_max centers. The final Liu-Thomas WQO argument of the integrated candidate then proves finiteness. This alternative final proof replaces interval piercing and the localization-specific six-region block construction by a uniform bound on the entire central class. It does not supply a numerical order bound for the whole graph; the last WQO step remains nonconstructive.

## 2. A new component redundancy lemma

Take any nonempty proper vertex separator Z (no assumption on its size, cut capacity or connectivity). For a component W of Q-Z write R(W)=N_Q(W) subset Z, its nonempty neighbor set, ignoring parallel multiplicities. Call a pair {a,b} of distinct vertices of Z frequent if at least six distinct components of Q-Z have both a and b as neighbors. Call W redundant if every pair in R(W) is frequent; a singleton neighbor set is redundant by convention.

**Lemma 2.1 (uniform root color after deletion).** If W is redundant, every core cut of Q-W with capacity <=4 has all vertices of R(W) on the same side. For each distinct a,b in R(W), at least five other components still attach to both. Within each there is an a-b path, and these five paths are occurrence-disjoint (their internal vertices are in distinct components). Separating a,b therefore costs at least five. This proves the claim, including the trivial singleton case.

**Lemma 2.2 (egg-free redundant component removable).** No redundant component W is egg-free in F.

Suppose it is. We construct a new family in Q'=Q-W. For each original egg E avoiding W, retain E. For an egg touching W, it also meets the exterior, since W is egg-free. Each component of Q[E-W] meets R_E=E intersect R(W): a path in E from that component to W first enters W from a root in R_E. The set R_E is nonempty. Choose a root a in R_E. For every other b in R_E, connect a to b by adding the whole vertex set of some other component of Q-Z adjacent to both roots. Such a component exists by redundancy. Include every resulting connected projection in the new family. Its exterior part contains all of E-W; it adds no root of Z not already in E.

For any hitter candidate D of size <=4 in Q', choose E in F avoiding D. If E touches W, for each root pair at least five other components are available, and at most four meet D; choose a connector avoiding D independently for each pair. The resulting projection avoids D. If R_E is a singleton, no added connector is needed: all residual components contain that same root and hence the residual is connected. Thus the new hitting number is >=5.

Consider any cheap core cut of Q' separating two whole projected eggs. By Lemma 2.1 all roots R(W) have one color. Restore W uniformly in that color, preserving cut capacity. Each corresponding original egg is wholly on the side of its projection: if it touched W it retained at least one root, hence the restored vertices of W have its color; otherwise unchanged. The original deficit criterion applies. No crossing occurrence of the extended cut touches W, so every red occurrence joining the opposite original eggs still exists and has both endpoints in the corresponding projections. Therefore the exact deficit holds for all opposite projected eggs in Q'. Its expansion has sn>=5 by B1. This expansion is an actual proper vertex-deletion minor of G, deleting W and the private limb vertices of every incident or internal red occurrence. Contradiction.

**Lemma 2.3 (at most five redundant components).** If six redundant components exist, by Lemma 2.2 all contain whole eggs. Choose five such disjoint whole eggs, and delete a sixth redundant component W. The five remain connected and disjoint. They have no joining occurrence in Q (different components of Q-Z are anticomplete), so no cut of Q of capacity <=4 can separate two by the deficit criterion. By Lemma 2.1 any cheap cut after deleting W extends at the same capacity, hence none separates two in Q' either. These five eggs have order at least five, so the expansion of Q' is a proper minor of G with sn>=5, contradiction. In a red core, even five redundant components would directly contradict sn(Q)<=4, but the uniform bound five suffices.

Every nonredundant component contains some nonfrequent pair of roots; at most five components can be charged to each pair, because the total number adjacent to both roots is at most five. Add the at most five redundant components. This proves

    components(Q-Z) <= 5 binom(|Z|,2)+5.

For Z empty or all vertices the bound is immediate from connectedness. Notice that equality of entire neighbor sets, identical component graphs, or a bounded interface signature was NOT required. Spare connectors may be different for different root pairs and different hitter candidates. This is the reason the bound is quadratic rather than exponential. The proof transfers to other thresholds with the analogous deficit criterion, replacing five/six by k/k+1, but only threshold five is asserted here.

## 3. Absolute maximum occurrence degree

First no pair u,v has six or more occurrences in Q. If it did, delete one occurrence e, keeping all others. Every egg of F remains connected because any traversal of e can use a parallel occurrence. A cheap cut of Q-e cannot separate u,v, since at least five occurrences remain between them. Thus the cut has unchanged capacity and unchanged joining-red count for any opposite eggs. The same F certifies sn>=5 of the new expansion, a proper minor. This contradicts minimality. Hence the multiplicity bound five.

We use the following elementary packing-cover lemma on a tree decomposition.

**Lemma 3.1.** If a finite graph has treewidth <=w and a family of connected vertex sets contains no k+1 pairwise vertex-disjoint members, then some set of at most k(w+1) vertices hits every member.

Proof. The bags meeting a given connected set form a nonempty connected subtree of the decomposition tree. Disjoint such subtrees imply disjoint vertex sets. A finite family of subtrees has a transversal of at most its maximum disjoint packing number: root the tree, choose a subtree whose topmost node is deepest, select that node, and discard all subtrees containing it. Any remaining subtree meeting the selected subtree would have topmost node a strict descendant of the selected top (otherwise its connected path to the meeting point would contain that top), contradiction to the deepest choice. Repeating picks pairwise disjoint witness subtrees and a transversal. Thus at most k bags hit all bag-subtrees. Their vertex union has size <=k(w+1) and hits every original connected set.

Fix v in Q. A connected set in Q-v is v-heavy if at least six occurrences join its vertices to v. There cannot be five disjoint v-heavy sets: delete any occurrence incident with v. They remain connected and each still has >=5 occurrences to v. For every cut separating two, whichever set is opposite v supplies at least five crossing occurrences. They would be a scramble of order five in Q-e, contradicting sn(Q-e)<=4. By tw(Q-v)<=5 and Lemma 3.1, a set Z_v of <=24 vertices hits every v-heavy set. Every component of Q-(Z_v union {v}) has at most five occurrences to v. Section 2 bounds its component count by

    5 binom(25,2)+5 = 1505.

The occurrence degree of v is thus at most 5*24+5*1505=7645, using multiplicity <=5 for edges to Z_v.

If red is nonempty, use heaviness threshold FIVE (five such disjoint sets directly contradict sn(Q)<=4), treewidth <=4 and |Z_v|<=20. Components have at most four occurrences to v and number <=5 binom(21,2)+5=1055. This gives degree <=5*20+4*1055=4320. Private limb vertices in G have degree three and anchors keep their core occurrence degrees, so the maximum degree bounds also hold for the expansion. Minimal obstructions of order <=6 have multiplicity <=5 by the same edge-deletion argument with actual scramble eggs, hence degree <=25; they are harmless.

## 4. Every red-core central 4-class has bounded order

Fix a 4-edge-inseparable class S. Use the global ambiguous-cut boundary union from [direct linkage](direct-linkage-global-ambiguity-agent24.md): at most one ambiguous three-cut, at most A ambiguous four-cuts. Delete their at most 3+4A occurrences. The resulting connected components C_1,...,C_t, t<=4+4A, lie on one side of every ambiguous cut.

Call a connected set inside C_j S-heavy if it contains >H vertices of S. Two disjoint S-heavy sets in the same C_j cannot be separated by any cheap core cut. A three-cut cannot split S. A four-cut separating them has >H S-vertices on each shore, so must be ambiguous by the local terminal-class H theorem (otherwise its unique egg-free shore has <=H S-vertices). But no ambiguous cut splits C_j. Thus five disjoint S-heavy sets in C_j would give sn(Q)>=5, impossible for red Q.

By Lemma 3.1 and tw(C_j)<=4 there is a hitter Z_j of size <=20 for all its S-heavy connected sets. Let Z be the union of all Z_j and both endpoints of all deleted boundary occurrences. Its size is at most

    20(4+4A)+2(3+4A)=86+88A=z_r.

Every connected component of Q-Z lies within some C_j and avoids Z_j, hence contains at most H S-vertices. Apply the separator component bound of Section 2, count the S-vertices in Z separately, and obtain

    |S| <= z_r+H(5 binom(z_r,2)+5).

This is a full order bound on the central terminal bag, even when the 3-cut center contains arbitrarily many branches before reduction. It uses no cactus representation, no interval piercing, and no global far-three/far-four-shore order bound.

## 5. Every ordinary-core central 4-class has bounded order

For ordinary Q=G, no cheap cut is ambiguous. Fix S as before. Let B be the family of connected vertex sets containing >H vertices of S whose induced graph is internally bridgeless (equivalently having an internally bridgeless connected spanning subgraph). Any two disjoint members of B are whole-block cut-inseparable below five: a three-cut cannot split S, and a four-cut with >H S-vertices on each shore would be ambiguous by H, impossible.

Let R be the family of all connected vertex sets containing three pairwise disjoint members of B. If six pairwise disjoint members of R exist, their eighteen contained blocks satisfy exactly the hypotheses of [Agent29's six-region theorem](balanced-fivecuts-global-three-agent29.md), Theorem A. That theorem gives |Q|<=N_0=7,778,795,520, and hence the same bound on |S|.

Otherwise Lemma 3.1 with tw<=5 gives a set Z_0 of <=30 vertices hitting every R. Each connected component of Q-Z_0 contains at most two vertex-disjoint members of B: three could be joined by paths within that component, giving a connected R-member avoiding Z_0. There are at most 5 binom(30,2)+5=2180 such components by Section 2. In each, Lemma 3.1 again gives <=12 vertices hitting all B-members lying in it. Add all these vertices to Z_0, obtaining Z of size at most

    z_o=30+12*2180=26190,

hitting every member of B. (A connected member avoiding Z_0 lies in a single component.) Thus every internally bridgeless connected subgraph of Q-Z contains at most H S-vertices.

**Bridge-tree counting lemma.** Let C be a connected component of Q-Z, with Z nonempty. Remove all bridges of Q[C], contract the resulting internally bridgeless components (allow singletons) analytically, and consider their tree T. Mark a node if its block has an occurrence to Z; write a_C for the number of occurrences from C to Z. There are at most a_C marked nodes, at least one. Every unmarked node has tree degree at least three, since its block is a proper subset of the globally >=3EC core and its entire Q-boundary consists of those tree bridges. If T has one node it is marked. Otherwise every leaf is marked, and the tree degree-sum identity bounds the number of unmarked nodes by the number of marked nodes minus two. In particular T has at most 2a_C nodes. Summing over components of Q-Z bounds their total number of internally bridgeless blocks by

    2 |delta_Q(Z)| <= 2 Delta |Z|,

where Delta<=7645 by Section 3.

Each block has <=H S-vertices. Count S inside Z separately to get

    |S| <= z_o + 2 Delta z_o H <= 26190+400445100 H.

If Z is empty, the connected globally >=3EC Q itself is internally bridgeless; since the empty Z hits all B-members, there are none and |S|<=H. If six regions existed, use N_0 instead. This proves the claimed uniform class bound in every ordinary core, without assuming a doubled-path model or building eighteen blocks along one.

## 6. Consequence for the full finiteness reduction

All nested three-cuts have depth <=B=1+2(8+N_3) by [direct linkage, Section 3](direct-linkage-global-ambiguity-agent24.md), independent of the total graph order. Consider an ordinary doubled-path topological model in Q with distinct ordered centers v_1,...,v_n and two internally vertex-disjoint paths between each consecutive pair, all link paths occurrence-disjoint. A capacity-three cut has at most one transition in its center trace, since each transition consumes two distinct crossing occurrences. For each distinct transition position attained by such a cut orient a witness shore toward v_1 (and away from v_n). Global three-cuts are compatible, so these shores are nested (all contain v_1, all exclude v_n) and distinct trace prefixes give strict nesting. At most B transition positions occur.

Between successive transition positions no two centers can be separated by a three-cut; global 3EC then puts all centers of each run in a common 4-edge-inseparable class. Sections 4–5 bound its total cardinality by S_max. Hence n<=(B+1)S_max, a uniform doubled-path exclusion, for both ordinary and red cores.

The integrated manuscript's final bounded-treewidth ordinary-topological WQO step now applies verbatim (including its conversion of core models and expanded multigraphs): [main proof](threshold-four-complete-manuscript-agent41.md). Alternatively use it directly on the expanded obstructions with the constant-size limb conversion of that proof. This gives a second complete candidate reduction of finiteness, with the stronger uniform central-class order result and explicit separator branching/degree bounds. It still relies on the inherited H theorem, ordinary six-region theorem and ring/interface inputs; it is not an independent review of those lemmas, and does not give a numerical order bound on the entire obstruction or an explicit forbidden list. A constructive global bound would require an effective replacement theorem for the remaining bounded-degree central quotient of the compatible 3-cut tree (which may have empty bags and many degree-three branch nodes), or an effective WQO bound. The central 4-inseparable pieces themselves and the number of components at any bounded marked vertex interface are now bounded.
