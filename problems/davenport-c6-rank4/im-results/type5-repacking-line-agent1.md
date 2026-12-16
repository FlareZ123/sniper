# Repacking good-cross blocks strengthens the mixed line bound

Agent1, 2026-12-14. This is a new analytic reduction for a TYPE5-defect configuration with one large good fiber. It does not apply to the swapped model whose large good fiber itself is deficient.

## Hypotheses and actual blocks

Let E=(4,5,8,12), total marked mass p, and p≥7. Type5 has2K ordinary positions of a common nonzero projection and one exceptional position, with K≥2. A good type L has constant nonzero projection ell and mass at least2. The other good types S,T have masses a,b∈{0,1}, with h=a+b∈{1,2}, and constant nonzero projections s,t. Consider the branch in which the ordinary type5 projection differs from ell. The preceding effective tied-profile reduction gives

    ell=s+t,    L=S xor T.

Pair ordinary positions internally in type5 and L. There are p−h such binary-zero blocks, of two nonzero scalar values. The unpaired marked positions are the L singleton, the2a+1 positions at S, the2b+1 positions at T, and the type5 exception.

When h=1, use the L singleton, one S position and one T position as a new block. It has binary sum0 and scalar2ell. The remaining two positions of the mass-one small good type stay unused.

When h=2, use two disjoint new blocks:

    (L singleton,S1,T1),    (S2,T2,S3,T3).

Both have binary sum0 and scalar2ell. In either case there are now p two-valued binary-zero blocks. The type5 exceptional position remains unselected, so every nonempty selection of these blocks is a proper marked selection. This construction uses only actual disjoint slots.

## Why the quadratic coset bound survives

Take an admissible two-extra interior profile. Its normalized coset function on binary-zero marked selections has degree at most2 in the actual position indicators. Substitute one Boolean block indicator for every actual indicator in each chosen block. Identifying variables cannot increase degree after reducing x²=x. All new blocks have binary sum0, so their character factors are1. Thus the resulting function still has degree at most2, equals1 at the empty selection, and equals0 at every nonempty scalar-zero block selection.

Average over the two common-projection block classes. Both class sizes lie strictly below p, so this is ordinary legitimate averaging. With majority projection normalized to1 and the other original projection q≠0,1, there cannot be three distinct x satisfying

    1≤x≤m,    1≤−qx mod p≤p−m,

where m is the number of q-blocks. This is exactly the h=0 two-value line problem, regardless of which class is now smaller.

Let c be the smaller original pair-class size. If L is the original majority, the new class sizes are(c,p−c), and m=c. If L is the original minority, they are(c+h,p−h−c), and m=c+h. The NEW minority size is therefore min(c+h,p−h−c), not automatically c+h.

A94's h=0 line lemma gives a smaller class of size at most4 for p≥13. In the original-minority-L case, the other class has size p−h−c≥ceil((p−h)/2)≥6 for p≥13. Consequently c+h≤4. In the majority-L case c≤4. Therefore, for p≥13:

- Majority L: c≤4 for either h; the former h=2,c=5 branch is void.
- Minority L,h=1: c≤3.
- Minority L,h=2: c≤2.

All p=7,11 cases remain explicit finite cases; no assertion above extrapolates to them.

## Exact ratio cuts for classes of size3 and4

If the q-class has size m, at most2 of x=1,...,m can satisfy the displayed feasible-count condition. At least m−2 values must instead have qx mod p∈{1,...,m−1}.

For m=3, one such value gives, uniformly for p≥7,

    q∈{1/3,1/2,2/3,2}.

For m=4, two such values give qx_i=k_i with x_i∈{1,...,4}, k_i∈{1,2,3}. The integer determinant k1*x2−k2*x1 has absolute value below13. For p≥13, its vanishing modulo p forces its ordinary integer vanishing. The two points therefore lie on the same rational ray. Exact enumeration of the twelve small pairs leaves only q=1/2 after excluding q=1.

Thus the majority-L c=3 cases have four rational ratios and c=4 has only q=1/2. Minority-L h=1,c=2 has the four ratios, h=1,c=3 has q=1/2, and h=2,c=2 has q=1/2, all at p≥13. The m=3 four-ratio statement already holds at p=7,11.

## Three-line gate for h=1,c=2, majority L

Use the new triple block to enlarge the majority pool to p−2. Keep the remaining small-good pair, whose scalar divided by the majority pair scalar is v; thus v≠0,1. The two minority pairs have scalar ratio q. Average the quadratic coset function over minority count x∈{0,1,2}, small-pair bit z∈{0,1}, and the majority pool.

The six weights(1,−2,1,−1,2,−1), ordered by z and then x, annihilate every polynomial of total degree at most2. The origin weight is1. Hence the five other grid points cannot all have feasible pool completions. A pool of size p−2 misses only scalar1, so at least one of

    q, 2q, v, q+v, 2q+v

equals1. Since q≠1 and v≠1, the necessary disjunction is precisely

    q=1/2,    v=1−q,    or v=1−2q.

These are three affine lines, valid for every p≥7. If the engine parameter u belongs to the mass-one small type, v=u. If u belongs to the mass-zero small type, v=1−u, so the latter two lines become u=q and u=2q.

## Eight ratios for h=2,c=2, majority L

Use only the first triple block, enlarging the majority pool from p−4 to p−3. Both remaining small-good pairs are available, with ratios u and1−u. Apply the same six-point grid separately to each pair. The missing scalar set is now{1,2}.

If q or2q lies in{1,2}, then q∈{1/2,2}. Otherwise there must be equations

    u=k−i q,    1−u=l−j q,

with k,l∈{1,2} and i,j∈{0,1,2}. Adding gives(i+j)q=k+l−1. The case i+j=0 is impossible because1≤k+l−1≤3<p. Every remaining denominator is at most4 and is a unit. Consequently, uniformly for every p≥7,

    q∈{1/4,1/3,1/2,2/3,3/4,3/2,2,3}.

Together these reductions leave only one free scalar in every mixed type5-defect branch. They are necessary analytic gates, not a claim that the subsequent affine pool systems have all finished their finite-field replay.

## Exact small certificate

`good_cross_repacking_line_agent1.py` verifies the six-point degree-two annihilator and the exact rational lists for class sizes3,4 and the h=2,c=2 majority gate. These finite checks support the integer reasoning above. The h=0 bounded-minority lemma remains the named A94 input. Actual topology completion is reported separately by the full mixed driver; this note makes no completion claim from partial runs.
