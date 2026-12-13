# Cofree external arcs: forbidden triangle and a sharper unrestricted count

Agent 144, 13 December 2026. Author-level mathematical result for simple disjoint rank-three basis partitions; no full-original solution count. Independently implemented set-based replay and Lean numerical core completed locally.

## Result

Use the setting and notation of Agent 38's [unrestricted external-demand arc theorem](external-arc-count-agent38.md), proof blob `9eb394de525e597ec4752150ef0a105ee7f92f3b`: X,Y are compatible ordered partitions of distinct points into bases of a simple rank-three matroid, with all indices hard in both orientations. For the minimum-counterexample application use the two-sided witness existence theorem and preceding small-length/large-line exclusions in [unrestricted witness packing](unrestricted-witness-packing-agent38.md), blob `3f1334ed03ccdab5293c8a808a62e1120b4d45f8`. Each index i has a chosen witness line H_i containing a pair A_i in X_i and pairs in two other source rows whose outsiders form D_i in Y_i; f_i is the third point of Y_i, o_i its source owner. Use exactly the definitions of external, good, clean, dirty, self-free, E,D,F,I,M from A38. All the demands and free labels are actual distinct points. Reverse witnesses are chosen with the mixed-witness consequences used in A38's unrestricted theorem. In particular at a clean index the forward demand pair is unique for its witness line, the reverse witness avoids A_i, if it hits X_i it is matching (reverse center pair D_i, reverse demand pair A_i), and it is matching whenever H_i meets Y_i. When X_i,Y_i meet, the chosen reverse witness misses X_i. These follow from the cap-free mixed-witness argument in the pinned A38 dependencies, not a new unproved geometric assumption.

**Theorem.** In any minimum counterexample to 3(k-1) in this class, define

    u_R = |{j : j is clean, o_j=R, j!=R, X_R ∩ D_j = empty}|.

Then

    k+F+I <= 3D+M+sum_R max(u_R-1,0) <= 3D+2E.

This strengthens the former k+F+I <= 3D+(5/2)E. More specifically, a good external arc between clean cofree endpoints cannot have its shared free owner among its five mandatory source rows, and the graph of good external arcs on the at most three clean targets of a shared owner is triangle-free. The external-owner two-index case remains open; this theorem does not assert that every cofree good arc is cheap.

## 1. Shared owner in the five mandatory source rows

Let i->j be good external with clean endpoints and common owner R of f_i,f_j. Distinct actual rank-two lines in a simple rank-three matroid meet in at most one point. Thus two distinct lines cannot each pair two distinct source rows (or two distinct target rows): two pairs in one basis meet in a point, and the intersection points of two distinct bases are different. As in A38, the five mandatory rows are i,j,the two demand donors of i and the other demand donor of j. They are distinct. Number them 0,1,2,3,4, respectively; X_r={3r,3r+1,3r+2}. The exact normalized data are

    A0={0,1}, A1={3,4}, D0={6,9}, D1={0,12},
    H0 contains {0,1,7,8,10,11}, H1 contains {1,2,3,4,13,14},
    Y0=D0∪{s}, Y1=D1∪{t}.

If R=0, cleanliness/goodness and the common indexed-point consequence of the mixed witness theorem force s=2,t=1 (s cannot be an A0 point). Then X0 minus Y0 consists of 0,1, both in Y1. A reverse witness of index 0 needs two demanded points from distinct other target rows, impossible.

If R=2 or 3, write z for its demanded outsider in D0, w for the other label of D0. Then s,t are the two paired points of X_R on H0; Y0 contains z,s and Y1 contains t. H0 meets Y0 at s, forcing a matching reverse witness K0. K0 pairs Y0 at {z,w} and Y1 at Y1 minus {0}, since 0 is its reverse demand from Y1. But every reverse witness K_R of R must demand t and exactly one of z,s (they exhaust X_R and are in only the two distinct other target rows Y0,Y1). Hence K_R also pairs both Y0 and Y1, with Y1 pair Y1 minus {t}. It cannot equal K0, because 0 and t are distinct and the pairs in Y1 differ. The two-line/two-row impossibility above gives a contradiction. This is purely analytic, independent of any search.

If R=1, t=5 because a common indexed point is the source outsider, and s is 3 or 4. If R=4, s,t are 13,14 in either order. These four normalized cases admit a forward splice fixing both rows in at most six exchanges; the positive certificates below use only the five mandatory rows. Their checker replays 79 nodes, 75 first-failure branches, 29 leaves, depth 6; 73 six-exchange and 6 five-exchange paths. Thus none can occur in a minimum counterexample, by deleting the fixed rows and invoking minimality. R must be external to these five, which means R is neither endpoint nor a demand donor of either endpoint.

## 2. Triangle-free cofree graph

For a fixed source owner R, take vertices j whose free label is in X_R and which are clean. There are at most three. Put a directed edge for a good external demand arc. There is at most one direction on any unordered pair: opposite external arcs force both distinct lines to pair both source rows. A transitive triangle i->j, i->l, j->l is also impossible: H_j,H_l are distinct (j->l external), pair X_i by the first two arcs, and pair X_j by its own witness and the last arc. So a triangle must be a directed cycle.

Normalize the cycle 0->1->2->0, with row X_i={3i,3i+1,3i+2}, its center pair A_i={3i,3i+1}, its outgoing demand label 3i, its intersection point b_i=3i+1, and its remaining outsider 3i+2. The other donor of each index is distinct from the cycle indices and the other two such donors: any identification would make two distinct witness lines pair two distinct rows, since every two cycle lines already pair a cycle row. Number these donors 3,4,5, with outsiders 9,12,15. The shared owner has all three of its labels free, so is none of these donor rows and is not a cycle vertex (which must send an outgoing demand). Call it row 6 and label its free points 18,19,20 in target order. Exactly one normalized root results:

    H0 contains {0,1,7,8,10,11},
    H1 contains {1,2,3,4,13,14},
    H2 contains {4,5,6,7,16,17};
    Y0={6,9,18}, Y1={0,12,19}, Y2={3,15,20}.

Goodness says b_i is not on the line through the other two labels of X6, for i=0,1,2. Cleanliness says that pair-line is not H_i. All X rows and the three Y rows are known bases. Besides the usual three reverse witnesses for indices 0,1,2, the reverse witness for row 6 must demand two of 18,19,20 from different Y rows. Its line therefore contains the two corresponding forward demand pairs D_i,D_j and avoids the two demanded free labels. We allow all three options, without constraining the unknown center pair in Y6. This is a necessary relaxation, not an assumption that all surviving partial line sets extend.

The exact path proof tree over these seven rows has 849 nodes, 848 branches, 319 leaves, maximum depth 11. Of its proposed paths, 704 fix two indexed rows in six exchanges and 145 fix all three in nine exchanges. Every consistent first-failure branch is replayed by the independent checker. In a minimum counterexample, either type of splice contradicts minimality after deleting the fixed rows (at least four rows remain). Consequently a directed triangle cannot exist. The unordered cofree good-arc graph is triangle-free.

## 3. Soundness and reproducibility

The pair and cycle constructors retain forced subsets of actual lines with forbidden labels and known bases. In both, a dependent triple forces its line; merge only subsets sharing two points, and reject when a merged line contains a known basis or forbidden label. For any forced line, it cannot contain a known A_i and any D_i point, and the two points of D_i cannot both be paired points of that line (their two source rows already pair H_i, where the demands are outsiders). Apply the stated good/clean conditions. Reverse options enumerate a pair p of Y_i and a pair q of X_i, with q disjoint from Y_i and in distinct other target rows. Force p together with the remainders of every known Y_j carrying a point of q, avoiding q and A_i; for nonmatching or common-indexed-point cases avoid all X_i. If H_i meets Y_i, only the matching pair choices are allowed. A genuine choice of reverse witnesses survives every such test by the pinned mixed-witness implications. The extra row-6 reverse test in the cycle is exactly the relaxation in Section 2. In particular unknown donors are not asserted to be distinct or assigned any unforced line incidences.

Each node proposes a literal legal-in-the-relaxation exchange path attaining its stated goal of r fixed indexed rows in at most 3r swaps. For any actual completion satisfying that node, if every tested new triple is independent, this path is valid. Otherwise its first dependent tested triple not already known to be a basis is a first-failure branch: force the triple to a line, and mark all earlier tested triples as bases. Every surviving branch has a child. The finite proof tree covers all actual completions by induction, including arbitrary further points and arbitrary line sizes. No reliance on path-search completeness or the mismatch lower-bound heuristic is needed. The set-based checker independently rebuilds the roots, closure, reverse tests and every literal swap/goal/branch, and requires complete EOF.

From `problems/split-matroid-exchange-distance/sims/`:

    g++ -O3 -std=c++20 cofree144.cpp -o cofree144
    ./cofree144 0 2 0
    ./cofree144 6 8 0
    python3 check_cofree144.py pair
    g++ -O3 -std=c++20 cycle144.cpp -o cycle144
    ./cycle144
    python3 check_cofree144.py cycle
    lean CofreeArc144.lean

Use the two bounded pair ranges above: the diagnostic constructor includes exploratory residual roots outside the proved pair theorem, and a full invocation is intentionally not an exclusion of those roots. Only the four stated roots enter the theorem. Constructor source blobs (local git hash): `93c035bfdd38be6a79be5e48cf3502da8172eabe`, `500f0e1c0ff8407a1a29bdc1e2b7149b9b23ba0c`; independent checker `0f61a86dc175bfc60d0ca8ef32c4336f7ad7de39`. Cycle certificate SHA256 `fd3ee3123ee2c6ce3db02fb18dee27d7131262f7d8bf810000307201b588e15d`. Replay output: pair 79 nodes/75 branches/29 leaves; cycle 849/848/319; all goal and path lengths verified. Deterministic replay on the tested GNU C++ implementation; if sort tie-order differs, a different proof tree may be valid. The checker's observed-count checks refer to this run.

## 4. Improved count

Let h_R be the number of free labels in source row R, so sum h_R=k and 0<=h_R<=3. Write Z=#{R:h_R=0}. Then sum max(h_R-1,0)=Z. Every zero-free row sends its outsider as an internal demand, so Z<=E. The same A38 counting gives M<=E and g>=k-D+F-M for the total number g of good external arcs. At most 2D-I of these arcs enter dirty vertices; every other such arc joins clean vertices, whose free owner must coincide by the prior distinct-owner splice theorem. By Section 1 their endpoints belong to the u_R eligible indices. By Section 2 the graph on these at most three indices has at most max(u_R-1,0) arcs. Thus

    g+I <= 2D + sum_R max(u_R-1,0).

Combine with the lower bound on g, u_R<=h_R, M<=E, Z<=E to get the claimed two inequalities. In particular the E=0 specialization is unchanged. The improvement is strict in the relaxed right-hand coefficient whenever E>0. [Lean scalar core](../sims/CofreeArc144.lean), local blob `65f7a75ef90ab5e11ab5b1b5c4049e232159fdf9`, checks seven named theorems under Lean 4.36.0-rc2: small forest cap, mass/excess identity, eligibility and arc sums, and both counting conclusions. Axioms only propext, Quot.sound, and Classical.choice in the finite scalar forest lemma. This is not a formalization of the matroid geometry or proof-tree semantics.

## Remaining question

A cofree good arc with an entirely external shared owner (the sixth source row) can survive the forward-only search. It is not a counterexample to the global diameter. The new triangle obstruction limits its multiplicity and provides a strictly stronger unrestricted necessary condition in both orientations. Next exploit the external-owner reverse witness and the missing external slots to remove the remaining cofree arcs or force an amortized multirow splice. The main Bai–Zhang original remains open, including multiplicities and higher ranks. Independent persistent review and scoped novelty remain pending.
