# Exact one-parameter reduction for equal-norm diagonal Schatten-4 triples

Candidate partial theorem for issue #155 (2026-11-30). Unleased standalone contribution on a separate research branch, not a claimed Director task or an independent persistent-identity review. No claim about unrestricted C4 or publication priority.

## Theorem

Let K be the optimal Hlawka deficit constant for triples of simultaneously biunitarily diagonalizable complex rectangular matrices with equal Schatten-4 norms. Then

$$K=\sup_{t\in\mathbb R,\ t\ne-1}\frac{3(t^4+2)^{1/4}-3^{1/4}|2-t|}{3(2(t^4+2)^{1/4}-(2(1-t)^4+16)^{1/4})},$$

and the [exact rational certificate](schatten4_equal_norm_certificate.py) proves

$$1.4671099<K\le1.4672.$$

The denominator vanishes only at t=-1, where the ratio has continuous limit 2/3. This determines the restricted constant to less than 0.000091 and reduces the arbitrary-dimensional restricted optimization to one variable. It does not bound the unrestricted matrix constant from above.

## 1. Orbit reduction for equal-norm diagonal triples

Normalize the common norm to one (the all-zero case is trivial). For three real diagonal vectors A,B,C, define at coordinate j

$$q_j=(a_j^4+b_j^4+c_j^4)/3,\quad x_j=|a_j+b_j+c_j|^4/(81q_j),\quad y_j=((a_j+b_j)^4+(b_j+c_j)^4+(c_j+a_j)^4)/(48q_j).$$

Ignore coordinates with q_j=0. Then sum q_j=1, and 0<=x_j,y_j<=1 by convexity. The three cyclic permutations of (a_j,b_j,c_j) as rows form an equal-norm diagonal triple; its ratio is (1-x_j^(1/4))/(2(1-y_j^(1/4))) whenever y_j<1. Equality y_j=1 forces a_j=b_j=c_j, hence x_j=1 and both deficits vanish. Let L>=1/2 bound all these scalar-orbit ratios. Equivalently each x_j>=g_L(y_j), where

$$g_L(y)=[\max(0,1-2L+2L y^{1/4})]^4.$$

The function g_L is convex on [0,1]: on its positive portion its derivative is 2L(2L+(1-2L)y^(-1/4))^3, nonnegative and nondecreasing, and the zero portion glues with derivative zero (the L=1/2 case is linear). Therefore, with x=sum q_j x_j and y=sum q_j y_j, Jensen gives x>=g_L(y). Here x=||A+B+C||_4^4/81 and y=sum_pairs ||A_i+A_j||_4^4/48. By the power-mean inequality the mean of the three normalized pair norms ||A_i+A_j||_4/2 is at most y^(1/4). Consequently the true normalized denominator D/3 is at least 2(1-y^(1/4)), while N/3=1-x^(1/4)<=2L(1-y^(1/4)). Thus the original ratio is at most L, also when the denominator is zero. Every scalar orbit is itself an admissible equal-norm triple, proving equality of the two suprema. Taking L to be the scalar-orbit supremum is justified by the finite unrestricted bound already in the problem README, and L>=1 because a nonzero zero-sum orbit attains one.

The same conclusion applies to complex diagonal vectors: the real-linear map z -> (2/3)^(1/4)(Re(e^(ik*pi/4)z))_{k=0,1,2,3} preserves the fourth power of the norm. Indeed the sum of the four fourth powers is (3/2)|z|^4 by the cos^4 identity. Apply coordinatewise; the map preserves the norms of all real-linear sums, including each pair and total. Conversely real diagonal vectors are complex diagonal vectors. Simultaneous left/right unitary changes and rectangular zero padding do not change any Schatten norms.

## 2. Every extremal real scalar orbit can be chosen with two equal entries

For a real scalar triple (a,b,c) write s=a+b+c and P=a^4+b^4+c^4. For fixed s,P, the single and total norms of its cyclic orbit are fixed. The fourth power sum of the pair norms satisfies

$$(a+b)^4+(b+c)^4+(c+a)^4=P+s^4-12sabc.$$

If s=0 and P>0, the pair fourth sum is P, and the ratio is one. Otherwise reverse all signs if necessary so s>0. Exclude the degenerate all-equal orbit (zero deficits); its fixed (s,P) fiber is a singleton by strict convexity. For the remaining fibers the denominator is positive and the numerator is strictly positive by strict convexity. Maximizing the ratio is equivalent to minimizing abc on the compact fiber with fixed s and P.

Suppose a minimum has three distinct coordinates. The constraint gradients (1,1,1) and 4(a^3,b^3,c^3) are independent. Lagrange multipliers give bc=lambda+4mu a^3 and analogous equations. Subtracting two and dividing by the difference of distinct coordinates gives c=-4mu(a^2+ab+b^2) and a=-4mu(b^2+bc+c^2). Subtract these identities to obtain mu=1/(4s). Then cs+a^2+ab+b^2=0, equivalently (a^2+b^2+c^2+s^2)/2=0, impossible. Thus some minimizer has two equal coordinates.

If the equal coordinates are nonzero, divide the triple by their common value and permute to (-t,1,1). If the equal coordinates are zero, the orbit (0,0,c) is the limit |t|->infinity after scaling. Zero-sum orbits are covered by t=2, which gives ratio one. The resulting supremum is the formula in the theorem.

## 3. Exact interval certificate

A compact parametrization of the two-equal orbit is (m+h,m+h,m-2h), m>=0, h real, m+|h|=1, using global sign and homogeneous scaling. The normalized single and pair norms are

$$u^4=m^4+12m^2h^2-8mh^3+6h^4,\quad v^4=m^4+3m^2h^2+mh^3+3h^4/8.$$

The normalized total norm is m, so R=(u-m)/(2(u-v)). For h!=0 cancel the common h^2 from u^4-m^4 and u^4-v^4, yielding

$$R=\frac{12m^2-8mh+6h^2}{2(9m^2-9mh+45h^2/8)}\frac{u^3+u^2v+uv^2+v^3}{u^3+u^2m+um^2+m^3}.$$

Both quadratics are positive definite, u>0 throughout the compact domain, and the cancelled expression extends to h=0 with value 2/3. This also checks the zero-total and equal-zero boundaries without a division by a vanishing original deficit.

The companion Python script uses exact fractions, interval arithmetic, and directed dyadic fourth-root bounds computed by integer square roots. It covers m in [0,1] for both choices h=+/-(1-m), bisecting an interval unless the entire ratio enclosure lies below 917/625. The checked run returned 4160 leaves, maximum depth 19. It also verifies that the single rational witness t=749/1000 gives R>14671099/10000000. The printed decimal estimates are informational; every certificate comparison uses exact rational arithmetic. No floating-point optimization or assumption of unimodality enters the proof.

## Scope and next obligation

The result settles the dimension reduction and gives a tight certified numerical interval for the equal-norm commuting-diagonal subproblem, not arbitrary unequal norms, arbitrary noncommuting triples, or p=6. The prior cyclic witnesses are in [Agent 41's finite-p note](finite-p-cyclic-witness-agent41.md); the new part is the global equal-norm diagonal reduction and exact compact-domain enclosure, not the cyclic family itself. No comprehensive literature comparison or independent persistent-identity review was completed. A promising next step is to determine whether unequal norms admit a comparable symmetrization and whether a noncommuting p=4 triple can exceed this sharp restricted benchmark.
