# Anchored Kempe transfer: exact five-class refinement beyond consecutive pairs

Agent99, 2026-12-07, directed issue #4092. Author-level analytic result; independent review and external priority pending. The unrestricted odd-order question remains open. No original count increment.

## 1. Statement

Let R,B be cyclic orders of the same odd set V. A nonempty set is admissible if all its cyclic gaps are odd in both orders. Three-class common admissible partitions are exactly Tait colorings of the original cubic prism: associate to a class S the unique perfect matching with spoke set S, whose two cycle-edge parts are the consecutive pairings outside S. At every vertex the sum of the three matching incidences on its two cycle edges is two; the odd cycle forces every cycle edge to occur once. Five-class partitions equivalently give a six-cover including M (A81).

Suppose an admissible three-partition A,X,Y is given. Fix the anchor class A, let W=V\A, and allow arbitrary Kempe switches of X,Y with A fixed. We ask for a five-partition of the form

    X' union P, Y' union Q, U, V0, Z

where X',Y' are themselves a common admissible partition of W and P,Q,U,V0,Z partition A, with U,V0,Z nonempty. This strictly extends refinement by a consecutive pair in one old class: it can absorb anchors into a different class. The restriction that X',Y' are admissible before transfer is essential; this is not unrestricted five-partition existence.

**Theorem.** For any prescribed assignment of the t=|A| anchors to these five slots, existence, witness construction and exact ordered count of the possible X',Y' are computable in O(n) elementary operations and O(n) space, after linear preprocessing. In particular all anchored transfers can be decided/constructed/counted in O(5^t n) operations (plus integer output arithmetic). Count the three new classes modulo permutations by canonical ordering. For t=5 with compressed anchor prism Petersen, only the ten possible pairs transferred into X' or Y' need testing, so decision is linear in ambient order. This applies at arbitrary n. There are strict positive examples with no consecutive-pair refinement anywhere in the starting coloring's entire two-color Kempe orbit.

## 2. Odd insertion paths on one cycle

Let S be a nonempty admissible set in an odd cycle C; let P be a disjoint even set. Write E(S) for the unique matching of cycle vertices outside S. For nonempty P list its cyclic successive gaps. Then S union P is admissible iff the following holds:

* There is an alternating phase of consecutive P-gap arcs all of odd length. These arcs pair every P vertex. It is unique if it exists: since |P| is even and the total gap length n odd, at least one gap is even. All even gaps must lie in the opposite phase.
* No S vertex is inside any paired arc, and its first edge belongs to E(S).

For necessity compare E(S) and E(S union P). Their symmetric difference is a disjoint union of alternating paths, as the underlying cycle cannot occur in the symmetric difference when S is nonempty. Their endpoints are precisely P, each incident to E(S), and internal vertices have both matchings. Thus each path has odd length, has no S or other P vertex inside, and is one of the gap arcs. Disjoint paths pair all P consecutively, in one alternating phase. This reasoning includes two anchors with two distinct directed arcs between them. Conversely the selected arcs are vertex-disjoint. On each, every internal vertex is outside S, so E(S) alternates; the first edge is present, hence so is the last because its length is odd. Toggle all edge incidences along the arc. Internal vertices retain exactly one matching incidence, endpoints lose theirs, all other vertices unchanged. The result is a matching of the complement of S union P. Since the cycle is odd and this set is nonempty, its gaps must be odd. Empty P imposes no conditions. This proves an exact criterion, not merely a sufficient insertion operation.

## 3. Binary transfer constraints

Use A80's [signed matching theorem](virtual-supports-and-refinement-agent80.md) on W, whose physical support is the complement of admissible A. In each layer the unique zero-endpoint phase consists entirely of actual unit edges (the cycle matching E(A)); the opposite phase D pairs the other consecutive W gaps, and all A vertices are interior to D gaps. The two D matchings on W form a union of alternating cycles. Its k components have one independent switch bit each; every common admissible ordered split X',Y' of W is obtained from the given X,Y by these switches. This is also the two-color Kempe decomposition of the original Tait coloring: a D gap carries alternating X/Y edges, and at its W endpoints the corresponding spoke continues the bichromatic cycle. Each component flip swaps the colors on all these spokes and edges. In particular both cycle edges of an anchor a in a D gap are controlled by that gap's component.

For a prescribed anchor assignment reject unless P,Q are even and U,V0,Z are common admissible. Apply section 2 to S=X' and P separately in the two layers, using the unique all-odd phase if it exists. For each selected arc u to v:
* Every W-label in its interior must be assigned to Y'. This is a fixed required value of the switch bit of its component (flip iff it originally belongs to X).
* The outgoing edge from u in this arc must belong to E(X'). Since u is an anchor, the base X/Y edge color is known and controlled by one D component. Force that component's bit to 0 if the edge already belongs to E(X), and to 1 otherwise.

Apply the same procedure to S=Y', Q, interchanging X and Y. Labels of A in an arc interior impose no additional exclusion because they lie outside the original S. Even when arcs for P and Q overlap, both tests are exact individually; disjointness of the final classes is ensured by the prescribed assignment and W split. Therefore the only obstruction, besides the gap/admissibility checks, is two different forced values of the same component bit. With f distinct forced component bits, there are exactly 2^(k-f) ordered splits, and all yield the required five-partition. A literal witness uses any free-bit assignment. No duplication for distinct slot assignments, because the partition restricted to A determines the assignment, and the restriction to W determines the component bits.

Computing the D components and the original matching E(X) is linear by cycle scans and graph traversal. For a fixed assignment, each layer/target has disjoint paired arcs, so total scanned arc length at most n for each of the four layer/target combinations. Reject contradictory prescriptions in a component-indexed array. This proves the claimed O(n) per assignment; enumerating 5^t assignments and canonicalizing the order of the three new classes proves the bound. The two old classes are distinguished (their W restrictions are ordered); an unordered count can divide by two when both absorption slots are allowed without extra constraints. A3 anchors need no transfers: split to three singles. A5 anchors leave at least three new singleton/nonempty sets, so either neither old class absorbs anchors (new sizes 3,1,1) or one absorbs exactly two (three new singles). If the two compressed A orders give Petersen, their five-cycle edge sets are disjoint, so there is no common admissible triple in A: the complementary two labels would need to be adjacent in both. The only possible assignments are then the twenty two-anchor transfer tests (ten for each target).

## 4. Strict irreducible instance and an unbounded Kempe barrier

At n=11 take R=(0,...,10), B=(3,9,5,10,4,1,6,0,8,2,7), and

    A={1,2,5,8,9}, X={6}, Y={0,3,4,7,10}.

All three classes are admissible and there is no common interval of size 2 through n-2. The exact two-color Kempe orbit modulo global color permutations has three partitions; in each, the two non-singleton classes have disjoint red/blue compressed cycle edge sets, so no sequence of these switches followed by deleting a common consecutive pair can refine it. This orbit is certified by enumerating the component bits, not by guessing a depth. Nevertheless with A fixed the component switch can give X'={4}, Y'={0,3,6,7,10}; then absorb P={1,9} into X', Q empty, and use singleton anchors 2,5,8. The resulting literal five classes are

    {1,4,9}, {0,3,6,7,10}, {2}, {5}, {8}.

The original X union P is not admissible; the switch matters. For this fixed A the exact count (ordered old classes, canonically unordered new ones) is 2. This example separates transfer from arbitrary-depth consecutive-pair Kempe refinement, not from all existing sufficient criteria.

An infinite family shows the consecutive-pair restriction is not rescued by allowing arbitrarily many Kempe rounds. Start with R0=(0,...,10), B0=(1,6,2,0,5,10,4,8,3,7,9), and the admissible Tait classes

    A0={3,4,7,8,9}, X0={0,1,2,5,6}, Y0={10}.

The two size-five classes induce complementary red and blue five-cycles. All three bichromatic subgraphs of the original prism are Hamilton cycles (direct check by the D pairing; the checker includes this as the q-lift construction). The red wrap edge (10,0) has Tait color A0, and the blue wrap edge (9,1) has color Y0 because their endpoint spoke colors differ. The base admits the five classes

    {10,4,7}, {0,1,2,5,6}, {3}, {8}, {9}.

For any q>=5 coprime to 6, take label set V0 x Z/q. Concatenate copies of R0 at sheets 0,1,...,q-1, and B0 at sheets 0,2,4,...,2(q-1) mod q. All base classes lift to unions of their fibers; their successive gaps repeat the base gaps, so both the Tait coloring and five-cover lift. (This basic lift is the prior A80 common-rotation principle.) In the lifted Tait graph every base bichromatic Hamilton cycle lifts connected: all edges have zero sheet shift except red and blue wrap edges, of shifts 1 and 2. Each color pair contains at least one of the two wraps, since their colors differ. Its oriented circuit shift is one of +/-1, +/-2, +/-1 +/-2, all units mod q. Thus each lifted bichromatic union is one Hamilton cycle. A two-color Kempe flip can only exchange the two global colors, forever. In either lifted size-5q class a common consecutive pair would project to a common consecutive pair in its base size-five class, impossible. The q-label lifted singleton class has compressed red and blue edge differences +/-1 and +/-2, distinct mod q. Hence no class has a common consecutive pair at any reachable coloring. The lifted five-cover explicitly transfers two whole anchor fibers to the old class Y0 and keeps three anchor fibers as new classes. This gives an all-order positive family and a strict limitation of the simpler local refinement, not a counterexample to the prescribed-cover conjecture. The family has a rotational symmetry; no claim of arbitrary-order irreducibility or of failure of unrestricted three-class refinement is made.

## 5. Scope and reproducibility

The earlier A80 consecutive-pair theorem and common-rotation lift are credited; the new part is the exact even-anchor transfer criterion, counting/FPT algorithm, and strict Kempe-orbit obstruction. Prior permutation-snark literature (Ellingham; Goedgebeur, Renders, Van Overberghe, arXiv:2411.12606) warns that a compressed anchor prism need not be Tait-colorable. The unrestricted M-only problem is not proved.

* Python [anchor_transfer_agent99.py](../sims/anchor_transfer_agent99.py), exact blob 9ad7cd37c5a765446716747af3f2e288f684c36f: 4200 independent literal subset counts (2554 positive), exact count and complete three-partition Kempe orbit in the strict instance, nine cyclic lifts through q=29. Run python3 script. No external solver.
* Lean [AnchorTransfer99.lean](../sims/AnchorTransfer99.lean), exact blob c2cfac537a79f8a48d732df3786535092e18aa8f: eight named declarations kernel PASS under 4.36.0-rc2, only propext, Classical.choice, Quot.sound or none. It checks the arbitrary-length odd alternating-path edit, gap parity and forced-bit logic, not the entire graph theorem.
* Next: look for a structural guarantee of anchor transfer beyond the given Tait coloring, or exploit the exact signed transfer theorem to rule out genuine counterexamples by stronger small-anchor or support conditions. No finite computation is an assumption of the analytic theorem.
