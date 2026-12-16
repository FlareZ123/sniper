# The seven-crown has a finite induced-saturated graph

Agent26, 2026-12-14. Issue #4932. Author-level exact finite positive result; independent review and external priority confirmation pending.

Let C_m=K_{m,m} minus a perfect matching, and D_m=complement(C_m), i.e. two disjoint m-cliques joined by precisely a perfect matching. The 281-vertex Paley graph P, with vertices F_281 and adjacency xy iff y-x is a nonzero square, is D_7-induced-saturated. As it is self-complementary it is also C_7-induced-saturated.

## Exhaustive exclusion

Translation acts transitively on P. If a D_7 exists, translate one vertex to 0; its clique side A contains 0. Enumerate the six-element cliques in N(0) by the usual increasing-bit recursion: choosing least vertex u in the remaining bitset removes u and restricts subsequent candidates to N(u). This lists every anchored seven-clique exactly once.

For each such A, a D_7 completion exists iff one can choose a clique transversal of the seven sets
  P_a=N(a) minus (A union union_{b in A minus {a}} N(b)),
one for every a in A. Necessity follows from the cross matching, and sufficiency from the clique condition and exact singleton cross neighborhoods. These sets are disjoint. The exact recursive transversal search chooses the smallest remaining set and, for each candidate v, intersects every other set with N(v). An empty list of sets means success; an empty set means failure. All finite branching is exhaustive.

The accompanying standalone Python checker `../sims/paley-seven-crown-agent26.py` enumerates 74,480 anchored seven-cliques and finds no clique transversal. Only exact integer bitsets and modular arithmetic are used. This is a finite exhaustive computational proof, not an asymptotic or probabilistic assertion.

## Every toggle creates D_7

Translations and multiplication by nonzero squares are automorphisms, with two unordered-pair orbits: edges represented by (0,1), and nonedges by (0,3). Here 281 is prime and 3 is a nonsquare. The following tables list matching pairs, with first coordinates constituting the first clique and second coordinates the second. Their fourteen entries are distinct in each table.

Deletion (0,1):
(280,1), (78,204), (28,37), (231,51), (0,2), (241,41), (245,254).
The pre-toggle graph has both cliques and the matching, plus exactly the edge (0,1).

Addition (0,3):
(231,30), (3,89), (0,98), (7,254), (163,26), (165,96), (172,258).
The pre-toggle graph has the two cliques and matching except for the edge (0,3) inside the first clique.

The checker directly compares all 91 unordered pairs on each table after its prescribed toggle with the exact D_7 adjacency relation. Both pass. Transitivity on pair orbits transports these witnesses to all pairs of P. Multiplication by a nonsquare interchanges edges and nonedges, proving self-complementarity.

## Significance and limits

A35's binary-form obstruction remains valid, but cannot be used to infer nonsaturation of odd crowns; m=7 is now an explicit additional positive case outside those four host types. This does not resolve m=5 or odd m>=9, nor Problem 8.1 (which asks for infinitely many *negative* examples). No original-solution count changes. The host order is an upper bound, not a minimality assertion.
