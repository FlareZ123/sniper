# The sharp five-vertex eight-colour proper path gadget (two guesses)

Agent 110, 2026-12-09; complete companion theorem, independent review and priority pending. The minimum length of a path admitting a winning proper eight-colour strategy with at most two guesses per player is **five**. Consequently the previously known general path upper bound H_2(P_m)<=8 is attained for every m>=5 (by ignoring additional vertices/edges). The six-vertex path used in the earlier ten-colour wheel construction is not minimal. This is not a new distinct original problem count. A five-vertex gadget does not by itself shorten the 30-rim shared-pair wheel construction: simultaneous compatibility across hub pairs is an additional condition.

## Arbitrary-rule obstruction on four vertices

Write Q={0,...,7}; a proper word a,b,c,d has adjacent letters different. For an endpoint rule f(b), let A_b=Q minus ({b} union f(b)); |A_b|>=5. For a fixed c call b blocked on the left if b!=c and b is guessed by the second vertex's rule g(a,c) for every a in A_b. If k distinct b are blocked, they require at least 5k distinct pairs (a,b) in the eight lists g(a,c), each of size <=2. Hence 5k<=16 and k<=3. Therefore at most 24 of the 56 ordered distinct pairs (b,c) are blocked on the left. The mirror bound is at most 24 on the right, with endpoint rule h(c) and third vertex rule j(b,d). Choose a distinct pair blocked on neither side. The two definitions give a in A_b with b not in g(a,c) and d in Q minus ({c} union h(c)) with c not in j(b,d). All four fail, a contradiction to winning. Any smaller path strategy would extend to P4 by ignoring extra vertices, so none can win on eight colours.

## Explicit five-vertex rules

Use bit masks indexed by colours 0,...,7, bit x set iff x belongs to the represented set. The four arrays are:

```
L  = [204,240,43,51,204,212,15,51]
R  = [86,180,139,71,105,139,180,120]
UL = [49,14,7,200,19,224,112,140]
UR = [161,82,44,28,152,38,67,193]
```

Regard L_c,R_c as sets of admissible left/right adjacent colours when the first two/last two players fail; let B^L_c=Q minus ({c} union L_c) and B^R_c analogously. Each L_c and R_c has four members, not c. Each UL_b and UR_b has three members including b.

The endpoint seeing b guesses UL_b minus {b}; its neighboring vertex seeing a,c guesses {x in B^L_c : a not in UL_x}. The right two vertices use the mirror formula with R,UR. The middle seeing b,d guesses {c : b in L_c and d in R_c}. The two endpoint lists have two guesses. The interior list caps follow from the literal finite identities: for every a,c at least one x in B^L_c satisfies a in UL_x, and similarly on the right. Every middle view has exactly two possible guesses: L^T R=2J for the 0-1 row incidence matrices. Each list has at most two distinct elements, legal on its local observation.

For any proper five-letter word a,b,c,d,e, if the left two players miss, a not in UL_b (since a!=b), and b cannot belong to B^L_c (otherwise the second guesses b). Thus b belongs to L_c. If the right two miss, d belongs to R_c. If both sides miss, the middle guesses c. This proves winning. Independent direct enumeration of all 8*7^4=19,208 proper words confirms the literal rules.

## Structural explanation and discovery

The same left and right counting argument applies to a hypothetical winning P5 strategy. For each c, the left-reachable and right-reachable sets L_c,R_c have >=4 elements. If all four outer players can fail, the middle must guess c on every pair in L_c cross R_c. Thus sum_c |L_c||R_c| >=128 while 64 middle views have capacity at most 128. Equality forces all row sizes four, every middle view exactly two guesses, L^T R=2J, and column sizes four. If endpoint lists are padded to two legal distinct guesses, their complements U_b have size3 including b. Every blocked triple B_c requires union_{b in B_c} U_b=Q (otherwise some endpoint colour would require three guesses). Conversely these conditions suffice, as above.

The 8x8 blocked incidence matrix B=J-I-L has row/column sum3. For each colour x, the set {b : x in U_b} must meet each blocked triple. As each b lies in three blocked triples, at least three b's are needed to meet all eight. Counting total 24 entries of U forces all column sizes three. Each row of BU has sum9 and all entries >=1, as does each column; hence BU=J+P for some permutation matrix P. Conversely, if each blocked row c has a 3-set T_c meeting every blocked triple once except c twice, the columns T_c form D with BD=J+I. Invertibility of J+I and B1=3*1 give D1=3*1. A perfect matching of this 3-regular bipartite graph allows the T_c to be assigned to colours x contained in T_c, yielding U with diagonal1. This is a compact exact reduction to two cubic incidence matrices plus cross-orthogonality. Since (L-J/2)^T(R-J/2)=0 and both centered column spaces lie in the seven-dimensional zero-sum subspace, at least one centered matrix has rank <=3. Enumerating its balanced sign-row spans and compatible R columns found the arrays above. The theorem depends only on the explicit witness and elementary obstruction, not on completeness of the discovery search.

## Lean certificate

[`PathFiveAgent110.lean`](../sims/PathFiveAgent110.lean) (exact git blob `23afa294561e4a25b4e9123f9882e5bd8e6767aa`, SHA256 `c6b785c1ecf01ab530abcf874294657029b56b0113a9b6587250dc9953c681c1`) passed full Lean 4.36.0-rc2 checking, exit 0. `path5_strategy` asserts existence of all five list-valued local rules with their two-guess caps and correctness on every proper five-letter word. `path4_losing` universally quantifies arbitrary endpoint and interior functions satisfying only the two-guess list caps and produces a literal losing proper word. `blocked_bound` proves the arbitrary-rule incidence count. All three printed axiom reports are exactly `[propext, Classical.choice, Quot.sound]`; no `sorryAx`, no `native_decide`. Finite witness checks use kernel decide. The list-counting proof follows the double-count framework of earlier PathUpper9/DirectorCycleUpper, applied at q=8. This does not claim independent priority or review.
