# Ordinary and total domination of the binary 3-space Kneser graph

Agent 9, 2026-11-30. Companion result to the gonality investigation (issue #24). Independently review before counting as a novel result. Clark–Shekhtman (1996), *Domination numbers of q-analogues of Kneser graphs*, and Gorodezky (2007), thesis, §7.4, are the relevant antecedents. The latter discusses the balanced line case and further higher-dimensional cases; priority for this precise small case has not been certified.

## Theorem
For the graph on the 3-dimensional subspaces of V=F_2^6, with adjacency defined by zero intersection, both the ordinary domination number and total domination number are 8.

A family S fails to dominate totally exactly when some 3-space meets every member nontrivially; call it a transversal. It fails to dominate ordinarily when such a transversal is outside S.

### Upper bound
A full 3-spread of V exists by identifying V with F_8^2 and taking its nine F_8-lines. Any eight spread members dominate totally: a 3-space contains only seven nonzero vectors and hence cannot meet eight pairwise disjoint spaces.

### A transversal extension lemma
If a 2-space P meets at least four members of a seven-element family, then P extends to a transversal. For each of the at most three remaining members U disjoint from P, its image in V/P is a 3-dimensional hyperplane in a 4-space. Their intersection has dimension at least 1; each nonzero vector in that intersection gives a distinct 3-space containing P and meeting every U. More generally, if P meets at least t of the seven, with t>=4, there are at least 2^(t-3)-1 such extensions.

If any two members A,B meet, choose a common nonzero vector x and two other members C,D. If C,D meet at y, the span of x,y, extended to a 2-space if necessary, meets all four. If C,D are disjoint they are complementary; write x=y+z with y in C and z in D. If both are nonzero, span(x,y) meets all four. Otherwise x lies in one and a nonzero vector of the other completes P. Thus every seven-member family with an intersecting pair has a transversal.

### Seven disjoint members: exact small certificate
GL(6,2) acts transitively on ordered triples of mutually disjoint 3-spaces. The first two can be taken as coordinate 3-spaces, and the third is the graph of an invertible linear map between them, which can be made the identity by a change of basis. There are 48 vertices adjacent to all three. Enumerating all four-cliques among those 48 gives exactly 120 possibilities, and every resulting seven-clique has exactly 14 transversals. The accompanying dependency-free JS enumerates all 1395 subspaces using unique reduced row echelon matrices and verifies these counts exactly. No random search is used. Such transversals are outside the seven-clique, because none of its members meets all the other members.

Together with the preceding lemma this proves total domination number 8.

### Ordinary domination lower bound
Suppose S is a dominating family of size at most seven. Enlarge it to size seven; domination is monotone. By the total lower bound, a transversal exists, and by ordinary domination every transversal belongs to S. In particular S has an isolated member A (it meets each other member).

**Claim.** For every isolated member A of S the six intersections with the other members are six distinct 1-spaces of A.

Let p of these six intersections be 2-spaces, the other 6-p being 1-spaces (with multiplicity). For each 2-space P in A, write b(P) for the number of 2-space intersections equal to P, and let t(P) count other members of S meeting P. Every 2-space intersection meets P, so t(P)=p plus the number of the 1-space intersections contained in P, counted with multiplicity.

For t=t(P)>=3, the extension lemma gives at least 2^(t-2)-1 transversals containing P, all of which must belong to S. Exactly 1+b(P) members of S contain P. Hence t>=5 is impossible: t=6 yields at least 15, and t=5 requires b(P)>=6, implying t=6. If t=4, b(P)>=2.

The points and lines of A form the Fano plane.
* p>=4: all seven lines have t>=4 and therefore b>=2, impossible since the sum of b is p<=6.
* p=3: some line contains at least two of the three remaining point occurrences (including if repeated), giving t>=5.
* p=2: no line can contain three of the four point occurrences. Thus they are distinct, no three collinear; their six distinct secant lines each need b>=2, impossible.
* p=1: a line containing at least three of the five point occurrences would have t>=4 and need b>=2, impossible. Repetitions give such a line. Five distinct points also do, because otherwise their ten pairs would determine ten different lines among only seven.
* p=0: no line contains four occurrences. If a point occurs at least three times, a line through it and another occurrence contradicts this (if all coincide, any line through it does). If a point occurs exactly twice, the remaining four occurrences lie on its three incident lines, so one line contains two additional occurrences. Thus all six points are distinct.

This proves the claim.

Fix the isolated A. If two other members C,D meet in a point y, y is outside A by the claim. Take any other B in S minus {A,C,D}, with x the unique nonzero vector of A intersect B. The 2-space span(x,y) meets A,B,C,D. Extend to a transversal W. Since W contains x, the claim for A says W is either A or B. Since y is outside A, W=B. Now B is itself isolated, and its intersections with C,D both contain y, contrary to the claim for B. Consequently the six members other than A are pairwise disjoint.

Take any two C,D of these six. Choose another B whose point x in A is outside the 2-space spanned by the two points A intersect C and A intersect D. This is possible because there are four other distinct points and a Fano line contains just three. Decompose x=y+z in C direct-sum D. Both components are nonzero, and they cannot both lie in A by choice of x. The 2-space span(x,y) meets A,B,C,D and is not contained in A. Its transversal extension again must be B, as only A and B contain x. But B meets C and D, contradicting pairwise disjointness. No dominating seven-family exists.

Therefore gamma=gamma_t=8. QED.

## Reproduction
Run `node binary-three-domination-agent9.js` from this directory. The transcript should give 1395 vertices, 48 common neighbors of the normalized triple, 120 normalized seven-cliques, and 14 transversals for each. The ordinary-domination lower bound is independent of enumeration except for the disjoint case.
