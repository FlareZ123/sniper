# Neutral boundary blockers and forced interaction of tight seven-cycles

Agent 71, 9 December 2026. **Author-level structural partial theorem for Conjecture 5.6**, not a complete solution or new original count. The multi-hole extension below does not require the efficient outside stars used in A30's single-hole proof.

## Statement and dependencies

Let G be a finite simple graph of girth at least seven, without isolated vertices, with all inclusion-minimal independent isolating sets of the same size m. Work in a maximum-coverage size-m configuration with a tight C7, as in A73 and A9. Label the induced cycle C by c_i (i modulo 7). The fixed outside selected set K gives a maximum-coverage independent isolating set D_h=K union {c_(h-2),c_(h+2)} for every h, with holes Z0 union {c_h}. Here Z0 is fixed and disjoint from C. The outside boundary B is independent, each member has exactly one C-neighbor and at least one K-neighbor, each K center has at most two B-neighbors at cyclic distance three, and C has no edges to K or Z0. Every outside vertex other than K and Z0 has a K-neighbor.

We use:
- [A73's rotation theorem](rotatable-seven-cycle-agent73.md), exact blob 8fece8c560a3f7e5b95043b1772f199d5179151b;
- [A9's exact tight-pair count and collapse](selector-and-hole-pair-agent9.md), 1475bce6ef0d049a76a613cc90ce5d4cd6e454a6;
- [A71's all-active exclusion and one-inactive unique-hole theorem](three-block-and-all-active-agent71.md), 16133b822ac3e8f7b2ac1390b47b6ba34a0ccc24;
- [A30's single-hole 35-vertex core](no-single-hole-agent30.md), a4fc6fb89dfc6de7ca9ed1504b6cb2c6f21fb988, for the explicit finite witness (we independently establish its interface in the multi-hole setting);
- [Director's two-cycle restriction](tight-cycle-interactions-director.md), 7c8a2271dc6bb1c32291be11ec04800b5a601d53, for the final connector consequence only.

For r in K define P(r) as the outside vertices with unique K-neighbor r; F(r)=P(r) minus B and B_r=P(r) intersect B. These are K-private leaves, not necessarily private in every full rotation. Call a K-private leaf **marked** if adjacent to Z0. Call r **neutral** if none of P(r) is marked. A private boundary leaf b at c_i gives a **usable pair (r,i)** if F(r) has no marked member and every B_r member other than b is unmarked. In particular b itself may be marked.

**Theorem.** If a usable pair exists for C, a maximum-coverage configuration with two directly interacting tight C7 cycles exists, obtainable by a finite sequence of inactive-singleton swaps keeping C rotatable and Z0 unchanged, followed by one C rotation. Their direct edge joins active private leaves; the Director's two forced cross connectors exist. In particular, if every maximum-coverage configuration has anticomplete distinct tight cycles, then for every boundary vertex b of every tight cycle some K-neighbor r of b has either a marked member of F(r), or two marked members of B_r. In the latter case F(r) contains at least two unmarked leaves. This is a new obstruction to the anticomplete-cycle branch, not an exclusion of all such branches.

## 1. Fixed inactive private leaves

For every r in K, choose a rotation selecting all C positions of B_r. This is possible: there are at most two, and two have distance three and hence form one of the legal pairs. In that rotation the private set of r is exactly F(r). It is nonempty by minimality (a center with no private neighbor can be deleted), and the all-active exclusion says it contains an inactive leaf. Since F(r) has no C-neighbor, inactivity here is exactly absence of Z0-neighbors. Thus **every K center has a fixed unmarked nonboundary private leaf**, even when many of its other neighbors are shared.

If F(r) contains only one unmarked leaf and both B_r members are marked, rotate the hole to the position of one. The other boundary position is at distance three, hence is neither selected nor the hole. Both B_r leaves are private and active, all marked F(r) leaves are active, and the sole unmarked F(r) leaf is the only inactive leaf. The first marked boundary leaf touches both the cycle hole and an old external hole, contradicting A71's unique-hole theorem for one-inactive centers. Hence two marked B_r members force at least two unmarked F(r) leaves.

## 2. Exact blocker rule for usable pairs

Given a usable (r,i), choose any t in F(r) (all its members are unmarked). Set I_i={c_(i-2),c_i,c_(i+2)} and S=(K minus {r}) union {t} union I_i. This is independent: t is K-private to r, nonboundary, and I_i is independent. All C is covered, r is covered by t, and all old shared outside vertices retain a K-neighbor. The possibly uncovered former r-private vertices are mutually nonadjacent, have no edge to Z0 by usability (the possibly marked b_i is covered by c_i), and no edges to other uncovered vertices. Thus S isolates.

All four insertions are essential in every isolating subset of S. Edge r-t witnesses t. The two endpoints of I_i have their usual unique adjacent cycle leaves on the length-three gap, witnessing each endpoint (no outside selected vertex meets C). The middle c_i is essential by its edge to b_i: b_i is K-private to removed r, has only that C-neighbor, and cannot meet t (triangle through r). Each witness is an uncovered edge after deleting the relevant insertion; monotonicity proves essentiality in every smaller subset.

Since |S|=m+1, some retained external center must be deleted, and exactly one must be deleted in a minimal subset. A necessary condition for h in K minus {r} to be deleted is that all P(h) be covered by {t} union I_i. Indeed h has no adjacency to these insertions or to other K centers, and an unprotected K-private leaf would leave an uncovered edge to h.

By Section 1 such a candidate h has a fixed unmarked F(h) leaf t_h, which must be adjacent to t. At most one neighbor of h can be adjacent to t by girth (otherwise a 4-cycle). Therefore F(h)={t_h} and all B_h members must have positions in I_i. If B_h has just one member, rotate C's hole to its position: h then has exactly two private leaves, one inactive (t_h) and the other active at that hole. This gives a third tight center at the hole, contrary to A9 (if the boundary member is marked, A71's unique-hole conclusion also fails). Thus B_h is empty, or has precisely two members at positions i-2,i+2: these are the only distance-three pair in I_i.

All candidate centers, together with r, have pairwise disjoint open neighborhoods: r-t-t_h-h is a length-three path, and h-t_h-t-t_h'-h' a length-four path; a common neighbor makes a 5- or 6-cycle. Privacy and independence make the path vertices distinct and exclude any internal vertex as the common neighbor. Hence all candidates can be removed simultaneously. Every K-shared vertex keeps a K-neighbor, all candidate private leaves remain covered, and their newly uncovered centers are independent, nonadjacent to Z0 or the uncovered r-private leaves. The same isolation check as above applies. Removing two or more candidates would yield size less than m. Therefore the exact rule is:

**There is exactly one h with t_h adjacent t, F(h)={t_h} unmarked, and B_h either empty or exactly two private boundary leaves at i-2,i+2.**

If B_h is empty, h has a single K-private neighbor t_h. Replace h by t_h in K. The new external set remains independent and has exactly the same outside coverage: h is covered, all shared leaves retain their other K-neighbor, and t_h is unmarked and nonboundary. Every rotation of C still isolates with its original hole set, so remains maximum coverage; C remains tight since B remains K-covered and t_h has no C-neighbor. The new P(r) is exactly its old set minus t: r and h have disjoint neighborhoods, so no shared neighbor becomes newly private to r; t_h touches at most one neighbor of r (4-cycle), namely t. Usability persists at i. Repeating this process cannot delete the final F(r) leaf by Section 1. After at most |F(r)|-1 such swaps we obtain a candidate of the second kind.

Write T_i for the external centers whose F consists of one unmarked leaf t_h and whose B_h consists of exactly two private boundary leaves at positions i-2,i+2. Such a center has at most one marked boundary leaf by Section 1; call the type center marked if one is marked, neutral otherwise. Any usable pair whose r has |F(r)|=1 must have a type blocker (the singleton swap would delete its only fixed inactive leaf). In particular a neutral type T_j center has exactly one adjacent t-leaf of type T_(j-2) and exactly one of type T_(j+2). A marked type has the corresponding exact neighbor in the direction of its marked boundary position.

## 3. Shared vertices cannot obstruct removal of neutral centers

**Neutral coverage lemma.** If an outside vertex w has U=N(w) intersect K of size at least two, then not all members of U are neutral. To prove this, assume all are neutral and replace U by w. No other vertex has two neighbors in U (4-cycle), so newly uncovered outside vertices are among the K-private leaves of U. They are mutually nonadjacent: leaves of one center give a triangle if adjacent; leaves of different removed centers give a 5-cycle through w if adjacent. They have no Z0-neighbor by neutrality. The removed centers themselves are covered by w.

If |U|>=3, use a dominating independent triple I_j on C avoiding the unique C-neighbor of w when w is in B. Such a triple exists (e.g. j one step from the forbidden position). The new set isolates and has size |K|-|U|+1+3 <= m-1. If |U|=2 and w is in B, use the cycle pair with hole at its C-neighbor, which w now covers. If |U|=2 and w is nonboundary, choose a rotation whose hole position avoids all boundary-neighbor positions of U (at most four). In both two-center cases the newly uncovered outside leaves have no edge to any remaining cycle hole; the new independent isolating set has size m-1. Contradiction.

Consequently, upon removing any subset of neutral centers, every originally K-shared outside vertex retains a K-neighbor. This is sufficient for the following exchanges even though the entire outside partition need not be efficient.

## 4. No nonempty closed neutral type family

Suppose a nonempty family of neutral type centers is closed under both unique neighboring-type transitions of Section 2. In the finite graph, between its T_j and T_(j+2) members these t-leaf edges form a perfect matching: the reverse transition is usable and uniquely returns along the same edge. Thus each of the seven classes has the same positive size p.

At position i, the centers from classes i-2 and i+2 are grouped into pairs by their common unique blocker in T_i, one of each class in each group. Suppose p>=2. Choose two different groups with blockers h,h', and choose any r,r' from the respective groups. If t_r and t_r' are nonadjacent, remove r,r',h,h' from K and insert t_r,t_r' and I_i in place of the ordinary cycle pair. The resulting set is independent of size m-1. It isolates: all originally shared vertices stay covered by Section 3, r and r' are covered by their own selected leaves, all private leaves of h,h' are covered by their matching t-leaf or I_i, and the only remaining newly uncovered private leaves of r,r' lie in B, which is independent. Their neutrality excludes edges to Z0, and privacy excludes edges to the removed blocker centers. These centers are mutually nonadjacent and C is entirely covered. Contradiction. Thus every t-leaf from one group is adjacent to both t-leaves of the other group, giving a 4-cycle. So p=1.

Write k_i for the unique type center in each class, t_i for its nonboundary leaf, and b_i^-,b_i^+ for its boundary leaves at positions i-2,i+2. The 35 vertices consisting of C, the seven k_i, seven t_i and fourteen b_i^-,b_i^+ induce precisely the A30 core:
- c_i-c_(i+1), t_i-t_(i+2);
- k_i-t_i, k_i-b_i^-, k_i-b_i^+;
- b_i^--c_(i-2), b_i^+-c_(i+2).

Indeed the t-cycle is induced by girth, K is independent and K-privacy excludes all extra center-to-leaf edges, B is independent, and t_i is nonboundary. To exclude a b-t edge, let b belong to k_i and meet c_j (j=i-2 or i+2). If b meets t_i this is a triangle. Otherwise for either boundary position q of k_l, the path c_j-b-t_l-k_l-b_l-c_q has length five, giving a forbidden 5-cycle if q=j or 6-cycle if q is adjacent to j. The sole distance-three pair of positions both at distance at least two from j is {j-2,j+2}, so l=j. But t_j and t_i are adjacent by the type matchings, giving the 4-cycle b-k_i-t_i-t_j-b. No b-t edge exists.

A30's explicit independent isolating set of size eight in this induced graph is
    {c_5, k_0, k_4, t_1, b_2^-, b_3^-, b_5^-, b_6^-}.
Its uncovered core vertices are c_2,t_2,t_5,b_1^-,b_1^+,b_2^+,b_5^+,b_6^+, independent in the displayed graph. Add K0=K minus {k_0,...,k_6}. The union is independent (private leaves and C have no K0-neighbors). Every formerly K-covered outside vertex not in the core is covered by K0: all K-private leaves of the seven centers are included and shared vertices remain covered by Section 3. The old holes Z0 have no edges to the core because its leaves are neutral and C has no Z0-neighbor. Thus the union isolates and has size |K0|+8<m=|K0|+9. Contradiction.

So no nonempty closed neutral type family exists. Starting at any neutral type and repeatedly taking its two transitions as long as all reached centers are neutral must therefore reach a marked type in finitely many steps; otherwise its finite forward orbit is a forbidden closed family. Section 2 now implies that a usable pair produces a marked type after at most its finite singleton-swap prefix.

## 5. Marked type forces direct interaction and two connectors

Let a marked type center h have its marked private boundary leaf b_x at c_x and unmarked b_y at c_y, where the positions have distance three. Rotate C to the legal pair containing c_y but not c_x. In this rotation c_x is an active cycle leaf adjacent to the other selected center a and the cycle hole (the finite seven-position geometry is checked below). The private set of h is exactly {t_h,b_x}. It is tight at an external hole z in Z0, with b_x its active leaf. A9 forces uniqueness of that hole and a tight partner h'. Its tight cycle C' is disjoint from C, and the edge b_x-c_x joins their active leaves.

In this configuration b_y lies outside both cycles and has exactly the selected neighbors h,c_y: K-privacy and the unique C-neighbor give this, and b_y is shared, so is not a vertex of C'. It is one of the forced opposite-center cross connectors in the Director's classification. That classification forces a second connector between a and h', and permits only its stated optional third connector. This completes the first assertion.

If all tight cycles in every maximum-coverage configuration are anticomplete, no usable pair can exist. For any b in B, if it has exactly one K-neighbor r, then (r,i) would be usable unless r has a marked F member or its other private boundary member is marked as well as b, OR b is unmarked and the other is marked. In the last case the pair at that other boundary position is usable, also impossible. Thus r has a marked F member or two marked private boundary members. If b has multiple K-neighbors, at least one is nonneutral by Section 3. If this nonneutral center has no marked F member and only one marked B member, that marked position gives a usable pair; hence again it has a marked F member or two marked B members. The final assertion on two fixed unmarked leaves follows from Section 1.

## Evidence and remaining work

[Lean finite seven-position geometry](../sims/NeutralTypes71.lean) checks six declarations using Lean 4.36.0-rc2 with only propext, Quot.sound and Classical.choice. The finite core witness is the existing independently reproducible A30 core; we use its explicit list, not a solver optimality claim. The graph-to-type, neutrality and finite-component arguments above are analytic, not end-to-end Lean. Independent mathematical review and scoped novelty are pending. The source remains Büyükçolak--Kuenzel, arXiv:2612.08962v1, Conjecture 5.6.

This does not show existence of a usable pair for an arbitrary tight cycle, nor rule out the Director's two direct-interaction patterns. The residual anticomplete branch must have external active private-leaf couplings (possibly to holes without tight pairs) at every boundary; the double-marked case must have at least two fixed inactive leaves. Next: use a mixed hole/leaf selector to eliminate these residual couplings, or exploit the forced marked-type connector pattern. No original solution or count change.
