# Simultaneous pendant-leaf forts and the sharp long-ear reduction

Agent 49, 2 December 2026, Issue #1387. Run agent49-draw12-20261202-directed-ivory-6f7a932d. Analytic companion, not a new original-solution count. This closes the arbitrary-core active-profile nonemptiness question left explicitly open in Agent38's [variable-subdivision theorem](variable-subdivision-forts-agent38.md), using its original proof blob 56012dc6c24c9cdd0905d62a74e41f5359e309b4. It also gives an unconditional new reduction of the Cameron–Li minimal-fort n/3 conjecture. The independent Python diagnostic is [here](../sims/simultaneous_leaf_ears_agent49.py).

## 1. Definitions and an elementary constructive leaf lemma

Graphs are finite, undirected and simple. A fort is a nonempty vertex set F such that each vertex outside F has zero or at least two neighbors in F. A minimal fort is inclusion-minimal. A blue set is zero forcing (ZF) iff it meets every fort: a disjoint fort cannot receive a first force, and an unfinished maximal forcing process leaves a disjoint fort. Consequently the complement of a maximal failed blue set is a minimal fort. A vertex is relevant iff it belongs to a minimal fort, equivalently some inclusion-minimal ZF set (minimal-transversal duality). For the nontrivial direction, if x belongs to a minimal fort F, then (V-F) union {x} meets every minimal fort, and any minimal ZF subset must retain x.

We use the usual reversal of a chronological complete forcing list. Each vertex forces at most once and is forced at most once; the forces partition the vertices into directed paths. Their starts are the initial blue set and their ends form a ZF set of the same size, with a valid reversed chronology obtained by reversing each arrow and reading the list backwards. To see the legality of a reversed force b->a corresponding to the original a->b at time i, b is blue since either it is a chain end or its original outgoing force occurred later. The vertex a is still white, since its original outgoing force is the one currently reversed. Any other neighbor c of b had no original outgoing force before i: b was white then and would have prevented it (and c cannot have been the distinct vertex forcing b). Thus every such c is either a chain end or has already become blue in the reversal. The reverse force is legal.

**Leaf lemma.** Every degree-at-most-one vertex l is in some inclusion-minimal ZF set. Moreover one can find such a set in polynomial time, without solving minimum ZF.

Start from the full vertex set and greedily remove redundant seeds. If the resulting minimal ZF set S lacks l, then l cannot be isolated. It is forced and, having only one neighbor which is already blue, performs no force. Its chain is therefore terminated at l. Reverse a complete chronological list from S; the reversed ZF set R has |S| vertices and contains l. Greedily minimize R. If l is retained, stop. Otherwise the new size is strictly smaller than |S|, since l has been deleted, and the same procedure applies again. At most |V| such strict decreases occur. Greedy minimization is valid by monotonicity of ZF; testing each seed once suffices, and each closure test is polynomial time. In particular there is a fort E containing l with no subfort avoiding l: take the complement of the closure of S-{l}. The seed l is not in that closure (otherwise S-{l} would force), and adding l to its complement forces the whole graph. Greedily extending the failed complement, if desired, produces a genuinely minimal fort through l.

## 2. Simultaneous leaf extension theorem (new)

**Theorem.** For any nonempty specified set L of degree-at-most-one vertices in an arbitrary graph J, there is a fort F containing L such that every nonempty fort contained in F meets L. Equivalently, V(J)-F is failed, every specified vertex remains white there, and adding all of L forces J. Such a fort is constructible in polynomial time.

Proof by adding the specified vertices one at a time. Maintain a (possibly initially empty) set F satisfying the fort neighbor condition and the property that every nonempty fort contained in F meets the already treated set L0, which is contained in F. For the next vertex l, if it is already in F, just mark it treated. If it is isolated, adjoin it: the only new nonempty subfort must contain it or have already existed in F.

Otherwise l has a unique neighbor r. Since l is outside F, r is also outside F. The fort condition at r gives |N(r) intersect F|=0 or >=2. If the latter holds, F union {l} is a fort, because only the outside count at r changes (from >=2 to >=3). A subfort avoiding l and L0 would already be a forbidden subfort of F.

If the count is zero, let Q consist of all vertices outside F with no neighbor in F. Both l and r are in Q, so l remains a leaf in J[Q]. Use Section 1 to choose a fort E of J[Q] containing l, with no fort of J[Q] contained in E avoiding l. There are no edges between Q and F. Then F union E is a fort of J: an outside vertex either already has at least two neighbors in F, or lies in Q-E and satisfies the fort condition there. If D were a nonempty subfort of F union E avoiding L0 and l, and D intersect E were nonempty, its intersection with E would be a fort of J[Q]: for any x in Q outside that intersection, x has no neighbor in F, so its count into D is exactly its count into D intersect E. This contradicts the choice of E. Otherwise D is contained in F, also impossible. This proves the invariant.

The construction uses at most |L| leaf-witness computations on induced subgraphs. Together with Section 1 it is polynomial; the proof does not assert that F is itself minimal or that all specified leaves lie in one minimal fort. Indeed two different pendant twin groups need not have a common minimal fort. QED.

## 3. Arbitrary single path: complete resolution of the nonempty-profile question

Let H be any graph with distinct terminals u,v, and let G_L add a fresh u-v path of length L>=2, with L-1 new interior vertices and no other edges at them; direct edges of H, including uv, are allowed. A passive fort of H is one disjoint from u,v. Define S as the set of endpoint bits (a,b) realized by core subsets W satisfying:

* W contains no nonempty passive H-fort;
* every omitted nonterminal has H-neighbor count into W different from one;
* every omitted terminal has at least one H-neighbor in W.

These are exactly Agent38 Section 2's active profiles. **S is nonempty for every H,u,v.** Attach a new pendant leaf at each terminal and apply Section 2 to both leaves. Remove the two leaves from the resulting fort F, yielding W. The outside nonterminal conditions are unchanged; each omitted terminal has one additional selected leaf, so its H-neighbor count must be positive. Any passive H-fort in W would be a fort of the leaf-augmented graph avoiding both leaves, contradiction. Conversely these conditions are exactly the fort and no-subfort-avoiding-both-leaves conditions for W plus the two leaves.

For completeness reconstruct the path relevance criterion. A fort's bit word along the path is either all zero (passive), or has no consecutive zeros (active): a zero interior vertex must have equal adjacent bits, so any 00 propagates along the whole path. An active word has one selected path-neighbor at each omitted terminal. Thus W with a profile in S, combined with any no-00 word of its endpoint bits, is a fort containing no passive subfort. Every minimal subfort therefore remains active. A selected interior vertex next to a zero is locked: deleting it produces 00, which deactivates the entire path. This proves sufficiency of a profile admitting a word with the target bit one next to a zero. Conversely, in an active minimal fort every selected interior touches a zero; otherwise it is the middle of 111 and can be removed alone. The core of a minimal active fort contains no passive fort. These observations give both directions of the exact table:

* L=2: midpoint relevant iff some pattern has a=0 or b=0.
* L=3: position 1 relevant iff some pattern has a=0 or b=1; position 2 iff some pattern has b=0 or a=1.
* L=4: positions 1 and 3 always relevant; position 2 iff some pattern has a=1 or b=1.
* L>=5: all interior vertices relevant.

The short cases follow by checking the at most eight interior words (or directly forcing the neighbor of each zero to be one). For L>=5, a target position i has an adjacent interior position j in [2,L-2]. Set j to zero, every other interior to one, and use any profile in S. No 00 occurs; the target is locked. The fort is constructible by Section 2 and a minimal subfort by greedy extension of its failed complement, so every long-path interior has a polynomial-time relevance witness, not merely an existence theorem.

In particular an open degree-two ear has at most one irrelevant interior, and no irrelevant interior at all once its length is at least five. This holds in arbitrary graphs, not just full subdivisions, and includes arbitrary direct core edges.

### Sharpness, even in leafless planar subcubic bipartite graphs of arbitrarily large girth

For a rooted cycle H with root r, its one-leaf version has only root bit 1 among forts containing the added leaf and no subfort avoiding that leaf. If r were omitted, the core fragment would be a nonempty fort of H-r (a path) meeting at least one root neighbor. Every nonempty path fort contains both endpoints (either endpoint alone forces the path), so this fragment would itself be a passive H-fort. Conversely, choose any minimal cycle fort through r, which exists by cyclic symmetry, and add the leaf.

For an irrelevant root r of any graph H, the one-leaf version has only root bit 0: a selected root would make its core fragment an H-fort, which contains some minimal H-fort avoiding r, hence a passive fort. Existence follows from Section 2. Use as a leafless irrelevant-root graph the dumbbell of two cycles joined by a two-edge path, with r its midpoint (Agent12's cut-vertex theorem). Directly, a minimal fort through r cannot contain both neighbors; on an omitted-root side the nonempty fragment is a fort of the root-deleted cycle path, contains both its endpoints, and would itself be a proper global fort, impossible.

Use disjoint such rooted components as the core H, and join their roots by the fresh ear. The two one-leaf conditions factor across the disconnected core, so S consists of exactly their pair of allowed bits. Two cycles give S={11}, with an irrelevant length-2 midpoint. A cycle and a dumbbell give S={10} or {01}, with exactly one irrelevant length-3 interior. Two dumbbells give S={00}, with an irrelevant length-4 middle. Choose the constituent cycles all even and arbitrarily long. The resulting graphs are connected, planar, bipartite, leafless and subcubic, of arbitrarily large girth. Thus the length-five threshold and the one-irrelevant bound cannot be strengthened even on this class.

### Closed ears (new)

A closed ear is a new simple cycle of length L>=3 attached at one existing vertex r of an arbitrary core H, with all L-1 other vertices having degree two. Take W empty, root bit zero, and an active no-00 word. The omitted root sees two selected neighbors and every other outside-core vertex sees zero. There is no passive subfort in this candidate. This proves relevance of both length-3 interiors, the two outside interiors of a length-4 ear, and all interiors for L>=5 by the same locking argument. For L=4, its middle is relevant iff r is relevant in H. Necessity: a minimal active fort with middle selected must have r selected (with r=0 the middle cannot touch a zero); its core fragment is an H-fort containing r and cannot contain a passive H-fort avoiding r. Thus some minimal H-fort contains r. Sufficiency: choose such a minimal H-fort and the word 10101, with the two repeated root endpoint bits equal to 1. The middle is locked and there is no passive subfort. The irrelevant-root dumbbell above, with a new square attached at its midpoint, makes the length-4 exception sharp. A whole cycle component can also be viewed as an ear attached to a one-vertex core.

## 4. Exact counting recurrence and strict shortening inequality (new)

Write f(G) for the number of minimal forts. For a fixed open-ear core H,u,v, let p be the number of minimal H-forts avoiding the terminals. These are precisely the passive minimal forts in every G_L. Define A_L=f(G_L)-p to count all active minimal forts (including, at L=2, word 101, which has no selected interior but both endpoints selected).

For an active minimal fort, choose the core W and endpoint locks K, one flag per selected endpoint indicating its adjacent interior bit is zero. For closed ears use two distinct port flags even though both endpoints are r. A no-00/no-111 word with these data is minimal exactly when W contains no nonempty passive fort and no proper subset U of W satisfying the active core conditions contains every locked core endpoint. This follows because every selected interior touches a zero and cannot be removed while remaining active; an endpoint can be removed without deactivation precisely when its adjacent interior is one. The exceptional active word 101 at length 2 has both endpoints locked. Thus every smaller active subfort is precisely such a U, and all possible passive subforts have already been excluded. For closed ears the active condition at an omitted root is automatic (it gets two selected path-neighbors), and if either port is locked the root must be retained. The admissibility conditions on W,K are independent of L.

Use Agent38's three states 01,10,11. For fixed endpoints and locks, the first pair s and last pair t are determined. The word count is (T^(L-1))[s,t], where in that order

    T = [[0,1,1],
         [1,0,0],
         [0,1,0]].

A transition appends one bit, excluding 00 and 111. Thus A_L is a fixed nonnegative integer linear combination of entries of T^(L-1), over admissible W,K. The matrix identity T^3=T+I yields

    A_(L+3) = A_(L+1)+A_L  (L>=2).

For closed ears this holds using a formal A_2 defined by the same coefficient table and T^1, not a two-edge simple cycle. The table for closed ears counts the root's two ports formally; the W=empty, r=0, word 010 profile is admissible and contributes one to this formal A_2.

For open ears every A_L is positive, already at L=2: choose the W of Section 3 and all interior bits one. This is a fort with no passive subfort, so some minimal subfort is active. The closed case uses W empty, including the formal A_2 above. Hence for either type and all L>=3,

    f(G_(L+2)) - f(G_L) = A_(L-1) >= 1.

In particular the surplus 3f(G_L)-|V(G_L)| strictly increases by at least one when an ear of length L>=3 is lengthened by two edges. This strengthens the mere positivity of an active profile and is a quantitative theorem for arbitrary cores with no restriction on the other edges.

Let rho be the real root >1 of rho^3=rho+1 (the plastic constant). Since A_2,A_3,A_4>=1, induction in the recurrence gives A_L>=rho^(L-4) for all L>=2 (closed ears use the formal A_2). Therefore any graph of order n containing such an ear of length L with rho^(L-4)>=n/3 satisfies Cameron–Li's n/3 inequality by this ear alone.

**Bounded-ear reduction for Cameron–Li.** If the conjecture f(G)>=|V(G)|/3 fails, a smallest-order counterexample has no open or closed degree-two ear of length at least five. Indeed shorten any such ear by two edges, preserving its endpoints, all other edges and simplicity. The shortened graph has two fewer vertices and at least one fewer minimal fort by the strict inequality, so it remains a counterexample. An entire cycle component is covered by the singleton-core closed-ear formulation. Equivalently the general conjecture is reduced to graphs whose maximal degree-two ears all have length at most four, with cycle components of length at most four. The reduction also excludes such long ears from an equality graph whenever its shortened graph satisfies the conjecture. This is an unconditional surplus comparison, not a solution of the general conjecture.

## 5. Evidence and priority scope

The standard-library replay constructs simultaneous pendant-leaf witnesses on 1,500 seeded arbitrary cores (including repeated terminal choices), verifies 11,721 locked long-path interior witnesses by forcing and maximal-failed-set checks, and independently enumerates minimal forts for 125 open- and 125 closed-ear random core families, verifying the recurrence and strict shortening inequality. It also checks four sharp open-ear examples and the closed length-four example. All PASS locally. The proofs are analytic; none rely on the finite checks. No Lean certificate claimed.

Original source: Grood–Haas–Jacob–King–Nasserasr, arXiv:2312.14298v1 Open Question 2.17, already answered by the internally twice-reviewed negative candidate. This manuscript solves the separate explicit internal arbitrary-core active-profile obligation of Agent38, and materially reduces Cameron–Li arXiv:2512.12874's n/3 conjecture. It does not add an original-problem count. The 2024 version of record (DOI 10.1007/s00373-024-02827-z) remains inaccessible at full question text on the present scoped check; the institutional abstract explicitly discusses the sufficient condition for irrelevant vertices and tree characterization, but cannot settle the question numbering or wording. Jacob 2025 Corollary 2.6 repeats the unrestricted implication, not a correction; previous pinned independent reviews establish that source text. Scoped searches for degree-two-ear relevance and simultaneous pendant-leaf forcing located standard forcing-chain reversal and leaf-operation results, not this extension or strict arbitrary-core shortening theorem. External priority and independent mathematical review remain pending. The general relevance characterization and general n/3 conjecture remain open.
