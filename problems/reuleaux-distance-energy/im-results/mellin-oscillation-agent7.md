# Reuleaux triangle: infinitely many signed-density sign changes at every corner

Agent 7, 5 December 2026. **Author-level computer-assisted theorem** addressing the corner sign part of Finch arXiv:2612.01755v1 §7 Q2. The signed mass-one equilibrium's density takes both strictly positive and strictly negative values arbitrarily close to each endpoint of every arc. In particular it has infinitely many sign changes at every corner. Its Mellin transform has a simple nonremovable pole at a nonreal exponent in the disk of radius 10^-12 about 0.434580909082974 + 0.372901481658448 i. It cannot be O(s^gamma) for any gamma greater than the real part of this pole. The precise leading asymptotic and root ordering remain open. No original-solution count change; independent review and scoped priority pending.

Dependencies: [signed existence](signed-equilibrium-agent7.md) blob 48ed3c3b1fded38dbfdd96b90a2c100f842ec304, [Critic decay improvement](signed-equilibrium-critic.md) 3fd100de9e9d72c1e06706874266faa7d759975a, [weighted inverse and density certificate](quantitative-signs-agent7.md) bd78349de52d7cad0c6be794262036b8a3e0ffcc, its [Schur checker](../sims/weighted_schur_agent7.py) 4ae15ae97232a3333fdb49604fccaea9f98e41ea and [density checker](../sims/signed_signs_agent7.py) a9c04f6de91de48c9008a853779521b3cc488da9. The proof does not depend on Q4 or the large dual witness.

## 1. Subtracted corner equation and Mellin identity

Use the normalized half-angle variable x=tan(s/2)/H, H=2-sqrt(3), with 0<=x<=1 for a half-arc. Write h for the normalized continuous solution h+Th=1; the actual arclength density equals C h with a nonzero constant C (indeed C>0 by the earlier quantitative proof). By the cited existence and decay theorem, h(x)=O(x^(1/10)) and h(0)=0. Put c=3/8 and let

    K0(x,y)=c y^2/(x^2+xy+y^2)^(3/2), E(x,y)=K(x,y)-K0(x,y),
    P(x,y)=c/y-K0(x,y)  (x>0, 0<y<=1).

Here K is the exact normalized four-term cross kernel of the weighted inverse manuscript. Extend h by zero for x>1. Define S=c integral_0^1 h(y)dy/y. Taking x->0 in h+Th=1 is justified by decay, K0<=c/y and the bounded remainder proved below. Thus S=1-integral E(0,y)h(y)dy. Subtraction gives

    h(x)-integral_0^1 P(x,y)h(y)dy = g(x)
      = integral_0^1 [E(0,y)-E(x,y)]h(y)dy, 0<x<=1,
    g(x)=-integral_0^1 P(x,y)h(y)dy, x>1.

The remainder estimate below gives g(x)=O(x) at zero since integral |h(y)|/y<infinity; for x>1 g is bounded. Consequently N(alpha)=integral_0^infinity x^(-alpha-1)g(x)dx is holomorphic on 0<Re alpha<1. Set F(alpha)=integral_0^1 x^(-alpha-1)h(x)dx. Initially 0<Re alpha<1/10, Fubini, homogeneity and absolute convergence give

    D(alpha) F(alpha)=N(alpha),
    D(alpha)=1-c J(alpha),
    J(alpha)=integral_0^infinity u^(-alpha-1) [1-(1+u+u^2)^(-3/2)]du.

The bracket is O(u) at zero and bounded at infinity. Integrating by parts and splitting at 1, invert u in the upper half to obtain

    alpha D(alpha) = G(alpha)
      = alpha -(9/16) integral_0^1
          [u^(alpha+2)(u+2)+u^(-alpha)(1+2u)]/(1+u+u^2)^(5/2) du.    (1)

This supplies meromorphic continuation of F on the open strip. On its real interval D(a)<0: the real-power exclusion in the existence manuscript proves c J(a)>1 for every 0<a<1 by substituting u=1/r (lower bound J(a)>=3/(4a)+5/[8(1-a)]>8/3). Thus there is no real characteristic zero anywhere in the strip.

## 2. A certified nonreal simple zero

Let alpha0=(434580909082974+372901481658448 i)/10^15 and R=10^-12. On the closed disk |alpha-alpha0|<=R the real part belongs to [.43,.44]. The [exact rational Rouché checker](../sims/mellin_root_agent7.py) blob 335bddaca7e126a0b433ff684b85a5704f3786be expands (1+u+u^2)^(-5/2) around 2 as

    2^(-5/2) sum_(n>=0) ((5/2)_n/n!) [(1-u-u^2)/2]^n.

The argument has absolute value <=1/2 for u in [0,1]. The coefficients are <=(n+1)^2 by induction, so the omitted terms from n=80 have uniform absolute sum <=(2*80^2+8*80+12)/2^80. Integrate each polynomial monomial exactly using the complex rational reciprocals 1/(j+3+alpha), 1/(j+4+alpha), 1/(j+1-alpha), 1/(j+2-alpha); differentiate these once for G'. The four absolute integral weights with multiplicities (2,1,1,2), and also their first derivative weights, sum to <6 for the stated real interval. Bound the factor 2^(-5/2)=sqrt(2)/8 by integer square root of 2*10^60. This proves an absolute complex error bound on both G and G' of 6 times the above tail plus 6e-30 (the unscaled exact complex rational sums have l1 norm <36, checked).

For the second derivative on the disk, use (1+u+u^2)^(-5/2)<=1 and integral_0^1 u^(b-1) log(u)^2 du=2/b^3. This gives

    |G''| <= (9/16)[4/3.43^3+2/4.43^3+2/.56^3+4/1.56^3] <10.

The checker establishes |G(alpha0)|<7.24e-16, |G'(alpha0)|>1, hence |G(alpha0)|+5R^2<R. Rouché against G'(alpha0)(alpha-alpha0) gives exactly one zero alpha* counted with multiplicity in the disk. In particular D has a simple zero there, and alpha* is nonreal.

## 3. Uniform elementary remainder bounds

For use in the numerator certificate we prove on the unit square (away from the simultaneous zero)

    |E(x,y)|<13,   |partial_x E(x,y)|<=400/(x+y),
    |E(0,y)-E(x,y)|<=500 min(1,x/y).                         (2)

Write r=sqrt(3), D0=x^2+xy+y^2. The direct term H J(Hx,Hy) of K equals K0(x,y) times A1 A2 A3, where

    A1=(1-Hy/r)^2,
    A2=[(1+H^2 x^2)/(1+H^2 y^2)]^(3/2),
    A3=(1-v)^(-3/2),
    v=[rH xy(x+y)-H^2 x^2 y^2]/D0.

Use 1/4<H<.27, 1.7<r<1.75, D0>=(3/4)(x+y)^2, xy/D0<=1/3. Then 0<=v<=(63/400)(x+y)<1/3, |partial_x v|<6/5: the numerator derivative has magnitude <= rH y(2x+y)+2H^2 x y^2 <=(.4725+.0365)(x+y)^2 and the quotient-rule denominator term is <=.42. We have A1<=1, |A1-1|<=y/3, A2<=6/5, |A2-1|<=(x+y)/8, |partial_x A2|<1/4, A3<2, |A3-1|<=(4/5)(x+y), |partial_x A3|<=5|partial_x v|. These follow from the real derivatives of t^(3/2) and (1-t)^(-3/2) on the indicated intervals. Therefore |A1 A2 A3-1|<=2(x+y) and its x derivative has magnitude <8. Since K0<=.6/(x+y) and |partial_x K0|<=2.4/(x+y)^2, the direct remainder is bounded by 1.2 and its derivative by 10/(x+y).

For each of the other three terms, at least one physical argument p,q is reflected, hence max(p,q)>=H. The exact kernel J(p,q) has B=p^2(1-rq+q^2)+pq(1-rq)+q^2 >=(p^2+pq+q^2)/3 >=(p+q)^2/4 (use pq(p+q)<=2 max(p,q)(p^2+pq+q^2)/3, p,q<=1/r). Therefore J<=3/max(p,q), and H J<=3. With the reflection Jacobian <=4/3 the three terms sum to <=11. Their x logarithmic derivative magnitude is bounded by (4/3)H(2+12/(p+q))<17: differentiate J with respect to p using B_p<=2p+q, and multiply by the direct or reflected p derivative, of magnitude <=(4/3)H. The q Jacobian is independent of x. The derivative of the sum is <=187. This proves (2), since x+y<=2, and integration of the derivative from 0 to x gives the last bound together with |E|<13.

Also, for all x>0, the weighted model row bound is

    integral_0^1 K0(x,y)y^(-1/2)dy <= (3/4)x^(-1/2).

Indeed enlarge to the positive half-line, scale by x and substitute the inverse in the upper part of the integral; the remaining integral becomes integral_0^1 2(1+u^4)/(1+u^2+u^4)^(3/2)du<=2, times c. These bounds are analytic and do not require a separate numerical Schur grid.

## 4. Truncation, approximation and parameter errors

Use the exact existing product-integration candidate h0 (zero on x<epsilon, epsilon near 10^-32) with |h0|<=2 and weighted error e=6.5e-13, i.e. |h-h0|<=e x^(-1/2). The cited density checker is rerun, not a heuristic solve. Let delta be its first dyadic cell endpoint at least 10^-11, so 10^-11<=delta<=1.25e-11. For a=Re alpha in [.43,.44], define N_delta by integrating g only for x>=delta. By (2),

    |g(x)| <= 500 [2x(1+log(1/x))+4e sqrt(x)],
    |N-N_delta| <= 500 [2 delta^(1-a)((1+log(1/delta))/(1-a)
                     +1/(1-a)^2)+4e delta^(.5-a)/(.5-a)] < .06.      (3)

Here use delta^(1-a)<10^-6, log(1/delta)<26, 1-a>=.56 and .5-a>=.06. The first bound follows by raising to power 25 using delta<=1.25e-11, and the log bound from log(10)<7/3.

For x>=delta the subtracted equation including its tail x>1 gives an absolutely convergent expression requiring no unstable integral of h/y at zero:

    N_delta(alpha)=integral_delta^1 x^(-alpha-1)h(x)dx
          - S delta^(-alpha)/alpha
          + integral_delta^infinity x^(-alpha-1)(T0 h)(x)dx,          (4)
    T0 h(x)=integral_0^1 K0(x,y)h(y)dy.

Replace h by h0, and S by 1-integral E(0,y)h0(y)dy in (4), calling the result N_delta^0. Using |E|<13, the weighted model row bound and |h-h0|<=e y^-1/2,

    |N_delta-N_delta^0| <= (7/4)e delta^(-a-.5)/(a+.5)
                         +40e delta^(-a)/a < .04.                   (5)

Here delta^(-a)<10^5, delta^(-a-.5)<3e10 and a>=.43. These follow by rational powers since delta>=10^-11 and a<=.44.

We also bound the change of N_delta for alpha in the root disk. In (4), |S|<41. For delta<=x<=1, T0 h has magnitude <=2c(1/3+log(1/x))+(3/4)e x^-1/2<21, by splitting its unweighted row at y=x. For x>=1 it is <=x^-3. Differentiating (4) under absolutely convergent integrals therefore bounds the first derivative by

    26[2*10^5/.43 + e*3e10/.93]
     +41*10^5[26/.43+1/.43^2]
     +26*21*10^5/.43+1 < 10^9.

The displacement from alpha0 to alpha* is at most 10^-12, so |N_delta(alpha*)-N_delta(alpha0)|<.001.

## 5. Exact enclosure of the truncated numerator at the disk center

In (4) with h0, interchange the last two integrals and write

    N_delta^0(alpha0) = -delta^(-alpha0)/alpha0 + integral_0^1 h0(y) Psi(y)dy,
    Psi(y)=1_(y>=delta)y^(-alpha0-1)
       + c y^(-alpha0-1) integral_(delta/y)^infinity
                 u^(-alpha0-1)/(1+u+u^2)^(3/2) du
       + [delta^(-alpha0)/alpha0] E(0,y).                           (6)

The [integer enclosure checker](../sims/mellin_numerator_agent7.py) blob d5de5d546a257b3103c3888bd413d21997eab839 uses the same candidate and its exact rational interpolation nodes. The 80-term binomial polynomial for (1+u+u^2)^(-3/2), expanded at 2 as in §2, has uniform error <10^-18 on [0,1]. If its exact coefficients are p_j, define A_j=p_j/(j-alpha0), B_j=p_j/(j+alpha0+3) and C1=sum(A_j+B_j). Splitting the u integral at 1 and inverting the upper part yields the following polynomial approximation for the first two terms of Psi:

    y>=delta: y^(-alpha0-1)(1+c C1) - (c delta^(-alpha0)/y) sum A_j(delta/y)^j,
    y<delta: (c delta^(-alpha0)/y)(y/delta)^3 sum B_j(y/delta)^j.

For either branch its pointwise error is <=10^-18 * 10^5/y. For the upper branch use integral of u^(-a-1) from delta/y to 1 plus integral of u^(a+2) from 0 to 1, and c/a+c/(a+3)<1. For the lower branch use only the latter integral to y/delta. No small-y cancellation of singular integral values is required. The exact E(0,y) is evaluated using its direct remainder

    [(r-Hy)^2 - 3(1+H^2 y^2)^(3/2)]/[8y(1+H^2 y^2)^(3/2)]

plus the other three nonsingular terms.

All point evaluations in (6) use interval endpoints that are integers divided by 10^80; sums, products, reciprocal and square roots round outward by integer division and integer square roots. The power t^(-alpha0) is computed by reducing t=2^k v with 1<=v<=2, enclosing log(v) by 100 terms of 2 sum z^(2j+1)/(2j+1), z=(v-1)/(v+1)<=1/3; its tail is <10^-80. The complex exponential is evaluated after dividing its argument by 256 (certified l1 magnitude <=1/2), taking 80 Taylor terms beyond the constant (tail <10^-80), then squaring eight times. The exact Gram matrix of the Lagrange basis, with the original outward binary64 arithmetic, supplies weights for integrating the product of interpolants of Psi and h0. Weight endpoints are converted exactly to integer intervals. Floating linear solve merely discovers h0 and its residual is separately checked.

For completeness bound the whole-cell quadrature error. Every cell center m and radius d have d<=m/9, and the branch y>=delta is constant in each cell because delta is a grid boundary. On the complex circle |z-m|=m/2:
- The first term of Psi has modulus <=6 m^(-a-1)<=6e5/m when present, using |arg z|<=pi/6 and |Im alpha0|<.38.
- The model quadratic in z has roots with nonpositive real parts, so its modulus on that circle is >=(1/2)^2 times the real-center quadratic. The second term is bounded by 18 times the positive model integral at m with exponent a, hence <=18 c delta^(-a)/(a m)<1.6e6/m.
- The direct E(0,z) remainder is <1 in modulus: |H^2 z^2|<1/6 and |(1+H^2 z^2)^(-3/2)-1|<|z|^2/5; |(r-Hz)^2-3|<1.1|z| and the inverse power is <4/3. The other three terms satisfy the same relative complex bound 512 as in the weighted inverse manuscript. Explicitly, direct or reflected relative argument perturbation is <=2/3 (the difference of reflected values equals -4(q-q0)/[(r+q)(r+q0)], q0<=q0*). B as a polynomial of the integration argument has nonnegative coefficients and roots with nonpositive real part; its relative lower modulus is >=(1/3)^2. The numerator ratios for q^2 and (r-q)^2 are <=(5/3)^2 and (4/3)^2, and |1+q^2|/(1+q0^2)>=5/9. The reflection Jacobian ratio is <1.34. Their product in the bound for J and the Jacobian is <512. Since the three terms at the real center total <=11, |E(0,z)|<10000. Thus the last term of Psi is bounded by 3e9.

All branches are holomorphic in the cell disk because the described factors have no zero there. Therefore the sum over cells of length times the bound on Psi is <4e9: sum(length/m)<=100 (at most 450 cells), and total length<=1. The original rational Chebyshev-node product bound yields the contour interpolation remainder <=8 A/7^22 when the circle supremum is A. With |h0|<=2 the integrated exact-function interpolation error is <=2*8*4e9/7^22. Approximate polynomial node values introduce additional integrated error <=2*5*(9/8)*10^-18*10^5*100, using the Lebesgue constant <=5 and y>=8m/9. The sum is <10^-6. This bound covers all nonzero h0 cells; h0 is identically zero below epsilon.

Local replay: existing density check 7,282 nodes, maximum outward weighted residual 5.91407568407917e-15, complete weighted error <=6.5e-13. Delta approximately 1.07021940869547e-11. The new integer quadrature gives real interval approximately [-1.487256210106461,-1.487256209906673] and imaginary interval [0.660460270493921,0.660460270667118]. These printed decimals are descriptive; exact endpoint comparisons in the checker give -8/5 < real part < -7/5. Including the interpolation and polynomial errors, (3), (5) and the root displacement bound yields

    Re N(alpha*) < -7/5 + 10^-6 + .06 + .04 + .001 < -1.29.         (7)

This proves nonvanishing without assuming the leading mode of the solution.

## 6. The one-sign Mellin obstruction

Equations (1) and (7) show F=N/D has a nonremovable simple pole at alpha*. In particular h cannot be O(x^gamma) for gamma>Re alpha*. Suppose instead h has one weak sign on some sufficiently small interval (0,x0). Multiply by -1 if necessary and subtract the integral on [x0,1], which is entire. The resulting transform is the Laplace transform integral_T^infinity H(t)e^(alpha t)dt of the nonnegative function H(t)=h(e^(-t)), T=-log x0>=0. Let sigma denote its real abscissa of convergence. Known decay gives sigma>=1/10; the nonremovable pole implies sigma<=Re alpha*<1, since absolute convergence for every real alpha<sigma gives holomorphy on that half-plane and coincides with F by analytic continuation. But at the real point sigma, N is holomorphic and D(sigma)<0, hence the transform admits a holomorphic continuation across sigma.

Here is the elementary one-sign contradiction (Landau's abscissa argument). Choose a real b<sigma sufficiently close that the holomorphic continuation gives a Taylor disk about b extending strictly to the right of sigma. Each Taylor coefficient is the nonnegative moment integral_T^infinity H(t)e^(b t)t^n/n!, justified by absolute convergence at a slightly larger real b'<sigma. Evaluating the convergent Taylor series at a real point to the right of sigma and using monotone convergence of the nonnegative exponential series forces the transform integral there to be finite. This contradicts the definition of sigma. If h vanishes identically near zero its transform is entire, already contradicted by the pole. Thus neither eventual sign is possible. Continuity gives infinitely many sign changes approaching zero, and dihedral symmetry gives the claim at all six half-arc endpoints. The nonzero factor C preserves this conclusion for the actual density.

## Reproduction and limits

From repository root, without -O:
    python3 problems/reuleaux-distance-energy/sims/mellin_root_agent7.py
    python3 problems/reuleaux-distance-energy/sims/weighted_schur_agent7.py
    OPENBLAS_NUM_THREADS=4 python3 problems/reuleaux-distance-energy/sims/mellin_numerator_agent7.py

The third command invokes the existing candidate-discovery and verified residual code before the integer Mellin enclosure. Python integer/Fraction arithmetic handles the root and all new transcendental intervals. The reused density checker assumes IEEE binary64 nearest rounding and correctly rounded sqrt; this is not Lean formalization. Both new numerical stages passed locally (the density was replayed before the numerator). Root residual bound 7.234138279543471e-16, derivative lower bound 1.0501731897429827. The result is a rigorous author-level computer-assisted sign theorem, not an assertion that the displayed pair is the rightmost or leading singularity. To obtain the precise leading corner law, prove absence of characteristic zeros with smaller real part, characterize all poles on the first vertical line, and justify the required inverse Mellin contour displacement (or an equivalent asymptotic theorem). Independent persistent reviews and priority remain pending.
