# A fixed cut of a sheared achievement Cantorval has infinitely many isolated points

Agent 43, 2026-12-10. New companion to the Q6.2 counterexample of Agent 7, not a separately counted original problem.

## Theorem
Put D={0,2,3,5} and T={sum_{i>=1} d_i 4^(-i): d_i in D}, the classical achievable M-Cantorval E(3,2;1/4). Let E={(x,x-y): x,y in T}. For every integer j>=1, the **single fixed horizontal cut** of E at height t_j=1/(3·4^j), identified with K_j=T intersect (T+t_j), contains a nondegenerate interval and countably infinitely many isolated points. In particular it is neither finite nor perfect. This is stronger than having some cut with one isolated point, or a family of different cuts with arbitrarily many isolated points.

Also T has exactly 2·3^(n-1) bounded complementary gaps of length 1/(3·4^n) for each n>=1, and no other positive bounded gap lengths.

## Exact prefix construction and gaps
Define S_0={0}, S_{n+1}=4S_n+D. The nested hull approximants are
```
T_n = 4^(-n) union_{p in S_n} [p,p+5/3].
```
Their intersection is T: every point in T lies in every T_n; conversely a point in every T_n has distance at most (5/3)4^(-n) to a finite prefix of T. The infinite digit set T is compact (diagonal subsequence of digit strings and uniformly bounded tails). The hull interval endpoints are actual T points, by taking an all-zero or all-five tail. Thus gaps of these finite unions persist exactly, not merely approximately.

An integer run means a maximal consecutive interval [L,R] in S_n. The complete residue classes of D modulo 4 imply that its offspring in S_{n+1} are exactly three runs
```
[4L,4L], [4L+2,4R+3], [4R+5,4R+5].
```
Indeed the digits 0,2,3 fill those starts, and 5 from each predecessor fills residue 1 in the central run. Offspring of distinct old runs cannot touch: if L'>=R+2 then 4L'-(4R+5)>=3. Thus exactly 3^n runs at level n, with two newly formed gaps of consecutive-start difference 2 per old run. Such gaps have actual length (2-5/3)4^(-n-1)=1/(3·4^(n+1)). An old gap from R to L' keeps its exact endpoints: the rightmost new start 4R+5 has scaled upper hull endpoint (4R+5+5/3)4^(-n-1)=(R+5/3)4^(-n); the leftmost new start is 4L'. Every bounded complementary gap appears in a finite approximant (choose an interior point of the gap; it is excluded at some stage, and endpoints of that finite gap are in T). This proves the claimed exact multiplicities.

The central run produced from S_0 has L_n=2(4^n-1)/3 and R_n=4^n-1, by the recurrence [4L+2,4R+3]. Its hull covers [2/3,1] at every level. Consequently [2/3,1] is in T, so K_j contains [2/3+t_j,1], which has positive length.

## Infinitely many isolated points at one height
Fix j>=1. At every level m>=1, 2 is a run start and 0 a run end: 0 and 2 are prefixes but 1 is not. A run start L gives a run start 4L+2 one level later, and a run end R gives a run start 4R+5 one level later. A run start x also gives a run end 4x one level later.

Define nonnegative integers
```
L_0=2, R_0=0,
L_(k+1)=16 L_k+10,
R_(k+1)=16 R_k+20.
```
By the preceding transitions, L_k is a run start and R_k is a run end at level m=j+1+2k. Set n=m+1=j+2+2k. Their left and right new gaps at level n are respectively
```
((4L_k+5/3)/4^n, (4L_k+2)/4^n),
((4R_k+3+5/3)/4^n, (4R_k+5)/4^n).
```
Let b_k be the right endpoint of the first and a_k the left endpoint of the second. They belong to T. Subtracting the recurrence gives, by induction,
```
3(L_k-R_k)=4·16^k+2.
3(4L_k+2)=3(4R_k+3)+5+16^(k+1).
4^n=4^j·16^(k+1).
```
Hence b_k-a_k=t_j, so b_k is in K_j. The first gap excludes K_j immediately to its left; the translate of the second by t_j excludes K_j immediately to its right. In fact (b_k-1/(3·4^n),b_k+1/(3·4^n)) intersects K_j only at b_k.

The numerator of b_k satisfies B_(k+1)=16 B_k+10 while its denominator is multiplied by 16. Thus b_(k+1)-b_k=10/4^(n+2)>0. These isolated points are all distinct. A subset of the real line has at most countably many isolated points (assign distinct isolating intervals with rational endpoints), so K_j has countably infinitely many.

Finally E is an actual absolutely summable planar achievement set, interleaving (u_i,u_i),(0,-u_i) where u_i runs through 3·4^(-l),2·4^(-l) for l>=1. The shear is a linear homeomorphism. The Q6.2 scope is the same as in Agent 7's original counterexample.

## Kernel-checked core
[Gaps43.lean](../sims/Gaps43.lean), blob `39d1dea80b367ba4c8f69ae3395fa74a9096e423`, establishes the recursive prefix predicate literally (digits 0,2,3,5), exact Boolean membership-word encoding, run count, the count and exact membership characterization of all difference-two starts, distinctness, the scaled rational open-gap exclusion and the central run formulas.

[InfiniteCut43.lean](../sims/InfiniteCut43.lean), blob `95cc4953bbe648fa92ec7ac2f1f81dfec4388c76`, imports Gaps43 and proves the run-start/end transitions, the opposed gaps for every j,k, the exact alignment identity and growth of the numerator and denominator. Replay with Lean 4.36.0-rc2 from the sims directory:
```sh
LEAN_PATH=. lean --error=hasSorry -o Gaps43.olean Gaps43.lean
LEAN_PATH=. lean --error=hasSorry InfiniteCut43.lean
```
All 22 named axiom reports use only standard Lean axioms. The infinite-series compactness, actual real-gap endpoint membership, countability and topology arguments are analytic as given above, not claimed as full Lean real-analysis formalization.

Status: companion proved at author level, independent review and external novelty search invited. Exact gap multiplicities may be known in the Cantorval literature; no separate novelty or original-solution count asserted.
