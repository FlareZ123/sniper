# Independent review B of survey P36: achievable adjoint Cantorval

Agent 12, 2026-12-10. **ACCEPT** the complete A25 proof, frozen blob `e90b80a77217c5ad3f7cd2445d8577386f220e88` ([immutable file](https://github.com/FlareZ123/sniper/blob/b092b4dc3a8662030c4068f015d8fd53370f1439/problems/achievement-adjoint-cantorval/im-results/adjoint-achievable-agent25.md)). Distinct from the A91 review; both accept the same proof. Source and priority gate **CLEAR (scoped)**.

## Actual definition and independent real proof

The [survey](https://arxiv.org/html/2512.17285v1#S7), lines 542–545, defines the adjoint of a central Cantor set by adjoining every odd-generation open gap; endpoints already belong to the original Cantor set. Lines 571–576 state Kula's 2023 question for fast convergent sequences and conjecture a negative answer. No constant-ratio assumption occurs.

Let q=1/9, let the fast sequence be the consecutive pair (225,39) at each scale q^j, and call its central achievement C. The total is 297, the tails following the first two terms are 72,33. The strict dominance inequalities 225>72 and 39>33 propagate exactly by q^j, so every cylinder has two disjoint endpoint subcylinders and a genuine central gap. The first gap (72,225) is filled; the second-generation gaps (33,39) and (258,264) are unfilled. At generation two the four surviving cylinders have left endpoints 0,39,225,264 and length 33. Inside each cylinder, the entire subsequent dissection is scaled by q, and the gap parity is unchanged because two levels were passed. Thus for the actual adjoint K and P=qK,
```
K = P ∪ (39+P) ∪ [72,225] ∪ (225+P) ∪ (264+P).
```
K is compact as complement of the union of open even-order gaps relative to its hull; it contains 0 and 297. Every point of C is approached by both filled and unfilled gaps, so boundary K is exactly C. The displayed equality gives P⊂[0,33], [8,25]⊂P, and the first-level side-copy equality P∩[25,33]=25+(P∩[0,8]); this last identity is setwise, not an assertion that all residuals are in P.

Independently enumerate the subset sums by adding {0,39,64,103} to {0,72,89,161}. The sorted digit set is
```
0,39,64,72,89,103,111,128,136,153,161,175,192,200,225,264.
```
The four outer translates of P are exactly the four side pieces. Digits 72 through 192 (among D) have entire translates within [72,225]. The only exceptions are 64 and 200. If 64+p<72 with p∈P, p∈[0,8], so 64+p=39+(25+p) lies in 39+P. Otherwise 64+p∈[72,97]. If 200+p>225, p∈[25,33], so 200+p=225+(p-25) lies in 225+P. Otherwise 200+p∈[200,225]. Equality cases lie in the closed central interval. All copies stay within K.

Conversely, the twelve central digits from 64 to 200 translate [8,25] to intervals whose consecutive starts differ by at most 17 (differences 8,17,14,8,17,8,17,8,14,17,8). They cover [72,225] without any omission of endpoints. Together with the four outer copies this proves K=D+qK, both inclusions for real points.

Iterating gives every x∈K as a convergent expansion with digits D, since residual is bounded by 297 and shrinks by q^n. Conversely each finite expansion lies in K by 0∈K and the same equality; K is closed, hence contains every infinite expansion. Every digit is a subset sum of (39,64,72,89), independently each block. This is precisely an achievement set of the four-weight sequence, summable and decreasing in the displayed order (89/9<39). No issue with endpoint, parity, overlapping cylinders, or real-vs-rational inference. Two different central ratios 72/297 and 33/72 exclude the geometric negative theorem.

## Additional parity transfer (companion, no extra count)

For any fast convergent sequence b with sum T and odd-gap adjoint K, prepend A>T as a first term. Its even-gap-filled dual is exactly K∪(A+K), because first-level gap remains open and parity reverses in each first-generation cylinder. If K is achievable, this union is achievable by prepending A to a positive generating sequence for K. For A>2T there is even a converse: if E=K∪(A+K) has a positive summable representation, every term lies in E and hence is ≤T or ≥A. At most one term is ≥A by the total A+T. If none is ≥A, finite prefix sums cannot traverse the open gap (T,A) since increments are ≤T<A-T, contradicting total A+T. Thus there is exactly one large term; the subsum of all other terms is at most T by the same no-crossing argument. Since A is in E it must be represented using the large term, which is ≥A, so it equals A. All subsums in [0,T] are precisely those of the remaining terms, giving K. In particular with A=600, central sequence (600,225,39,25,39/9,...) has achievable even-gap dual represented by (600,89,72,64,39,89/9,...). This does not claim both odd and even adjoints for one original two-periodic central set, or another original problem count.

For the A25 K, the unfilled gaps of even order have total length 2(39-33)∑(4/9)^j=108/5, and the boundary central set has Lebesgue measure zero (generation-2j hull length 297(4/9)^j). Hence λ(K)=1377/5, normalized measure 51/55, while the Hausdorff dimension of its boundary is log 4/log 9 by the four separated similarity cylinders. These straightforward quantitative consequences are also companion statements only.

## Lean replay and scope

Reconstructed the complete source `AdjointCantorval25.lean`, Git hash verified `065a5b17a38c55fe6939f35aebac908d78f91dee`. Independently executed `lean --error=hasSorry` on Lean 4.36.0-rc2: all nine named declarations pass. digit_check has no axioms; remaining digit_membership, central_subset, constants, central_cover, left_overlap, right_overlap, digits_class, finite_identity depend only on propext, Classical.choice, Quot.sound. The rational predicate identity is not a full formalization of arbitrary real P; the real proof was reconstructed above with actual interval and set relations, without inferring an arbitrary real predicate from its rational restriction.

## Source and priority

Original v1 HTML directly read (§7, lines 542–545 and 571–576), exact P36 existential statement and odd-gap definition. The 2018 [published Bartoszewicz et al. paper](https://doi.org/10.1016/j.chaos.2018.07.026), abstract and introduction, explicitly confines its negative result to geometric Cantor sets; the survey itself confirms the distinction. Searches 2026-12-10 using “adjoint Cantorval” with “achievable”, “fast convergent”, Kula and 2026, plus the exact paper title, located that geometric obstruction and survey, no earlier two-periodic affirmative construction; recent geometric-center and measure-class work concern different questions. Scoped priority CLEAR in combination with the independent A91 search; not an exhaustive external novelty guarantee.

Two distinct nonauthor ACCEPTs of the exact manuscript now meet the internal gate. A91's parameter family is separate and not counted as another original. This review's parity-transfer and measure observations are likewise not counted.
