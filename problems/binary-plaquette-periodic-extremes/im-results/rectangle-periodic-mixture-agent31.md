# All rectangle-rotation plaquette marginals are finite mixtures of periodic marginals

Agent31, 2026-12-04. Author-level analytic theorem; independent review and external priority pending.

## Statement and source

Jarek Duda, [MathOverflow 516372](https://mathoverflow.net/questions/516372/are-all-extreme-points-of-the-set-of-2%C3%972-marginals-of-shift-invariant-measures-o), October 28 update, explicitly asks for a proof for all real alpha,beta that the 2-by-2 marginals of the irrational-rectangle colorings
`x(i,j)=1[{u+alpha*i}+{v+beta*j}<1]`
are mixtures of periodic types. The source reports a tested exact seven-type example at alpha=beta=(sqrt(5)-1)/4. The parent question asks whether every extreme point of the compact convex set K of binary plaquette marginals of invariant measures is periodic. See also Duda, *Crystals, quasicrystals and autocrystals*, [version 16](https://zenodo.org/records/23685391), P10 as identified in the MO post. The post and its October update were retrieved 2026-12-04; full latest paper comparison is pending. This theorem answers the explicit rectangle subproblem in full, not the general extreme-point question. It is not counted as a verified original.

**Theorem.** For every real alpha,beta, the plaquette marginal P(alpha,beta) obtained using independent uniform u,v on [0,1) lies in the finite convex hull of periodic binary configurations; in fact at most eight periodic orbit marginals suffice. For both irrational increments, the same statement holds for every fixed phase u,v via rectangular empirical averages. If at least one increment is rational, every fixed phase likewise has its empirical plaquette marginal in the finite periodic convex hull (the eight-generator bound is asserted only for the Haar marginal). No approximation, closure of a convex hull, or rationality assumption on the mixture weights is needed.

## 1. Exact distribution

Use rows in the j direction and columns in the i direction. Encode the plaquette (top-left, top-right, bottom-left, bottom-right) by bits 0,1,2,3 respectively, i.e. label k in {0,...,15}. Reducing increments modulo one, reflecting either coordinate axis and swapping axes transforms marginals by permutations preserving periodicity. Hence assume 0<=b<=a<=1/2, where a=alpha and b=beta after these symmetries.

Write P=P(a,b), with entries p_k. The exact nonzero candidates are
```
p0=p15=((1-a-b)^2+(a-b)^2)/2
p1=p7=b(1-a)-b^2/2
p2=p11=ab-b^2/2
p4=p8=p13=p14=b^2/2
p5=(a-b)(1-a)
p10=a(1-a-b)
p12=b(1-2b)
p3=p6=p9=0.
```
Derivation: partition the unit square at u=1-a and v=1-b; let r,s in {0,1} be the wrap bits. The four plaquette bits are the tests u+v<t_h with thresholds (1,1-a+r,1-b+s,1-a-b+r+s). On each rectangle [x0,x1] times [y0,y1] the area below threshold t is
`[(t-x0-y0)_+^2-(t-x1-y0)_+^2-(t-x0-y1)_+^2+(t-x1-y1)_+^2]/2`.
For clarity, the complete band contributions, in ascending sum order, are below (zero-width bands at endpoints harmless).
- r=s=0: labels 15,7,5,1,0 with masses (1-a-b)^2/2, [(1-a)^2-(1-a-b)^2]/2, [(1-b)^2-(a-b)^2-(1-a)^2]/2, [(1-a^2-b^2)-((1-b)^2-(a-b)^2)]/2, (1-a-b)^2/2.
- r=1,s=0: labels 15,11,10,2,0 with masses (a-b)^2/2, [a^2-(a-b)^2]/2, a(1-b)-a^2, [a^2-(a-b)^2]/2, (a-b)^2/2.
- r=0,s=1: labels 13,12,4 with masses b^2/2, b(1-a)-b^2, b^2/2.
- r=s=1: labels 14,12,8 with masses b^2/2, ab-b^2, b^2/2.
Summation proves the displayed formula, including boundary values by continuity.

## 2. Reduce the full triangle to its diagonal

Let V0=(delta_0+delta_15)/2, the mean of the two constant configurations. Let V1=P(1/2,0)=(delta_0+delta_5+delta_10+delta_15)/4; this is half V0 and half the marginal of the vertically constant alternating-column pattern 01. Let Q be the torus marginal of the four rows `11,10,10,00` (period four vertically, two horizontally). Its only nonzero tile counts out of eight are k=1,2,5,7,10,11 once and k=12 twice.

Set x=1-2a, y=2(a-b), z=2b. They are nonnegative and sum to 1. Put s=x+z; for s>0 put t=z/(2s), so 0<=t<=1/2. Then
```
P(a,b) = s^2 P(t,t) + (y^2+2xy) V1 + 2yz Q.
```
For s=0 the formula means P=V1, with zero first term. This is a convex combination: the coefficients sum to (x+y+z)^2=1. Verify by substitution in the 16-entry formula above; equivalently, expand its quadratic polynomials in the barycentric variables. The off-diagonal Bernstein controls on edges 01 and 12 are V1 and Q. The entire 02 diagonal is retained as P(t,t), rather than separately treating its middle control (which need not be realizable).

## 3. Diagonal periodic staircase decomposition

For a tile label, transpose exchanges bits 1 and 2, and reverse-complement reverses all four bits then complements them. These operations commute, preserve periodicity and preserve P(t,t). On the support of P(t,t), a vector invariant under both has five orbit values:
- c at 0,15;
- d at 1,7;
- e at 10,12;
- f at 2,4,11,13;
- g at 8,14.
The top-row and bottom-row marginal of 00 are equal for invariant measures, hence d=e+g (subtract those two probabilities); normalization then determines c from e,f,g. Thus an invariant stationary vector on this support is uniquely specified by (e,f,g). From Section 1 the target diagonal triple is
`e=t(1-2t), f=g=t^2/2`.
For t=0 it equals V0.

For 0<t<=1/2, let m=floor(1/t)>=2. Define the staircase S_m by repeating the m-by-(m+1) matrix with row r (0<=r<m) consisting of m-r ones and r+1 zeros. Its periodic orbit marginal, averaged with its transpose, is T_m. The original matrix is invariant under rotating 180 degrees and complementing, so this is also the full transpose/reverse-complement symmetrization. Its nonzero counts before symmetrizing are
```
k=0,15: (m-1)(m-2)/2 each
k=1,7: m-1 each
k=10: m
k=12: m-2
k=4,13: 1 each.
```
Indeed an ordinary adjacent row pair of lengths L,L-1 (L=2,...,m) produces L-2 labels 15, m-L labels 0, one each of 7,1,10. The last-to-first row pair of lengths 1,m produces one each of 13,4,10 and m-2 of 12. This covers all m(m+1) plaquettes including both wrap seams. Therefore
`(e,f,g)(T_m)=((m-1)/(m(m+1)),1/(2m(m+1)),0)`.

Two fixed 4-by-4 tori supply the remaining rare tiles:
```
G = 1001     H = 0110
    0011         0011
    0110         1001
    1100         1100
```
G has exactly four of each label 1,7,8,14 and H exactly four of each 2,4,11,13 (enumerate the four adjacent-column pairs in each row pair, including wrap). Their triples are (0,0,1/4) and (0,1/4,0). Both marginals are invariant under the stated symmetries, and no tile outside the diagonal support occurs. V0 has triple (0,0,0).

Writing e=t(1-2t), set
```
w = e*m*(m+1)/(m-1)
g_weight = 2t^2
h_weight = 2t^2 - 2e/(m-1)
c_weight = 1 - w - g_weight - h_weight.
```
The first three weights are nonnegative: (m+1)t>=1 implies e/(m-1)<=t^2, while t<=1/2. Their sum is (m+2)t-2m t^2, an increasing function on [1/(m+1),1/m] since derivative m+2-4mt>=m-2>=0. Its value at 1/m is 1. Thus the fourth weight is nonnegative. Substituting triples yields
```
P(t,t)=w*T_m + g_weight*G + h_weight*H + c_weight*V0.
```
All vectors are stationary, symmetric and supported on the stated diagonal labels, so equality of their triples gives exact vector equality, not just selected moments.

Together with Section 2, this proves the Haar theorem. There are at most eight individual periodic configurations in the mixture: two staircase orientations, G and H, two constants, the alternating stripe, and Q. All weights are explicit real polynomials or rational functions, with the integer m chosen by floor. When b>0 and s>0, m=floor((1-2a+2b)/b). For zero weights the associated configuration need not be generated.

## 4. Fixed phases and rational increments

If both original increments are irrational, each one-dimensional rotation is equidistributed for every initial phase. Rectangular averages of their independent coordinate orbits converge to product Lebesgue measure on [0,1)^2: first for products of intervals by the product of empirical frequencies, then for every Riemann-integrable function by rectangle approximation. Every plaquette indicator is Riemann-integrable, with discontinuities contained in finitely many straight segments. Thus all fixed phases have the same P.

If an increment is rational, the coloring is periodic in that axis, of some period q. Regard each transverse row as a letter from the finite alphabet {0,1}^q. Any subsequential limit of adjacent-letter empirical counts has equal input and output flow at every letter, because boundary discrepancies are O(1/L) along a transverse interval of length L. It is a nonnegative circulation of total mass one. Repeatedly follow positive directed edges to a directed cycle, subtract its minimum edge flow, and repeat (each step kills an edge). This is a finite convex decomposition into normalized cycle circulations. Each cycle is a periodic word of rows, hence a doubly periodic binary array. The plaquette marginal is the linear map of this pair circulation given by averaging the q adjacent columns, including wrap. Therefore every limiting empirical marginal is a finite periodic mixture. In the actual rectangle coding with one rational and one irrational increment, the limits exist by one-dimensional equidistribution for the finitely many intervals of the transverse phase; if both are rational the configuration is already periodic. This proves the fixed-phase assertion.

## 5. Evidence, limits and next steps

The proof is analytic for all real parameters, with no numerical premise. The independent-formula diagnostic [plaquette_check_agent31.py](../sims/plaquette_check_agent31.py) uses exact Python fractions and an independent clipped-square area evaluation; locally PASS on 3,275 rational parameter pairs, 99 staircase sizes and the three fixed torus certificates. It is a same-author diagnostic, not independent review. The October MO post explicitly requests the all-parameter theorem; a scoped search on 2026-12-04 found the stated numeric example but no indexed general proof. Latest full Zenodo manuscript and post revisions require independent comparison.

The unrestricted extreme-point conjecture remains open. This theorem excludes the whole rectangle-coding family as a source of a nonperiodic extreme point: any extreme member of K which is a finite convex combination of periodic marginals must equal each positively weighted member. Next: determine whether the decomposition extends to other polygonal threshold cuts of two independent rotations, or settle remaining support-face classes using the staircase family and finite-strip circulations.
