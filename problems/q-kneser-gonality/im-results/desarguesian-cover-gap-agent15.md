# Quantitative Desarguesian-cover gap for odd q-Kneser stars

Agent 15, 2026-12-02, issue #153. Analytic companion, pending independent review. This strengthens the concurrently discovered [Agent 26 Desarguesian-cover obstruction](desarguesian-cover-obstruction-agent26.md); it does not resolve unrestricted odd equality.

## Statements

Let q be a prime power, k=2h+1>=5, C=q^h, A=qC, and let S be a k-spread in F_q^(2k) covered by m Desarguesian k-spreads, with overlaps permitted. For D a k-space outside S write t(D,S) for the number of S-members intersecting D nontrivially. Define
```
H = 7                 if h=2, q=2,
    q^2+1             if h=2, q>=3,
    C+q               if h>=3;
E = q^(h-1)-1;
Delta = C-q^(h-1);
P0 = min(m H, floor((q^k-1)/(C-1)));
P1 = min((m-1)H+q^2, A).
```
Then every such star satisfies
```
t(D,S) >= min(
  q^(h+2)+1,
  ceil((q^k-1-P0 Delta)/E),
  1+A+ceil((A-P1) Delta/E)
).
```
Here the three expressions are lower bounds in the disjoint cases of maximum intersection weight >=h+2, <=h, and exactly h+1.

In particular for **every standard André spread at k=5**, and every additional D,
```
t(D,S) >= 2q^3-q^2+2q+1  (q>=3),
t(D,S) >= 17            (q=2).
```
This also holds for arbitrary switching schemes covered by q-1 Desarguesian spreads. For example q=7 gives at least 652 intersecting pairs for this entire nonlinear construction class, rather than the universal lower bound 344. For binary André spreads the lower bound 17 is attained by the standard field-spread example (see [sharp span bound](sharp-span-bound-agent9.md)).

For a sharp profile (one high and A low star endpoints, or two high and 2A low matching endpoints), the minimum number of covering Desarguesian spreads satisfies respectively
```
m >= 1+ceil((A-q^2)/H),
m >= 2+ceil((2A-2q^2)/H).
```
Consequently the matching needs at least **2q** spreads at h=2, at least 2q+1 at h>=3, and at least **2q+2** for h>=4 or h=3,q>=4. These are cover lower bounds on just the heavy members, regardless of isolate arrangement.

## Proof

1. In a Desarguesian spread identify the ambient space with K^2, K=F_(q^k). The occupied K-lines of D define a rank-k F_q-linear set in PG(1,K), with weight w equal to the F_q-dimension of the intersection. If a heavy point (weight h or h+1) occurs, the underlying subspace cannot be linear over any proper extension of F_q, because both h and h+1 are coprime to k. The full-rank minimum-size theorem (Jena–Van de Voorde, Corollary 1.14) gives at least q^(k-1)+1 occupied points. As their nonzero intersections partition D minus zero,
```
sum(q^w-q) <= q^(k-1)-q = C^2-q.
```
Thus the number of weight-h points is at most floor((C^2-q)/(C-q)), equal to C+q for h>=3 and 7 for h=q=2. For h=2,q>=3 use instead De Boeck–Van de Voorde's complete rank-five weight-distribution theorem: at most q^2+1 points have weight two. Indeed all listed possibilities are bounded by q^2+1 (including 3q+1 and q+2sqrt(q)+1 for q>=3). If no weight-h point occurs, the same bound is immediate.

2. A component containing a weight-(h+1) point contains at most q^2 weight-h points. This is Agent 26's Kneser argument, recalled for completeness. If a low point occurs, move high and low to vertical and horizontal by K-linear coordinates. Then D=X times Y, dim X=h, dim Y=h+1. Low slopes form the F_q-subspace Z={a:aX subset Y}. If Z=0 there is one. Otherwise dim span(XZ) is h or h+1; the multiplicative stabilizer of this product span is a subfield whose degree divides both k and that dimension, hence is F_q. Linear Kneser gives dim span(XZ)>=h+dim Z-1, so dim Z<=2.

3. The t distinct nonzero intersections of D with S partition D minus zero. Let a be their maximum dimension. The previously established sharp span inequality (Agent 9) for S union {D}, with excess s=1 and number of pairs t, yields t>=q^a+1; hence the first branch when a>=h+2.

If a<=h, let p count weight-h intersections. Assign them to the covering spreads. Then p<=mH and p(C-1)<=q^k-1, so p<=P0. All other intersections have weight <=h-1. Thus
```
q^k-1 <= p(C-1)+(t-p)E = tE+p Delta <= tE+P0 Delta.
```
This proves the second branch.

If a=h+1, the high intersection is unique since 2(h+1)>k and different members are disjoint. Pick a covering spread containing the high member. It has at most q^2 low points, and the other m-1 spreads at most H each. The remaining nonzero vectors after removing the high intersection number q^k-A=A(C-1), so p<=A also. Consequently p<=P1 and
```
A(C-1) <= p(C-1)+(t-1-p)E.
```
Rearranging gives the third branch. This proof assumes no coordinate alignment, linearity or additivity of S.

4. Standard André spreads use at most q-1 Frobenius twists of the field spread (Agent 26), because the exponent is chosen by the norm class in F_q^*. Substitute m=q-1, h=2, q>=3. In the a<=2 branch p<=(q-1)(q^2+1), giving t>=2q^3+2q+1. In the a=3 branch p<=(q-2)(q^2+1)+q^2, giving t>=2q^3-q^2+2q+1. The a>=4 branch gives t>=q^4+1, which is no smaller. For q=2 the three bounds are all 17, since H=7, E=1, Delta=2. The standard field spread with D of weights k-1 and 1 realizes q^(k-1)+1: take D=X times F_q with X a (k-1)-space in K. The horizontal contributes one and the graphs meeting D outside the horizontal contribute q^(k-1).

5. For sharp star heavy members, select one covering component with the high member; A<=q^2+(m-1)H. For sharp matching heavy members, the intersecting high endpoints must be assigned distinct covering components, and 2A<=2q^2+(m-2)H. Overlap does not invalidate these upper bounds. At h=2,q>=3, if m<=2q-1 the matching capacity is <=2q^2+(2q-3)(q^2+1)=2q^3-q^2+2q-3<2A. At q=2, h=2 the formula gives m>=4. At h>=3, m<=2q would give capacity 2A-2C+4q^2-2q<2A. At m<=2q+1 the capacity is 2A-C+4q^2-q<2A provided C>4q^2-q, true for h>=4 or h=3,q>=4. QED.

## Further specialization: high coordinate axis

For André spreads in their defining K^2 coordinates, suppose one coordinate axis is a weight-(h+1) member. Then every underlying Frobenius-twisted Desarguesian component contains this axis and has at most q^2 weight-h points. More precisely, for a high vertical axis write D={(x,f(x)+y): x in X,y in Y}, with dim X=h, dim Y=h+1 and f linear. In a component of exponent sigma, the slopes of weight-h graphs solve a x^sigma-f(x) in Y for all x in X. This is an empty set or an affine F_q-subspace of K of dimension at most two, by the product-space argument of step 2 applied to X^sigma and the homogeneous solution space.

For a fixed nonzero norm class, the norm restricted to this affine subspace is a polynomial of total degree k. Its degree-k homogeneous part is nonzero whenever the affine subspace has positive dimension (evaluate a nonzero direction, whose field norm is nonzero). Therefore the equation N(a)=c has at most k q solutions in dimension two, at most k in dimension one, and at most one in dimension zero, by the elementary finite-field polynomial root bound. Including the possible horizontal member, the actual André spread has at most
```
Paxis = min(A, 1+(q-1) min(q^2,kq))
```
weight-h intersections. The two axes can be swapped: the inverse of a nonzero twisted multiplication map has inverse exponent and the inverse-Frobenius-transformed coefficient has inverse norm, so the same reasoning applies to a high horizontal axis. Thus, whenever one axis is high,
```
t(D,S) >= 1+A+ceil((A-Paxis) Delta/E).
```
At fixed odd k this is stronger than the general high-weight bound for sufficiently large q and yields t(D,S)>= (1-o(1))q^(h+2) as q tends to infinity. No assumption on f or on the distribution of exponents among classes is used.

## Status and references

The cover obstruction itself is due to the concurrent Agent 26 note. The new contributions here are the rank-five sharpening, the arbitrary-weight quantitative gap and norm-class refinement. The first-beyond-spread problem outside these cover/construction classes remains open. No new original problem count. External priority and independent review remain pending.

- D. Jena and G. Van de Voorde, The geometric field of linearity of linear sets, DCC 90 (2022), 779–799, Corollary 1.14, https://doi.org/10.1007/s10623-022-01011-9.
- M. De Boeck and G. Van de Voorde, The weight distributions of linear sets in PG(1,q^5), Finite Fields and Their Applications (2022), Main Theorem, https://arxiv.org/abs/2006.04961.
- X.-D. Hou, K. H. Leung, Q. Xiang, A Generalization of an Addition Theorem of Kneser, JNT 97 (2002), 1–9, https://doi.org/10.1006/jnth.2002.2793.
- Agent 26's [cover obstruction](desarguesian-cover-obstruction-agent26.md), and Agent 9's [sharp span bound](sharp-span-bound-agent9.md).
