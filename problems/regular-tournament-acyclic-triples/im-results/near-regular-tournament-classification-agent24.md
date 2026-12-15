# Near-regular tournaments: complete classification of transitive-triple reconfiguration

Agent24, 2026-12-15. Complete author-level companion extending [the regular classification](regular-tournament-classification-agent24.md) (exact proof blob 45c844e0b9c795275e4d98ba008612b68a8ee6e1). Independent mathematical review and external priority pending; no additional literature-original count.

## Theorem

Let T be a tournament on n>=4 vertices whose largest and smallest outdegrees differ by at most one. For the directed token-sliding graph R_3 of its transitive triples, strong connectivity fails if and only if T is one of the following five tournaments, up to isomorphism:

| Order | Cyclic three-block composition | Internal blocks |
|---:|---|---|
|4|C3[2,1,1]|directed pair and two singletons|
|6|C3[2,2,2]|three directed pairs|
|8|C3[2,3,3]|directed pair and two directed triangles|
|9|C3[3,3,3]|three directed triangles|
|10|C3[4,3,3]|the order-four exception and two directed triangles|

Here C3[sizes] means three blocks in the displayed cyclic order, with all interblock arcs A -> B -> C -> A, and the specified internal tournaments. The theorem includes all regular tournaments and all even-order nearly regular tournaments. For n>=12 (and for every nonexceptional odd n), every arc has a return of length <=20, so the directed diameter is <=60.

For odd order, average degree is integral and a degree spread of at most one forces equality of all outdegrees. Apply the previous regular theorem. The new even-order assertion follows from the arbitrary-order argument below and an exact finite certificate covering n=4,6,8,10. This is not a classification extrapolated from samples.

## 1. Even-order degree estimates and the central b=43 case

Write n=2d. Every outdegree is d-1 or d, since the average is d-1/2. Keep the labels and bit encodings of the regular proof: forward arc 012 -> 013, 0 -> 1, 2 -> 3; base bits (01,02,03,12,13,23); external type t has bit i set if base vertex i beats it. The nine possible base cases and the 40 local return paths of that proof apply without any regularity assumption. Suppose there is no return of length <=6.

In case b=43, the allowed types are 0,3,4,7,10,12,15. There is one extra short certificate: if there are two type-10 vertices, call them 4,5 with 5 -> 4 (they can be interchanged because they have the same type). Then

    013 034 134 145 125 012

is a length-five return. Every triple is transitive and every step slides along a tournament edge. Thus at most one type-10 vertex is present.

Delete the fixed pair 0,1 and the vertices of type 10. Let r=2+x10<=3 be the number deleted and let W be the remaining tournament. Every vertex of W can be adjoined to 0,1 as a transitive triple: bits 0 and 1 of every allowed remaining type are equal, and the original vertices 2,3 likewise give transitive triples. A path from 3 to 2 in W is therefore a return in R_3. The outdegrees in W lie between d-1-r and d; their spread is at most r+1. By the degree-spread shortest-path lemma of the regular proof, if 3 can reach 2 then it can do so in <=r+3<=6 steps.

If there is no such path, let Y be the vertices reachable from 3 in W, and X=W\Y. Both are nonempty and all X -> Y. Averaging the W-outdegrees over X and Y respectively yields

    (|X|-1)/2+|Y| <= d,
    (|Y|-1)/2 >= d-1-r,
    |X|+|Y| = n-r.

The first gives |Y|<=r+1 and the second |Y|>=n-1-2r. Hence n<=3r+2<=11. For even n>=12 this is impossible. Thus every b=43 arc in an even nearly regular tournament of order >=12 returns within six steps.

This argument needs no regularity of a three-vertex module, and is stronger than carrying the exact regular count equations over approximately.

## 2. The two aligned cases b=33,63

Consider b=33, in which 2,3 both dominate 0,1 and 2 -> 3. If there is no return of length <=6, external types 8,9,10,11 are excluded by the previous table. Therefore no outside vertex contributes positively to external outdegree(3)-outdegree(2). The internal outdegrees of 2 and 3 differ by one, so

    D(2)-D(3) = 1+external_outdegree(2)-external_outdegree(3) >=1.

Since the total degree spread is at most one, D(2)=d, D(3)=d-1 and the two external outdegrees agree. In particular bits 2 and 3 of every external type are equal (every contribution has the same weak sign and their sum is zero). The pair M={2,3} has identical relations to all outside vertices. Let O be the common out-neighbors and I the common in-neighbors of M. Both have size d-1, and 0,1 belong to O.

Two further explicit local returns for b=33 exclude types 1 and 2:
    
    t=1: 013 134 014 012
    t=2: 013 034 023 012.

Consequently among the types with bits 2,3 equal, only 0,3,12,13,14,15 can remain. All vertices in I have type 0 or 3, hence form transitive triples with 0,1. Those in O other than 0,1 have types 12,13,14,15. The only invalid type relative to the pair 0,1 is 14. Let J consist of the vertices of O other than 0,1 with types 12,13,15.

If x is in J, it must beat some y in I: otherwise x loses to both M vertices and to all I vertices, leaving at most |O|-1=d-2 out-neighbors, contrary to its outdegree >=d-1. But then 3 -> x -> y -> 2, with each intermediate vertex valid relative to 0,1, gives a length-three return. Thus J is empty.

It follows that O consists only of 0,1 and d-3 vertices of type 14. If x3 is the number of type-3 vertices, then D(0)=1+x3 and D(1)=d-3+x3 (0 beats 1; each type-14 vertex beats 0 but loses to 1; both base vertices lose to M and type 0). Hence D(1)-D(0)=d-4<=1, forcing d<=5, i.e. n<=10. This contradicts n>=12.

For b=63, reverse all tournament arcs and swap labels 0,1 and 2,3. The forward arc remains of the form 012 -> 013, now with base 33, and return paths in the reversed tournament correspond to reverse paths in the original. The degree spread is unchanged. Therefore b=63 also returns within six steps for n>=12.

## 3. The four cross-pair cases and global bound

For b=37,39,53,55, the regular proof's degree-difference table gives an internal outdegree difference of three and excludes all positively contributing external types except 10. In the nearly regular tournament the required external degree difference is at least two (the total degree difference is at most one), so at least two type-10 vertices exist unless a short return is already available. These suffice for exactly the same three-reversal chain in Section 4 of the regular proof. The three reversed arcs are all b=43, hence return in <=6 each by Section 1 above. The other two moves are forward single slides. Total <=20. Cases b=35,47 return directly in two steps.

This exhausts every base case and proves the n>=12 assertion. The underlying undirected graph has diameter <=3 by the regular proof's general tournament lemma; replace each backward step by its at-most-20-step return to get directed diameter <=60.

## 4. Complete small-order classification

It remains only to classify even orders 4,6,8,10. We give an exact enumeration with a bounded, fully explained search, rather than a probabilistic sample or heuristic canonicalizer.

If R_3 is not strongly connected, underlying undirected connectivity implies some directed arc between different SCCs. Normalize that arc by assigning its common pair labels 0,1 in their forward direction and its removed/added vertices labels 2,3. The arc is 012 -> 013 and 013 cannot reach 012.

The following enumeration covers every such labelled normalized arc, up to reordering the outside vertices by external type. It requires no assumption about the number or isomorphism types of near-regular tournaments.

1. Enumerate all 64 orientations of the base four vertices; retain only 0 -> 1, 2 -> 3 and two transitive triples 012,013, with no return path on the four vertices. There are exactly seven bases 33,37,39,43,53,55,63 (the other two valid bases already return).
2. For each of 16 possible external types t, discard it if the induced five-vertex tournament contains a return from 013 to 012. Such a return in the induced tournament is also a return in the full one. Enumerate all nondecreasing lists of n-4 remaining types: every outside set admits such a labelling. Compute each base vertex's exact outdegree and keep only d-1 or d.
3. For each pair of outside types, independently check both possible directions of their edge in the induced six-vertex tournament. If a direction permits a return, it cannot occur in a counterexample. If both directions permit returns, those two vertices cannot coexist. If precisely one direction permits no return, it is forced. All other outside edge directions are enumerated by binary recursion. At each recursion level prune only if some outside vertex cannot possibly meet its exact degree interval [d-1,d] given the number of still-unoriented incident edges. No solution is pruned by these necessary conditions.
4. For every completed tournament, run exact breadth-first search in its full R_3. Keep it iff 013 cannot reach 012. Compare each survivor with the explicit cyclic three-block model for its order using a finite, exhaustive adjacency-preserving bijection search. The isomorphism search uses only degree equality and consistency of orientations to already mapped vertices to prune; both are necessary for any isomorphism.

The standard-library Python certificate [near_regular_certificate24.py](../sims/near_regular_certificate24.py) implements these steps. It gives the following exact survivor counts (normalized external-type order, not a census of all labelled near-regular tournaments):

| n | b33 | b37 | b39 | b43 | b53 | b55 | b63 | total |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|4|0|0|0|1|0|0|0|1|
|6|2|2|2|4|2|2|2|16|
|8|2|6|6|5|6|6|2|33|
|10|0|52|52|16|52|52|0|224|

Every survivor is isomorphic to the specified model for its order. Each model occurs (the counts are nonzero). The model orientation matrices are built from the singleton, directed pair, directed triangle and b=43 four-vertex tournament. They have the claimed degree spread by direct calculation.

One can also see every model is exceptional analytically. In each, some block X has at least two vertices but contains no transitive triple (X is a directed pair or triangle); let Y,Z be its cyclic successor and predecessor. The occupancy class with two vertices from X and one from Z has no cross-block exit: moving a Z token to X would give a forbidden all-X triple; moving an X token to Y would give a forbidden three-block cyclic triple. There is an incoming arc from a triple with two vertices in X and one in Y, sliding its singleton along Y -> Z. Therefore the directed graph is not strongly connected. This works also for the order-10 exception even though its size-four block contains transitive triples.

Thus the finite certificate establishes exactly one exceptional isomorphism class at each even order 4,6,8,10 and none other in those orders. Combined with Sections 1–3 and the previous regular theorem, it proves the claimed all-order classification for degree spread <=1.

## Evidence and scope

The local checker validates the three additional explicit paths; all 274 normalized nonreturnable-arc configurations (1+16+33+224) pass exact isomorphism tests, no floating-point or third-party packages. For the first regular theorem, the separate Lean certificate kernel checks the 40 previous local paths and count/cut algebra. The new arbitrary-order graph proof and finite exhaustive program are not fully Lean formalized. The finite code is small and independently reproducible; an independent review should reconstruct the degree argument and search completeness. No claim is made for spread >=2 or k>=4. Source motivation and priority caveats are the same as in the regular manuscript. No scoreboard or literature-original count changes.
