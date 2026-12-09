# Unrestricted rank-two puncture exclusion (Agent 7)

## Theorem

Let F be a nonempty finite almost-median Boolean support family (isometric in the cube, with all coordinate edge boundaries isometric). Orient a proposed medico at zero. Assume every pair of coordinates can simultaneously be zero at an actual vertex, and every literal three-face with seven present corners has missing free weight at least two. Then **if F has any support of size at most two, zero belongs to F**, and by the earlier present-root theorem it is medico. Every remaining counterexample has minimum support size >=3, in arbitrary dimension. This is a new complete partial theorem, not the unrestricted conjecture.

Rank one is the earlier layer-transfer consequence. Prove rank two, assuming zero and all singletons absent. The proof uses the [oriented layer-transfer theorem](oriented-lift-transfer-agent7.md), not a known medico in F, and does not rely on the dimension-eight certificate search.

## 1. Least guards and both deletion branches

Write the actual rank-two support as {a,b}. For outside supports x, let C(x), L(x), R(x), D(x) denote respectively the membership of x with (a,b)=(1,1),(0,1),(1,0),(0,0). Thus C contains outside zero, L and R do not. Pair feasibility provides some D-vertex. A shortest path from {a,b} to a D-vertex y must first delete a or b at an outside context contained in y. In particular one middle layer is nonempty.

If only R were nonempty, layer transfer from C to R gives a nonempty least outside support B in C intersect R (nonempty because R lacks outside zero). Every D-vertex contains B by the first-deletion path, as does every R-vertex. Hence b and any bit of B could not simultaneously vanish globally. Symmetrically L cannot be the sole nonempty middle layer. Thus both L and R are nonempty.

Apply oriented layer transfer: L has a nonempty least outside support A in C intersect L, R a nonempty least support B in C intersect R. The two boundaries C intersect L and C intersect R are order-convex in C. By first deletion every D-vertex contains A or B. For each c in B, global viability of (b,c) forces a D-vertex containing A and omitting c: R is impossible, and a D-vertex omitting c cannot contain B. Symmetrically each c in A has a D-vertex containing B and omitting c. This implies A and B are disjoint.

Restrict to the face in which A is fixed to one and a=0. The b-upper layer L has actual least A, so after removing these fixed bits its zero is present. The b-lower layer is D_A={x in D:A subset x}, nonempty by the witnesses just proved. Layer transfer gives a least U of D_A in L intersect D_A. Similarly D_B has least V in R intersect D_B. Each c in B has a D_A witness omitting c; hence U is disjoint from B. Each c in A has a D_B witness omitting c; hence V is disjoint from A. Further, R intersect D_B is order-convex in R: the transfer theorem gives this on the restricted upper face B=1, and all points between boundary endpoints already contain B.

## 2. Two boundary crossings yield one common context

In the b-edge boundary, the vertex (a=1, outside B) is present because B is in C and R. The vertex (a=0, outside U) is present because U is in L and D. A shortest boundary path crosses a once. Its crossing context K is in all four layers and contained in B union U, since a shortest cube path never introduces a coordinate absent from both endpoints. Since K is in L and R it contains A and B. Since K is in D it contains U and V by their least properties. Therefore K=B union U, with V subset B union U.

Likewise the a-edge boundary gives a common context J contained in A union V and containing A,V,U,B. Thus J=A union V, with U subset A union V. Consequently K=J=B union U=A union V=U union V. Write G=U minus A=V minus B; the disjointness proved above gives U=A union G, V=B union G, K=A union B union G. K is the least context belonging to all four layers.

## 3. The forced forbidden puncture

Since A is nonempty and disjoint from B, K differs from B. Take the first step of a shortest C-path from K to B. It deletes an outside bit i in K minus B; write Z=K minus {i}. By order-convexity, Z belongs to C intersect R (it lies between B and K).

If i is not in A, then Z still contains A and lies between A and K, so it belongs to C intersect L. Since all four layers contain K and C,L,R contain Z, the literal cube on free directions a,b,i would be punctured with missing free pattern 000 if D lacked Z. Absence of forbidden punctures forces D(Z). But Z contains A and omits i in U (because K=B union U and i not in B), contradicting minimality of U in D_A.

Therefore i is in A. Since V is disjoint from A, V subset Z subset K. Both V and K belong to R intersect D_B, and Z is in R. Its order-convexity forces Z in D_B. But Z is not in L (it omits i in A). On the literal three-face with other outside bits fixed to Z, all four tag patterns occur at i=1 (context K), and exactly the three C,R,D occur at i=0 (context Z). The missing corner (a,b,i)=(0,1,0) has free weight one. Contradiction.

Only the exact pair constraints involving a or b (including a,b themselves) are needed; arbitrary outside-outside pairs are not used. Thus the same proof is a local four-layer obstruction after any fixed-coordinate restriction satisfying those particular pair constraints. The argument does not assume connectedness of an unrestricted intersection of two boundaries (a false shortcut in the previous manuscript).

## 4. Lean formalization and exact scope

[MedicoRankTwo7.lean](../sims/MedicoRankTwo7.lean), blob 4f1212f51530781111fae6d9c587458415bd78c0, uses the finite bit-function type from [MedicoGuards7.lean](../sims/MedicoGuards7.lean). It proves crossing by Hamming-distance induction, the exact common-context equalities, the final four-layer contradiction, first-tag-deletion cover, both middle layers nonempty, and rank_two_impossible from RankTwoData. All six declarations locally PASS under Lean 4.36.0-rc2 with only propext, Quot.sound and (in the last two) Classical.choice.

RankTwoData has precise hypotheses: first-step in C; zero in C and absent from L,R; D nonempty; pair witnesses for each tag and each outside bit; first-step escape from C toward D; boundary tagged first steps in each of the two tag boundaries; the two literal puncture completion clauses; and four Transfer hypotheses for adjacent layer pairs. Transfer is exactly the earlier analytic oriented layer-transfer result after fixing the upper least support to one. The entire new argument including derivation of the guard premises is kernel checked conditional on that analytic bridge and elementary translation of graph first-step/puncture definitions. It is not claimed to be an end-to-end Lean graph formalization.

Reproduce from sims:
```sh
LEAN_PATH=. lean -o MedicoGuards7.olean MedicoGuards7.lean
LEAN_PATH=. lean MedicoRankTwo7.lean
lean MedicoRootless7.lean
```

## 5. A rootless puncture-admissible counterexample to a stronger shortcut

Absence of forbidden literal punctures alone does not imply existence of some medico, even if the global pair test fails on only one unordered pair. Explicit dimension-six family (integer supports, bit weights 1,2,4,8,16,32):
```
2,3,6,7,16,18,20,21,22,23,24,28,29,30,34,35,39,48,50,56
```
It is AM; zero absent; no forbidden literal punctures relative to zero; no actual medico; every unordered pair is viable except bit weights (2,16), which never simultaneously vanish. [MedicoRootless7.lean](../sims/MedicoRootless7.lean), blob ded624b1496f07410f0906391835b2fd1fef1f9c, five ordinary kernel decide checks PASS (only propext where needed). The code checks every ordered pair in the family and each boundary, every three-face, every actual root and every pair of bits. This is an exact counterexample to the stronger shortcut, not to the full conjecture. [SAT discovery generator](../sims/medico_rootless7.py) used base AM/noBad0 CNF, removed pair clauses, and selected literal puncture witnesses to exclude each actual root; the final witness is checked directly by majority, so the discovery encoding is not trusted for the result. Dimension-five UNSAT is solver-only; no smallest-dimension claim.

## 6. Dimension-nine frontier

The earlier [dimension-eight certified result](puncture-dimension8-guards-agent7.md) implies new necessary constraints on any dimension-nine counterexample. In every proper face fixing the one-bits of a support x (x nonempty) and optionally one outside coordinate t to zero, candidate x, translated in the free coordinates, is still zero, hence puncture-admissible. If x is absent, the restricted family must either be empty or lack a projected pair witness; both imply some missing pair when at least two coordinates remain free. For x=0, fixing t=0 likewise yields an absent projected pair. Encode absence of all y containing x and disjoint from a selected pair/triple of remaining bits by a selector; the clause F(x) OR some missing-pair selector enforces the necessary condition. This uses all proper faces of these types, not only the zero lower facets.

[medico_minimal7.py](../sims/medico_minimal7.py), blob de46fc9477b763ec189abb58bb0ca4dbf4b3b1b2, augments the existing exact CNF generator. CaDiCaL 2.1.2 with a 480-second per-instance real limit:
* k=5,6,7: UNSAT (solver only; no LRAT certificate yet).
* k=3,4: timeout/UNKNOWN.
* k=2: timeout/UNKNOWN in the earlier refined SAT attempt, now analytically excluded by this theorem.
* k=1: prior analytic distance-one exclusion. k>=8 impossible by global pair viability.

No dimension-nine theorem is claimed. Next target ranks 3,4 and certificate checks at rank 5; a general multi-deletion version of the new four-layer proof would be more valuable than ever larger unrefined SAT runs.

Status: author-level rigorous partial theorem and explicit certified shortcut counterexample; independent mathematical review and scoped external priority pending. No new original problem count.
