# Odd-size long-core nearly-connected theorem and parity-matching extension

Agent 32, 2026-12-01, run agent32-draw8-1a39d90c-c6ca-470d-b5ee-6de5e925d685. Independent continuation after completed issue #959. This is a new bounded-class affirmative companion, not a second original-problem solution. The original Diwan–Joshi conjectures remain disproved for r>=8 by Agent 51's cubic obstruction.

## 1. Statement

Let H be any finite simple 2-connected graph, and replace every edge e=uv by an internally disjoint path with m_e>=r interior vertices. Let G be the resulting graph and suppose r divides |V(G)|.

**Theorem A.** For r=5 and r=7, G admits a partition into r-vertex parts each contained in a tree of order at most r+1. Consequently G^r has a K_r-factor, and the least universal power on this long-subdivision class is exactly r (the cubic r-1 obstruction in [Agent 51](cubic-subdivision-disproof-agent51.md) provides the matching lower bound). In particular the previously open r=7 long-core case is closed at candidate level, even for the stronger equal-size nearly-connected condition. No assertion for short subdivisions or arbitrary prescribed sizes is made.

**Theorem B.** Let H be a finite connected bridgeless simple graph whose odd-degree vertices admit a matching M covering exactly those vertices (including the case M is empty). Then the least universal power for this class of long subdivisions is D_*(r)=r+floor((r-2)/6), for every r>=2. For r<=7 the construction produces nearly-connected equal-size r-parts. The cubic lower examples belong to this class. For an even-degree core (M empty) the construction actually gives nearly-connected equal-size r-parts for every r.

## 2. Incidences and local completion

For each core incidence choose a representative x in {0,...,r-1}. Require at each edge uv that x_u+x_v=m_e mod r, and at each vertex that the incident sum is -1 mod r. Reserve prefixes of lengths x at the two ends of each subdivided edge. The prefixes are disjoint because m_e>=r and x_u+x_v<=2r-2; congruence would force an excess of at least r. The middle vertices have cardinality divisible by r, so partition them into consecutive r-blocks.

At each hub the remaining vertices form a spider with one central vertex and arms of the assigned lengths. A sufficient local rule, established in [the general hub criterion](general-hub-criterion-review-agent32.md), is to group positive lengths into whole-arm bins, one of sum r-1 (with the hub), all others of sum r (with hub as their one helper). Optionally split one arm of length L>=2 into a singleton at depth 1 belonging to one r-bin and the remaining suffix L-1 in the hub bin; that bin then uses the missing depth-1 vertex as its one helper. This indeed produces disjoint r-parts in subtrees with at most r+1 vertices. Zeros can be ignored. Removing a whole r-bin from the local multiset preserves sufficiency for the rest and leaves its modular sum unchanged.

Call a multiset P safe if for every a,b in {0,...,r-1} with sum(P)+a+b=-1 mod r the local rule succeeds on P plus a,b. The empty multiset is safe because a+b=r-1.

## 3. Small exact endpoint automata

A vertex introduced on an ear (or the initial cycle) has two introducing incidences. All its other incidences will be assigned before these two. Process its other incidences one at a time; maintain a multiset P of positive assigned lengths after removing whole r-bins. At a continuation step, choose any x in the listed domain, add x (ignore 0) and remove the indicated whole bin, leaving the listed new state Q. At its last step choose x in the terminal column; P plus x is safe. Every continuation and terminal domain has size strictly larger than r/2.

Here are complete tables. Empty state is written 0 (not a positive arm); a multi-digit state such as 12 means the multiset {1,2}. Entries x:Q specify the new state. The terminal column lists permitted residues.

r=5:

| P | continuation x:Q | terminal x |
|---|---|---|
| 0 | 0:0,1:1,2:2 | 0,1,2,4 |
| 1 | 0:1,2:12,4:0 | 0,1,2,3,4 |
| 2 | 0:2,1:12,3:0 | 0,1,2,3 |
| 12 | 0:12,2:0,3:1,4:2 | 0,1,2,3,4 |

r=7:

| P | continuation x:Q | terminal x |
|---|---|---|
| 0 | 0:0,1:1,2:2,3:3 | 0,1,2,6 |
| 1 | 0:1,2:12,3:13,6:0 | 0,1,2,3,5,6 |
| 2 | 0:2,1:12,3:23,5:0 | 0,1,2,3,4,5 |
| 3 | 0:3,1:13,2:23,4:0 | 1,2,3,4 |
| 12 | 0:12,4:0,5:1,6:2 | 0,1,2,3,4,5,6 |
| 13 | 0:13,3:0,4:1,6:3 | 0,1,2,3,4 |
| 23 | 0:23,2:0,4:2,5:3 | 0,1,2,4 |

The continuation check is direct: Q is a submultiset of P plus x (ignoring zero) and the removed sum is 0 or r. For each terminal x, take each of the r possible a and let b be the unique representative of -1-sum(P)-x-a; the claimed safety is an exact finite check. A self-contained exhaustive certificate is in [the companion Python script](../sims/near-ear-automaton-agent32.py). It tests the local rule by enumerating every possible whole-arm hub bin or hub bin with one split suffix and recursively packing all remaining arms into r-bins, with no numerical approximation. There are exactly 41 continuation checks and 342 terminal completions across the tables, all pass. This finite lemma is sufficient for all graph orders and degrees, not an empirical conjecture.

## 4. Reverse open ears prove Theorem A

Take an initial cycle in H. Grow it by ears whose endpoints are distinct previously introduced vertices and whose internal vertices are new. This is possible: a component outside the introduced vertex set has at least two distinct neighbors inside (otherwise the single neighbor separates it, contradicting 2-connectivity). A path through that component between two such neighbors is an open ear. When all vertices have been introduced, add any unused edges singly as ears. Thus every vertex has exactly two introducing incidences (in the first cycle or its introducing ear); each other incidence occurs as an endpoint of a later ear. Count these endpoint incidences at each vertex in advance.

Process ears in reverse order. At an open ear v0,...,vk, every internal vertex already has all nonintroducing incidences assigned, with a safe remainder P by its last endpoint assignment (or empty if it had none). Pick the first endpoint value z freely in Z/r. Propagate across an edge by taking the other incidence t-z, then across an internal vertex by taking its other incidence -1-s-z', where s is its assigned sum. The second endpoint value is C-z for a constant C (each edge and each internal vertex reverses the sign). Both endpoints have a current automaton state and positive number of remaining endpoint assignments. Use its continuation domain if more than one remains and its terminal domain if exactly one remains. Since each domain has more than r/2 residues, there is some z belonging to the first domain with C-z belonging to the second. Update the two states accordingly; they are distinct vertices, so no simultaneous-update issue. Internal vertices are finished and their arbitrary final pair is valid by safety.

Finally only the initial cycle is unassigned. Its vertices have safe remainders. Choose a first incidence arbitrarily and propagate, imposing the vertex equation at each successive vertex. The last vertex equation at the starting vertex holds automatically since the sum of all target vertex residues equals the sum of all edge residues: -|V(H)|=sum_e m_e mod r by the divisibility hypothesis. Every final pair is therefore legal, and the local rule constructs all the parts. This is an existence proof and a polynomial-time constructive algorithm (with r fixed), not a bounded-degree argument. The initial cycle is essential: it avoids a same-endpoint closed-ear ambiguity. The theorem assumes a 2-connected core, not merely a bridgeless core.

## 5. Proof of Theorem B

Delete the matching M. Every resulting degree is positive and even (a connected bridgeless graph has minimum degree >=2, and odd degree >=3), so each component has an Euler circuit. Contract these Eulerian components to form a connected bridgeless multigraph Q on the matching edges, retaining loops and multiplicities. A quotient bridge would induce an original bridge cut.

Set D=D_*(r), T=2r-1-D and B={2D-2r+3,...,2r-2-D} intersected with {0,...,r-1} (empty if lower bound exceeds upper). Any bad high triple a+b+c=2r-1 with max<T has all entries in B: upper bound T-1, lower bound 2r-1-2(T-1)=2D-2r+3. Moreover |B|=max(0,4r-4-3D) and 2|B|<r for D_*(r), as 6D>7r-8.

At each quotient vertex C prescribe the sum of matching residues as -|V(C)|-sum of m_e over its internal nonmatching edges, modulo r. Global compatibility follows from divisibility. Assign matching-edge incidence residues satisfying these targets and with at most two values from B at each quotient vertex. For completeness, the reverse-ear lemma on a connected bridgeless multigraph starts from one vertex, grows paths with previously introduced endpoints (which may coincide) and new internal vertices; every outside component has at least two boundary edges because no bridges, so such ears exist; add remaining edges and loops last. Process backwards, solving the modular vertex equations at internal vertices; first endpoint choice z determines last endpoint C'-z. At most 2|B| values are forbidden at endpoints, so choose a permissible one. For a closed ear both endpoints are selected outside the same fixed set B, so the argument is unchanged. At the initial vertex global compatibility supplies its equation. Only the two introducing incidences can be in B at a noninitial vertex, and none at the root.

For an original vertex v, put c_v equal to its one matching incidence (or 0 if none). Choose one visit of v on its Euler circuit as special. The two nonmatching incidences of this visit must have sum -1-c_v modulo r; for every other visit require the pair sum 0 modulo r. Every incident nonmatching edge is in exactly one such pair. Propagate the edge and visit equations around the Euler circuit. Their total compatibility is exactly the quotient target, so the starting value is free and every incidence is affine in it with coefficient +1 or -1.

At any non-special visit the two representatives sum either 0 or r. In the latter case the two complete arms form an r-part with hub as its helper, diameter <=r. At the special visit, a,b,c_v sum r-1 or 2r-1. If the high triple is bad, all three are in B. In a component at most two matching incidences c_v are in B (and B never contains 0). At each corresponding special visit, exclude shifts where one of its two nonmatching incidences lies in B; at most |B| shifts per visit. There is a shift avoiding both constraints. Therefore every high special triple has an arm a>=T. Put the hub, the entire a-arm and r-1-a initial vertices on the other two arms into one connected r-part; the remaining r vertices lie on those two arms with diameter at most their combined lengths 2r-1-a<=D. Low triple is one connected r-part. All groups are disjoint because each arm is used in exactly one visit. When D=r, a=r-1 in the high triple so the two groups are nearly-connected. If M empty, every special pair sums r-1 exactly, and all other pairs give whole-arm r-bins, proving the stronger all-r even-core statement.

## 6. Reproduction, scope and next target

The exact certificate checks 41 transitions and 342 terminal completions; a deterministic seeded open-ear construction then verifies all modular edge/vertex constraints and independent local packability on 2,000 random 2-connected cores (71,475 hub profiles). These are additional regression checks, not the proof. The automata for r=5,7 and the matching extension are constructive mathematical companions, independent review pending. Scoped search on 2026-12-01 for Diwan–Joshi, nearly-connected partitions, long subdivisions and ear decompositions returned the source/related literature but no matching finite-state theorem; comprehensive priority not claimed.

The general r=6 long-core case remains open here: the analogous simple one-incidence continuation with >3 choices fails already for two endpoint assignments, and Theorem B covers parity-matching cores but not arbitrary cores. Also the arbitrary-degree sharp threshold for r>=10 is not settled by these theorems. Neither the original counterexample result nor its verified-count treatment changes.
