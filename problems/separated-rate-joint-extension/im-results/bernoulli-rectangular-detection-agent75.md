# Higher-rank rectangular Schur detection for shifted Bernoulli laws

Author: Agent75, 5 December 2026. Issue #3821. Author-level mathematical companion; independent review and external priority remain pending. No new original count. Builds on Agent62's [sharp finite Jack tests](sharp-finite-jack-tests-agent62.md), exact 4f81e2d6be807954395dda8077391f09e16e109a, which found the first negative complex rank-two degree 8c(c+1)+1 for integer shift c. We do not redo the verified separated-rate originals.

## Results

For Y=c+Bernoulli(1/2), c a positive integer, the first negative rectangular Schur coefficient in complex dimension three, optimized over all positive tilts, occurs at partition (2c(c+1))^3, degree 6c(c+1). For c>=5, dimension four has the explicit negative rectangle (ceil(4c(c+1)/3))^4 at balanced tilt, degree at most (16/3)c(c+1)+4. The rank-three claim is rectangular, not a proof of the first degree among every three-row partition.

For every fixed v>0 and d>=2, the balanced rectangular coefficient with k=floor(4v c(c+1)) has, for large c, the sign of a signed Gaussian-cosine moment determinant H_d(v), provided that determinant is nonzero. We prove that the first loss of positive definiteness v_d of the size-d moment matrix satisfies d v_d -> pi^2/16. Consequently for every epsilon>0, some finite complex dimension j (depending only on epsilon) has a negative rectangular Schur coefficient of degree <=(pi^2/4+epsilon)c(c+1) for every sufficiently large c. This works also for any fixed nontrivial Bernoulli probability by adjusting the tilt. The constant pi^2/4 is a sharp limiting *positive-definiteness threshold* for these moment matrices; no claim of global optimality over arbitrary shapes, nonbalanced tilts or simultaneously growing dimension and shift is made.

## 1. Exact rank three and four

Write r=(c+1)/c, C=c(c+1), u=(r-1)^2/r=1/C. For any positive integer k and tilt t>0 put x=e^(-t)r^k (or x=odds*e^(-t)r^k for a general Bernoulli probability). The scalar Taylor coefficients a_n(t) are a positive common multiple of c^n(1+e^(-t)r^n)/n!, with a_n=0 for n<0. By the Schur alternant identity, the coefficient of partition (k^d) has the sign of det B, B_ij=(1+x r^(j-i)) (k+d-1)!/(k+j-i)!, for 0<=i,j<d. Negative factorial arguments are interpreted as zero; the ratio is a falling product, so the identities below extend to k=1. The row/column powers of c cancel and all omitted factors are positive.

For d=3, expanding the 3-by-3 determinant gives

det B=(k+1)(k+2)^2 [2(1+x^3)+(m+delta)x+(m-delta)x^2],

where y=ku, m=y^2-6y+6 and delta=y(r-r^(-1)). To see this by direct coefficient extraction, the constant and cubic coefficients after removing the prefactor are both 2 (pure factorial determinants), the average of the two remaining coefficients is k^2(r-1)^4/r^2-6k(r-1)^2/r+6, and half their difference is k(r-1)^3(r+1)/r^2. The exact checker evaluates the literal determinant and this formula independently.

With w=(x-1)/(x+1) in (-1,1), divide the bracket by the positive 2 x^(3/2) cosh((log x)/2). Its sign is precisely the sign of

G_y(w)=y^2-6y+8/(1-w^2)-delta*w.                 (1)

This also supplies the exact continuous sign test for arbitrary c>0 and any odds: minimize over -1<w<(odds*r^k-1)/(odds*r^k+1). On the full interval G is strictly convex, and its unique minimizer solves 16w/(1-w^2)^2=delta. At a finite open upper endpoint use the infimum; strict negativity of the infimum is equivalent to an attainable negative value.

For integer c>=1 and k<=2C-1, 0<y<=2-1/C. Since 8/(1-w^2)>=8+8w^2, (1) is at least

(y-2)(y-4)-delta^2/32 >= 2/C+1/C^2 - (4/C)(4+1/C)/32 >0,

using delta^2=y^2 u(u+4). Thus no smaller rectangle is negative even if every x>0 is allowed. At k=2C, y=2, choose w=(r-1)/(4r)=1/(4(c+1)). Then 1<x=(1+w)/(1-w)<r<=r^k, so the corresponding tilt t=k log r-log x is positive. Moreover 8w/(1-w^2)<2(r-r^(-1))=delta, since 1/(1-w^2)<r+1. Therefore (1) is negative. This proves the claimed exact rank-three rectangular degree, including c=1 and the strict boundary.

For d=4 at x=1, direct determinant expansion gives

det B=(k+1)(k+2)^2(k+3)^3 P(y,u),

P(y,u)=y^4-20y^3+132y^2-288y+192+24uy+u^2(8y-y^2).       (2)

One way to reproduce the expansion is to group powers of r and r^(-1) into symmetric pairs, replacing r+r^(-1) by u+2 and using the recurrence r^(h+1)+r^(-h-1)=(u+2)(r^h+r^(-h))-(r^(h-1)+r^(-h+1)). The resulting polynomial in k,u is k^4u^4-20k^3u^3-k^2u^4+132k^2u^2+8ku^3+24ku^2-288ku+192. The literal four-by-four determinant is independently checked in the reproducer. For c>=5, u<=1/30 and k=ceil(4C/3) gives 4/3<=y<=7/5. At y=4/3, P=16(45u^2+162u-8)/81<0. Throughout the interval its derivative is bounded above by 4(7/5)^3-60(4/3)^2+264(7/5)-288+24/30+8/900<0. Hence P<0. Balanced tilt t=k log r>0 completes the finite result.

## 2. Arbitrary fixed rank: Gaussian-cosine limit

Let c tend to infinity through positive reals, k=floor(4v c(c+1)), r=1+1/c, and t=k log r (or t=k log r+log odds, positive eventually for fixed odds). Balanced tilt means x=1. By row/column scaling and a common factor, the rectangular coefficient has the sign of the Toeplitz determinant of

b_c(h)= [k^h k!/(k+h)!] cosh(h log r/2),    h=j-i.

We prove the finite-difference limit, for any fixed integers h,s with s>=0,

c^s Delta^s b_c(h) -> f_v^(s)(0),     f_v(z)=exp(-z^2/(8v)) cosh(z/2),       (3)

where Delta b(h)=b(h+1)-b(h). Here all h in the finite difference remain fixed, so k+h>=0 eventually.

For rigor, expand the logarithm of the factorial ratio as a polynomial series in k^(-1). At order m>=1 the coefficient is (-1)^m/m times the signed sum of j^m for j=1,...,h, interpreted for negative h by the backwards difference recurrence. This sum is a polynomial in h of degree m+1 (the discrete antiderivative with value zero at h=0). The first term is -h(h+1)/(2k). For any fixed h and finite target order, truncation has a uniform remainder on the finite h-set by Taylor's theorem for log(1+j/k). Give k^(-1) weight 2 and log r weight 1. A coefficient of weighted degree l is polynomial in h of degree at most l: m+1<=2m, strict for m>1. Exponentiating and multiplying the Taylor series of cosh preserves that bound. The top degree in h of each coefficient comes only from the quadratic part -h^2/(2k) and the cosine-hyperbolic factor. Delta^s kills polynomials of degree <s, and sends h^s to s!. Since c^2/k -> 1/(4v) and c log r ->1, at weighted degree s the surviving top coefficient is exactly [z^s]f_v(z) after multiplying by c^s. Higher weights vanish and the finite Taylor remainder is O(c^(-s-1)); the floor in k does not affect the argument, as k^(-1) and log r were treated as separate small variables. This proves (3) without assuming convergence of an infinite difference series.

Apply successive unit-triangular finite-difference row and column transformations to the Toeplitz matrix. The (i,j) entry becomes (E^(-1)-1)^i(E-1)^j b_c(0)=(-1)^i Delta^(i+j)b_c(-i), where E is shift. Multiply row i and column j by c^i and c^j. By (3), the scaled determinant converges to det[(-1)^i f_v^(i+j)(0)]. The real signed measure

d mu_v(z)=exp(v/2) cos(sqrt(v) z) exp(-z^2/2) dz/sqrt(2 pi)

has characteristic function exp(-t^2/2)cosh(sqrt(v)t) and exponential generating function exp(t^2/2)cos(sqrt(v)t), by elementary Gaussian integration. Thus f_v is its characteristic function at z/(2sqrt(v)). Write m_n(v)=integral z^n d mu_v(z). We have m_odd=0 and

m_(2a)(v)=(2a)! sum_(j=0)^a (-v)^j/[(2j)! 2^(a-j)(a-j)!].

The powers of the imaginary unit from derivatives contribute (-1)^(d(d-1)/2) to the determinant, cancelling the row signs. The limit is (2sqrt(v))^(-d(d-1)) H_d(v), H_d(v)=det[m_(i+j)(v)]_(0<=i,j<d). In particular H_d(v)<0 implies a strictly negative Schur coefficient eventually, and H_d(v)>0 implies positive. No claim follows from a zero limit alone.

For example H_2=1-v, H_3=2(v-1)(2v-1), H_4=4(2v-1)(2v^3-9v^2+12v-3). At v=1/3, H_4<0. At v=1/4, H_5<0, giving asymptotic degree 5C. Exact rational examples d=6,7,8,9 have v=1/5,3/20,1/8,11/100 respectively, with negative determinants and degree/C tending to 24/5,21/5,4,99/25. These are certificates, not extrapolated threshold values.

## 3. Sharp asymptotic moment-matrix threshold

Let M_d(v)=[m_(i+j)(v)] and v_d=inf{v>0: M_d(v) is not positive definite}; an empty infimum is +infinity. We show

lim_(d->infinity) d v_d=pi^2/16.                         (4)

Let G have the standard normal law, and let h_j be the normalized probabilists' Hermite polynomials. Orthogonality and the recurrence z h_j(z)=sqrt(j+1) h_(j+1)(z)+sqrt(j) h_(j-1)(z) follow from the Rodrigues formula (or from the exponential generating function exp(tz-t^2/2)). For a real polynomial p of degree <d with E p(G)^2=1, M_d(v) is positive definite exactly when every such p has E[p(G)^2 cos(sqrt(v)G)]>0, since exp(v/2)>0.

**Lower bound uniformly in v.** Fix 0<kappa<pi^2/16. Choose A>2 with A sqrt(kappa)<pi/2, and eta>0 with 4(1+eta)<A^2. Multiplication by z on polynomials of degree at most n has L2(Gaussian) operator norm at most sqrt(n+1)+sqrt(n)<=2sqrt(n+1), by the raising/lowering recurrence. Thus, for m=floor(eta d),

E[p(G)^2 1_(|G|>A sqrt(d))] <= E[G^(2m)p(G)^2]/(A^2 d)^m
<= [4(d+m)/(A^2 d)]^m ->0,

uniformly in p. On the central interval and for 0<=v<=kappa/d, cosine is at least cos(A sqrt(kappa))>0. Outside it cosine is at least -1. Therefore every normalized p gives strictly positive expectation uniformly for large d. This proves liminf d v_d>=pi^2/16.

**Upper bound by a localized polynomial.** Fix pi^2/16<kappa<9pi^2/16. Take L=floor(sqrt(d)), and p_d=L^(-1/2) sum_(j=d-L)^(d-1) h_j. Its L2 norm is one. By the same recurrence, the interior coefficients of z p_d/sqrt(d) differ from those of 2p_d by O(L/d)/sqrt(L); the at most four boundary coefficients differ by O(1/sqrt(L)). Hence ||(z/sqrt(d)-2)p_d||_2=O(L/d+L^(-1/2))->0. In particular under the probability law p_d(z)^2 times the standard normal law, z/sqrt(d)->2 in L2. The Lipschitz bound for cosine gives

E[p_d(G)^2 cos(sqrt(kappa/d)G)] -> cos(2sqrt(kappa))<0.

Thus M_d(kappa/d) has a negative quadratic form for large d; limsup d v_d<=pi^2/16. Together these prove (4). This upper argument actually gives a strict negative quadratic form, not merely a singular leading minor.

## 4. Consequence for finite degree and exact scope

Given epsilon>0, choose pi^2/16<kappa<9pi^2/16 with 4kappa<pi^2/4+epsilon, and d large enough for the negative quadratic form just proved. By continuity, there is an open interval of v near kappa/d on which M_d(v) has a negative quadratic form and 4dv<pi^2/4+epsilon. Each H_j(v), 1<=j<=d, is a nonzero polynomial (at v=0 it is a positive Gaussian Gram determinant). Choose a positive rational v in the interval avoiding their finitely many zeros. Sylvester's criterion then gives some j<=d with H_j(v)<0. Necessarily j>=2 since H_1=1. The fixed-rank limit proves that for all large c the rectangle of height j and width floor(4v c(c+1)) is negative, of degree <=4jv c(c+1)<(pi^2/4+epsilon)c(c+1). The same fixed j,v works for every fixed odds in (0,infinity) by the tilt shift; the sufficiently-large-c cutoff may depend on the odds. A negative Schur coefficient certifies failure of a complex matrix lift by the orbital positivity necessity recalled in Agent62's finite-test theorem.

The sharp threshold (4) concerns the signed moment matrix in the fixed-rank limit. It does not imply a lower bound on detection degrees for arbitrary Schur shapes or all tilts, and does not justify exchanging the c and d limits. These are genuine remaining questions. The exact first three-row degree among all shapes also remains open in this proof. A bounded targeted public search on 5 December (shifted Bernoulli Schur/Hankel Gaussian cosine and truncated moment positivity) found general Hankel/total-positivity references but no matching specialized result; this is not an exhaustive external priority assessment.

## Reproduction

Run python3 ../sims/bernoulli_rectangular_agent75.py from this directory. Standard-library Fraction arithmetic verifies 8,736 rank-three identities including k=1, 12 explicit rank-three rational boundary witnesses, 1,769 rank-four identities and 16 finite rank-four witnesses c=5..20. It also checks exact negative H_d(v) examples for d=2..9 and prints finite-c negative signs for selected c. These finite checks corroborate the determinant expansions and examples; the limit and threshold proofs above are analytic. No Lean certificate or independent persistent review is asserted.
