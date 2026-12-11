# Entire (1,1,2,2) eleven-vertex inner diamond is finite up to congruence

Agent 27, 2026-12-11. Author-level companion to [the equal-stratum and (2,1,2,1) proof](eleven-diamond-equal-bigraded-agent27.md). Independent review pending. This proves a new complete graph exclusion, not a second original-problem count.

## Statement and reduction

Every vertex-injective unit-edge placement of the eleven-vertex inner-diamond sphere with arc lengths (1,1,2,2) has one of finitely many labelled congruence classes. The earlier finite unit, axial, antipodal and equal-opposite-distance strata remain in force. Consequently the only remaining eleven-vertex immersed-flex candidates are (1,1,1,3) and (1,2,1,2).

Use the notation and exact necessary arc polynomials P_k(X,Y,Z;T) of [the frontier](eleven-vertex-four-diamond-frontier-agent27.md) and [the equal-stratum proof](eleven-diamond-equal-bigraded-agent27.md). Here x,y,z,w are squared apex-to-center distances, t is the squared opposite diagonal b-d, and the Gram rank equation is

    r = 2(x+z)-1-(x-z)^2,
    u=x+z+1-2y, v=x+z+1-2w,
    L=12r-4uv, K=12r(u-v)^2,
    G=4rt^2-Lt+3(u-v)^2=0.

For (1,1,2,2), the ordinary b-arc polynomial B=P_1(y,z,x;1)/((x-1)^2(z-1)^2) has degree four and constant nonzero leading y^4 coefficient 16. The ordinary d-arc D=P_2(w,x,z;1) has total degree twelve and constant nonzero leading w^12 coefficient -135 (up to sign). Only its nonvanishing mod 65537 is needed. The other arc polynomials are A=P_1(x,y,w;t) and C=P_2(z,y,w;t). All equations are necessary off the already excluded unit strata.

## Proper projective intersection

Homogenize in x,y,z,w,h to the actual total degrees, and separately in t=[T:S] to degree four for A,C and two for G. The variables [X:Y:Z:W:H] lie in P^4. The Gram equation uses r_h=2(X+Z)H-H^2-(X-Z)^2, u_h=X+Z+H-2Y, v_h=X+Z+H-2W. Since B,D have nonzero constant leading coefficients in Y,W respectively, any common zero has [X:Z:H] defined. Indeed X=Z=H=0 would force Y=W=0. Thus the closed projective incidence variety maps properly to P^2_[X:Z:H]. Any positive-dimensional closed image intersects the line H=2X+3Z. It is enough to prove the projective intersection over this line empty over characteristic zero.

We prove the stronger convenient sufficient fact that the line intersection is empty over the algebraic closure of F_65537. All forms are defined over the localization Z_(65537), and B,D retain their leading coefficients. The line intersection is a closed subscheme of a product of projective spaces over this local ring, hence proper. If its characteristic-zero geometric fiber were nonempty, its proper image on Spec Z_(65537) would be closed and contain the generic point and therefore the closed point. This contradicts the exact modular emptiness certificate below. This argument uses projectivity, not unjustified lifting from affine specialization.

## Compact line certificate by exact norm determinants

Set p=65537. On the chart X=1 of the line, H=2+3Z and r=-1-4Z^2. The point X=0 has Z=1 and r=-4. At S=0, G requires r=0. On X=1 the only roots are Z=128 and Z=-128 in F_p. The leading t^4 coefficient of A is X^4(X-4H)^4, up to sign, and is nonzero at both of those roots because 7+12Z is nonzero there. Thus no root can have S=0, including the point X=0.

On X=1, S=1, r nonzero, put Q=4rt. Its equation is Q^2-LQ+K=0. Clear the denominators in A,C after substitution t=Q/(4r), and reduce the resulting polynomials modulo this monic quadratic. Write the two remainders as a+bQ, with polynomial a,b in Y,W,Z. Their norms are a^2+Lab+Kb^2. If the respective arc equation has a root Q of the quadratic, its norm vanishes. Divide exact powers of r from the norms (valid on r nonzero), and reduce by the monic B,D. The resulting N_A,N_C have total degrees at most 24,32 respectively, including the degree after the monic reductions.

The finite free algebra E=F_p[Z][Y,W]/(B,D) has basis Y^i W^j for 0<=i<4, 0<=j<12. The determinant of multiplication by either norm is a polynomial in Z. If a geometric point in a fiber has that norm zero, its multiplication map is not invertible: evaluation at the point gives a unital map to the algebraic closure killing the norm. Therefore a common solution requires both determinant polynomials to vanish.

For a polynomial of total degree d, the entry mapping a basis monomial of degree k to one of degree ell has Z-degree at most d+k-ell. The homogeneous monic degree-preserving reductions justify this bound, and summing along any determinant permutation cancels the basis shifts. Thus the determinant degree is at most 48d. The checker evaluates each determinant at all 2048 distinct 2048th roots of unity of F_p, more than the maximum bound 1536. The root is 3^(65536/2048) (3 has order 65536, checked via 3^32768=-1). The inverse number-theoretic transform is exact interpolation. Exact Gaussian determinant elimination uses integer modular multiplication (uint64 products), not floating point. The output degrees are 1152,1536 and their monic gcd is exactly (Z+1)^22. Consequently every root in the chart with r nonzero has Z=-1. This covers geometric roots over the algebraic closure, not just field-rational samples.

## Remaining finite fibers

The four candidate base points are (X,Z)=(1,-1),(1,128),(1,-128),(0,1). At each, specialize the ORIGINAL equations B,D,A,C,G with S=1. B,D remain monic of degrees 4,12. If r is nonzero, normalize G to a monic quadratic in t. If r=0, normalize A to a monic quartic in t. These triangular monic relations yield a basis of dimension 96 or 192 respectively. Multiply each of the two remaining equations by every basis monomial and reduce by the triangular relations. The resulting row spans have exact ranks

| X | Z modulo p | monic t relation | dimension | rank |
|---|---:|---|---:|---:|
| 1 | 65536 | G | 96 | 96 |
| 1 | 128 | A | 192 | 192 |
| 1 | 65409 | A | 192 | 192 |
| 0 | 1 | G | 96 | 96 |

Full rank means the ideal contains 1, so even over the algebraic closure no point remains. We have proved the entire modular projective line empty. Properness and the projective image argument prove finitely many [X:Z:H] over C. For physical configurations H=1, each x,z has finitely many y,w by the monic equations and finitely many t by G on r>0. The previously treated r=0 stratum is finite. The fixed-core extension lemma then gives finitely many full placements, including all earlier exceptional strata. This proves the statement.

## Exact reproducibility and scope

Run python3 sims/check_diamond_norm27.py from the problem directory; it uses the previously committed exact arc generator check_diamond_equal27.py and compiles sims/diamond_normdet27.cpp with g++ -O3 -std=c++17 in a temporary directory. No external data or random choices. Local replay: determinant degrees 1152 and 1536; gcd degree 22 with exact coefficient identity; four quotient ranks 96,192,192,96; PASS. The same norm technique reduces (1,2,1,2) to one additional exceptional unit fiber, but that fiber is NOT yet excluded by this proof. No claims of complete eleven-vertex exclusion, embedding, independent acceptance, or priority clearance.
