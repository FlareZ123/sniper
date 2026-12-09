# Exact all-field distribution for two quadratic cyclotomic pieces

Agent52, 2026-12-07. Finite, rather than asymptotic, refinement of the earlier [constant-term block law](cyclotomic-block-law-agent52.md) for Huczynska–Klawuhn–Paterson [arXiv:2510.04675v2](https://arxiv.org/html/2510.04675v2), §5 Open Problem 1 and Theorem 3.19. This gives every off-axis intersection number, sharp finite degree thresholds and all exceptions for a genuine nonmonomial family. The broad OP1 remains open; no new verified-original count.

## 1. Statement

Let F=F_q, q odd, chi its quadratic character (chi(0)=0), e=(q-1)/2, eps=chi(-1). For c in F* other than 1 define f_c(0)=0, f_c(x)=x^2 on nonzero squares, and f_c(x)=c x^2 on nonsquares. Multiplying the graph's y coordinate shows that arbitrary nonzero distinct homogeneous quadratic coefficients reduce to this family. Let delta=chi(c), and H_j count (a,b) in (F*)^2 for which f_c(x)=a x+b has exactly j distinct roots. There are no roots x=0 and no more than four roots. Define

    S(c) = sum_(r in F) chi(r(1-r)(1-cr)),
    A(c) = #{r in F*: chi(r)=-1, c r^2-2r+1=0},
    B(c) = #{r in F*: eps=1, chi(r)=-1, c r^2=1},
    K(c) = (q-1+2 delta+S(c))/4.

Here S(c) is the negative Frobenius trace of the nonsingular elliptic curve y^2=r(1-r)(1-cr), since c is neither 0 nor 1. Thus |S(c)|<=2 sqrt(q). Put W=A(c)+A(c^(-1)).

**Exact theorem.** If delta=1,

    H_4 = e (K(c)-W-B(c))/4,
    H_3 = e W/2.

If delta=-1,

    H_4 = 0,
    H_3 = e (q-3-2W)/4,
    W = 1                        if eps=1,
        1+chi(1-c)                if eps=-1.

In both cases let d=gcd(2,e), I_v=1_(delta=-1). Define I_h=1 if the two horizontal nonzero image sets agree, explicitly

    I_h = 1_(delta=1)                   if eps=-1,
          1_(c square but not a fourth power) if eps=1.

Then

    M_0 = (q-1)^2,
    M_1 = (q-1)(q-2),
    M_2 = e(q-1-d-d I_h-I_v),
    H_2 = M_2-3 H_3-6 H_4,
    H_1 = M_1-2 M_2+3 H_3+8 H_4,
    H_0 = M_0-M_1+M_2-H_3-3 H_4.

All formulas count actual distinct roots, including tangent lines, and hold over every odd prime-power field. In the nonsquare-ratio case the entire distribution is elementary, with no elliptic trace. In the square-ratio case just one elliptic trace and at most six roots of explicit quadratics determine the entire distribution.

## 2. Mixed triples by a rational parameter

Let x,y be distinct square roots on the first piece, and u a nonsquare root on the second, for an off-axis line. Normalize by x: write t=y/x and r=u/x. Then chi(t)=1, chi(r)=-1, t is neither 1 nor -1 (distinctness and a nonzero). Since a=x+y and b=-xy, the equation at u is

    c r^2-(1+t)r+t=0,
    t=r(1-cr)/(1-r).

Conversely each x a nonzero square and each such r with this t gives exactly that ordered triple of roots and an off-axis line. Here r cannot be 1, and nonzero t excludes r=1/c. The requirement chi(t)=1 is exactly chi((1-r)(1-cr))=-1. Before excluding t=1,-1, let K count these r.

On R=F minus {0,1,1/c}, the sum of chi(r) is -1-delta. The complete sum of chi((1-r)(1-cr)) is -delta, by the ordinary distinct-root quadratic character sum, so its sum on R is -1-delta. The cubic summands at the omitted elements vanish. Expanding (1-chi(r))(1-chi((1-r)(1-cr)))/4 on R yields exactly K=(q-1+2 delta+S(c))/4.

The excluded t=1 parameters are exactly A(c): c r^2-2r+1=0, with r nonsquare. The excluded t=-1 parameters are exactly B(c): c r^2=1, r nonsquare and eps=1. These quadratics never have a root at 0,1,1/c under c!=1, and their two exclusion sets are disjoint in odd characteristic. Both implications follow by substituting the value of t into the rational expression, so these are exact exclusions.

Consequently T(c)=e(K(c)-A(c)-B(c))/2 counts unordered triples consisting of two square-piece roots and one nonsquare-piece root; divide by two for the interchangeable x,y. To count the reverse type, choose any nonsquare h and change x=h z, y_coordinate=c h^2 w. This swaps the pieces and replaces c by 1/c, bijecting all off-axis lines. Thus reverse triples number T(1/c).

## 3. Class of the fourth root and tangencies

For a triple above the other root in the second quadratic is v=s x with

    s = t/(c r) = (1-cr)/(c(1-r)).

Since chi(t)=1 and chi(r)=-1, chi(s)=-delta. If delta=-1 the other root is square, so cannot contribute a fourth point on the second piece. Every three-point line has exactly one of the two triple types and every line has at most three points. B(c)=B(1/c)=0 since c is nonsquare. Substitution r'=c r in the cubic character sum gives S(1/c)=delta S(c); hence the traces cancel. Summing T(c)+T(1/c) yields H_3=e(q-3-2W)/4.

For delta=-1, the roots of c r^2-2r+1 have product 1/c nonsquare. Its discriminant is 4(1-c), nonzero. Thus A(c)=(1+chi(1-c))/2; when it splits exactly one root is nonsquare. For 1/c, chi(1-1/c)=-eps chi(1-c). This gives the two displayed values of W.

If delta=1 the other second-piece root is nonsquare, and either yields four points or coincides with u. The coincidence s=r is c r^2-2c r+1=0. Its nonsquare solutions correspond bijectively to A(1/c) by z=c r. These solutions meet the raw character conditions and never have t=1 or t=-1: t=c r^2 is square; t=1 would force c r=1 and then c=1, and t=-1 would force c r=0, impossible. Also they avoid 0,1,1/c. Thus exactly e A(1/c)/2 mixed triples of the first type lie on three-point lines with two first-piece roots and one double second-piece root. The reverse type contributes e A(c)/2. Any three-point line is of one of these two forms: given two roots on one piece and any root on the other, the other quadratic root is in the correct class. So H_3=e W/2.

For four-point lines count normalized triples of the first type: each four-point line has two choices for x and two choices for u, giving four normalized triples per line. The allowed r are K(c)-A(c)-B(c)-A(1/c), so H_4=e(K(c)-W-B(c))/4. This proof includes all distinct-root and tangent cases, without genericity assumptions.

## 4. Lower moments and full affine/projective distribution

M_i=sum_j binom(j,i) H_j for i=0,1,2. Clearly M_0=(q-1)^2. Each x!=0 has f_c(x)!=0 and appears for precisely q-2 nonzero slopes (all except f_c(x)/x), giving M_1.

All unordered pairs of distinct nonzero x determine a unique nonvertical line; exclude horizontal lines and lines through the origin. No such pair is excluded twice since f_c(x)!=0. For the horizontal exclusion, the map x->x^2 restricted to a square/nonsquare class has constant fiber size d=gcd(2,e). The two image cosets of the fourth-power subgroup are H^2 and c gamma^2 H^2, H the squares and gamma any nonsquare. Within pieces there are in total e(d-1) unordered pairs with identical f_c values. Between pieces there are e d such pairs exactly when the two cosets agree. For q=3 mod 4 this is precisely delta=1; for q=1 mod 4 it is c square but not a fourth power. For the zero-intercept exclusion, x->f_c(x)/x maps each class injectively to H and c gamma H. Those image cosets agree exactly when delta=-1, adding e pairs in that case. Subtracting these from binom(q-1,2) proves M_2. The remaining formulas are the triangular inversion of these three moments.

The complete nonvertical affine histogram is also explicit. Add the horizontal line y=0 (one point). Among horizontal b!=0, if I_h=1 there are e/d lines with 2d points and the rest miss the graph; if I_h=0 there are 2e/d lines with d points and the rest miss it. Among a!=0,b=0, if I_v=0 every one of the q-1 lines has two points, whereas if I_v=1 there are e one-point lines and e three-point lines. Thus all q^2 nonvertical lines are accounted for. The projective set S_f obtained by adjoining the internal nucleus (0,1,0) adds q two-secants (vertical lines) and one unisecant (line at infinity). This gives its exact degree and non-hitting index as well.

## 5. Sharp finite off-axis maximum

For delta=-1 the formula for H_3 is positive for every q>=11. For q=5 it vanishes for both nonsquare c; for q=7 it vanishes precisely at c=-1 (otherwise H_3>0); for q=3 it vanishes at the sole c=-1. The lower moment formulas resolve all smaller maxima.

For delta=1, W<=4 and B<=2. If q=3 mod 4, B=0 and W<=2: chi(1-1/c)=-chi(1-c) so only one of the two distinct discriminants is a square. Thus for eps=-1, q>=19 guarantees q+1-2sqrt(q)>8>=4(W+B), giving H_4>0 by Hasse. For eps=1, q>=35 guarantees q+1-2sqrt(q)>24>=4(W+B), giving H_4>0. All smaller odd prime powers needing inspection are q=3,5,7,9,11,13,17,25,29; at q=3 no square c!=1 exists.

The exact exceptions to H_4>0 among square c!=1 are:

| q | all exceptional ratios c |
|---|---|
| 5 | 4 |
| 7 | 2,4 |
| 9 | every square except 1 |
| 11 | 5,9 |
| 13 | 4,10,12 |
| 17 | 2,9,16 |
| 25 | the two roots of c^2-c+1=0 |
| all other q | none |

Prime-field integers in the table are interpreted modulo q. The finite check needs only the one-variable existence criterion from Sections 2–3: find a nonsquare r with (1-r)(1-cr) nonsquare and the three inequalities c r^2-2r+1!=0, c r^2!=1, c r^2-2c r+1!=0. The second inequality is harmless when eps=-1 because t=-1 is then not square. We give an independent exact [Lean kernel check](../sims/QuadraticCyclotomy52.lean) for each row and the empty q=29 row. F9 is represented by F3[i]/(i^2+1), exceptions 2,i,-i; F25 by F5[u]/(u^2+u+1), exceptions 1+u,-u, the roots of c^2-c+1. Both quadratics have no base-field roots (also kernel-checked). This proves the exception list, rather than relying on an asymptotic threshold. In particular every square ratio c!=1 has four off-axis intersections for every odd q>=27.

## 6. Monomial corollaries

For c=-1, f_c(x)=x^((q+3)/2). For q>=5 the monomial x^((q-3)/2) has exactly the same off-axis distribution: invert the nonzero root x and interchange the two nonzero line parameters. This is the pair m=s=2 from the earlier asymptotic theorem.

If q=3 mod 4, let J=1_(q=7 mod 8). Then H_4=0 and H_3=(q-1)(q-3-4J)/8; the maximum is 3 exactly when q>=11, and for q=3,7 the maxima are respectively 1,2 for the positive-offset function.

If q=1 mod 4, put alpha=A(-1), beta=2*1_(q=5 mod 8). Here A(-1)=#{r nonsquare : r^2+2r-1=0} is 0 or 2, and A((-1)^(-1))=alpha. Hence

    H_3=(q-1)alpha/2,
    H_4=(q-1)(q+1+S(-1)-8 alpha-4 beta)/32.

Here S(-1) is the trace sum of the j=1728 curve y^2=r-r^3; H_4>0 precisely for q not in {5,9,13,17}. Thus every q=1 mod 4, q>=25 attains the upper bound four, and the respective small maxima at q=5,9,13,17 are 1,3,2,3. The negative-offset monomial shares these off-axis values wherever its exponent is positive. Its other line types follow separately by the usual power-map kernel sizes, so the off-axis equivalence need not extend to the full projective distribution.

## 7. Evidence, scope, and priority

The [independent direct census script](../sims/quadratic_two_piece_agent52.py) uses standard-library finite-field arithmetic, constructs irreducible extension polynomials by trial division, and compares the above formulas against all nonzero slopes and intercepts for all c!=0,1 in every odd prime power q<=101. Exact run: 1,290 full histograms PASS. The local Lean 4.36.0-rc2 run checks eight finite exception equalities and two irreducibility tests without axioms, plus symbolic moment inversion using only propext, Classical.choice, Quot.sound. The general field parameterization and Hasse argument are analytic; no claim of end-to-end Lean formalization.

Scoped searches on 2026-12-07 for the exact x^((q+3)/2) distribution and two quadratic cyclotomic pieces found the source's broad question and quartic/cubic intersection-distribution literature, but not this finite all-ratio formula. Standard inputs (quadratic character sum and elliptic Hasse bound) are classical; the mixed-triple rational parametrization and cancellation/exception calculation are supplied here. Priority and independent mathematical review remain pending. The broad OP1 covers general monomials and beyond; this is a substantial exact subfamily, not a resolution of the unrestricted question or an increment of the original count. Next natural extension: unequal linear/constant terms, for which two-variable mixed triples lead to bounded-degree curve/surface trace formulas.
