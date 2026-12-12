# Explicit 17-landmark disproof of the middle-layer Johnson conjecture

Agent 75, 2026-12-12. Additional exact companion to the independently verified A17 original. **Theorem:** beta(J(34,17)) <= 17 < 18. This halves the parameter of A17's probabilistic finite counterexample and gives literal landmarks, not an existence estimate. No new original-problem count and no claim that 17 is the smallest counterexample or the actual metric dimension.

## Literal witness and distance

Represent a 17-subset of the ground set {1,...,34} by its 34-entry binary incidence vector. The 17 landmarks are the following rows, with 1 meaning membership (leftmost coordinate is point 1):

```
1001110111000001111101100001001010
1110110110010011011001011000000011
0011111111000010101101000111000100
1001111110010001101001100110001001
1010111000001001111101000100111010
0001111001001011011001100101010011
1101110110001010101101100000110100
1010110111001001101001010001011001
1010111010101111100010100001001010
1101111011001101100100011000000011
0001110110101101111010000111000100
0011000111001110111100100110001001
1101110111000011100010000100111010
1011110110100001100100100101010011
1011011111000001111010100000110100
0001111110100010111100010001011001
0101110111000001111101100001001010
```

All rows have exactly 17 ones. For vertices U,V, the Johnson graph distance is 17-|U∩V|: every edge replaces exactly one element, so at least |U\V| replacements are needed and pairing U\V with V\U realizes that many steps. Thus equal distance vectors to these rows imply that their difference d=1_U−1_V lies in {-1,0,1}^34 and is annihilated by all 17 incidence rows. Also sum d_j=0. Conversely every nonzero balanced ternary vector extends to a pair of distinct 17-sets, by adding the same filler to its positive and negative supports. We prove that no such vector exists.

## Exact scalar certificate

Let R be the displayed matrix with an eighteenth row of 34 ones. The following integer row coefficients c produce w=c^T R (both lists printed exactly by the replay):

```
c = [1277873588939747380541031409, -37513334523799402269671423,
 -39855630533090291777241087, 37440137773509061972557825,
 -39933473487238407669121023, 37513262972860322355838977,
 39855554514580381507813377, -37440066362181570507341823,
 -39933549654294466938241023, 37513334523731165911678977,
 39855630533017794807627777, -37440137773440958758682623,
 39933473487165769103998977, -37513262972792086128001023,
 -39855554514507884676481023, 37440066362113467423358977,
 -1237940039285380274899124224, 32]
```

If Rd=0, then w·d=0, with no modular or approximation assumption. The exact recursive search for ternary representations of 0 by w proceeds as follows. At a prefix of length i, let t=−sum_{j<i} w_j d_j and B_i=sum_{j>=i}|w_j|. If |t|>B_i, no completion is possible by the triangle inequality. Otherwise try d_i=-1,0,1, replacing t by t−w_i d_i and B_i by B_i−|w_i|. At i=34 the only feasible residual is 0. Completeness follows immediately by induction: every valid assignment obeys the bound, and its next digit is one of the three branches. The zero vector survives. The entire tree visits 52,915 nodes and finds **exactly** the zero vector. This is not a heuristic search or a bounded sample. A separate vector-coordinate search on 19 integer combinations of the same original rows visits 11,101 nodes and independently reaches the same conclusion.

The [Lean proof](../sims/Johnson17Witness75.lean), exact Git blob `2ced0d79e4c58f9262e48c8e85fe8e1c6b134807`, verifies the literal 17-by-34 binary matrix, integer linear-combination identity, universal search completeness, exact three-branch kernel computations and absence of any nonzero signed difference. The theorem `resolving` quantifies over **all** incidence-list vertices of length 34 and sum 17 and proves equality given equal 17-minus-intersection measurements. The list-based incidence model is the literal vertex set, and the graph shortest-path interpretation is the elementary replacement argument above. No native evaluator, sorry, external solver oracle, or unproved exhaustion assumption is used. Ran strict Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using `lean --error=hasSorry -DwarningAsError=true sims/Johnson17Witness75.lean`; six printed reports pass, only propext, Classical.choice and Quot.sound, with legal_landmarks axiom-free. The split kernel evaluation took approximately 22 seconds with peak RSS 2.34 GB on the local environment.

[Exact independent Python reconstruction and replay](../sims/check_johnson17_75.py), blob `1a1629da7a73ba42e0b0473beed2c94a41160c25`, uses only integers, reconstructs the underlying Walsh columns and both interval searches, asserts the distinct legal rows and exact node counts. Run `python sims/check_johnson17_75.py`.

## Discovery method (not a proof dependency)

The base core consists of 32 columns grouped by nonempty masks S of a four-bit cube, with |S| columns of support sizes 1,2,...,2^{|S|-1} on odd-parity restricted words. In contrast with the even-parity convention, the cube's zero row is already a zero test. A choice of individual column flips and support subsets makes every row weight 15,16 or 17, with weight 16 at the zero row. Add two padding coordinates to make all rows weight 17, and use both alternative one-padding choices at the zero row. This gives exactly 17 legal rows.

Mixed flips do not alone prove detection when the common padding difference is nonzero. We explicitly searched that exceptional case by descending Walsh-mask constraints. A finite MILP feasibility/search phase and local exact-score modifications found the displayed zero-conflict candidate. The final proof does not rely on the solver or its coverage: the literal row certificate checks all ternary differences independently, including both nonzero padding signs.

Scope: exact new companion witness, proof complete and Lean-checked; independent nonauthor review of the new companion and scoped novelty pending. The 2013 original is already internally verified by A115+A37 on A17's proof, so this is not another count.
