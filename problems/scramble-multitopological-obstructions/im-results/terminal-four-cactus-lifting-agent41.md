# Lifting a terminal four-cut cactus cycle to an actual double-seam ring

Agent 41, 2026-12-01, Issue #1003. New analytic candidate partial theorem. Independent review pending. This closes the long terminal-cycle obstruction in the global-3EC residual; it does not assert a global central-tree order bound.

## Theorem

Let G be a finite loopless globally 3-edge-connected multigraph. Let x_1,...,x_r be distinct vertices, r>=6, with the following properties:
1. Every cut splitting the marked set X={x_1,...,x_r} has capacity at least four.
2. Every nonempty proper cyclic interval of X in the displayed order is the X-trace of some capacity-four cut.
3. Every capacity-four cut splitting X has a cyclic interval as its X-trace (the empty and full traces are allowed for cuts not splitting X).

Then G admits a cyclic partition into at least r nonempty connected beads, exactly two occurrences between each consecutive pair and none between nonconsecutive beads. Each bead contains at most one x_i. This is a partition of the actual graph, not a cut-equivalent sparsifier or a contraction asserted to be a multi-topological minor.

Consequently, in a minimal sn>=5 globally 3EC obstruction, every cycle block of an irredundant Steiner cactus of the central 4-inseparable terminal bag S has bounded length. In the case r>=6 the bound is exactly the existing bound on double-seam ring length, and here the longitudinal-one-cut case is impossible. The refined-ring bound of Sections 1–4 of [Agent30](generalized-ring-finiteness-agent30.md) suffices; no far-three-shore order bound is needed for this particular consequence.

## 1. Four-terminal crossing gives a physical four-bead ring

Write d(U) for the number of occurrences across a cut. Choose four nonempty consecutive blocks of X, X_1,X_2,X_3,X_4, with |X_1|,|X_3|>=2; this is possible for r>=6. Choose cuts A,B of capacity four with traces X_1 union X_2 and X_2 union X_3. The four physical corner sets, in cyclic order, are A minus B, A intersect B, B minus A, and the complement of A union B. Each contains its corresponding nonempty block of X and excludes other terminals, so its boundary is >=4.

The two exact cut identities are
    d(A)+d(B) = d(A intersect B)+d(A union B)+2 e(A minus B,B minus A),
    d(A)+d(B) = d(A minus B)+d(B minus A)+2 e(A intersect B,V minus (A union B)).
Their right sides are >=8, equal to the left sides. Hence the four corner boundaries are exactly four, both diagonal occurrence sets are empty, and d(A)=d(B)=4. If the consecutive intercorner multiplicities are a,b,c,d, corner equations give a=c, b=d and a+b=4; the original cuts give a+c=b+d=4. Thus a=b=c=d=2. Each bead is connected: otherwise two distinct components have total boundary at least six by global 3EC. This is the required physical four-bead ring, with all four original blocks aligned.

## 2. Split two opposite beads simultaneously

Take a cyclic interval of X starting strictly inside X_1, containing all X_2, ending strictly inside X_3, and disjoint from X_4. Let C be a realizing capacity-four cut. It splits each of the first and third physical beads into two nonempty terminal-bearing parts.

For a split of a four-boundary bead into parts carrying t and 4-t stubs, if each part contains a marked vertex then each part has global boundary >=4, hence its internal crossing cost c satisfies c>=max(4-t,t)>=2. The two terminal-split beads already consume all four crossing occurrences of C. Therefore no other bead splits (each bead is connected), no external seam crosses, and the two split beads each have internal cost exactly two. Beads 2 and 4 are uniform with opposite colors, because their terminal traces are respectively all in and all out of C. Thus in each split bead its two left stubs have one common color and its two right stubs the other color. Split along this longitudinal two-cut. Each new bead has boundary four and is connected by global 3EC. We now have a six-bead double-seam ring with six nonempty terminal-bearing beads.

## 3. Refine, and exclude longitudinal one-cuts

Repeat splitting any bead by a longitudinal internal two-cut (one shore contains both left stub endpoints, the other both right endpoints). Every such refinement increases the number of nonempty beads, preserves the double-seam partition, and never decreases the number of terminal-bearing beads. It terminates.

At any stage there cannot be a longitudinal internal one-cut. Splitting such a bead would give a ring with one single seam and all other seams double. At least five other beads contain marked vertices. One of the double seams separates two of these other terminal-bearing beads along the exterior path, with at least one marked vertex on each arc between it and the single seam. The two seams therefore define a global capacity-three cut splitting X, contradiction. A longitudinal zero-cut is impossible by connectedness. The final ring thus satisfies the local hypotheses of Agent30's refined cut-form lemma, with at least six terminal-bearing beads.

For completeness the exact cut-form argument is short. For any nonuniform bead with t stubs on one side, internal cost c>=max(3-t,t-1)>=1 by global 3EC. At cost one both stub groups must be mixed, as a longitudinal split of cost <=2 is excluded. At cost two at least one group is mixed. If all beads split, cost>=6. Otherwise a maximal consecutive run of split beads between uniform beads costs >=3 when it is a singleton, counting both adjacent seams, and >=l+2 for length l>=2: the two end beads each contribute at least two including their outward seam, and each other split bead at least one. Different runs' charged occurrences are disjoint. A cut of capacity <=4 with a split bead can therefore have exactly one split run of length <=2, and no seam joining uniform beads of opposite colors (that would cost another two). The uniform beads form a connected complementary path and have one common color. Thus one shore of this cut is contained in at most two consecutive beads. A cut with no split beads and capacity four is a whole-bead interval.

## 4. Every final bead contains at most one marked vertex

Each nonempty bead trace on X is a proper cyclic interval, by property 3 applied to its capacity-four boundary and the presence of marks in at least five other beads. The nonempty traces partition the cyclic order into disjoint intervals; their physical cyclic order need not be the same and no order agreement is assumed.

Suppose some bead contains two or more marks. Choose a proper cyclic interval of X with one boundary strictly inside this bead's trace and the other boundary between other bead traces. Choose the second boundary so that at least two other nonempty bead traces lie wholly inside the interval and at least two wholly outside it; there are at least five other nonempty traces, so this is possible. By property 2 a capacity-four cut realizes this interval. Both shores meet at least three distinct physical beads (the split bead plus two full marked traces), and the cut splits the distinguished bead. This contradicts the refined cut-form lemma: it is neither a whole-bead interval nor a localized shore in <=2 physical beads. Consequently every bead contains at most one x_i, and the number of actual beads is >=r. QED.

## 5. Application to Steiner cactus, exact scope

Use the usual Steiner minimum-cut cactus theorem: for a terminal set S, a cactus with a map from S to its vertices represents exactly the terminal bipartitions of minimum cuts separating S, via bridge cuts or pairs of edges on a single cycle. This is the Dinitz–Vainshtein connectivity-carcass cactus component (STOC 1994; see also [Cactus Representations in Polylogarithmic Max-flow via Maximal Isolating Mincuts, arXiv:2311.10706](https://arxiv.org/abs/2311.10706), Sections 1, 2 and 4). Only existence and split representation are used, not a physical vertex map from G. Choose an irredundant cactus: if a cycle vertex and all components hanging from it away from that cycle contain no terminal, suppress that empty position (equivalently contract one incident cycle edge). This preserves all nontrivial represented terminal splits, so cannot occur in an irredundant representation. In particular every cycle of length >=6 has one terminal representative per position. A cut represented by two edges of that cycle has a cyclic interval as trace on these representatives; cuts represented elsewhere have empty/full trace or isolate at most the single representative attached at their position. Thus the three theorem hypotheses hold whenever the minimum S-cut capacity is four.

For a minimal globally 3EC order-five obstruction, orient the compatible global-three-cut tree toward its chosen shores, and take its center terminal bag S, as in Agent30. If |S|>=5 and all its pairs have local connectivity >=5, the existing singleton theorem already bounds G. Otherwise whenever the S-Steiner mincut is four, apply this theorem to each cycle of its cactus. The physical ring obtained has no longitudinal one-cut, and Agent30's refined ring theorem supplies an absolute bound C on its length. Hence every irredundant terminal cactus cycle has length <=max(5,C). This is an actual structural elimination of large cycle blocks, even when ordinary Steiner cuts have nonunique physical extensions.

The missing global-3EC problem is now the tree-like part of the terminal cactus: bounded cycle lengths alone do not control the number of nodes, the lengths of nested terminal-cut chains, or the number of branches. No general central-piece bound or new original-question count is claimed. The argument does not apply verbatim to red-expanded globally 2EC torsos; their physical minimum S-cut capacity and red-lift obligations must be checked separately.
