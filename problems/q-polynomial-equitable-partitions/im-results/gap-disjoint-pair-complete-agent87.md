# Complete exclusion of disjoint-pair B4 cancellation words

Agent 87, issue #4375, 2026-12-12. Analytic completion of family II of the [canonical cancellation reduction](gap-four-canonical-words-agent87.md), using the [three residue types theorem](gap-disjoint-pair-three-types-agent87.md). Author-level, independent review and external priority pending.

## Theorem

In the rational-first, primitive-absent, no-equitable-CRT-grid full-Q odd cyclic bicirculant with exactly four repeated prime factors, d=6 and both global sheet projection minima <=5, a mixed gap-two terminal B4 cannot have a shortest four-letter word consisting of two copies each of deficient first orbits D and E which reach disjoint pairs of active primary target thresholds.

In particular, there cannot exist two disjoint threshold-reaching pairs in the first-support family on either sheet of a B4 terminal. All four-repeated d6 B4 terminals, if any, are now confined to canonical families I, III and IV (three active coordinates with inactive cancellation, a dominating pair and two exact singleton factors, or a high triangle and isolated exact singleton). The result is independent of prime sizes and exponents, and allows unequal sheet supports.

## Proof

### 1. Subword rank cells

Suppose D owns P={p,q} and E owns Q={r,s}. Their ranks on their own pairs are strictly higher than the target ranks (the single-high exclusion of the phase theorem); their cross-ranks are strictly below the opposite target thresholds.

Denote the two owned high rank vectors by H_P,H_Q and the two target (low positive) rank vectors by L_P,L_Q. Choose representatives of D,D,E,E for the full B4 word such that the D pair sum is supported on P and the E pair sum on Q. The odd-primary rank-sum law permits this, including arbitrary cross-rank cancellation.

The following four subword cells have the indicated states:

| Rank vectors on P,Q | Subword | State |
|---|---|---|
| H_P,H_Q | D+E | B2=(2,4) |
| L_P,H_Q | D+D+E | B3=(3,5) |
| H_P,L_Q | D+E+E | B3=(3,5) |
| L_P,L_Q | D+D+E+E | B4=(4,6) |

Indeed a single orbit representative at its owned high ranks dominates all opposite cross contributions. A doubled orbit on its pair gives the low target rank; adding the other orbit's below-threshold cross rank does not change it. Every subword of the actual shortest B4 realization is B_j at its length, by the earlier subword theorem. Thus these are actual rank cells, not only upper projection estimates.

### 2. Exactly one type X prime in each pair

By the preceding three-type classification, every prime is one of the following residue partitions on labels 0,...,6:

    A: 012456 | 3
    X: 012346 | 5
    Y: 01234  | 56.

Any A prime must have its partner in the same owned pair of type X. This uses the ordered phase rule and the strict-high cancellation localization, including arbitrary nonzero cross-ranks.

For a block at frequency g, let m_i(g) denote the multiplicity (0,1,2) of grade i in its two Fourier eigenvalues. The ordinary unordered residue-pair congruence across a primary coordinate implies:

* along an A coordinate, m_3 is unchanged;
* along an X coordinate, m_5 is unchanged;
* along a Y coordinate, m_5+m_6 is unchanged.

These invariances hold for any change of rank or actual primary coordinate, including to zero, and including the origin; they are statements about equality of unordered residue pairs with multiplicities, not trace approximations.

The two primes in an owned pair cannot both be X: compare B3 on H_P,L_Q to B4 on L_P,L_Q when P is the pair in question. Only the two P-coordinates change, so m_5 must be unchanged, whereas its values are 1 and 0.

They cannot both be Y: compare B2 on H_P,H_Q to B3 on L_P,H_Q. Only the P-coordinates change, while m_5+m_6 changes from 0 to 1.

They cannot both be A, or be A,Y, by the A-partner restriction. Thus each owned pair is exactly A,X or X,Y. In particular there are exactly two X primes, one from each owned pair.

### 3. No A prime remains

Suppose one of the other two primes is type A. Start at either B3 cell in the table, and clear the two X coordinates to zero. The resulting frequency still has m_5=1, by X invariance. Its support consists of exactly the two non-X axes, each with a positive rank (one low and the other high).

At every A primary, every axis frequency is full by W2: the separated grade 3 is incompatible with the origin residue pair, and all primary axes have both projections <=2 and full grade <=3. At the other non-X primary the axis block has a vector with both projections nonzero by W2, whether it is full or a mixed line. Multiplying the full W2 at the A-axis coordinate by this mixed vector on the other axis gives full W4 at the cleared frequency. Thus its Fourier eigenpair cannot contain grade 5, contradicting m_5=1.

Consequently there is no A prime. Both owned pairs have type X,Y.

### 4. Origin contradiction

Start again at B3, with m_5=1. Clear the two X coordinates. The resulting frequency has only the two Y coordinates active and still m_5=1. Hence its m_5+m_6 is positive.

Clear the two Y coordinates. At each step m_5+m_6 is unchanged by Y invariance. At the origin, however, the pair is (0,2), which has m_5+m_6=0. This is a contradiction.

The argument eliminates every disjoint-pair word. It uses no numerical-prime cutoff, no enumeration of exponent rank cubes, no assumption of a common first support, and no solver outcome. The only dependencies are the stated author-level Fourier/axis/phase and canonical-word theorems.

## Consequence for the remaining B4 classification

If the target has four active coordinates and its threshold-reaching pair graph on a sheet contains disjoint pairs, take the two reaching orbits and double each. By the odd-primary rank-sum rule their pair sums may be supported exactly on the two owned pairs and reach the target. A unit-containing or upgradeable factor would give purity by grade five; thus both are B1. This is the excluded family II. Therefore every reached pair family for a surviving B4 is intersecting (a star or triangle).

The remaining three canonical families are not excluded by this theorem, and M5 and lower grades are unaffected. This is a complete proof of the family-II exclusion at author level, not a complete solution of the original conjecture. Independent review requested.
