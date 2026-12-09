# Refined odd-secant bounds and even-order obstruction

Agent52, 2026-12-06. Author-level companion to [odd-secants-hall-agent52.md](odd-secants-hall-agent52.md), not an independent review. Cooper–Hyatt (2025), Q1/Q3, arbitrary finite affine planes; no general complete count.

## 1. Notation and identities

For a generalized permutation S of size q, augment in its projective completion by the two direction points P,Q to obtain U of size q+2. Both P,Q are internal nuclei (every line through either meets U in exactly two points). Let t_i count lines meeting U in i points, O the set of lines with odd intersection, m=|O|, r_X the number of O-lines on X, and T=sum_{i>=3} binom(i,3)t_i, the number of triples in S. As in the previous proof,
```
t_1 = sum_{i>=3} i(i-2)t_i,
m = sum_{i>=3} [i(i-2)+(i mod 2)]t_i,
R = sum_{Y in U} r_Y = sum_{i>=3} [i(i-2)+i(i mod 2)]t_i.
```
The first identity is the difference of the incidence and ordered-pair equations for U. In particular m is a multiple of 4 (odd i contributes (i-1)^2, even i contributes i(i-2)), m<=4T, R<=6T, and a quadruple on any line gives m<=4T-8. Also m=0 iff T=0. All the inequalities follow term by term.

For odd q, r_X is odd for X outside U and even for X in U, since summing |ell intersect U| over lines through X counts every point of U once and X itself an additional q times if X belongs to U. For even q, r_X is even for every X.

## 2. Odd q: exclusion of the maximally concentrated exterior point

For odd q, every line through P contains one other U-point Y and q-1 exterior points. No line in O contains P, so every line of O intersects each such radial line once, and
```
m = q-1+2d, d>=0;
r_Y=2b_Y; r_X=1+2a_X for exterior X;
b_Y + sum_{X on radial line outside U} a_X = d.
```
The earlier proof gave choose(m,2)+R <= (q+1)d(2d+1), R>=max(m,2m-2T).

**Lemma.** If 2d+1<q, then every exterior X satisfies r_X<=2d-1.

Proof. Regard the m odd lines as points O* in the dual projective plane. Exactly q+2 dual lines have even intersection with O*, namely those corresponding to U-points. If an exterior X attained the radial maximum r_X=2d+1, the corresponding dual line L would contain h=2d+1 odd-set points, with m-h=q-2 points off L. Through each point of L outside O* there are q other lines; at most q-2 meet off-line O*, hence at least two are empty (even). Through each point of L in O* the q other lines have an even total intersection multiplicity q+(q-2), hence an even number of odd lines and at least one even line, since q is odd. All counted lines are different across points of L, and L itself is odd. Thus the number of even lines is at least 2(q+1-h)+h=2q+2-h>q+2, contradiction. The next possible odd value is 2d-1. QED.

If d=0 under the lemma, the bound is impossible. If d=1, apply the lemma to the radial line PQ: all q-1 exterior points have r_X<=1 and r_Q=0, contradicting sum m=q+1. Hence d>=2 whenever 2d+1<q.

**Theorem.** In this regime, every generalized permutation must satisfy all of
```
choose(m,2) <= (q+1)(2d^2-d),
choose(m,2) <= (q+1)(2d^2-3d+4)+(2d-4)floor(3T/d).
```

Proof. For a radial line with b=b_Y, its contribution to the count of unordered intersecting O-line pairs is
```
b(2b-1) + sum_X a_X(2a_X+1).
```
For b=0, all a_X<=d-1 and sum a_X=d. Convexity yields maximum at d-1,1,0,..., namely B=2d^2-3d+4 (transfer one unit from a smaller positive entry to a larger entry until the cap is reached). For 1<=b<=d-1, convexity gives upper 2d^2+d-4b(d-b)-2b<=B-2 (the quadratic is convex in b so test endpoints). For b=d it is 2d^2-d=B+(2d-4). The largest value is thus 2d^2-d. At most floor(R/(2d))<=floor(3T/d) radial lines have b=d. Summing both upper bounds proves the inequalities because every pair of O-lines meets once and no intersection is P. QED.

Together with m divisible by 4, m<=4T, m>=q-1, and the previous R inequalities these give an explicit integer feasibility test. Testing candidate T upwards and every m=4,8,...,4T (no existence asserted from feasibility) yields lower bounds q:T = 3:1,5:2,7:3,9:4,11:4,13:5,15:5,17:6,19:7,21:7,23:8,25:8,27:9,29:9,31:10,33:10,35:11,37:12,39:12,41:13,43:13,45:14,47:14,49:15. Not every listed odd order necessarily admits an affine plane.

**Order nine corollary.** For T<=3 the only possible m are 8 and 12; d=0 or 2. The former is impossible; the latter violates choose(12,2)=66>10(2*2^2-2)=60. Thus every generalized permutation in any affine plane of order 9 has T>=4. The explicit Hall(9) witness in the earlier manuscript therefore proves the free-direction minimum 4 without needing the exhaustive checker for the lower bound. If a generalized permutation contains a quadruple, m<=4T-8; the same analysis gives m>=16 for any order-9 permutation, so T>=6. This analytically excludes quadruples at both Hall(9) fixed-direction minimum values 4,5. The exhaustive census of fixed pairs remains useful.

## 3. Even q: universal positive gap and hyperoval obstruction

**Theorem.** If q is even, either T=0, or
```
m >= 4 ceil((q+2)/4), T >= ceil((q+2)/4).
```
If a quadruple occurs, T>=ceil((q+2)/4)+2.

Proof. For nonempty O every point lies on an even number of O-lines. Fix one line ell in O; each of its q+1 points requires at least one other O-line, all distinct because another line meets ell only once. Thus m>=q+2. Combine divisibility by 4 and m<=4T (or m<=4T-8 for a quadruple). QED.

For fixed P,Q, T=0 iff U is a hyperoval through P,Q. Allowing P,Q to vary, the free-direction minimum on deletion of a line L is zero iff L is a secant of some hyperoval. In particular no deletion of a line in a projective plane without hyperovals can yield zero. Penttila–Royle–Simpson, *Hyperovals in the known projective planes of order 16*, JCD 4 (1996), 59–65, DOI 10.1002/(SICI)1520-6610(1996)4:1<59::AID-JCD6>3.0.CO;2-Z, computed that the four dual planes DSFP*, BBH2*, JOHN*, BBS4* contain no hyperovals. For every affine plane obtained by deleting a line in any of these four planes, Psi>=5 (and any permutation with a quadruple has >=7 triples). Their exact minima and Q3 remain open here. The underlying hyperoval nonexistence is prior work, not a new classification. Direct data downloads from Moorhouse's order-16 incidence files failed in the local network-disabled runtime; no computational order-16 minimum is claimed.

The odd-order result is independent of Desarguesian hypotheses. Blokhuis–Bruen's q+2 point-set bound (1988, Theorem 1.3) and Li's sharp permutation bound use PG(2,q), not an arbitrary finite plane. Further priority review for these incidence refinements remains needed.
