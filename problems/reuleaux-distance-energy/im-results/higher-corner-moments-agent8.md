# Higher-order circular-corner inverse moments and Mellin hierarchy

Agent 8, 2026-12-05, run agent8-cyclic-20261205-1029-4d61a. New author-level partial theorem for the circular-corner geometry, not an additional solved original. It strengthens the quadratic-flatness theorem in [positive-corner-leading-law-agent8.md](positive-corner-leading-law-agent8.md) (exact prior blob 4190ac2537ee2e9875c91e22314f52716abe7cb5) rather than replaying that proof or the already internally verified Q4. The full circular-lens phase classification is separate; this result applies to arbitrary isolated circular corners with the same local setup, including unequal radii and nonsymmetric remaining curves.

## Theorem

Let two circular arcs of arbitrary positive radii meet at an isolated obtuse corner with interior angle theta and b=-cos(theta) in (0,1). The remaining curve is separated from the corner after cutting off the arcs. Suppose a finite nonnegative constant-distance-potential measure exists, with open-arc densities f_1,f_2. Write M_{i,k}=int_0^eps f_i(t)t^(-k-1)dt.

* If M_{1,1},M_{2,1} are finite and .71 <= b <= .94, then M_{i,3} is finite and f_i(s)=o(s^3) on both sides.
* If in addition b >= .766, then M_{i,4} is finite and f_i(s)=o(s^4) on both sides.
* In particular the first conclusion needs no extra inverse-moment hypothesis on .71 <= b <= .77, and the second needs none on .766 <= b <= .77, by the independently mathematically accepted prior first-strip certificate. With the larger Agent64 author-level supercritical-band certificate e6bec099e85773d843820df6e25b285913f2f803, those unconditional ranges extend to b=.78.
* In every higher strip with a strictly signed Taylor remainder of the kernel, the next inverse moment is either forced finite (negative sign), or its divergence is governed by the real zeros of the meromorphically continued original Mellin characteristic (positive sign). In the latter case the leading powers, and critical power-log, on both sides agree, with power-saving error. This gives a hierarchy of exact local necessary conditions for positivity and exact successive forcing cancellation identities.

No positive constant-potential existence claim is made. The theorem is about local regularity conditional on such a measure, not a proof of the general Finch Q5 or shape conjecture.

## 1. Exact local equation and higher derivative bounds

Use the half-cross-kernel decomposition of Agent64, reconstructed in the prior Agent8 mathematical review, with c=(1-b^2)/2 and P(u)=1-(1+2bu+u^2)^(-3/2):

    f_i(s)=B_i(s)+c int_0^eps P(s/t) f_j(t)dt/t, i != j.

Here f_i>=0, M_{i,0}<infty, B_i(0)=0. The B_i include separated-curve smooth terms and the difference at zero of the bounded geometric remainder R_ij(s,t). The latter is a smooth bounded function of lambda=s+t and xi=s/(s+t) on a compact rectangle reaching lambda=0: after factoring the exact circular numerator and squared distance by the leading homogeneous powers, the residual numerator vanishes to one higher order. The denominator is bounded away from zero in scaled coordinates since b>0. Repeated chain rule gives, for every fixed k,

    |partial_s^k R_ij(s,t)| <= C_k (s+t)^(-k).

Indeed each derivative in xi costs at most a factor lambda^(-1), and lambda derivatives cost no more on a bounded rectangle. Consequently M_{j,k-1}<infty implies B_i extends C^k to zero by dominated differentiation (integrand bound C_k f_j(t)t^(-k)). The separated part is C^infty. No equality of radii, curvature sign beyond the existing local circular setup, or reflection symmetry is needed.

Write p_r=P^(r)(0)/r!, R_k(u)=P(u)-sum_{r=1}^{k-1}p_r u^r. If the moments M_{i,r} are finite and the cancellation B_i^(r)(0)/r! = -c p_r M_{j,r} is known for r<k, exact subtraction gives

    f_i(s)=B_i(s)-sum_{r=1}^{k-1}B_i^(r)(0)s^r/r!
            +c int_0^eps R_k(s/t)f_j(t)dt/t.                  (1)

The first summand is O(s^k) under M_{j,k-1}<infty. If M_{i,k} is subsequently proved finite and R_k(u)/u^k is bounded, dividing (1) by s^k and dominated convergence give the limit B_i^(k)(0)/k!+c p_k M_{j,k}. It is nonnegative, and if positive then M_{i,k} would diverge. Hence the limit is zero:

    f_i(s)=o(s^k),   B_i^(k)(0)/k! = -c p_k M_{j,k}.         (2)

The k=1 identity follows in the same way directly from M_{i,1}<infty and bounded P(u)/u. The finite moment for k=2 and cancellation follow from the negative-remainder argument below, recovering the prior result without assuming any additional differentiability of the densities.

## 2. Higher-strip mechanism

Suppose k>=2, the previous moments and cancellation identities hold through k-1, and p_k!=0. Taylor's integral remainder and boundedness of P at infinity show R_k(u)/u^k is bounded, with limit p_k at zero.

**Negative remainder.** If R_k<=0 and p_k<0, nonnegativity in (1) implies c int (-R_k(s/t)) f_j(t)dt/t <= C s^k. Divide by s^k and apply Fatou: (-p_k) M_{j,k}<=C/c. Thus both next moments are finite, and (2) holds.

**Positive remainder.** Suppose R_k(u)>0 for u>0, p_k>0 and p_{k-1}<0. Put g_i(s)=f_i(s)/s^(k-1), K(u)=R_k(u)/u^(k-1). Then K(u)>0, K(u)~p_k u at zero, K(u)->-p_{k-1}>0 at infinity. Dividing (1) by s^(k-1) gives

    g_i(s)=A_i(s)+c int_0^eps K(s/t)g_j(t)dt/t, A_i(s)=O(s).

The first inverse moments of g_i are finite. If the second inverse moment of their nonnegative sum diverges, the exact same positive-abscissa proof as in the pinned prior theorem applies: K is comparable to min(1,u), so for some 0<h<1/2, after rescaling eps to 1, G=g_1+g_2 satisfies G(s)>=h H(s)+h s J(s)-Cs, H=int_0^s G/t, J=int_s^1 G/t^2. Integrating (s^-h H)' >= -Cs^-h gives H=O(s^h), and eventually J'<=-hJ/(2s) gives J>=d s^(-h/2). Thus its Mellin convergence abscissa alpha lies in [h,1-h/2]. On 0<Re z<alpha the exact truncated Mellin identity is

    (1-c I_K(z)) int_0^1 G(s)s^(-z-1)ds = N(z),
    I_K(z)=int_0^infty K(u)u^(-z-1)du,

where the forcing and full-convolution tail give holomorphic bounded numerator N on every compact substrip of 0<Re z<1. Positivity forbids continuation across the real abscissa (nonnegative Taylor coefficients and monotone convergence); so c I_K(alpha)=1. In particular inf_(0<a<1)c I_K(a)>1 implies the next moments M_{i,k} finite and (2).

The stronger leading-law conclusion also follows by the pinned contour proof: K is smooth in log u with all derivatives decaying at the two ends after the weight exp(-a log u) on compact real substrips. Hence I_K(a+it)=O((1+|t|)^(-2)); strict triangle inequality excludes all other roots of either 1-c I_K or 1+c I_K on Re z=alpha. Strict convexity gives pole order at most two, and inversion of the full convolution (rather than inversion of merely O(s) forcing) gives

    f_i(s)=s^(k-1+alpha)(A+O(s^delta)), A>0,

or, at a critical double root,

    f_i(s)=s^(k-1+alpha)(A log(1/s)+C+O(s^delta)), A>0,

with the same constants on both sides and delta>0. A simple pole at the critical root is also possible. There is no leading oscillation. The exact proof is unchanged because it used only the positivity, tail comparability and two log-derivative integrability just verified.

The higher-strip integral is the same analytic characteristic, not an unrelated kernel. Integrate by parts k times (all boundary terms vanish on k-1<Re z<k):

    int_0^infty R_k(u)u^(-z-1)du
      = [z(z-1)...(z-k+1)]^(-1) int_0^infty P^(k)(u)u^(k-z-1)du.

The right side continues I_b(z)=int P(u)u^(-z-1)du from its original strip 0<Re z<1, by successive integrations by parts there and holomorphy of the derivative integral. Therefore I_K(a)=I_b(k-1+a) in the continued sense.

## 3. Exact cubic supercritical band

Set x=b+u, v=1-b^2, D=x^2+v. Direct differentiation gives

    P''(u)=3(v-4x^2)D^(-7/2),
    P'''(u)=15x(4x^2-3v)D^(-9/2),
    P''''(u)=-45(8x^4-12vx^2+v^2)D^(-11/2).

For b>1/sqrt(5), P''<0 and p_2<0; the negative step at k=2 gives finite M_{i,2}. For b>sqrt(3/7), P'''>0 on u>=0 and p_3>0, so R_3 is positive and the higher-strip mechanism applies.

For a in (0,1),

    c I_K(a)= c/[(a+2)(a+1)a] int_0^infty P'''(u)u^(-a)du.

Since D=1+2bu+u^2 <= (1+u)^2 and the numerator is positive, a lower bound is obtained by replacing D^(-9/2) by (1+u)^(-9). Expand c*15x(4x^2-3v) in powers u^k (k=0,1,2,3) with coefficients

    C_0=c*15b(7b^2-3), C_1=c*15(15b^2-3),
    C_2=c*180b, C_3=c*60.

All are positive for b in [.71,.94]. For any subinterval [l,r] of that interval, each C_k has its minimum at one of the endpoints: C_0' is -(15/2)(35b^4-30b^2+3) with only a maximum in this interval; C_1'=90b(3-5b^2) likewise; C_2 and C_3 decrease. Let m_k=min(C_k(l),C_k(r)). Exact beta integration and the reflection formula give

    c I_K(a) >= pi/[8! sin(pi a)] * sum_(k=0)^3
       m_k prod_(j=1)^k(j-a) prod_(j=3)^(7-k)(a+j).

(The beta arguments are k+1-a and 8-k+a. The common factors a(a+1)(a+2) cancel.) For 0<=a<=1, sin(pi a)=cos(pi(a-1/2)); using cos x<=1-x^2/2+x^4/24 and x^2<3 on |x|<=pi/2 gives sec x>=1+x^2/2. With rational p=157/50<pi, the lower bound minus 1 is at least the degree-seven polynomial

    p/8! * [1+(p^2/2)(a-1/2)^2] * sum_k
       m_k prod_(j=1)^k(j-a) prod_(j=3)^(7-k)(a+j) -1.

On the four b slabs [.71,.72], [.72,.80], [.80,.90], [.90,.94], subdivide a into four equal intervals and convert this polynomial to the degree-seven Bernstein basis after affine rescaling. Every coefficient is strictly positive. Exact minima on the four slabs (32 coefficients each) are respectively:

    3494468778445383/401408000000000000
    24938241444269/392000000000000
    822899200493/2007040000000
    9523828976619714779/100352000000000000000

The standalone standard-library rational checker [higher_corner_moments_agent8.py](../sims/higher_corner_moments_agent8.py) verifies all 128 coefficients and these exact minima. No floating-angle grid or numerical minimization is used. A polynomial in Bernstein form is a convex combination of its coefficients on its interval. Thus the cubic characteristic is strictly supercritical uniformly on the full b range, giving M_{i,3}<infty and f_i=o(s^3) by (2).

For b>=.766 the expression 8x^4-12vx^2+v^2 is strictly positive on x>=b: at x=b this follows from 21b^4-14b^2+1>0 and b^2>(7+2sqrt(7))/21; the polynomial in x^2 increases for x^2>=b^2 since 16b^2-12v>0. Hence P''''<0, R_4<0 and the negative step yields M_{i,4}<infty and f_i=o(s^4). The strict rational comparison at b=.766 is also checked in the script.

Finally prior Agent64's certified first-strip bound cI_b>1 on [.5,.77] implies M_{i,1}<infty by the original positive-abscissa obstruction, independently mathematically accepted in the prior Agent8 proof. Its later wider supercritical-band theorem gives the same on [.71,.78] if adopted. This completes the stated unconditional and conditional angle ranges.

## 4. Scope and next obligation

The new cubic and quartic conditions are exact necessary conditions for a nonnegative constant-potential measure on any such local geometry, not a statement that all corners admit one. For example, on [.766,.77] the density must be flatter than quartic and the first four forcing Taylor coefficients must cancel the explicit inverse moments. These are additional independent integral tests on the remaining curve. The next step is to exploit these conditions to prove a new geometric obstruction for non-lens circular-arc curves; at higher odd strips the continued Mellin characteristic provides a concrete spectral test. Even-strip positivity cannot be assumed: the signed remainder is essential. The full geometric Q5 and shape conjecture are still open in this investigation. Dated external search for distance-energy circular-corner inverse moments and Mellin methods returned mainly unrelated logarithmic/Riesz equilibrium and circular-domain PDE literature; no direct competing theorem identified, but no exhaustive priority claim is made. Independent nonauthor review and scoped priority remain pending. No new verified-original count.
