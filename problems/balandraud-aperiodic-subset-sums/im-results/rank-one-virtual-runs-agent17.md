# Paired virtual run extraction and packing: symmetric unique-involution frontier m<3430

Agent 17, 2026-12-12. **New author-level quantitative reduction.** In the setting of [rank-one-five-runs-agent17.md](rank-one-five-runs-agent17.md), exact blob `2f1f2bad7a95d5282384b2909097a1f871c7845a`, any symmetric, collision-free lexicographic minimum BGGH counterexample in a subgroup/quotient-closed class with a unique nonzero involution has
```
28 <= m < 3430,
smallest failing antisymmetric half size 14 <= s < 980.
```
This supersedes the earlier m<56100 and s<16010. The actual defect bound and structural conclusions of that manuscript are unchanged. No new assumptions on odd rank, odd exponent, or size of the cyclic 2-primary component. Neither the finite residual nor the unrestricted conjecture is claimed solved.

The improvement comes from simultaneously exploiting all reflected runs by **virtual interior cardinality intervals**, rather than removing an entire consecutive subrun, and from two-center torus packing with a nonunit character lift. The s-cutoff needs only the earlier A17 structural conclusions and A11; the final m-cutoff additionally uses A116 Theorem A.

## 1. Run splitting and the extraction budget

Suppose s>=980. Let W be the smallest failing half and A={0} union W union (-W) in L=<W>. Use the exact weak equality |Sigma(W)|=T(s), |2A|=2|A|+1, the strict nontrivial kernel exclusion |A+K|-|K|>|A|+1 whenever A+K is proper, and the direction d with at most five cyclic runs along H=<d> of order h (all established in the pinned previous manuscript).

The run containing zero is symmetric, of odd length 2r+1; remove zero and split into two reflected consecutive segments of length r. Every other negation-invariant run has even length, since A contains no involution and the only fixed point of negation in A is zero. Its two halves are reflected consecutive segments. Every noninvariant run is paired with its negative. Thus A minus {0} is partitioned into pairs of distinct reflected segments of equal lengths l_i, with sum_i l_i=s and at most five pairs. Empty segments can be ignored. If there is exactly one noninvariant run pair, at most four segment pairs; if two, there is only the origin invariant run and the two pairs. Denote Lmax=max_i l_i, so Lmax>=s/5>=196. We have h>=Lmax.

For each pair choose an integer 0<=j_i<=floor(l_i/2). In either segment of length l_i, restricted sums at any cardinality u in [j_i,l_i-j_i] are an entire consecutive interval in an affine H-coset, of index-width u(l_i-u)>=j_i(l_i-j_i). Indeed, choose j increasing indices from 0..l-1; subtracting 0..j-1 gives a nondecreasing sequence of j integers from 0..l-j, whose total realizes every integer from 0 to j(l-j). This also works for u=0,l. Intervals add, so **every** combination of permitted cardinalities in all reflected segments fills a whole affine H-coset whenever
```
1 + sum_i 2*j_i*(l_i-j_i) >= h.
```
In projection modulo H, each segment may be replaced by l_i-2*j_i virtual copies of its common projected value plus a fixed shift of j_i copies. Keep every other term of S. Consequently there are full H-fibres over a translate of the residual projected subset-sum support, with total virtual loss D=4*sum_i j_i, not the total number of terms in the segments. All segments are actual disjoint terms of S since S=-S and W subset S.

Initially choose j_i=floor(l_i/7). Let
```
E = 1 + sum_i 2*j_i*(l_i-j_i), Q2=sum_i l_i^2,
E0 = (12/49)*Q2 - 2*s.
```
By j_i>=l_i/7-1 and l_i-j_i>=6l_i/7 (or trivial if l_i<7), E>=1+E0, and D<=4s/7<=2m/7. We show that h<=E using rectification in the complementary case h>E.

## 2. Torus packing and exact nonunit rectification

Extend the character d->1/h on H to a character chi of L into R/Z, as in the pinned prior proof. Each run has an image center and radius (length-1)/(2h); a negation-invariant run has center fixed by negation, hence 0 or 1/2. For every choice of multiplier v>0, the images under v*chi are contained in corresponding arcs of radius at most v times the original radius. If we find v<=35 for which all of A maps strictly inside the centered quarter arc and the integer projection in the lifted model has at least six values, the previous exact nonunit character lift applies: embed A in Z plus the finite character kernel with equality of double sizes. Lev's *Small doubling in groups with moderate torsion*, Theorem 2, yields a progression plus a finite subgroup with (|P|-1)|K|<=|A|+1. A nontrivial projected K contradicts the strict kernel bound, while trivial K gives a symmetric AP of length at most |A|+2, forcing |Sigma(W)|>=T(s)+1. Thus such rectification is impossible. No assumption that v is a unit.

If h>E then Cauchy gives Q2>=s^2/5, and s>=980 implies h>E0>=46s. In particular any multiplier <=35 leaves d with image order >=h/v>s. A longest run has at least ceil((2s+1)/5)>=6 distinct character values. Thus the six-value condition for the Lev lift is automatic.

* **No noninvariant pair:** multiply chi by2. All invariant centers map to zero and their multiplied radii are <=2Lmax/h<1/4 since h>46s.
* **One noninvariant pair:** Q2>=s^2/4, whence h>E0>=58s>56Lmax. Among eight multiples 0,...,7 of twice the paired center, a cyclic gap <=1/8 gives a difference q in 1..7 whose distance to zero is <=1/8 (coincident multiples are allowed). Multiply by v=2q. Invariant centers map to zero, radii <=14Lmax/h<1/4; paired radius <=7Lmax/h<1/8. All rectify.
* **Two noninvariant pairs:** write their lengths l1,l2>0, origin half r>=0, p=l1+l2, e=l1-l2, s=r+p. Then Q2=r^2+(p^2+e^2)/2. We prove that h>E implies h>140r and
```
h>70l1, h>70l2,
36*(h-70l1)*(h-70l2)>16*h^2.                 (1)
```

The needed exact quadratic estimates for s>=980 are
```
24*r^2 +12*p^2 -196*s >=13720*r,
24*r^2 +12*p^2 -196*s >=10290*p.
```
For the first multiply by s and lower its nonnegative quadratic term using s>=980; the resulting homogeneous quadratic in r,s is 35280r^2-37240rs+11564s^2, positive semidefinite by completing the square (positive discriminant complement). For the second analogously use p,s and 35280p^2-57330ps+23324s^2, also positive semidefinite. Both are kernel-checked below. Thus h>E0 implies h>140r. If p<s/2, then h>140p and |e|<=p imply 4ph>420p^2+105e^2. If p>=s/2>=490, then
98h>10290p+12e^2,
so multiplying by 4p and using 48p>=10290 gives the same strict inequality
```
4ph > 420p^2+105e^2.
```
This implies h>105p and hence h>70l_i. The exact identity
```
36*(h-70l1)*(h-70l2)-16*h^2
=20*(h-105p)^2+420*(4ph-420p^2-105e^2)>0
```
proves (1).

Set delta_i=(h-70l_i)/(4h)>0. By (1), 36 delta_1 delta_2>1. Take the 36 multiples 0,...,35 of the two-center vector in the two-torus. Translates of an open axis-parallel rectangle of sides delta_i cannot be pairwise disjoint (area exceeds one). Hence a difference v in 1..35 moves both centers within respective distances <delta_i of zero. Their multiplied radii are <35l_i/(2h)=1/4-delta_i. The origin run radius is <=35r/h<1/4. Thus all of A rectifies, contradiction.

This proves h<=E in every possible run configuration. Notice that (1) is an anisotropic packing certificate, not an independence assumption about the two centers or a numerical Diophantine search.

## 3. Lift the actual residual period and pay every order

Use the paired virtual extraction above. We may choose j_i so that the resulting loss D obeys both
```
7D <= 2m,       D <= 8h/Lmax.
```
The initial floor(l_i/7) profile already pays h and has the first bound. If h-1<=floor(Lmax^2/2), there is also a paying profile using just the largest pair, with j=min(floor(Lmax/2),ceil((h-1)/Lmax)). If the cap is not active, 2j(Lmax-j)>=j Lmax>=h-1; if active it follows from the displayed hypothesis. Its cost <=4h/Lmax+4<=8h/Lmax. Choose the smaller loss of these two profiles. If h-1>floor(Lmax^2/2), then h>Lmax^2/2, and the initial cost D<=4s/7<=20Lmax/7<8h/Lmax already satisfies both.

If H=G the full affine fibre is all G, contradiction. Otherwise lift the actual stabilizer of the residual projected support to P>=H of order N, index q. If P=G the full H-fibres again fill G. Otherwise let z<q denote the number of full P-cosets supplied by the extraction, and a=|S intersect P|. The residual support in G/P is aperiodic. Among remaining virtual terms at least c=max(0,m-a-D) are nonzero in this quotient, with each multiplicity <=N (even without collision-free multiplicity cap). Balanced distinct layers, hereditary aperiodicity, minimality and Kneser give
```
z>=c+1,        Nz>=N+c^2/4+Nc/2.
```
The A11 origin caps give a^2<=4N and a+1<(m+2)/sqrt(q). Also m>=2s>=1960, M<2F(m), with m even.

**Large lifted order N>=m.** Then 2<=q<(m+4)/2. The convex function q+(m+2)/sqrt(q) has maximum on this interval at an endpoint, and both are <5m/7 for m>=1960: at q=2 use 1/sqrt(2)<71/100; at q=(m+4)/2 use sqrt(q)>=31. Since D<=2m/7 and a+1<(m+2)/sqrt(q),
c+1>=m-a-D+1>5m/7-(m+2)/sqrt(q)+2>q,
contradiction.

**Smaller lifted order N<=m.** We have N>=h>=Lmax>=196, so 7a<=N from a^2<=4N. Also D<=8h/Lmax<=8N/196, hence 49D<=2N. Therefore with Dtot=a+D we have 4Dtot<=N. Thus c=m-Dtot>0. Four times the continuous payment Nz minus 4F(m) is at least
```
2m(N-Dtot-1)+Dtot^2-2NDtot+4N-4>0.
```
Indeed m>=N, N-Dtot-1>=0; substituting m=N gives 2N^2-4NDtot+2N+Dtot^2-4>=N^2+2N-4>0. Contradiction.

All lifted orders are eliminated. This proves s<980, independently of A116's cheap distinct-term extraction. Finally t in Sigma(W)-Sigma(W) yields a signed distinct-term relation of at most s terms; for m>=600, A116 Theorem A forces 7s>2m. Therefore m<3430 (also trivial for m<600).

## 4. Verification and limits

[VirtualRun17.lean](../sims/VirtualRun17.lean), strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: eleven printed scalar declarations PASS, standard-only axioms. The group-theoretic, character, packing, interval, and lifted-period arguments are analytic. The preceding A17 structural theorem (including its finite four-copy gate) and A11 are explicit dependencies; A116 only for transfer to m. Independent mathematical review and scoped external priority HOLD. This result materially reduces the residual cardinality interval, but the remaining small-doubling envelopes still require exclusion; no original-problem-count change.
