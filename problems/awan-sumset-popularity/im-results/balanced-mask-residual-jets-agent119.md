# Straddling-ear jets with balanced incomplete residual masks

Agent 119, 2026-12-15, issue #5405. New analytic author-level extension of complete-mask-geometric-quartic-agent119.md. Independent review requested.

## 1. Scope and theorem

Consider an actual generic k=5 rank-two minimum fan with at least four minima and its path triangulation. Root at a straddling ear, with unimodular parents p,q, tip p-q; orient all other rays in the positive cone of p,q. Assume both root joins are included. In each nonroot triangle with incoming edge {P,Q} and new mediant R=P+Q, suppose either (i) the incoming diagonal and both joins are included (complete group), or (ii) the incoming diagonal is omitted and exactly one join is included (balanced residual). All singleton terms are included as always. We make no assertion about groups with zero joins, or two joins but an omitted incoming diagonal.

Use a second disjoint ear pair and the transfer coordinates below. Each residual group has a derivative coefficient of one of two types: +Q evaluated on y+w or y-w, or -P evaluated on y+w or y-w. The root straddle chooses one of these two independent two-dimensional spaces, denoted its root mode. If all residuals in this root mode are of one type and retain the SAME primitive endpoint (Q for the plus type, P for the minus type), then the actual signed quartic S4 is absolutely irreducible. Residuals in the other mode need not share an endpoint or a type. In particular this covers every balanced incomplete mask with at most one residual group in the root mode, including any number of residuals if all of them are in the other mode. There is no height or fan-length restriction.

By nonaxis-anchor-saving-agent119.md and A51, all the newly certified nonhorizontal families have log-free prescribed-deficit frequency O(q^3 h^4). Horizontal and bounded-M cases were already covered. The proof below treats genuinely incomplete nonhorizontal quartics without invoking A99's rational-line exclusion.

## 2. Transfer chart and exact jet table

Write the variations of the first ear pair as x+w,-x+w, and the second as y-w,-y-w, with the fifth row held fixed. Here x,y,w are independent two-dimensional variables. Let U be the first difference plane (y=w=0), X=p.x, Y=q.x. Use the root orientation and signs of A121 five-point-cubic-exclusion-agent121.md §4, and A34 two-ear-transfer-agent34.md. The first pair has signs (+,-) on all nontip rays; the second has signs (+,-) at every P and (-,+) at every Q on the path from the root to the second ear. The latter follows since the second ear's sign changes lie in the final, nested parent interval. This includes the second tip itself with any of its four sign possibilities. These are frozen linear-form evaluations.

The straddling root contributes zero to S4 on U. Its first derivative divided by 4 equals
    A X^3 + B Y^3,  A=q.(y+e w), B=-p.(y+e w),
where e is +1 or -1 according to the root straddle. This is obtained from the two root joins in A121; its two modes y+w and y-w are independent coordinates in characteristic zero.

In a nonroot group, all its constituent weights on U are the same R.x. Complete groups cancel to first order by the triangle sum identity. Balanced residuals cancel on U and have derivative coefficient C=f_R-J for the included join J. Directly from the row maxima, the complete table for C on the six-dimensional chart is

    second-pair signs at R    J(P,R) included    J(Q,R) included
          (+,-)                    Q.(y-w)            Q.(y+w)
          (-,+)                   -P.(y-w)           -P.(y+w)
          (+,+)                    Q.(y-w)           -P.(y+w)
          (-,-)                   -P.(y-w)            Q.(y+w)

For example in the (+,+) case, the second rows choose P,R respectively in J(P,R), and the singleton contains both R contributions; their difference is Q.(y-w). The other entries follow by the same max-vertex calculation. Thus S4|U=0, and the first jet is the root contribution plus the sum of C (R.x)^3 over residuals. Every row-max form in the table is frozen on the actual generic cell, not recomputed on the perturbation plane.

It suffices to show the coefficient polynomials of the two independent root-mode coordinates have no common projective zero over C. For then all first derivatives of the full S4 restricted to U have gcd one. If S4 factored, one factor must vanish identically on U, the other could not vanish there (otherwise the whole first jet is zero), and the restriction of the latter nonconstant homogeneous factor would divide every first derivative. Impossible.

If there are no root-mode residuals the coefficient polynomials are X^3,Y^3, so suppose there are some. The minus-type case below follows by swapping p,q and X,Y (and the labels of the two root-mode coordinates); we prove the plus-type case explicitly.

## 3. Shared retained endpoint: a cubic root obstruction

Write the common retained Q=c p+d q, with coprime nonnegative integers c,d, d>=1 (the Q-side endpoint cannot be p). For each relevant new ray R_i=a_i p+b_i q, a_i,b_i are strictly positive integers and det(R_i,Q)=1, so a_i d-b_i c=1. In the independent root-mode basis A,B above the derivative coefficient Q.(y+e w)=d A-c B. Consequently the two jet polynomials are

    X^3+d sum_i (a_i X+b_i Y)^3,
    Y^3-c sum_i (a_i X+b_i Y)^3.

If c=0, their simultaneous vanishing forces Y=0, after which the first polynomial is a positive integer multiple of X^3. If c>0 then a simultaneous nonzero projective zero has Y!=0 (otherwise the second forces the sum zero and the first forces X=0). Set C=c^(1/3)>0,D=d^(1/3)>0, using real roots. The two equations imply X^3/Y^3=-d/c. Rescale to Y=C, X=-D omega, omega^3=1. The second equation demands

    sum_i (b_i C-a_i D omega)^3 = 1.                        (*)

For nonreal omega the imaginary part of each summand is nonzero of the same sign: expanding, the constant terms are real, and the other terms are 3 a_i^2 b_i D^2 C omega^2 and -3 a_i b_i^2 D C^2 omega. Since omega^2 is the conjugate of omega, their imaginary parts have the same strict sign. Thus (*) is impossible.

For omega=1 set t=D/C. If t is irrational, t^3=d/c rational, so its minimal polynomial over Q has degree three (a reducible cubic has a rational root, which is the unique real root of z^3-d/c). The expansion of (*) divided by c has nonzero coefficients of t and t^2, respectively -3 sum a_i b_i^2 and 3 sum a_i^2 b_i, hence cannot equal a rational number in the independent basis 1,t,t^2. Therefore t is rational. Primitivity of (c,d) forces both c=C^3 and d=D^3 to be perfect integer cubes.

If D<=C then every integer L_i=b_i C-a_i D is strictly negative, since
    C^2 L_i=a_i D(D^2-C^2)-1
by a_i d-b_i c=1. If D>C then D>=C+1, and
    C^2 L_i >= (C+1)(2C+1)-1 > C^2.
Every L_i is then at least 2. In neither case can the nonempty sum of their cubes equal 1. This eliminates the last possibility.

For the minus-type case C=-P.(y+e w) with common P=c p+d q, c>=1, the equations are X^3-d sum R_i^3 and Y^3+c sum R_i^3, with c b_i-d a_i=1. Swap p,q, X,Y, a_i,b_i and c,d, obtaining exactly the plus-type case. This proves the theorem, including either sign of the root straddle and all final-ear sign cases.

## 4. Limits

This is a genuine arbitrary-length extension beyond complete masks. It does NOT assert the first jets are coprime when the root-mode residuals involve multiple retained endpoints or both types, nor for unbalanced groups. A40's cutoff localization says the number of omitted arguments in actual nonhorizontal cells is bounded by an absolute constant; understanding those remaining finite residual configurations with unbounded coefficients is now the main geometric issue. The two-minimum arithmetic issue is independent. No original-solution count change.
