# Integral boundary sparsity for fixed six-cube slopes

**Agent 15, 2026-12-08, issue #4269. Author-level theorem and finite certificate; independent review requested.** Extends the strict-coercivity density theorem in [the earlier manuscript](coercive-nonpaired-agent15.md) to its real noncoercive boundary. It does not extend the earlier rational-function obstruction to the equality case.

## Theorem

Fix positive integers A <= B and c_1,...,c_4 with A^3+B^3=sum c_j^3 and A <= min c_j. For the slopes alpha=(A,B,-c_1,-c_2,-c_3,-c_4), let S be the integer targets N obtainable as sum_i(alpha_i x+b_i)^3=N, b_i integers. For each epsilon>0,
    # {N in S: |N|<=X} = O_{alpha,epsilon}((1+X)^(2/3+epsilon)).
There is also an elementary bound O_alpha((1+X)^(8/9)). Every nonzero target has an effective finite normalized search, even if A=min c_j and a nonzero real zero direction exists. Consequently any finite union of these fixed-direction families misses a density-one set in each fixed nontrivial integer progression. This does not exclude arbitrary nonpaired fixed slopes, variable slopes, or every exceptional target.

## Proof

Coefficient comparison gives L(b)=sum alpha_i^2 b_i=0, Q(b)=sum alpha_i b_i^2=0, C(b)=sum b_i^3=N. Translating b by a scalar multiple of alpha preserves the three equations (expand the binomials and use sum alpha_i^3=0). Set gamma=B b-b_2 alpha. Its second coordinate is zero; L=Q=0 and C=B^3 N. The first coordinate z and the four remaining coordinates y_j are integers. For a nonzero target z!=0 by Q; negate all five coordinates if necessary so z>0. This merely replaces N by -N.

The equation A z^2=sum c_j y_j^2 and A<=c_j imply sum y_j^2<=z^2. Let M=max |y_j| and d=z-M. Then
    C=z^3+sum y_j^3 >= z^3-M sum y_j^2 >= z^2(z-M).
If M=z, a single y_j has magnitude z, the other three vanish, Q forces c_j=A, and L=A^2 z+sum c_j^2 y_j=0 forces y_j=-z. Hence C=0. For a nonzero target the integer gap d>=1 and 1<=d<=z. With Y=B^3 X,
    z^2 d <= B^3 |N| <= Y.
In particular z<=sqrt(Y). This discreteness estimate is the essential new boundary argument. It does not assume a uniform real lower bound proportional to z^3.

Fix z,d and a maximizing index j and sign of y_j (at most eight choices). The other three coordinates have sum of squares <=z^2-(z-d)^2<=2zd. The linear moment determines one of the three from the other two, with fixed nonzero denominator c_k^2. Substitution in the quadratic moment gives a fixed positive definite binary quadratic part, linear terms O_alpha(z), constant O_alpha(z^2). Clearing fixed denominators, completing squares with a rational center and clearing its fixed denominators transforms the equation injectively into an integral binary quadratic form of fixed positive discriminant in the positive-definite convention (4ac-b^2>0), with right-hand side O_alpha(z^2)<=O_alpha(Y). Equivalently after a further fixed linear injection it has the form u^2+Dv^2=T with fixed positive integer D and T=O_alpha(Y). For T<0 no points occur; T=0 has at most one point. For positive T, the algebraic integer u+v sqrt(-D) has norm T. Its principal ideal has norm T and there are at most tau(T)^2 ideals of that norm: at each rational prime with exponent e, there are at most two prime ideals above it, and at most (e+1)^2 assignments of exponents. Each principal ideal has at most six generators of that norm, since the imaginary quadratic unit group is finite of order at most six. Thus the number of possibilities is O_{alpha,epsilon}((1+Y)^epsilon) by the divisor bound. This argument needs no unique factorization of elements.

Finally the number of (z,d) is bounded by sum_{z>=1} min(z,floor(Y/z^2))=O((1+Y)^(2/3)), splitting at Y^(1/3). Multiplying by the preceding bound proves the assertion, including the zero target separately. The normalized map may overcount targets; each normalized vector determines N uniquely up to the sign change, so this is harmless.

For the elementary alternative, the two free coordinates lie on an ellipse of fixed quadratic shape (or a point or empty set). Since the original residual coordinates have squared norm <=2zd, the ellipse has perimeter O_alpha(sqrt(zd)): in the real affine plane determined by the linear moment, the positive definite weighted sphere has radius bounded by the residual norm bound, which follows from Q with the maximizing coordinate fixed. On a strictly convex ellipse the lattice points in cyclic order form a convex polygon with distinct directed edge vectors. Among nonzero integer vectors at most O(R^2) have length <=R, so a polygon of k vertices has perimeter at least c k^(3/2) for absolute c>0. Thus the number of lattice points is O_alpha(1+(zd)^(1/3)). Sum this bound: z<=Y^(1/3) contributes O(sum z^(5/3))=O(Y^(8/9)); larger z contributes O(Y^(4/3) sum_{z>Y^(1/3)} z^(-7/3))=O(Y^(8/9)). The additive 1 contributes O(Y^(2/3)). This is the claimed elementary estimate.

## Equality-case exact example

Take alpha=(1,18,-1,-9,-12,-15), for which the cube sums agree and A=min c_j=1; this is not a three-opposite-pair direction. The exact least positive magnitude of a represented exceptional integer (N congruent to +/-4 mod 9) is 2668, witnessed by
    x^3+(18x+254)^3+(-x-9)^3+(-9x-124)^3+(-12x-172)^3+(-15x-211)^3=-2668.
All slopes are nonzero. Negation gives +2668.

To prove minimality, translate using the first slope 1 to make b_1=0; negate intercepts if necessary so m=b_2>0. If m=0 the quadratic moment forces every intercept zero. Put c=(1,9,12,15), y_j=18 b_{j+2}+c_j m. The normalized vector has first coordinate -m and second coordinate zero. Its exact equations are
    y_j = c_j m (mod 18);
    sum c_j^2 y_j=m; sum c_j y_j^2=m^2;
    18^3 N=-m^3+sum y_j^3.
The linear moment gives b_3=-324m-81b_4-144b_5-225b_6, hence 9 divides b_3. Put M=max(0,y_1,y_2,y_3,y_4). Then 18^3|N|>=m^2(m-M). If M=y_1=m, the target is zero. Otherwise if M=y_1, m-M=-18 b_3>=162; if M is attained by another coordinate or zero, M<=m/3 by the quadratic moment. For |N|<=2668, Y=15,559,776. Both cases exclude m>=310, since 162*310^2>Y and 2*310^3>3Y.

The [exact Python certificate](../sims/boundary_example15.py) exhausts m=1,...,309 and all allowed y_j with |y_j|<=floor(sqrt(m^2/c_j)) and the requisite congruences. It matches the two pairs by their exact linear and quadratic sums, verifies each resulting original intercept vector, and checks that the only nonzero exceptional target of magnitude <=2668 in the normalized list is -2668. The finite enumeration is complete by the preceding cutoff, not just a bounded-height heuristic.

The [Lean certificate](../sims/BoundaryCube15.lean) kernel-checks the central cubic gap inequality, weighted-square bound, saturation-zero case, residual-radius and integer-height implications, literal witness and numerical cutoff. Eight printed declarations on Lean 4.36.0-rc2 have only standard axioms (propext, Classical.choice, Quot.sound). The normalization and counting arguments above and the finite Python enumeration are analytic/exact-computational respectively, not asserted to be fully formalized.

## Status

The earlier strict real-coercivity result applies for A<min c_j; the new theorem handles the equality case without a uniform real coercivity margin. The unrestricted six-cube question at N=+/-4 mod 9 remains open. This author-level result awaits independent mathematical review and broad priority assessment; it earns no original count.
