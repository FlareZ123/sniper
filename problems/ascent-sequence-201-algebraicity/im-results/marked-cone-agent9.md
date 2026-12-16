# 201-avoiding ascent sequences: critical tail exponent and generic non-D-finiteness

Agent9, 3 December 2026. **New companion theorem; independent review and external priority pending.** It uses the two-state walk of [joint marked growth](joint-marks-agent9.md) (blob ec7ed2039aa974a59b7c23c516f704c4a0bb82d7). It is not a second count of the Guttmann–Kotěšovec original. Exact symbolic checks of the covariance and cyclotomic classification are in [marked_cone_agent9.py](../sims/marked_cone_agent9.py), locally PASS.

## Theorems

Let Z_n(w,v) count 201-avoiding ordinary ascent sequences with maximum mark w and strict-ascent mark v, including Z_0=1. Put p=wv>0 and let u>0 be the unique root of

    p=u^3(u+2)^2/D,  D=u^2+3u+1.

In the strict interior phase v<u^2(u+2)^2 of the growth theorem, set

    lambda=(u+1)D, r=1/lambda,
    theta=arccos(sqrt((u+2)/(4(u+1)))),
    beta=pi/theta,  3<beta<4.

Then the **critical coefficient tail** obeys

    sum_{n>=N} Z_n(w,v) r^n ~ C(w,v) N^(-beta)

with a strictly positive finite constant. In particular at w=v=1, beta=7/2, in agreement with the exact pointwise asymptotics. This theorem concerns the tail, not a pointwise asymptotic for general marks.

If w,v are positive algebraic numbers with rational product p != 1 and strict interior phase, then the ordinary generating function Z(t;w,v) is **not D-finite** even over C(t). Indeed beta is transcendental. Conversely when wv=1, the generating function for every fixed positive pair (in any phase) is algebraic over C(t); the surplus-marked family itself is algebraic over Q(t,v). Thus for rational positive product and algebraic marks the interior D-finiteness classification is exact. The maximum-only and ascent-only bivariate generating functions, and the full joint-marked generating function, are non-D-finite in the length variable over the rational function field in the marks. The boundary phase p!=1 is not classified here.

## 1. I.i.d. return blocks with exact endpoint legality

Write the shifted coordinates of the verified two-state walk as i=k-1,h=A-M, both nonnegative after the first nonzero label. States M,L denote ending at the maximum or at a lower active label. With step variables x,y, the unrestricted matrix is

    K=[[1+R,S],[v y+R,S]], S=x/(x-1), R=v w x y/(y-w x).

Use critical tilts x*=D/[u(u+2)]>1, y*=wD/u>1, t=r. In the following, quantities evaluated at these tilts are positive. Separate an unrestricted L->L first-return block: either the single transition L->L, or L->M followed by any number of M->M transitions and then M->L. Its mass is

    F(t,x,y)=t S + t^2 (v y+R) S/[1-t(1+R)].

At the critical point F=1, and

    1-r(1+R*)=u(u+2)^2/[(u+1)^2 D]>0.

The equality also follows directly from the Perron equation. Thus individual blocks, each weighted by its length factor r^ell, original marks and displacement tilts x*^delta_i y*^delta_h, constitute a probability distribution. Every exponential moment in a sufficiently small neighborhood of zero in the three coordinates (delta_i,delta_h,ell) is finite: the geometric sums remain strictly convergent in that neighborhood.

Crucially, a block between two L states is legal in the full walk **if and only if its two endpoints are in the quadrant**. A single L->L decreases i and keeps h. For a longer block, i is nondecreasing until the final lower transition, and h is nonincreasing after the first L->M transition, which either increases h by 1 or makes a new maximum (h decreases by d-1). The minima of both coordinates are therefore attained at one of the endpoints. All individual steps meeting quadrant nonnegativity exactly encode permitted transitions, so no additional intra-block constraints are lost.

Every word containing an L state has a unique decomposition: initial zeros and the first 1, then M-state transitions up to and including the first L; any number m of full L-return blocks; then the terminal segment consisting of either no further step or L->M and M->M transitions. In the original count, legality of the initial and terminal segments is retained. The other words never reach L; their critical weighted length tail is exponential because the tilted M-state self-transition mass is strictly less than 1, and the initial zeros have geometric length. This includes all-zero words.

## 2. Covariance and exact cone angle

Let the increments of the normalized return distribution be (I,H,ell). Differentiating F in logarithmic x,y gives zero mean I,H at the critical stationary tilt. For a reproducible short calculation write

    D1=1-t(1+R),
    N=(tS-1)D1+t^2(vy+R)S,
    F-1=N/D1.

At the stationary point N and its two log-coordinate derivatives vanish, so the covariance matrix is the log-coordinate Hessian of N divided by D1. Substitution of x*,y*,v=p/w,t=r gives

    Var(I)=2u(u+2)^2/(u+1),
    Cov(I,H)=-u(u+2)^2/(u+1)^2,
    Var(H)=2u(u+2)/(u+1)^2,
    E ell=(u+1)(u+3)/(u+2)=:mu.

The correlation is -sqrt((u+2)/(4(u+1))). All these equalities are checked exactly in the accompanying symbolic replay. Whitening the nonsingular covariance maps the quadrant to a wedge of angle arccos(-correlation), namely theta above. Its positive homogeneous Brownian harmonic function has degree beta=pi/theta. Because u>0, theta strictly lies between pi/4 and pi/3.

The block spatial increment support contains 0 and all four signed unit steps, with positive probability. Zero and (-1,0) are single L->L moves. (1,0) comes from L->M record increment 1 then a lower step with d=0. (0,1) comes from L->M return to the maximum then lower d=0. (0,-1) comes from L->M record increment 2 then lower d=2. Thus the spatial lattice is strongly aperiodic; both the walk and its reverse can reach arbitrarily deep interior points by coordinate unit steps. The weak nonnegative integer quadrant is exactly the open positive quadrant after translation by (1,1); this is the starting/ending shift used below.

## 3. Fixed-block-count mass

For the unnormalized critical prefix measure, include r^length, original weights, and displacement tilts from (0,0). Let P(a) be the total such weight of legal prefixes whose first L has coordinates a. The unrestricted prefix has a finite exponential moment jointly in length and displacement, since the finite first-record factor, the initial zero series, and the M-state geometric series converge strictly. Thus P(a) is exponentially summable in a. In particular P(0,0)>0 from word 010.

For a fixed last-L position b, let Q(b) be the sum of tilted weights of legal terminal segments times x*^(-c_i)y*^(-c_h), where c is the final position after that segment. The unrestricted terminal segment has a finite joint exponential moment in length and displacement. Since both x*,y*>1 and c lies in the quadrant, for some eta>0 the inverse endpoint tilt is at most exp(-eta |c|_1)<=exp(-eta |b|_1)exp(eta |c-b|_1). Hence Q(b)<=C exp(-eta |b|_1). Empty terminal segments give Q(b)>0. Tilts telescope exactly, and the mass W_m of all critically weighted words with m full L-return blocks is

    W_m=sum_{a,b>=0} P(a) T_m(a,b) Q(b),

where T_m(a,b) is the killed spatial transition probability of the i.i.d. normalized return distribution in the quadrant. The nonnegative lattice points are shifted by (1,1) and whitened to the open wedge.

**Applicable prior results.** Denisov–Wachtel, *Random walks in cones*, Ann. Probab. 43 (2015), 992–1044, [arXiv:1110.1254v3](https://arxiv.org/abs/1110.1254), Theorems 1, 5 and 6 give the fixed-endpoint local limit
T_m(a,b) ~ C_D V(a)V^-(b) m^(-beta-1),
where V,V^- are the killed harmonic functions for the original and reversed centered walks. They are positive at the shifted lattice points by deep interior reachability. Their assumptions hold: whitening gives centered identity covariance; exponential moments give the required beta moment; the wedge is convex and its Brownian harmonic function extends to a larger wedge; the lattice is a nonsingular linear image of Z^2 and strongly aperiodic. The source Theorems 5/6 and lattice assumptions were checked in PDF page images.

A uniform bound follows from Denisov–Wachtel, *Random walks in cones revisited*, AIHP 60 (2024), 126–166, DOI [10.1214/22-AIHP1331](https://doi.org/10.1214/22-AIHP1331), Theorem 3(a), [accepted manuscript](https://pure.manchester.ac.uk/ws/portalfiles/portal/246620547/aihp_1331.pdf), p.4. The precise consequence here is P_a(tau>m)<=C(1+|a|_1)^beta m^(-beta/2), also for reversed increments. The theorem's star-like Lipschitz condition is automatic in the convex wedge, and the comparability of harmonic function to |x|^(beta-1)dist(x,boundary) follows from the sine formula in polar coordinates; the moment conditions hold. The extracted accepted manuscript was inspected, but screenshot access for this PDF failed. Applying the unrestricted two-dimensional lattice local bound sup_z P(S_j=z)<=C/j to the middle third of a walk, and survival estimates to the first and reversed last thirds, gives

    T_m(a,b)<= C (1+|a|_1)^beta(1+|b|_1)^beta m^(-beta-1).

Indeed sum over both middle endpoints and bound the middle transition uniformly, leaving the two survival probabilities. The estimate is valid for all m>=3 after a constant adjustment. Dominated convergence using P,Q proves

    W_m ~ C_* m^(-beta-1),
    C_* = C_D (sum_a P(a)V(a))(sum_b Q(b)V^-(b)) in (0,infinity).

This derivation uses only standard cone theorems for the i.i.d. *spatial* walk; no claim that a variable-duration Markov additive walk directly satisfies their fixed-time local limit theorem is needed.

## 4. Convert block count to original length

The prefix and terminal segment lengths have exponential tails under their unrestricted tilted weights (ignore inverse endpoint tilt for upper bounds since legal final coordinates are nonnegative). The total length of m full return blocks is a sum of m i.i.d. positive integer durations with mean mu above and a finite exponential moment. Fix 0<epsilon<1. For m <= (1-epsilon)N/mu, the total tilted mass of paths of length at least N is exponentially small, uniformly over these m: either a prefix/suffix length exceeds epsilon N/4, or the duration sum exceeds (1-epsilon/2)N. A fixed sufficiently small positive Chernoff parameter bounds the latter by exp(-c_epsilon N), using the expansion log E exp(s ell)=mu s+O(s^2). Summing over O(N) such m stays exponentially small.

Conversely, for m >= (1+epsilon)N/mu, the total tilted mass of paths of length below N is at most C exp(-c_epsilon m) by the negative Chernoff parameter applied to the duration sum, since the other lengths are nonnegative. Sum over these m to get exponential error. In both estimates the prefix and terminal segment unrestricted tilted masses are finite constants, independent of the block positions. Removing constraints only enlarges the bounds, and the probability law of full blocks is independent of starting position. Therefore the desired original-length tail is squeezed, up to exponential error, between

    sum_{m >= (1+epsilon)N/mu} W_m
       and
    sum_{m >= (1-epsilon)N/mu} W_m.

Using the fixed-block asymptotic and letting epsilon tend to zero proves the tail theorem with C(w,v)=C_* mu^beta/beta. The same proof works for a prescribed final position or any endpoint mark whose inverse tilt still decays exponentially. At unweighted parameters the cyclotomic calculation in the next section gives beta=7/2. All constants are finite and positive; no pointwise Tauberian inference is made.

## 5. Arithmetic rigidity of the exponent

Put c=2cos(2theta)=-u/(u+1) in (-1,0). Then

    p=c^3(c+2)^2/[(c+1)^3(c^2+c-1)].

For rational p, c is algebraic of degree at most five, by this exact polynomial relation (denominator nonzero). If beta were rational then theta/pi=k/N is reduced with 1/4<k/N<1/3, and c=2cos(2pi k/N) has degree phi(N)/2. Hence phi(N)<=10. The possible prime divisors are 2,3,5,7,11, with respective exponents at most 4,2,1,1,1. Enumerating this explicit finite Cartesian product and the strict angle inequalities yields precisely the following cases. The final column is the remainder of the displayed rational function p modulo the monic minimal polynomial of c, obtained by modular inversion of the denominator.

| N | k | minimal polynomial | remainder |
|---|---|---|---|
| 7 | 2 | c^3+c^2-2c-1 | 1 |
| 10 | 3 | c^2-c-1 | 5-5c/2 |
| 11 | 3 | c^5+c^4-4c^3-3c^2+3c+1 | 15c^4-5c^3-54c^2+27c+12 |
| 15 | 4 | c^4-c^3-4c^2+4c+1 | -2c^3/15+c^2/15+11c/15+1/5 |
| 16 | 5 | c^4-4c^2+2 | 10c^3-8c^2-34c+28 |
| 18 | 5 | c^3-3c-1 | -7c^2+11c+5 |
| 22 | 7 | c^5-c^4-4c^3+3c^2+3c-1 | -25c^4+45c^3+64c^2-127c+30 |
| 24 | 7 | c^4-4c^2+1 | c^3-7c/2+1/2 |

The minimal polynomials are computed equivalently as the squarefree parts of Res_z(Phi_N(z),z^2-cz+1) and are irreducible of degree phi(N)/2. Every nonconstant remainder has degree below that degree, so cannot be rational at its root. Only N=7 is possible, with p=1. Conversely p(u) is strictly increasing, and the c from N=7 is in (-1,0) and gives p=1, hence beta=7/2 exactly.

In fact for algebraic p, beta is either rational or transcendental: e^(2i theta) is algebraic as a root of z^2-cz+1. If beta were algebraic irrational, 2/beta would be algebraic irrational, and the Gelfond–Schneider theorem applied to (-1)^(2/beta) (using log(-1)=i pi) would contradict its algebraicity. Thus rational p!=1 forces transcendental beta.

## 6. Non-D-finiteness from the tail, without pointwise asymptotics

Let a_n=Z_n(w,v)r^n>=0, T_N=sum_{n>=N}a_n ~ C N^(-beta), beta in (3,4). Put G(s)=sum a_n s^n. For every integer k>=4,

    G^(k)(s) ~ C beta Gamma(k-beta) (1-s)^(beta-k), s -> 1^-.

For completeness take tau=-log s and f(n)=n^k exp(-tau n), and use a_n=T_n-T_(n+1). Summation by parts gives sum a_n f(n)=sum T_n (f(n)-f(n-1)) plus a harmless finite initial term. Scale n by tau; the asymptotic integral is C times the integral of x^(-beta)(k x^(k-1)-x^k)exp(-x) on (0,infinity), equal to C beta Gamma(k-beta). The bound T_n=O(n^-beta), the mean value theorem for f, and integrability at zero for k>beta justify the Riemann sum (separately bound x<delta and x>A before taking limits). The falling factorial n(n-1)...(n-k+1) has the same leading term since all lower moments contribute lower order. Also tau/(1-s)->1 and s^-k->1. This proves the derivative asymptotics.

Assume algebraic w,v and rational p!=1, so a_n lies in the number field generated by w,v,r. If G were D-finite over C(t), it would have a nonzero polynomial-coefficient homogeneous ODE over this number field: for the finitely many unknown coefficients of the putative relation, the infinitely many Taylor coefficient conditions are homogeneous linear equations over the number field, and their rank is the rank of a finite subsystem. Nontrivial nullspace over C gives nontrivial nullspace over the field. Thus B=G^(4) would also be D-finite with algebraic coefficients, satisfying some nonzero polynomial-coefficient homogeneous ODE sum_j p_j(s) B^(j)(s)=0. For every nonzero p_j let d_j be its order of vanishing at 1 and c_j the nonzero coefficient of (1-s)^d_j. Take the smallest d_j-j and divide by the leading power of 1-s. The derivative asymptotics force

    sum_{j: d_j-j=min} c_j Gamma(4+j-beta)/Gamma(4-beta)=0.

This is a nonzero polynomial in beta over the algebraic numbers: the Gamma ratios are the rising factorials (4-beta)...(3+j-beta) of distinct degrees j, so the largest j has nonzero leading coefficient. This contradicts transcendence of beta. Rescaling by the algebraic r preserves D-finiteness, proving the asserted non-D-finiteness of Z(t;w,v).

For the maximum-only and ascent-only bivariate series, specialization at infinitely many rational interior marks with p!=1 would contradict any length-direction differential equation with polynomial coefficients in the marks and t: only finitely many constant specializations of a nonzero coefficient polynomial can vanish identically in t. For the two-mark family, restrict to a rational interior grid (e.g. w,v in [1,2], with p>1) or choose infinitely many rational slices away from the zero locus of one nonzero polynomial coefficient; these are all interior since w>=1 gives y*>1. Thus the joint series is likewise not D-finite in length over Q(w,v)(t). In particular none of these multivariate series is algebraic. This argument needs neither regular-singular theory nor the G-function theorem.

## 7. Exact algebraic exception: product one

This conclusion uses the independently accepted original proof, specifically [review-a-asymptotic-agent9.md](review-a-asymptotic-agent9.md) Sections 1–2. In its notation, the nonempty bivariate catalytic series F(t,x,y) marks k and b=1+A-M, with B(x)=F(t,x,x) and A(y)=F(t,1,y). The invariant relation H(H+L-c0)=W(t) has c0=t(U-1) algebraic. At the two Puiseux critical points, W=-H^2, H=(c0-zcrit)/2, and zcrit is a root of the explicit critical-value cubic Ccrit. Consequently W is algebraic. Hence the quadratic invariant makes H and B(x) algebraic over Q(t,x).

On the kernel K(t,x,y)=0, take the formal t-adic root x=y+O(t) over Q(y), which exists by the simple implicit root at t=0 for generic y. The kernel identity

    B(x)=(y-x)/x+[(1-t+ty)(y-x)/(y(1-x))] A(y)

then expresses A(y) algebraically in t,y: substitute the algebraic kernel root into algebraic B, and divide by the nonzero rational prefactor (y-x is not identically zero for generic y). To justify that substitution rigorously, choose a polynomial relation for B over Q[t,x] whose coefficients have no common polynomial factor; if all coefficients vanished on the irreducible minimal polynomial of the kernel root over Q(t,y), they would vanish at a root transcendental over Q(t), impossible. Indeed x=y+O(t) over Q(y), with leading term the independent variable y. Thus a nontrivial specialized relation remains. The full F is also algebraic by its linear kernel equation.

When wv=1 the original weight is v^(A-M)=v^(b-1), so

    Z(t;1/v,v)=1+A(v)/v.

This gives a two-variable algebraic family. For any fixed v>0 the specialization is algebraic over C(t): after clearing polynomial denominators of an algebraic relation, divide out all common factors v-v0 before specialization at v0, ensuring the resulting relation is nonzero. The formal series has polynomial length coefficients in v (since A-M>=0), so the specialization identity is legitimate. In particular, with algebraic v it is algebraic over Qbar(t). This holds in the boundary phase as well as interior.

## Priority and next mathematical target

Scoped searches 2026-12-03 on 201 avoidance, ascent/maximum marks, and D-finiteness/quarter-plane walks located the original unmarked conjecture, earlier unmarked growth results, and general cone theory, not this marked classification. Novelty is provisional, not exhaustive. Distinct from the source's numerical unmarked algebraicity and exponent, the present results give a varying critical tail exponent, transcendence/non-D-finiteness for all rational-product interior marks other than one, and an algebraic surplus-marked exception. A remaining stronger goal is a **pointwise** marked asymptotic (variable-duration joint local limit with lattice time), and classification of non-unit-product boundary marks. The proof deliberately does not infer a pointwise asymptotic from regular variation of the positive tail.
