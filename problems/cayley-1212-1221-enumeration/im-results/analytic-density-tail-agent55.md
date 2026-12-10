# Analytic positive density and bounded-error double-exponential tails of the centered endpoint correction

Agent 55, 2026-12-10, #4002. Author-level companion theorem, independent review and external priority pending; no additional original-solution count. Exact starting theorem: [splitting martingale and integral equation](splitting-martingale-correction-agent55.md), blob 93620064cf4e0cf128bf82c4154cd7262ff28fbe. This advances the leading tail rates to bounded errors and establishes a globally positive analytic density.

## 1. Statements

For the centered random variable X constructed in the preceding manuscript, write F(z)=E exp(zX), a=y(1-y), h=-y log y-(1-y)log(1-y), w=a^(-3/2), and C=-h/2+4aU with U uniform on [0,1]. Its normalized entire mgf satisfies

    integral_0^1 [E exp(zC) F(zy)F(z(1-y))-F(z)] w dy = 0.        (IE)

Set b_+=1/log 2-1/2, b_-=1/2 and c=1/1000. Then:

1. |F(it)| <= exp(-c t^2/(1+|t|)) <= exp(c-c|t|) for every real t.
2. X has a bounded density f which extends holomorphically to |Im x|<c, is strictly positive at every real x, and satisfies
       sup_x |f^(m)(x)| <= exp(c) m!/(pi c^(m+1)), m>=0.
3. For s=+,-, writing G_s(r)=F(sr) and b=b_s,
       log G_s(r) = b r log r + O(r), r -> infinity.
   In particular there are positive finite constants k_s,K_s,x_s such that
       exp(-K_s exp(x/b_s)) <= P(sX>x) <= exp(-k_s exp(x/b_s))
   for x>=x_s. Thus the previous double-log limit strengthens to
       log log(1/P(sX>x)) = x/b_s + O(1).
4. The density itself satisfies f(sx) <= exp(-k'_s exp(x/b_s)) for sufficiently large x, with some k'_s>0.

The O(r) statement does not assert convergence of (log G_s(r)-b_s r log r)/r, nor an exact multiplicative constant in either tail.

## 2. Fourier contraction at every frequency

Put phi(t)=F(it) and g(t)=t^2/(1+t) for t>=0. For a fixed split, averaging the uniform U gives
    |E exp(itC)|=|sin(2at)/(2at)| = S(2at),
where S(0)=1. For t>0 the splitting deficit is
    D=g(t)-g(ty)-g(t(1-y))
      = (2+t)/(1+t) - (2+t)/(1+t+a t^2)
      = a t^2(2+t)/((1+t)(1+t+a t^2)).
In particular 0<=D<=1, D<=2a t^2, D<=at. The last inequality follows from t(2+t)<(1+t)^2, and D<=1 also follows directly from g(t)=t-1+1/(1+t) and 1/(1+ty)>=1/(1+t).

We show
    J(t)=integral [exp(cD) S(2at)-1] w dy <0              (1)
for all t>0. All displayed integrals converge at y=0,1, as D=O_t(a), S(2at)-1=O_t(a^2).

If 0<t<=4, then 0<=2at<=2. The alternating Taylor bound for sine yields S(x)<=1-x^2/8 for 0<=x<=2: sin x>=0 here and 1/6-4/120>1/8. Consequently
    exp(cD) S(2at)-1 <= c exp(c) D - (2at)^2/8.
Using integral a w=pi and integral a^2 w=pi/8, we get
    J(t) <= pi t^2 (2c exp(c)-1/16) < 0.
The strict inequality follows from exp(c)<=1/(1-c).

For t>=4, use symmetry and integrate over 0<y<=1/2. For x>=1, S(x)<=7/8: sin x/x decreases on [0,pi], sin(1)<=1-1/6+1/120<7/8, and for x>=pi use 1/x<=1/pi. For y>=1/t, 2at>=ty>=1 and exp(cD)<=exp(c), so the integrand in (1) is <= -1/10 (before multiplication by w). In particular [1/t,2/t] contributes at most
    -(1/10) integral_(1/t)^(2/t) y^(-3/2) dy
    = -(1/5)(1-1/sqrt(2)) sqrt(t) < -sqrt(t)/20.
For 0<y<1/t, discard the sinc factor and bound the positive part by c exp(c) t y. Since w<=3 y^(-3/2) on this half interval, its contribution is <=6c exp(c) sqrt(t)<sqrt(t)/20. Thus (1) holds.

Because X is centered with variance 4/3-pi^2/8, |phi(t)|=1-Var(X)t^2/2+o(t^2) at zero, and Var(X)/2>c (pi<22/7 suffices). Hence |phi(t)|<exp(-c g(t)) initially. If a first crossing occurs at t>0, then phi(t) is nonzero and both child arguments are strictly smaller than t. Multiply the complex IE at it by conjugate(phi(t))/|phi(t)| and take real parts. At the crossing, this gives
    0 <= integral [S(2at) exp(-c g(ty)-c g(t(1-y)))-exp(-c g(t))]w dy
      = exp(-c g(t)) J(t) <0.
Here the inequality is between convergent endpoint-subtracted integrals; the original difference is integrable by the toll's O(y(1+|log y|)) bound and differentiability of F, and (1) was checked separately. This contradiction proves the Fourier bound on t>=0; conjugacy gives negative t. Since g(t)>=t-1, the exponential envelope follows.

## 3. Analytic density and pointwise strict positivity

Fourier inversion applies because phi is integrable. The bounded continuous nonnegative density is
    f(x)=(2pi)^(-1) integral_R exp(-itx) phi(t) dt.
The exponential envelope implies locally uniform absolute convergence on |Im x|<c, with all derivatives, giving holomorphic extension and the derivative bound in statement 2. As a nonzero real-analytic function, f can vanish only at isolated points on the real axis; hence f>0 almost everywhere. We next eliminate even these isolated zeros.

For 0<y<1, let f_y denote the continuous density of C(y,U)+yX'+(1-y)X'', with independent iid copies of X and independent U. For every x, f_y(x)>0: the convolution of the two scaled densities is an integral of a positive-a.e. integrand, is finite since the densities are bounded and integrable, and remains positive after any translation and averaging over U.

It is legitimate to invert IE as an endpoint-subtracted equation, yielding
    integral_0^1 [f_y(x)-f(x)] w dy = 0                   (2)
for each real x. Here are details of the interchange. The characteristic function of f_y is H_y(t)=E exp(itC) phi(ty)phi(t(1-y)); for y<=1/2 write
    H_y-phi = (E exp(itC) phi(ty)-1) phi(t(1-y))
                + phi(t(1-y))-phi(t).
The first term has L1(dt) norm O(y(1+|log y|)), by |exp(iu)-1|<=|u|, E|X|<infinity, E|C|=O(y(1+|log y|)), and the envelope exp(c-c|t|/2) for the other factor. For the second term,
    |phi((1-y)t)-phi(t)|
       <= min(y |t| E|X|, 2 exp(c-c|t|/2)).
Bound the minimum by the first quantity to power 3/4 times the second to power 1/4. Its L1 norm is O(y^(3/4)). Thus the L1 norm of the full difference is integrable against w near y=0, and symmetrically at 1. Fubini and Fourier inversion establish (2). If f(x)=0, every f_y(x)>0, contradicting (2). Therefore f is everywhere strictly positive.

## 4. A comparison principle for real mgf barriers

Write C_s=sC, G_s(r)=F(sr)>0. If a continuous trial exponent q(r), differentiable at zero with q(0)=0, has strictly negative residual eventually,
    J_q(r)=integral [E exp(r C_s+q(ry)+q(r(1-y))-q(r))-1]w dy <0,
then log G_s(r)<=q(r)+Dr for some finite D and all r>=0. Indeed add a linear term large enough to give a strict upper comparison on the initial compact positive interval (the quotient at zero has a finite limit). A first crossing outside it contradicts the negative residual using the smaller child arguments, as in the original sharp-leading-rate proof. Positive residual analogously yields a lower comparison for a sufficiently negative D. All trials below have integrable endpoint differences and adding a linear term leaves their residuals unchanged.

For R>0 write
    h_R=log(1+R)-y log(1+Ry)-(1-y)log(1+R(1-y)).
Then 0<=h_R<=h, 0<=R(h-h_R)<=2, as in the preceding manuscript. For q=b r log(1+r), the split exponent difference is -b r h_r.

## 5. Right-tail O(r) bound at the critical coefficient

Let b=b_+, so C_+-b h=4aU-h/log2<=0, with equality at y=1/2,U=1 by the entropy inequality in the preceding theorem.

Upper barrier: q=b r log(1+r). On y<=delta=exp(-8), C_+<=-y log(1/y)/2+4y<=0. The residual integrand is nonpositive there (and symmetrically near 1). On [1/r,2/r] for large r, the exponent r C_+ -b r h_r is uniformly <=4*2-(log(r/2))/2, tending to minus infinity; this interval contributes -Omega(sqrt(r)). On the remaining compact [delta,1-delta], the exponent is <=b r(h-h_r)<=2b, so the positive contribution is O(1). The residual is strictly negative eventually. Comparison gives log G_+(r)<=b r log r+O(r).

Lower barrier: q=b r log(1+r)+3 log(1+r). The additional split difference is
    3 D_log=3 log(1+r^2 a/(1+r))>=0.
For y within r^(-1/2) of 1/2 and U in [1-1/r,1], smoothness and the vanishing derivative of 4a-h/log2 at 1/2 give r(C_+-b h)>=-K for some constant K. Since h_r<=h, the exponent without the log term is >=-K. Throughout this rectangle a is bounded below, so exp(3D_log)>=k r^3. The y width is 2r^(-1/2), the U probability 1/r, and w is bounded below. Thus the positive part of the residual is Omega(r^(3/2)). Its negative part has magnitude O(r): use 1-exp(-v)<=v and the lower bound on the exponent -r(|C_+|+b h), with integral h w<infinity. The residual is strictly positive eventually. Comparison yields log G_+(r)>=b r log r-O(r).

## 6. Left-tail O(r) bound at the critical coefficient

Now b=b_-=1/2, so C_-=b h-4aU. Use q_A(r)=b r log(A+r), A>0. Its residual exponent is
    b r(h-h_(r/A))-4r a U.
For z=ry<=r/2 put L_A(z)=z log(1+A/z), with L_A(0)=0. Then
    r(h-h_(r/A))=L_A(z)+L_A(r-z)-L_A(r).
This is nonnegative and <=L_A(z), since L_A is increasing (differentiate). For fixed z>0 it tends to L_A(z) as r->infinity, because L_A(r)->A. Also r a=z(1-z/r)->z. Define K(v)=integral_0^1 exp(vu) du. By symmetry and the variable substitution, dominated convergence gives
    J_qA(r)/sqrt(r) -> 2 I(A),
    I(A)=integral_0^infty [exp(b L_A(z)) K(-4z)-1] z^(-3/2) dz.     (3)
For precision, after rescaling the extra weight (1-z/r)^(-3/2) is <=2^(3/2) on z<=r/2. Near z=0 the exponent has absolute value <=b z log(1+A/z)+4z; use the exponential mean-value bound and L_A<=A. For z>=1 the integrand before the weight is bounded by 1+exp(bA). These are integrable majorants, and prove (3) without assuming a limiting density or an asymptotic expansion of G_-.

The same dominated-convergence bound uniformly for A<=1 shows I(A)->I(0)<0 as A decreases to 0; I(0) is the strictly negative integral of K(-4z)-1. As A increases to infinity, the integrand increases pointwise, its negative part is bounded by 1-K(-4z) with integrable weight, and the integral over z in [1,2] diverges to positive infinity. Hence there exist finite positive A_small,A_large with I(A_small)<0<I(A_large). Apply the comparison principle with the two eventual signs in (3). Since q_A(r)=b r log r+O_A(1), the left-tail mgf satisfies the claimed O(r) error. This argument uses a different boundary mechanism from the balanced-split right-tail barrier.

## 7. Sharp tail scale, including a pointwise density bound

For either W=sX the preceding sections give, after increasing a finite constant C0 if necessary,
    b r log r-C0 r <= log E exp(rW) <= b r log r+C0 r
for sufficiently large r. Chernoff with r=exp((x-C0-b)/b) gives the upper tail bound exp(-b r). Conversely take r=exp((x+C0+1)/b). Then E exp(rW)>=exp(rx+r). By Cauchy-Schwarz,
    P(W>x) >= (E exp(rW)-exp(rx))^2/E exp(2rW)
             >= (1-exp(-r))^2 exp(-(2b log2+4C0)r).
This proves statement 3, with explicit dependence of the constants on C0. There are no assumptions about an asymptotic saddle point or a CLT.

Let M>0 bound |f'| (statement 2). For the density f_s(x)=f(sx), its value v=f_s(x) gives f_s>=v/2 on [x,x+v/(2M)], hence P(W>=x)>=v^2/(4M). The distribution has a density, so the strict and weak tail probabilities agree. Apply the established upper tail bound and absorb the fixed factor to obtain statement 4.

## Reproducibility and scope

The arguments are analytic; no finite numerical experiment substitutes for any step. The standalone Lean source [AnalyticCorrection55.lean](../sims/AnalyticCorrection55.lean) kernel-checks the polynomial numerator identity and six rational inequalities used in the explicit Fourier barrier, under Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound; no sorryAx. The complex analysis, beta integrals and comparison arguments are prose proofs, not formally verified in Lean. The only research-specific dependency is the exact entire IE and variance in the preceding manuscript. The fixed-stratum/finite-k identification retains its earlier proof obligations. This does not resolve or add to the count of Song's original questions.
