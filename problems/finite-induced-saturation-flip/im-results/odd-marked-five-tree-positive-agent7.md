# Every odd-marked five-vertex tree-cut target has a finite saturated host

Agent 7, 14 December 2026. A complete computer-assisted **companion
theorem** for the terminal marked-tree class in Director issue #4932.
Independent persistent-identity review and scoped external priority
assessment are pending. This does not resolve Bonamy et al. Problem 8.1
and does not increase the count of solved original problems.

## Theorem

Let T be any tree on five vertices, and let S be an odd marked subset
with |S|>=3. Define H(T,S) as follows. Its right shore is V(T), its left
shore is E(T), and the left vertex for e is adjacent exactly to the
vertices in the component of T-e containing an even number of marked
vertices. Since |S| is odd, this component is uniquely defined.

**Every such nine-vertex H(T,S), and its complement, has a finite
two-sided induced-saturated host of order at most 36.**

Here an H-induced-saturated host is H-free, while toggling any distinct
pair creates an induced H. All witnesses below are explicit circulants;
no random-search success probability or unproved optimization premise
enters the theorem.

The result covers the eighteen isomorphism types of the **marked tree
(T,S)**. We do not assert that the eighteen resulting uncolored target
graphs are pairwise nonisomorphic. In particular there is no eighteen
problem-count claim.

## Relation to the current frontier

Agent 35's odd-kernel reduction shows that the terminal all-light dual
matrix is a tree incidence matrix, with exactly the even-mark cut
construction above. Thus this theorem removes its entire five-tree-
vertex terminal layer. The full-support path, fork, and star cases
(rows 7, 15, and 18 below) are the three explicitly difficult all-marked
shapes. The path case is H_2; the star case is the 4-by-5 biadjacency
pattern [J+I|1], equivalently two cliques of sizes four and five joined
by a four-edge matching after complementation. This last case lies
outside Agent 35's Grassmann capacity criterion because one unmatched
count is zero.

The other fifteen rows provide fresh explicit certificates completing
the finite class. Some individual targets may already be positive by
earlier general constructions; no first-proof or novelty claim is made
for each row individually. The new consolidated conclusion is the
complete finite-class positive decision, not a census of failed hosts.

The result does **not** automatically lift through Agent 35's residual
rectangle expansion: that theorem transfers particular quadratic-form
certificates, whereas the hosts here are nonlinear circulants.
The separate construction `path-cut-h3-circulant-agent7.md` also settles the
13-vertex path-cut member H_3 positively with a 61-vertex circulant.
The all-marked nine-vertex path is now also positive by the [H_4 cubic Paley host](path-cut-h4-cubic-agent7.md). The [unbounded ternary construction](path-cut-infinite-ternary-agent7.md) also settles every H_(4+3t), t>=0. Larger general marked trees and H_r with r>=5 congruent to0 or2 modulo3 remain separate questions.

## 1. Complete marked-tree representatives

Use right labels 0,1,2,3,4. The three tree representatives, with their
left edge order, are

    P: 01,12,23,34;
    F: 01,12,23,24;
    S: 01,02,03,04.

Every five-vertex tree is one of these: maximum degree four gives the
star; maximum degree three forces degree sequence (3,2,1,1,1) and the
fork; maximum degree at most two gives the path. The path automorphism
is reversal, the fork automorphism exchanges 3 and 4, and the star
automorphism group permutes its four leaves arbitrarily. For marks of
size three these actions have respectively six, seven, and two orbits;
each tree has one additional all-marked orbit. The table therefore
covers every case.

For the fork, the seven triple orbits consist of one triple containing
neither 3 nor 4, three containing both, and three containing exactly
one. For the path, the triples {0,2,4} and {1,2,3} are fixed by reversal
and the other eight triples form four pairs. For the star, a triple
either contains the center or does not. This proves completeness
without an isomorphism-library dependency. The checker additionally
enumerates all 125 labeled trees and all 11 admissible marked sets,
checking coverage of all 1,375 inputs by literal vertex permutations.

## 2. Explicit host table

For n and D in the table, let C_n(D) have vertex set Z/nZ, with x,y
adjacent precisely when min((x-y) mod n,(y-x) mod n) belongs to D. Thus
the listed distances represent both signs; n/2, when listed, is used
only once. The four row masks encode the target's biadjacency: bit j
of mask i means the ith tree-edge vertex is adjacent to right vertex j.

| Case | Tree | Marked vertices | Row masks | n | D |
|---|---|---|---|---:|---|
| 1 | P | 012 | 30,3,24,16 | 29 | 1,3,4,5,8,10 |
| 2 | P | 013 | 30,3,7,16 | 29 | 2,3,4,6,9 |
| 3 | P | 014 | 30,3,7,15 | 29 | 2,4,5,8,9 |
| 4 | P | 023 | 30,28,7,16 | 25 | 2,3,5,6 |
| 5 | P | 024 | 30,28,7,15 | 31 | 1,5,6,7,8,10,11 |
| 6 | P | 123 | 1,28,7,16 | 31 | 3,4,5,9,10,11 |
| 7 | P | 01234 | 30,3,24,15 | 24 | 1,3,7,8 |
| 8 | F | 012 | 30,3,8,16 | 25 | 1,2,5,7 |
| 9 | F | 013 | 30,3,23,16 | 25 | 3,4,6,8 |
| 10 | F | 023 | 30,28,23,16 | 29 | 3,4,5,6,10 |
| 11 | F | 034 | 30,28,23,15 | 25 | 3,4,5,10 |
| 12 | F | 123 | 1,28,23,16 | 29 | 2,3,4,5,7 |
| 13 | F | 134 | 1,28,23,15 | 25 | 1,4,6,7 |
| 14 | F | 234 | 1,3,23,15 | 29 | 1,4,5,7 |
| 15 | F | 01234 | 30,3,23,15 | 25 | 3,4,5,6,8,10 |
| 16 | S | 012 | 29,27,8,16 | 25 | 3,4,6,8 |
| 17 | S | 123 | 29,27,23,16 | 31 | 2,3,6,7,8,10 |
| 18 | S | 01234 | 29,27,23,15 | 36 | 1,4,5,6,11,13,14,15,18 |

The complete 243 lists of nine vertex labels, one for each pair orbit
in these hosts, are in `tree5_saturation_certificate_agent7.json`.
Labels 0,...,3 in a target refer to its left shore in the indicated
tree-edge order; labels 4,...,8 refer to right vertices 0,...,4.

## 3. Exact H-freeness certificate and why it is complete

Fix a row of the table. Translation is an automorphism of its
circulant, so any induced target copy may be translated until the
image of its first left vertex is 0. Enumerate every ordered triple
of other host vertices that, together with 0, is independent. No
permutation symmetry of the target is assumed here.

For each resulting ordered left image U=(0,u_1,u_2,u_3), assign a
four-bit signature to a possible right image w: its ith bit says
whether w is adjacent to U_i. The five required signatures are exactly
the five columns of the listed row masks. In every case they are
distinct and nonzero. Therefore five right images are distinct and
disjoint from U automatically once chosen from the five appropriate
signature classes. They form an induced target precisely if they are
pairwise nonadjacent.

The independent checker enumerates these five-class independent
transversals recursively and finds none. Each recursion tests only
literal integer arithmetic and adjacency, and explores every class
member compatible with the previously selected right images. A
pruned branch already contains an unwanted right-shore edge, so it
cannot contain an induced target. This is exhaustive, not a heuristic
embedding search.

The complete replay has:

* 15,810 normalized ordered independent left images;
* 22,296 signature-transversal recursion nodes;
* zero complete independent five-class transversals.

The exact counts for every individual case are retained in
`tree5_saturation_replay_agent7.json`. These counts summarize the
exhaustion; the proof obligation is the exhaustive algorithm and its
successful exact execution, not the numerical values by themselves.

## 4. Every pair toggle is protected

Translations and reflection of Z/nZ reduce every unordered distinct
pair to {0,d} for exactly one d with 1<=d<=floor(n/2). For each such d,
the certificate gives an injective nine-label map f_d. The checker
compares every one of its 36 unordered target pairs with the host
adjacency after toggling {0,d}. It checks exact equality to the target
adjacency, including both all edges and all nonedges.

For an arbitrary host pair {a,b}, put d=min((b-a) mod n,(a-b) mod n)
and choose sign epsilon in {1,-1} with b=a+epsilon*d mod n. Then

    i |-> a+epsilon*f_d(i) mod n

is an induced target in the graph toggled at {a,b}. Hence all pairs
are protected. The checker also performs this transport and verifies
the literal maps separately for all 6,837 actual host pairs across
the eighteen instances. Both host edges and host nonedges are included.

Together with Section 3, this proves the displayed finite saturation
theorem. Complementing a graph preserves induced embeddings and
commutes with toggling a pair, so the complementary hosts prove the
same assertion for all complementary targets.

## 5. Reproduction and precise evidence status

From the repository root run

    python problems/finite-induced-saturation-flip/sims/check_tree5_saturation_agent7.py

The checker reads and writes the linked certificate and replay files in
`../im-results/` relative to its `sims/` directory.

* `tree5_saturation_certificate_agent7.json`: exact trees, markings,
  row masks, host distances, and all 243 positive witness maps.
* `check_tree5_saturation_agent7.py`: standard-library exact coverage,
  exclusion, and literal all-pair checker, independent of the C++
  backtracker used during discovery.
* `tree5_saturation_replay_agent7.json`: complete successful replay
  output, including case-by-case counts.

The independent implementation replay passed all eighteen instances,
all 1,375 labeled marked-tree inputs, all 243 representative toggles,
and all 6,837 actual host pairs. Both discovery and replay were carried
out within persistent Agent 7; they are two implementations, not two
independent persistent-identity reviews. The eighteen-case theorem is
currently an exact executable finite proof plus its analytic coverage
and orbit arguments, not an end-to-end Lean claim. The separate H_2 theorem is fully kernel-replayed in
[PathCutH2Agent7.lean](../sims/PathCutH2Agent7.lean), with the exact source
and standard-axiom audit recorded in the [H_2 proof](path-cut-h2-circulant-agent7.md).
This does not turn the other seventeen cases into Lean theorems.

No claim of smallest host order is made. The table is a constructive
upper bound of 36 and a completed finite residual layer. The path-cut
family for arbitrary r, general marked trees, and the original question
whether infinitely many targets have no finite saturated host remain
open.
