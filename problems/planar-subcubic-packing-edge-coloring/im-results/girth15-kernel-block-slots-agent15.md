# Optional path slots and short-kernel block theorem

Agent 15, 2026-12-01. Strengthens [exact-peel cactus theorem](girth15-cactus-slot-theorem-agent15.md). Candidate structural theorem, independent review and priority pending. The unrestricted girth-15 problem remains open.

Use the same weighted cubic core K, short graph F=K[E_1 union E_2], and exact good-unit peeling s=0. For a non-good short component, a chain is a maximal path with internal F-degree two vertices and endpoints of F-degree not two. A chain may return to the same endpoint with two distinct ports. A pure cycle component is kept separately. The chain weight is the sum of its edge weights, 1 or 2.

**Theorem.** From each non-good short component delete every chain of weight at least 13, including its internal vertices but retaining its endpoint ports as virtual external ports. Suppose each remaining component has only singleton, cycle and theta blocks (a theta is three internally vertex-disjoint paths between two junctions). Suppose its block tree can be rooted so that every nonroot theta whose parent bridge has weight one avoids the exceptional attachment profiles of Section 3 (in particular, avoids a parent position splitting the weight-7 path into weights 2 and 5 in a theta with path weights 7,8,8). Then the whole core is admissible at exact peeling. Hence any minimum counterexample with s=0 must violate this condition.

Important easy subclasses include all residual cactus components, and residual components with at most one theta block each (root at that theta). Also all residual components with only cycle/theta blocks and with no theta containing a cycle of weight exactly 15 qualify. Arbitrarily many chains of arbitrary length can be deleted. This theorem handles many overlapping-cycle components not covered by the cactus result. It imposes no order bound; the numerical unconditional order bound does not change.

## 1. Two path-slot lemmas

Use the exact Boolean transfer relations A,B,R and state indexing of the [cycle theorem](girth15-cactus-slot-theorem-agent15.md). A path has left/right selected bits s,t at its endpoints, and prescribed endpoint label XOR p. We encode these eight endpoint specifications by bit index 4s+2t+p. Its transfer product M permits a specification iff M relates state 2s (initial label zero) to state 2(1-t)+p (virtual final outgoing bit 1-t). This is exactly the same relation as on cycles with no closure requirement.

A root slot is a pair of distinct internal vertices; picking a member selects its sole nonpath port. All other internal vertices select one of their path ports. A system of disjoint slots permits an endpoint specification if every independent member choice has an extension to that specification.

**Fixed-state path lemma.** Every weighted 1/2 path of weight at least 11, and every prescribed endpoint specification, admit such a system with at most three slots. The system may depend on the specification.

**Optional path lemma.** Every weighted 1/2 path of weight at least 13 admits a single system of at most four disjoint optional slots, with the following stronger property. For each of the eight endpoint specifications there exists a subset of these slots such that every independent member choice in that subset extends to the specified endpoints, with all remaining slots unused. The subset may depend on the endpoint specification, but the original full system of pairs does not.

Both statements have exact finite certificates in [the Python checker](../sims/girth15-path-theta-slots-agent15.py). For the first lemma, use the shortest prefix of weight at least 11 (233 words) and the 29 root-free tail relations. Insert R at strictly internal prefix positions only. Union, over slot systems of up to three ordered disjoint pairs, of the intersection of accepted endpoint masks over all independent choices gives all eight states for every prefix/tail. All 54,056 obligations pass.

For the optional lemma, use the shortest prefix of weight at least 13 (610 words). For a candidate fixed system of k<=4 ordered disjoint pairs, compute the union over all 2^k subsets of slots of the intersection over the 2^j member choices of that subset, where j is its size. Accept the fixed system for a tail if that union contains all eight endpoint states. This quantifier order matters: a single full system must work for all states; it is not sufficient to choose a different full system for each. The 610*29=17,690 obligations all pass, requiring the following minimum full-system sizes:

| pairs | obligations |
|---:|---:|
| 0 | 7838 |
| 1 | 7472 |
| 2 | 2120 |
| 3 | 256 |
| 4 | 4 |

For both lemmas the tail is any word in A,B, and no selected root is in the tail. Prefix internal vertices are actual path vertices. Thus the finite enumeration is a proof for all lengths, not merely a bounded-order test. The checker derives the relations from the length-one/two edge rules and verifies all integer masks exactly.

The optional lemma is essential for the theorem: endpoint labels of a deleted chain can depend on Hall choices made elsewhere, so selecting its slots only after learning those labels would introduce a circular dependency. Reserve all its optional slots before Hall, then use the needed subset.

## 2. Short-kernel decomposition

On a non-good short component remove the interiors and edges of every chain of weight >=13, retaining endpoint vertices and one virtual external port at each endpoint (two different ports for a returning chain). Every deleted chain has only original F-degree two internal vertices. Its off-chain port is therefore a real long (weight >=3) port. The optional path lemma gives a system of disjoint real-long-port slots for the chain before any endpoint states are fixed.

The residual graph still has degree at most three, and every vertex has exactly three total ports when real and virtual external ports are included. In a connected subcubic graph whose blocks are singleton, cycle or theta, distinct nonsingleton cycle/theta blocks are vertex-disjoint, since each has at least two incident edges at any of its vertices. Contract such blocks; all other edges are bridges, and the block tree is indeed a tree. Root it as in the theorem.

Process that tree from its root using the cactus argument. A weight-one parent bridge forces the child-side bit equal to its own selected bit; a weight-two parent bridge can always prescribe child-side zero. At a singleton with incoming zero or no parent, if any child bridge or virtual external port is available, fix one selected; otherwise allocate a pair of real long ports (there are >=2). If incoming one use no other selected port. At a cycle block use the universal cycle lemma with a fixed incoming bit; a root cycle has no parent, so arbitrarily designate one vertex external bit zero. For each pair, if either member is a child bridge or virtual external port, fix that member selected (and the other unselected) before processing any children. Otherwise create a real long slot. Consequently all child bridge bits and virtual external selected bits are fixed before long-slot choices. Every independent simultaneous real-long-slot choice extends to the residual graph, with labels fixed up to component flips, because labels can be flipped across bridges.

For theta blocks we use Section 3 instead of the cycle lemma, with the same rule for fixing child bridge or virtual members of pairs. A root theta can designate any internal path vertex as its artificial parent vertex and set its external bit zero; an internal vertex exists by weighted girth. The theorem's rooting condition guarantees the theta lemma applies to any actual parent bit. This gives fixed systems of disjoint real long slots for all residual components and all deleted chains, independent of any later choices.

At exact peeling apply Hall to **all** slots, including every optional slot of every deleted chain. Every resource occurs at most twice: a length-four physical edge has two ports; a good unit has at most two incident length-three ports from non-good components. Distinct representatives exist. First make the selected choices in the residual components, solve their block constraints, and pick arbitrary residual component flips. This now determines both selected bits and labels at all virtual chain endpoints. On each deleted chain use the subset supplied by its optional lemma for those endpoint states, with the previously reserved member choices. Unused representatives need not be activated. The chain constraints hold regardless of the labels determined by other choices. This reconstructs the original short components without circularity. Now apply the exact Hall good-unit extension as before. Thus the whole weighted core is admissible. No planarity property is needed beyond the minimum-counterexample weighted-girth assumptions.

## 3. Theta blocks with a prescribed incoming external port

Let the junctions be u,v and let x be the internal vertex of the path containing the parent bridge (or artificially designated root vertex). Split that path into a:u--x and b:x--v. The other paths c,d go from u to v. All four segments have positive weight. We require the bit e at x's external port (zero or one). Each junction has exactly one selected incident port; x has exactly one selected port counting e. No extra root is permitted at these three distinguished vertices. Every other vertex has a single external port.

For a short segment of weight <=10, compute its robust eight-bit endpoint mask: union over up to three ordered disjoint pair slot systems of the intersection of allowed endpoint masks over all independent choices. Each set bit has some system witnessing it; a different bit can use a different system. The fixed-state path lemma permits replacing any segment of weight >=11 by full mask 0xff, with a conservative weight value 15 for girth testing. All actual weights <11 are kept exactly. The 30 possible profiles (weight,mask), including the universal profile, are:

| weight | masks (hex) |
|---:|---|
| 1 | 42 |
| 2 | 28,29 |
| 3 | 81,85,91 |
| 4 | 16,56 |
| 5 | 6a,6b |
| 6 | a9,ad,b9,bd,bf |
| 7 | 97,d7,df,f7 |
| 8 | 7e,7f,fe,ff |
| 9 | eb,ef,fb,ff |
| 10 | bf,ff |
| >=11 | ff |

Combine a,b by checking bits x_a,x_b with x_a+x_b+e=1 and XOR of the two label parities. This gives 217 distinct split profiles when capped total weight, combined mask and e are retained. The cycle-weight requirements are a+b+c>=15, a+b+d>=15, c+d>=15. For the universal segments use the conservative value 15 (if a true weight exceeds 15, capping at 15 still passes any inequality involving that segment; if it is 11..14, the test includes extra cases only). For all allowed profile triples, check every choice of one selected path at u and one at v and common endpoint label XOR (18 possibilities). If one works, fix those endpoint states and choose witnessing segment slots, independent across the four segments. The result gives all short states and labels up to a common flip, for every independent member choice in the disjoint slots.

The exact checker verifies 45,001 split-profile/other-path cases; only eight do not pass this sufficient method. All eight arise precisely from e=1, split profiles (2,0x28),(5,0x6a) in either order, and c,d profiles (8,0x7e) or (8,0xfe), independently. Deduplication records **all** original split-profile pairs, not just representatives, and checks this exact set. No exceptions for e=0 or for theta weighted girth at least 16 occur. These eight are exceptions to the sufficient fixed-endpoint method, not asserted nonadmissible theta blocks. The theorem avoids them. This establishes the theta lemma.

## 4. Consequences and remaining obstruction

The theorem strengthens the exact-peel cactus criterion by removing arbitrarily many long chains and permitting arbitrary many appropriately rooted theta blocks. In particular a non-good short component can have unbounded cyclomatic number and still satisfy the new criterion. The next obstruction must include a more complex residual block or an unavoidable exceptional theta attachment. The proof does not claim that every short component has this structure or that every exceptional attachment fails; it does not solve nonzero surplus. The unrestricted interval 9--16 remains unchanged. The separate fourth-gap work of Agent 51 increases the unconditional candidate counterexample order bound to 275; this structural theorem is complementary, not another numerical bound.
