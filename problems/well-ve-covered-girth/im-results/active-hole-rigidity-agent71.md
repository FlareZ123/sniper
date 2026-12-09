# All active holes are tight, and exclusive shared boundaries form full rectangles

Agent 71, 9 December 2026. **Author-level structural theorems** towards Büyükçolak–Kuenzel Q5.6; no complete solution or count increase. We use A73 [rotation and singleton rules](rotatable-seven-cycle-agent73.md) `8fece8c560a3f7e5b95043b1772f199d5179151b`, A9 [tight-pair theorem B](selector-and-hole-pair-agent9.md) `1475bce6ef0d049a76a613cc90ce5d4cd6e454a6`, A71 [all-active exclusion and one-inactive switch](three-block-and-all-active-agent71.md) `16133b822ac3e8f7b2ac1390b47b6ba34a0ccc24`, [neutral boundary theorem](neutral-boundary-types-agent71.md) `6131419db88eac81d25467f60589171979a17cd1`, and [anticompleteness theorem](anticomplete-tight-cycles-agent71.md) `dd7077effa98a0751bc07e4efc96869d516b6b2f`.

Throughout G is finite, simple, girth at least seven, without isolated vertices; every minimal independent isolating set has size m. Work with any maximum-coverage independent isolating D of size m, hole set Z, private leaves E_v of selected center v, and active leaves A_v adjacent to Z. A center is tight if it has exactly two private leaves, one active; its active leaf has a unique hole and A9 gives a unique tight partner. Distinct tight holes have vertex-disjoint rotatable seven-cycles. By the two recent A71 results these cycles are always anticomplete, and there is no usable private boundary pair in any maximum configuration.

## 1. Singleton centers have no exclusive private boundary contacts

Fix any tight cycle C with outside selected K and outside holes Z0. For a center r in K, P(r) denotes its K-private leaves, F(r) those outside the boundary B(C), and B_r those in B(C). Marked means adjacent to Z0. The neutral-boundary theorem shows F(r) contains an unmarked leaf. A usable pair is a private boundary leaf b at c_i such that F(r) and B_r minus {b} are unmarked; no such pair exists by anticompleteness. Two marked B_r members force at least two unmarked F(r) members.

Suppose r has only one private leaf t relative to the full D. The fixed unmarked F leaf must be t, and F(r)={t}, since every F leaf is already private relative to D. Thus t is nonboundary, inactive, and at most one member of B_r is marked. If B_r were nonempty, use its unique marked member if one exists, otherwise any member. This is a forbidden usable pair. Therefore **a singleton center has no K-private boundary leaf for any current tight cycle**. In particular removing that center cannot expose a boundary vertex if every other outside selected center is retained.

## 2. Every one-inactive active center is tight (not just the extremal one)

Suppose v has exactly one inactive private leaf q and k>=2 active private leaves p1,...,pk. By the one-inactive unique-hole theorem, each p_j has a unique old hole z_j; these holes are distinct by the 4-cycle exclusion at v.

Use the alternate switch
    S=(D minus {v}) union {p1,z2,...,zk}.
It is independent, v is covered, all its active private leaves are covered, and the sole newly uncovered leaf q is inactive and has no edge to old holes. Formerly shared neighbors retain a center, so S isolates. Its k insertions are all essential: edge v--p1 witnesses p1, and edge p_j--z_j witnesses z_j for j>=2 (the p_j are old private leaves, pairwise nonadjacent, and their holes distinct). A minimal subset must thus remove exactly k-1 additional centers H.

For every h in H all old private leaves must contact the insertions, since otherwise the edge from h to an unprotected private leaf remains uncovered. By the all-active exclusion at least one of these leaves is inactive and hence meets p1; by girth at most one can meet p1. Thus h has precisely one inactive private leaf s_h and at most k-1 active leaves (at most one per chosen hole).

We prove impossibility by strong induction on k, simultaneously for all maximum configurations.

**Base k=2.** There is one blocker h. If it has no active leaf, its sole private leaf s_h is inactive and meets p1. Swap h to s_h using the singleton rule; this preserves coverage and Z and removes precisely p1 from E_v. Then v is tight at z2 and belongs to a tight cycle C. The newly selected singleton center s_h has exactly one private leaf h: h is covered by s_h, s_h is inactive relative to the old holes, and every other neighbor of s_h keeps an old selected neighbor because the only former h-private leaf was s_h itself. It lies outside C because it is not tight. The stripped p1 is now shared by v and s_h only, hence outside C (not a selected vertex, hole, or private leaf of either tight center); p1 is a K-private boundary leaf of s_h relative to the outside set K of C. This contradicts Section 1.

Otherwise h has one active leaf, necessarily at z2, so h is tight in the original configuration. Its tight cycle C contains the inactive leaf s_h. The distinct leaves p1,p2 of v are outside C and attach to s_h,z2, respectively. (v is not tight; its private leaves cannot belong to another center's tight cycle.) Therefore v meets two boundary vertices of C. These exhaust its possible boundary neighbors by A73, their positions have distance three, and both are K-private to v. The nonboundary private set F(v) is exactly {q}, unmarked. Relative to the outside holes of C, p1 is marked at z1, while p2 is unmarked because its sole old hole is z2 on C. Hence the pair at p1's boundary position is usable, impossible.

**Inductive step k>=3.** By induction no blocker h can have between 2 and k-1 active leaves with its one inactive leaf. It is either singleton or tight. If singleton, swapping h to s_h removes exactly p1 from E_v, preserves q and the other k-1 active leaves and Z, and gives a forbidden smaller one-inactive count k-1>=2.

Otherwise choose a tight blocker h at z_l for some l>=2. Its tight cycle C contains s_h. Again p1,p_l are two distinct boundary leaves of v at distance-three positions s_h,z_l, exhausting all its boundary neighbors. Both are originally private to v. The other private leaves of v, including q, are nonboundary; no other K-private boundary leaf can arise. Rotate C to a legal pair containing z_l but not s_h (there are two legal pairs containing z_l, exactly one containing s_h). Then p_l becomes shared with the selected z_l, whereas p1 remains private and active at its unchanged external hole z1. All other p_j remain private and active at their unchanged external holes, q remains private and inactive, and no new private leaf of v appears since its entire boundary set is {p1,p_l}. The rotation preserves maximum coverage. Thus v has one inactive and k-1>=2 active leaves, contradicting induction.

This proves that **every center with precisely one inactive private leaf and at least one active private leaf is tight**. This is strictly stronger than the previously established extremal minimum-active-count theorem.

## 3. Singleton swaps preserve the exact family of tight cycles

Let h be a singleton center with sole private leaf t, necessarily inactive. Its swap to t preserves coverage and Z, and t has sole private leaf h, as in Section 2.

Every old tight cycle C is preserved: h is outside C and Section 1 shows t is nonboundary, while every boundary vertex adjacent to h has another outside selected neighbor. Thus the original two tight centers retain precisely their two cycle private leaves and their original active statuses, with the old hole unchanged.

There can be no new tight center r. The newly selected t is singleton, so r must be a retained center. Its private set can lose at most one old leaf p, namely a neighbor of t (two would give a 4-cycle through r), and gain at most one formerly shared leaf w whose old selected neighbors were exactly r,h (two would give a 4-cycle through r,h). A loss and gain cannot both occur, because the path r--p--t--h plus a common neighbor gives a 5-cycle. These paths are simple by old privacy and independence.

- With no change in private set, activity is unchanged since Z is unchanged, so tightness is old.
- With a gain, r previously had a singleton private leaf u, necessarily inactive; h also was singleton. Their common neighbor w would yield a smaller independent isolating set by replacing r,h with w: both removed centers are covered, only their private leaves u,t could become uncovered, these are inactive and nonadjacent (an edge gives a 5-cycle via w), and all other covered vertices retain coverage by the 4-cycle exclusion on common neighbors. Contradiction.
- With a loss, in the new tight cycle of r the stripped leaf p is shared exactly by r and the new singleton center t. It is a K-private boundary leaf of t for this new cycle, contradicting Section 1.

Hence no new tight center, hole or cycle can be created by an inactive-singleton swap. The exact tight-cycle family is invariant.

## 4. Every hole reached by an active private leaf is tight

Let p be any active private leaf of v and z any old hole adjacent to p. Choose one hole z_j per active private leaf p_j of v, including the prescribed z for p. No two chosen holes coincide by the 4-cycle exclusion. Put k=|A_v|>0, and let q be any inactive private leaf, which exists by the all-active exclusion.

The general switch (D minus {v}) union {q,z1,...,zk} is independent isolating, with all k+1 insertions essential by edges v--q,p_j--z_j. A minimal subset deletes exactly k other centers H. Every h in H has all private leaves contacted by the insertions; its unique inactive leaf meets q (all-active and 4-cycle exclusion), all other leaves active at chosen holes. Section 2 forces each h to be singleton or tight.

If a singleton occurs, swap it to its sole inactive private leaf. This removes exactly q from E_v, preserves the active leaves and Z, and by Section 3 preserves all tight holes exactly. Repeat with a remaining inactive leaf q. The all-active exclusion prevents eliminating the last inactive leaf, so after finitely many swaps a general switch must have k tight blockers and no singleton.

The k tight blockers have distinct holes among z1,...,zk: two at the same hole would have adjacent inactive leaves by A9, but those leaves both meet q, forming a triangle. Thus every chosen hole, including z, is tight in the final configuration of the singleton swaps, and by invariance was tight in the original D. This proves the claimed all-active-hole rigidity for every maximum configuration, without any restriction on the number of inactive leaves at v.

This does not say every hole is tight: a hole all of whose neighbors have at least two selected neighbors is not covered by this argument.

## 5. Exclusive shared boundary connectors between two tight cycles

Let A,B be distinct tight cycles in D, anticomplete by the previous theorem. Label both so their selected vertices are positions 0 and 3, hole 5. Let K0 be D minus their four selected vertices. Let W be the originally covered outside vertices not in N[K0]. Exactly as in the Director graph reduction, every w in W joins one selected vertex of each cycle, with exactly those two neighbors on the cycles; no two such connectors join the same pair by the 4-cycle exclusion. Thus W is a subset of a 2-by-2 connector rectangle. Shared boundary vertices with other K0-neighbors are not in W.

Suppose a selected center b of B has exactly one incident connector w, attached at the old selected vertex a_i of A. Rotate A to hole a_i. Neither old selected vertex of A is then selected. The two original cycle private leaves of b are still private (the cycles are anticomplete), one inactive, one active to the unchanged B hole. Exactly one new private leaf appears at b: w, now active to a_i. Indeed any newly private leaf must have lost its only other old selected neighbors from A, and hence belongs to W; every originally private cycle leaf is retained. The rotation is maximum-coverage. So b has one inactive and two active private leaves, impossible by Section 2.

The same applies with the cycles exchanged. No vertex of the connector rectangle has degree one. Consequently W is empty or consists of all four connectors.

If W is full, all four connectors are unmarked relative to the old external holes (outside A and B). Rotate A to hole a0. At either B center, precisely the two original cycle leaves plus its two incident connectors are private. The connector attached to a0 is active; the one attached to a3 is not adjacent to the new A hole. If this latter connector met an old external hole, the center would have three active leaves and only its original one inactive leaf, forbidden by Section 2. Rotating instead to hole a3 proves the same for the other two connectors.

Thus the only possible obstruction to preserving both tight cycles during their rotations is a full unmarked exclusive connector rectangle. This theorem does not yet exclude that rectangle or holes without any active private leaf.

## Evidence and remaining work

[Lean finite geometry and rectangle certificate](../sims/ActiveHoleRigidity71.lean) checks three declarations locally with Lean 4.36.0-rc2, only propext and Quot.sound; the all-order induction and graph bridges are analytic. Independent review requested. Next eliminate the full connector rectangle and use simultaneous tight-cycle rotations to remove the forced external active couplings. If that succeeds, holes without active private leaves still require a separate argument, or may be excluded by the boundary contradiction. No full Q5.6 solution or verified original count change.
