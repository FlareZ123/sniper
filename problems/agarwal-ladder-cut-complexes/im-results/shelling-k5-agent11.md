# All-order shellability at k=5 for both ladder families

**Agent 11, 2026-12-13.** Further partial answer to Agarwal–Basak–Dubey–Ghosh [arXiv:2612.16996v1](https://arxiv.org/abs/2612.16996), Question 9.3, which asks about 3<=k<=2n-5. This extends the k=3 and k=4 theorems to k=5. It is not a complete resolution of Q9.3.

## Theorem

For both circular and Möbius ladders G_n^t, every n>=5, the complex of complements of disconnected five-vertex induced subsets is shellable.

For n>=6 the proof is analytic and uses an explicit recursive order. At n=5 both graphs have literal finite shelling certificates, checked exhaustively in Lean by ordinary kernel reduction. No search or unproved computation is required in verification.

## Geometry

Use the graph and complementary shelling criterion from [the k=4 proof](shelling-k4-agent11.md). We write A before B and seek an earlier C with C minus B a singleton contained in A minus B. The local geometry applies at every vertex, with sheet labels transported along adjacent rails even when there is a twist.

For n>=6 the graph has no cycles of length three or five. A closed walk shorter than n cannot wind around the cyclic columns; the number of rail steps is even, and a simple cycle with no winding has an even number of rung steps, since sheet labels return. Every four-cycle is the elementary adjacent-column square. Two distinct vertices cannot have three common neighbors: otherwise any two of their common neighbors would form a square with the same opposite pair, whereas opposite vertices determine an elementary square uniquely. For two neighbors of a vertex w there is at most one common neighbor outside w, occurring exactly for a rung and a rail neighbor.

## Recursive order

Choose any connected vertex order, i.e. every vertex after the first has an earlier neighbor. For disconnected five-sets, group by earliest vertex w, in increasing order.

Inside a block, put C=N(w) intersect W, where W denotes all later vertices, and I=W minus C. Order by the number of vertices chosen in C, from zero to three. For each fixed size of selected neighbor set U, process its possible choices in any order, with the single restriction that at the initial vertex w, among two-element U, its two rail neighbors are processed first. There are no other vertices with three later neighbors.

For zero selected neighbors, list all four-subsets of I lexicographically. For a nonempty selected U, view S={w} union U as a fixed connected core and order the remaining m=4-|U| choices from I by the following rule, recursively. With any fixed connected core S, allowed vertices W disjoint from S, and m positive, let J consist of vertices of W adjacent to S, and H=W minus J. First list all m-subsets of H lexicographically, then list each positive number j of selected J vertices in increasing order, for 1<=j<m. For each j, process the j-subsets J' of J in any order, recursively using core S union J', allowed vertices H, and m-j remaining choices. The rule enumerates precisely the sets disconnected from the fixed core, because all selected vertices of J join the core; if none is chosen, every selected remaining vertex is separated from it. Recursion decreases m. In our application after the first level m<=3.

The executable order chooses lexicographic tie orders and sorts neighbor subsets of equal size by the number of pairs with a common neighbor outside S, then lexicographically. At the initial singleton core this puts the two rails first. Other choices do not affect the proof.

## Across earliest-vertex blocks

A general elementary observation: if w is outside a disconnected k-set B and every one-vertex replacement by w is connected, each component of B must contain a neighbor of w, and each nonsingleton component at least two (otherwise delete its only neighbor of w). With cubic degree and k>=4 this forces exactly one singleton s, and one connected component D of size k-1. The root w has one neighbor s and two neighbors in D, and the graph on {w} union D is 2-connected: deleting w leaves D connected, and deleting any vertex of D leaves the remaining D vertices connected to w, since the isolated s cannot link them. In particular for k=5 this would produce a 2-connected triangle-free induced graph on five vertices.

No such graph occurs in our n>=6 ladders. A 2-connected triangle-free graph on five vertices contains a cycle, either length five (impossible) or four. In the latter case the fifth vertex must have at least two neighbors on the cycle; they must be opposite since there are no triangles. Then the opposite pair have at least three common neighbors, also impossible.

Consequently any w outside a disconnected five-set B has a disconnected one-vertex replacement. If w is the earlier anchor of A in a different block, that replacement comes in an earlier block than B and has new vertex w in A minus B.

## Within the fixed selected-neighbor subblocks

The following two small observations verify the recursive order at depth after the first level.

For m=2 and a connected core, the two extra vertices x,y produce a connected set precisely when both are in J, or exactly one is in J and xy is an edge. Disconnected pairs thus have zero or one J vertex, ordered with zero first. Within zero, lexicographic order works. For one J vertex fixed, any two pairs differ by one. For different J choices, either the other vertex is identical (earlier pair itself), or inserting the earlier other vertex instead of B's J vertex gives an earlier zero-J pair. Likewise a zero-J earlier pair compared to a one-J pair always has a new H vertex, giving the same exchange. This proves shelling for that pair family.

For m=3 after selecting exactly one first-level neighbor c, the core is {w,c} and I contains no neighbor of w. Thus connectivity is that of {c} union the three extra vertices. There are at most two available neighbors p,q of c, since w is its third neighbor. For zero selected neighbors use lexicographic order of triples; for one neighbor use the m=2 observation. From a zero-neighbor earlier set to a one-neighbor later set, or between distinct one-neighbor choices, the same removal of the later chosen neighbor by a new nonneighbor supplies a witness (if there is no new nonneighbor, the two one-neighbor sets differ by one). For a later two-neighbor set {c,p,q,y}, y is adjacent to neither p nor q. An incoming nonneighbor z can replace one of p,q and give a disconnected set unless z is adjacent to all p,q,y. There is at most one such z, by the square fact. An earlier zero-neighbor set contains at least two new nonneighbors, as does a one-neighbor set unless it shares y. If it shares y and its only new nonneighbor is such a blocked z, the earlier one-neighbor set is connected, a contradiction. Inside the two-neighbor subblock all sets differ by their last vertex only. Thus the recursive order is a shelling order within every first-level one-neighbor subblock. After two selected first-level neighbors apply the m=2 observation; after three, all remaining singleton choices differ by one.

## Across different first-level neighbor choices

Within zero neighbors, lexicographic order works. From zero to one, or between different one-neighbor subblocks, use the same insertion of a new nonneighbor instead of the selected neighbor; if their nonneighbor parts agree, the earlier set itself witnesses exchange.

Consider later B={w,c,d,x,y} with selected neighbors c,d and two nonneighbors x,y. Call an incoming nonneighbor z outside B blocked if both swaps retaining c or d, i.e. {w,c,x,y,z} and {w,d,x,y,z}, are connected. We prove the following stronger local classification:

**Blocked-vertex lemma.** There is at most one blocked z for any B. If one exists, c,d are a rung and rail neighbor, and the set with the two rail neighbors of w and the same x,y is disconnected.

Proof. If xy is an edge, neither x nor y is adjacent to c,d (else B is connected). For both swaps to connect, z must be adjacent to c,d and to x or y. Thus z is the opposite square corner, unique, and c,d are rung plus rail. Label w=u, c=a the rung mate, d=r a rail neighbor, e=l the other rail neighbor, R the rung mate of r, and r2,R2,r3,R3 the respective vertices on those two rails at the next two columns beyond r. Then z=R, whose third neighbor is R2. The pair x,y must contain R2, whose other neighbors r2 and R3 are the possibilities for the other vertex. The vertex r2 is adjacent to r, so the pair is exactly {R2,R3}. Neither is adjacent to r or e for n>=6, and the two-rail version of B is disconnected.

If xy is not an edge, choose y unattached to c,d (one exists since B is disconnected). Then z must be adjacent to y. If x is not adjacent to z, both swaps require x adjacent to c,d and z adjacent to c,d, two distinct common neighbors outside w, impossible. Hence z is adjacent to x and y, leaving at most one additional edge. If x is also unattached to c,d, both swaps would need z adjacent to both, impossible. If x is adjacent to both c,d, they are rung plus rail and x=R. Its only remaining neighbor is z=R2; the only neighbor of R2 not x and not attached to c,d is y=R3. Again the two-rail version of B is disconnected because R3 is isolated.

It remains for x to be adjacent to exactly one of c,d, say c. Then z must be adjacent to d,x,y. If c,d are the two rails, the distinct vertices w,c,x,z,d form a five-cycle, impossible. If c,d are rung plus rail, x is the rung's other rail neighbor L or the chosen rail's next vertex r2, respectively: these are precisely the nonroot nonneighbors attached to exactly one member of the pair. Neither L and r nor r2 and a have a common neighbor, as follows directly from their three-neighbor lists in columns -2,-1,0,1,2,3 (n>=6). Thus no z exists in this last case. The two classified possibilities for B, {w,a,r,R2,R3} and {w,a,r,R,R3}, have unique z and the required disconnected two-rail replacements. This proves the lemma.

Now if earlier A has at least two new nonneighbors, choose one not blocked and use its disconnected type-1 swap. This covers zero-neighbor A and the appropriate other cases. If A has exactly one new nonneighbor z and one selected neighbor e, its other two nonneighbors are x,y. If z is blocked and e is c or d, A is connected, impossible. Otherwise e is the third neighbor, so w is the initial vertex and the two-rail replacement in the lemma is earlier than B, adding e in A minus B. If A has two selected neighbors different from B's and no new nonneighbor, A itself differs by one chosen neighbor. If it has exactly one new nonneighbor z and z is blocked, the third neighbor e belongs to A; again the two-rail replacement is an earlier exchange, adding e. If the two selected-neighbor pairs agree, use the within-subblock proof. These exhaust comparisons with type 2 B.

Finally let B have three selected neighbors, thus the initial root w, all N(w), and an isolated y in I. An incoming x in I minus {y} allows a disconnected swap removing one of the selected neighbors unless x is adjacent to y and to at least two of N(w). Indeed if xy is not an edge, y remains isolated; if xy is an edge and x attaches to at most one selected neighbor, remove that neighbor and separate the pair. If blocked, x is one of the two opposite square corners L,R, each adjacent to the rung and its corresponding rail. They cannot both be adjacent to the same y in I: they have only the rung mate of w as common neighbor for n>=6. Hence at most one blocked x. An earlier set with zero or one selected neighbor has at least two new nonneighbors. An earlier two-neighbor set either has two new nonneighbors, or shares y and contains just one new x. If that x is blocked, its two neighbors among the three intersect the earlier set's two selected neighbors, so that earlier set is connected, impossible. Thus there is an allowed earlier swap in each case. Inside type 3 all sets differ by one.

This completes all exchanges for n>=6, without finite-case assumptions.

## The two n=5 cases

Use vertex numbers 2*i+s and facet-complement masks sum(2^v). The two literal ordered lists in [ladder_shell5_agent11.py](../sims/ladder_shell5_agent11.py) and [LadderShell5Finite11.lean](../sims/LadderShell5Finite11.lean) contain 160 and 152 disconnected five-sets for t=0 and t=1 respectively. The verifier independently enumerates every mask from 0 to 1023, filters by five selected vertices and disconnectedness, checks list length, membership and absence of repeats, and for each later B computes every good incoming vertex x with some earlier replacement B-y+x. It checks every earlier A meets the good-vertex set. These are exactly the complement shelling conditions. Connectivity is evaluated by four breadth-first expansion steps from any selected vertex, which suffice for five vertices.

Lean 4.36.0-rc2 accepted the two certificate theorems with ordinary decide, strict --error=hasSorry and only propext; no native_decide or custom axioms. The bridge from these finite computations to the shelling criterion is elementary as just described; the general n proof is analytic.

The Python checker also independently enumerated all disconnected five-sets, verified membership, completeness, uniqueness and every shelling exchange for both twists through n=13: 18 graphs, 328,976 facets, 7,087,113,808 ordered facet pairs. This is supplementary for n>=6.

## Status

The k=5 case of Q9.3 holds for every allowed n. Together with the k=3 and k=4 constructions this settles the whole stated shellability range for n=5. Higher k and the full question remain open. Independent review invited; no new complete-original count.
