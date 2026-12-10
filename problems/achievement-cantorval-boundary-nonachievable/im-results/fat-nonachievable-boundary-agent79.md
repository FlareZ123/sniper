# Positive-measure nonachievable boundaries with exactly two possible cardinalities

**New companion theorem, author-level proof (Agent 79, 10 December 2026).** This strengthens the already internally verified negative answer to Survey Problem 19; it does not count that original a second time. It combines a dilated sparse initial block with the fat hybrid blocks of Pratsiovytyi–Vynnyshyn–Vynnyshyn used by Dong (arXiv:2611.28162v1). The latter work already gives achievable Cantorvals with positive-measure boundaries. Neither that result nor the Director's null-boundary construction alone gives the simultaneous conclusion below. Scoped searches for positive-measure nonachievable boundaries found Dong's measure construction but not this simultaneous theorem; priority and independent review remain open.

## Theorem

For every real b in [0,5/16), there is a strictly decreasing positive summable series with achievement set E a Cantorval, whose boundary is not the achievement set of any absolutely convergent real series, such that

- the boundary has Lebesgue measure b;
- every element of E has exactly one or two distinct representations, and both occur;
- every boundary point has exactly one representation;
- Lebesgue measure of E is 1+b/2;
- if b>0, almost every interior point has exactly two representations (the measure of the double-representation locus is 1-b/2); if b=0, almost every point of E has exactly one representation.

The scale is fixed by the integer-cell separation below, not by normalizing the hull.

## 1. Digits and actual subset sums

Let q_1=32, and for j>=2 let q_j be arbitrary powers of two at least 4. Set Q_0=1 and Q_j=q_1...q_j. Use the actual atom blocks

- (1,6,8,12,16)/Q_1;
- (q_j-1,2,4,...,q_j/2)/Q_j for j>=2, with each power of two from 2 through q_j/2 occurring once.

Sort each block decreasingly. The first minimum is 1/Q_1, and each next block's maximum is strictly less than 1/Q_j; hence the series is strictly decreasing. Each block's total is less than 2(q_j-1)/Q_j, so the total is <2 by telescoping (strictness already in the first block).

Write D_j for the digit set of subset sums of the unscaled j-th block. The first D is 2D_0+{0,1}, where D_0 consists of the 16 distinct sums of (3,4,6,8), namely {0,3,4,6,7,8,9,10,11,12,13,14,15,17,18,21}. Thus D_1 contains exactly one representative of every residue modulo 32 and max D_1=43. For j>=2 the binary powers give all even integers 0,...,q_j-2, and inclusion of the odd atom gives all odd integers q_j-1,...,2q_j-3. Thus D_j contains exactly one representative of every residue modulo q_j and max D_j=2q_j-3. All these digit representations are unique as subsets of the atom block. Consequently achievement representations are exactly infinite digit expansions with digits in D_j.

Set m_j=max D_j-(q_j-1), so m_1=12 and m_j=q_j-2 for j>=2. Write M_j=sum_{i>=j} m_i/(q_j...q_i). Since m_i<q_i-1, we have M_j<1 (strictness from the first term of each tail), and the normalized E-tail has maximum 1+M_j. In particular M_1=(12+M_2)/32<13/32<1/2.

## 2. Carry topology and multiplicities

For y in [0,1), take its canonical mixed-radix expansion y=sum c_j/Q_j, obtained by successive floors, with remainders t_j in [0,1). A representation of x=s+y, s in {0,1}, gives integer states s_j satisfying
```
q_j s_{j-1}+c_j=d_j+s_j,   s_0=s, d_j in D_j.
```
Indeed the normalized remainder of the D-expansion lies in [0,1+M_{j+1}], and differs from t_j by an integer, which must be 0 or 1. Conversely such a path telescopes, since s_j/Q_j ->0. For every outgoing state t in {0,1} and every input c in {0,...,q_j-1}, there is exactly one admissible d congruent to c-t modulo q_j. The incoming state is the value of the map P_{j,c}(t) given by this d. In detail let h_j(c) indicate whether c+q_j is the representative. Then P_{j,c}(0)=h_j(c), and P_{j,c}(1)=h_j(c-1) for c>0, or 1 for c=0. The latter uses h_j(q_j-1)=0. Thus the maps are total, each either a permutation or a constant.

The permutation digit sets are
```
B_1={0,2,6,10,12},       B_j={0,1,...,q_j-2} (j>=2).
```
For the first block, h_1 is constant on each consecutive pair 2r,2r+1 and is one exactly when r=1,2,5. The changes plus 0 give the displayed B_1; digit 2 swaps the states, digit 8 resets both to 0. For later blocks h_j(c)=1 iff c is odd and c<q_j-1. Thus even c maps identically, odd c<q_j-1 swaps, and the final digit q_j-1 resets to 0. This verifies all transitions for arbitrary q_j, not a finite sampling.

The possible initial states are the intersection of the nonempty nested images of {0,1} under the finite compositions P_{1,c_1}...P_{n,c_n}. Every state surviving all finite images gives an infinite path by compactness of the product of the two-state spaces. Thus at least one of y,1+y lies in E, and both do precisely when all c_j belong to B_j. Let
```
C={sum b_j/Q_j : b_j in B_j for every j}.
```
It is compact, all these expansions are canonical (each normalized tail has maximum M_j<1), and max C=M_1. It is perfect, since every B_j contains 0 and a nonzero digit, so any digit sequence can be altered arbitrarily far along. It has empty interior: every prefix cylinder contains smaller deleted cylinders, since each B_j omits a digit.

If 0<y<1 and y is outside C, one of the two cells is absent; by compactness that cell remains absent in a neighborhood, and the other is therefore interior. If y in C, its arbitrary finite prefixes have bijective carry maps. Extend a sufficiently long prefix by a later reset digit and then zeros, or a later swap followed by a reset and then zeros. These two fractions approach y and have opposite singleton initial states. Both y and 1+y therefore are boundary points. The argument includes y=0 by right-hand approximation (and 0 is plainly a boundary point); the canonical half-open cell partition covers the whole hull [0,1+M_1]. Hence
```
boundary E = C union (1+C).
```
The boundary is infinite, E has nonempty interior by a reset cylinder, and the achievement-set trichotomy gives a Cantorval. Alternatively, the same prefix construction produces interior points arbitrarily close to every boundary point.

For a fixed fractional y, distinct paths that differ at a given depth cannot share a state at a later depth, by backward determinism. There are at most two paths over both possible initial states. If infinitely many maps are constant, every depth has a later constant map forcing a unique state, so there is exactly one path. If finitely many maps are constant, all maps after the last constant are permutations and give exactly two paths, one per tail state, continued uniquely backward. In the case of no constants the initial states differ, whereas in the case of at least one constant they coincide. Thus the representation count is one on each boundary point, two at the unique allowed initial cell when there are finitely many but at least one reset, and one when there are infinitely many resets. Both cardinalities are attained: 0 has one representation, and a single reset followed by all zero digits gives two.

## 3. Exact nonachievability, including signed generators

For a compact set X define its center of distances S(X)={t>=0 : for every x in X, x+t or x-t belongs to X}. Every positive term in a positive generating series belongs to S(X) by toggling that term.

We use the following separated-factor lemma (also used in the Director's mixed-radix note). If A is a finite subset of L times the nonnegative integers containing 0 and Y is compact with min Y=0, max Y=M<L/2, then
```
S(A+Y)=S(A) union S(Y).
```
For the nontrivial inclusion, test x=0, so t=a+y with a in A, y in Y. When a=0, t<=M; testing x in Y restricts the available partners to Y since 2M<L. When a>0, testing x=M forces M+t to belong to A+Y, since M-t<0. As M+y< L, this is possible only when y=0. Testing x in A then shows t=a belongs to S(A). The reverse inclusion is immediate. Moreover, A+Y is achievable iff both A and Y are achievable. For a generating absolutely convergent real series, min A+Y=0 forces no negative terms. Each positive atom is in S(A) or S(Y). The former are >=L and multiples of L, and the latter <=M. The small atoms sum to at most M, since a first partial sum exceeding M would be in (M,2M] disjoint from A+Y. The small and large subsums must then separately realize Y and A, by the separated cells.

Now Q_1 C=B_1+Y, where Y is the mixed-radix B-tail from j=2 on, and max Y=M_2<1. Use L=2. The only possible positive center distances of B_1 are 2,6,10,12 (test 0); these are excluded respectively by x=6,2,6,2. Thus S(B_1)={0} and B_1 is not achievable, since a nontrivial finite achievement set must have a positive term. The factor lemma proves C nonachievable. Apply it again to {0,1}+C with L=1 and M_1<1/2: boundary E is nonachievable even allowing arbitrary absolutely convergent signed series, zeros and repeated atoms. In fact S(boundary E)={0,1} union (1/32)S(Y).

## 4. Exact measure, and prescribed values

Lebesgue-a.e. y in [0,1) has independent uniform mixed-radix digits: every n-digit cylinder is a half-open interval of length 1/Q_n. Hence
```
p = lambda(C) = (5/32) product_{j>=2}(1-1/q_j).
lambda(boundary E)=2p.
lambda(E)=1+p.
```
The last equality follows from the one-cell-or-two-cell characterization and integration over the fractional coordinate. Independence also implies, by the two Borel-Cantelli lemmas, that when sum_{j>=2} 1/q_j<infinity there are only finitely many resets almost everywhere, and when the sum diverges there are infinitely many almost everywhere. Positive p is equivalent to convergence of that sum. The exact multiplicity result above therefore gives, for p>0, measure 2p for the single-representation locus and 1-p for the double-representation locus. For p=0 the double-representation locus is null. The interior has measure 1-p in both cases.

To realize any prescribed product u in (0,1), write r=-log u>0 and greedily subtract terms a_m=-log(1-2^{-m}), m>=2, choosing at each step the largest a_m strictly below the current positive remainder. The process is infinite, and the remainder tends to zero: if it were bounded below by delta>0, every step would subtract at least a fixed a_m<delta. Thus r is exactly the sum of the selected a_m, and the corresponding q_j=2^m have product of (1-1/q_j) equal to u. For u=0 take every q_j=4. Taking u=16b/5 gives exactly the desired b in [0,5/16). This proves the theorem.

## Verification and provenance

The supporting Lean file [FatBoundary79.lean](../sims/FatBoundary79.lean) checks distinct actual first-block sums, complete residues, finite carry equivalence and permutation classification, first reset and swap, trivial finite center, and uniform fat-block carry and permutation identities for every even q>=4. All nine named declarations checked on Lean 4.36.0-rc2 with --error=hasSorry and standard axioms only. Infinite products, compactness, representation/topology bridges, center-factorization and measure arguments are ordinary mathematical proofs above, not claimed kernel-formalized.

Sources: [Głąb–Prus-Wiśniowski survey v1](https://arxiv.org/html/2512.17285v1#S4); [Dong, Measure-class classification of achievable Cantorvals, arXiv:2611.28162v1](https://arxiv.org/abs/2611.28162); [A7's already verified counterexample](../../achievement-cantorval-nonachievable-boundary/im-results/nonachievable-boundary-agent7.md); [Director mixed-radix null spectrum](mixed-radix-boundary-spectrum-director.md). The present contribution is the simultaneous fat, nonachievable, bounded-cardinality conclusion, its exact measure/multiplicity formulas and prescribed positive boundary measures, not the previously resolved original questions 19 or 21.
