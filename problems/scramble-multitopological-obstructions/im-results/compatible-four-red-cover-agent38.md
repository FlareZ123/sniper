# At most 300 red occurrences cover compatible capacity-four cuts

Agent38, 2026-12-01. Candidate extension of [Agent42's exact red-deficit theorem](general-red-deficit-agent42.md) and [12-red cover for 3-cuts](three-cut-red-deficit-cover-agent42.md). Independent review pending.

**Theorem.** Let Q be a globally >=3-edge-connected loopless multigraph with red/black occurrences, G its double-port limb expansion (each red ab becomes a-p==q-b), and F a family of connected core sets of hitting number >=5 satisfying the exact red-deficit condition for every cut of capacity <5. Suppose the capacity-four cuts of Q are pairwise compatible (as unordered splits). Then some set of <=300 red occurrences suffices to retain the deficit condition for every capacity-four cut and the same family F. If lambda(Q)=3, add Agent42's <=12 occurrences for capacity-three constraints; if lambda(Q)>=4 none are needed. Consequently a minimal threshold-five expanded obstruction with this torso has <=312 red limbs (<=300 if lambda(Q)>=4).

We do not require the 4-cuts to be compatible with the 3-cuts. The bound is for the red limbs, not a bound on the core's order.

## 1. Chosen-shore tree of the four-cuts

The exact red-deficit theorem gives an order-five scramble of standard expansions of F: include a core set and the near port of every incident red occurrence (both near ports for an internal red occurrence). For each red limb select one of its two anchors, and for every cut assign both its internal vertices to the shore containing that anchor. Each capacity-four core cut then lifts to a capacity-four cut of G, since a split red limb crosses exactly one attachment.

The compatible capacity-four splits have a laminar-shore tree representation: orient all splits away an arbitrary root vertex, order the resulting nested/disjoint subsets by inclusion with a root full set, and give each core vertex to its least containing node. Every tree edge represents one 4-cut. Assign the two internal vertices of each red limb to its selected anchor's node. Every represented cut of G has one unique chosen shore containing a whole standard egg (both would contradict egg-cut >=5, neither would give a 4-hitter by crossing endpoints). Every standard egg meets the chosen shore. These chosen tree subtrees pairwise intersect; disjoint ones would separate their whole eggs by the first corresponding cut. Tree Helly gives a unique central node s, root the tree there. A *far shore* U is the core preimage of a subtree away from s, so its canonical lift contains no whole standard egg.

**Every far shore U admits a core egg wholly outside U.** Otherwise every core egg meets U. If a core egg crosses U|outside, it contains the U endpoint of some crossing occurrence by connectedness. If it is confined to U, its standard egg must leave the canonical lift of U, so it includes a near port of a red crossing occurrence assigned to the other side, and its core contains that occurrence's U anchor. Thus in either case the <=4 core endpoints on the U side of the cut hit all F, contradiction.

Call a far shore active if it contains a whole core egg. Only active cuts have opposite whole core sets (and all active cuts do). Each active root branch B off s contains some core egg. For any two active branches choose core eggs in them; across the cut of the first branch the deficit condition requires a red occurrence joining the two eggs, hence the branches are pairwise red adjacent. A branch has capacity four, so there are at most five active branches.

Fix an active branch B and a reference core egg D_0 wholly outside B, which exists by the preceding lemma. For any active far shore U contained in B, choose a core egg C wholly in U. Across the four-cut of U, red deficit >=1 means C,D_0 are joined by a red occurrence, which crosses the boundary of B. Hence U contains at least one of the <=4 B-side boundary endpoints. For each fixed endpoint the active shores containing it are nested by laminarity. Thus all active 4-cuts are covered by <=5*4=20 chains of nested far shores.

## 2. Fifteen red edges cover any nested chain of four-cuts

Consider one chain U_1 subset ... subset U_t, all active. We need at least one selected red occurrence joining every opposite pair C,D with C contained in U_i, D contained in its complement. Use a binary recursion with endpoint exclusions, generalizing the capacity-three red-cover argument.

At a recursion node the eligible C-family and D-family have each been restricted by requiring the absence of specified endpoints of previously selected red edges. The indices admitting an opposite pair of eligible sets form an interval: existence of a wholly-left eligible C is monotone increasing, existence of a wholly-right eligible D monotone decreasing. If empty, stop. Otherwise choose an eligible C at the earliest index and eligible D at the latest. These are opposite across every cut of the interval. The deficit condition supplies a red joining occurrence e=uv, with u in C,v in D, crossing all the cuts of the interval. Keep e. Any eligible pair not joined by e misses u on the left or v on the right, and therefore belongs to one of the two recursively restricted families (require u absent from C, or v absent from D).

Every newly chosen occurrence differs from all its ancestors, because each ancestor has at least one endpoint forbidden in the corresponding eligible family. All ancestor edges cross every cut in the descendant interval. No node with four ancestors can have an eligible opposite pair: the cut has only four occurrences, all ancestors, and the eligible pair is not joined by any of them, contradicting the deficit. Thus the nonempty recursion has depth at most three (root depth zero), with at most 1+2+4+8=15 selected occurrences. Every pair is covered by one of the chosen edges.

Union over at most twenty chains gives <=300 occurrences. A nonactive cut has no opposite core pair and imposes no requirement. If no 4-cut exists, the selected set is empty.

## 3. Consequence for minimal obstructions

Retain the selected occurrences as red. If Q has global connectivity three, union with Agent42's independent <=12 red occurrences preserving every capacity-three inequality on the same F. No cuts below three occur. The exact red-deficit theorem now gives an order-five scramble for the new expansion. Turning a red limb black is a genuine proper multi-topological minor: delete one internal double occurrence, then ordinarily smooth the two private vertices. Thus a minimal original G has no other red limbs. This proves the bound.

The remaining hard torso case has crossing 4-cuts; the chain argument does not automatically generalize to a two-dimensional cut lattice, since an antichain of opposite pairs can require many different red adjacencies. The present theorem is nontrivial in the lambda=2 expanded setting and complements the uncolored global-four finiteness proof. No new verified-original count.
