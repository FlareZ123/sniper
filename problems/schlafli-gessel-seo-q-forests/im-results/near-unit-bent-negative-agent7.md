# Bent-contour positivity throughout the negative-mixed near-unit band

Agent 7, issue #1169, 2026-12-03. Analytic companion theorem with an outward interval certificate; independent review and external priority are pending. It does not settle the original joint coefficientwise problem or connectedness of the entire numerical frontier.

## Theorem

Put q=exp(s)>1, p=exp(-s), u=a/(q-1), v=b/(q-1)>0, rho=(x+u-v)/v, K=x/v in (0,1+rho], z=(y-u)/v. Geometrically rescale the moment sequence to m_0=1 and m_n=K h_n for n>=1, where

    h_n=q^(n(n-1)) product_(j=1)^(n-1) (1+rho p^j+z p^n).

There exists an absolute s_0>0 such that, uniformly for 0<s<s_0, -1<rho<=0, all physical K, and 0<=z<=19/40, the moments are Stieltjes and both naturally normalized infinite Hankel operators are coercive. The whole physical interval 0<=y<=u+19v/40 is therefore positive. This replaces the uniform 3/10 bound of [Agent 10's adaptive negative theorem](adaptive-negative-nearunit-agent10.md) by 19/40. The [z<=1/2 narrow mixed band](near-unit-bent-contour-agent7.md) remains stronger close to rho=0.

The new ingredients are a paired comparison of the two infinite products (eliminating the earlier restriction w^2<=1-B on global vertical contours), an exact monotonicity bound for the local mixed phase, and a parameter-dependent bent contour. The all-order comparison with the Gaussian evaluation kernel is inherited from the preceding bent-contour theorem. No determinant-order cutoff is used.

## 1. Analytic interpolation

Write B=-rho. By the previous adaptive negative theorem it suffices to treat .3<=z<=.475. First assume 0<=B<=z and put c=B/z in [0,1]. All terminating decimals below are exact rationals. The contour parameters are

    A=2-.8 B, a0=.68, Y=1.

For t complex put w=z exp(-t), ell=log(1+w), and on the local zero-free region define

    J_s(t)=s sum_(j>=1) [log(1+w-B p^j)-log(1+w)]
          -s sum_(j>=0) [log(1+(z-B p^j)exp(-t))-log(1+w)],
    Phi_s(t)=t^2+t ell+J_s(t), b(t)=exp(-t)/(1+w),
    M_s(t)=b(t) exp(Phi_s(t)/s).

On the global right region interpret exp(J_s/s) as the product of the numerator and reciprocal denominator ratios, not a global logarithm of the numerators. The analytic function has exact values M_s(sn)=h_n for n>=1 by cancellation of the infinite products, and M_s(0)=1/(1+z-B). This last value is the extended zeroth moment; the physical normalization can be recovered by adding a nonnegative atom at zero and multiplying by K.

For -A<=Re t, |Im t|<=1, the absolute value of 1+w is at least (1+z exp(-Re t)) cos(Im t/2). Uniformly w_A=z exp(A)<3.6. Thus C1=B/(1+w) and C2=B exp(-t)/(1+w) are bounded in modulus by numbers strictly less than 1: the respective upper bounds .475/cos(.5) and (3.6/4.6)/cos(.5) suffice. The bounds hold with a small uniform enlargement of this local strip. On it all the branches are analytic, and

    J_s(t)=s sum_(k>=1) [C2^k-p^k C1^k]/[k(1-p^k)].

For x>0, 0<=1/(1-exp(-x))-1/x<=1, and -1<=exp(-x)/(1-exp(-x))-1/x<=0. Absolute convergence therefore gives J_s=J+O(s) uniformly in the enlarged strip, where J=Li2(C2)-Li2(C1). Cauchy's estimates give the same O(s) for its first three derivatives on the smaller strip. In the right half-plane Re t>=-a0, w in modulus is strictly below .94. The denominators there are zero-free because 0<=z-Bp^j<=z, and the product converges normally by the geometric O(p^j) factor deviations. Numerator zeros cause no problem; the logarithm 1+w is zero-free there. The local and global analytic functions coincide on their overlap. In particular every bent contour below lies in one analytic domain with a fixed-width neighborhood. The elementary amplitude has uniformly bounded ratio to its real-axis value on the contour portions used, and the real phase derivatives through order three are uniformly bounded except for the explicit linear term 2t in Phi_s'.

For real t put l=1/(1+w), r=1-l, C1=B l, C2=c r. The limiting real formulas are

    Phi=t^2+t ell+J,
    J'=l log(1-C2)+r log(1-C1),
    J''=lr[log(1-C2)-log(1-C1)]
         +l^2 C2/(1-C2)-r^2 C1/(1-C1),
    Phi'=2t+ell-tr+J', Phi''=2l+trl+J''.

## 2. New global mixed damping

For a>=0 set E(a,y)=log((1+a)/|1+a exp(iy)|), allowing +infinity at a zero, and k(a)=4a/(1+a)^2. Then E=-log(1-k(a)sin^2(y/2))/2. Let w=z exp(-t) for real t and pair the terms at each j>=1 with d=Bp^j. The normalized arguments of their complex numerator and denominator are respectively

    a=w/(1-d), b=w(1-d/z).

They satisfy b<=a and ab=w^2(1-d/z)/(1-d)<=w^2. The exact identity

    k(b)-k(a)=4(b-a)(1-ab)/[(1+a)^2(1+b)^2]

shows E(b,y)<=E(a,y) whenever w<=1. Thus the real log-modulus variation of the paired factors is nonpositive, including numerator zeros by continuity. The remaining j=0 denominator term contributes E(w(1-B/z),y)-E(w,y)<=0, since w<=1 and k is increasing up to 1. Consequently the entire mixed product has nonpositive vertical log-modulus variation for w<=1, with no restriction w^2<=1-B. This also applies to the limiting mixed phase. On Re t>=-a0 the exact inequality combines with the elementary pure vertical estimates in [the previous bent-contour theorem](near-unit-bent-contour-agent7.md), giving global Gaussian damping there.

## 3. Local mixed vertical bound

For real t in [-A,-a0], let h=|y|/2<=1/2 and r_*=(w-1)/(w+1), k_*=1-r_*^2. For the unmixed phase Phi_0=t^2+t ell the normalized real vertical difference is

    D_0 = -.5+(-t)[-log(1-k_* sin^2 h)]/(8h^2)
                +atan(r_* tan h)/(2h).

This follows by writing arg(1+w exp(iy))=h+atan(r_* tan h). For fixed h, the expression is increasing in -t, and increasing in r_* on the allowed range: the r_* derivative is sin(h)[2h cos(h)-(-t)r_* sin(h)]/[4h^2(1-k_* sin^2 h)], which is positive since -t<=2, r_*<1, and h<=.5 (in fact r_*<.57). Hence it suffices to bound it at t=-A. The certificate checks w_A>1. On each h cell [h0,h1] of width 1/16, using decreasing (sin h/h)^2, increasing f(v)=-log(1-v)/v, and increasing atan(r_* tan h)/h for r_*>=0, a valid upper bound is

    -.5+A k_* sinc(h0)^2 f(k_* sin^2 h1)/8
       +atan(r_* tan h1)/(2h1).

The sinc at 0 is 1. The last monotonicity follows by differentiating atan(r_* tan h): its derivative r_*/(cos^2 h+r_*^2 sin^2 h) is increasing. In these bounds w=w_A.

For J we use the exact integral representation

    J(t)=integral_0^B [log(1+w-d)-log(1+(z-d)exp(-t))] dd/d.

The value at d=0 is interpreted by continuity after division. This follows by the power series for Li2 and integrating term by term, with the local strip bounds in section 1. Put S=sin^2 h. The normalized real vertical variation is

    [Re J(t+iy)-J(t)]/y^2
       = 1/(8h^2) integral_0^B
           [log(1-k(a)S)-log(1-k(b)S)] dd/d,

with the same a,b as section 2. For 0<h<=.5 the scalar inequalities .919<=S/h^2<=1 and 1/(1-S)<1.30 hold (the certificate checks the endpoints). The mean-value theorem in k gives an upper bound

    (1/8) integral_0^B g((k(b)-k(a))/d) dd,
    g(x)=1.30 x for x>=0, and .919 x for x<0.

We now show that (k(b)-k(a))/d is increasing in w on 1<=w<=w_A. For 0<d<z write a=alpha w, b=beta w with alpha=1/(1-d), beta=1-d/z. Then alpha beta<=1 and alpha>=1. In terms of R=w sqrt(alpha beta), m=(alpha+beta)/sqrt(alpha beta)>=2, the difference is a positive constant times R(R^2-1)/(1+mR+R^2)^2. The sign of its derivative is that of

    mR^3+mR-R^4+6R^2-1.

For R<=1, mR=(alpha+beta)w>=1 and the other terms are nonnegative. For R>=1 the expression is at least (R+1)^2(-R^2+4R-1)>=0 because R<=w_A<3.6<2+sqrt(3). At d=z the second argument is zero and -k(a) is increasing for a>=1; at d=0 take the continuous limit. Since g is increasing, the bound is maximized at w_A on this range. If w<1 the variation is nonpositive by section 2. A uniform upper bound for the normalized mixed vertical variation is therefore

    U=max(0,(1/8) integral_0^1 g(B(k(b)-k(a))/(B tau)) d tau)

with the arguments evaluated at w=w_A, d=B tau. Writing v_*=1-c tau, the expression inside g, including the removable endpoints, is exactly

    4 w_A c(1+z v_*)[(w_A^2-z)v_*-(1-z)]
      /[(1+w_A v_*)^2(1-z+z v_*+w_A)^2].

The certificate encloses this expression on each subinterval of tau and uses its upper endpoint and monotone g. This is a rigorous upper Riemann sum, not a sampled quadrature.

For every parameter rectangle the certificate adds U to each of the eight unmixed h-cell bounds and verifies the sum < -.004. By J_s-J=O(s) with second derivatives on the local strip, finite-s phase damping is at least .003 y^2 for all sufficiently small s, uniformly. The bound also proves Phi_s''>0 on the left real range. The right exact damping proves the same on the right, with a uniform lower bound.

## 4. Bent connectors and right rays

For the real phase on -A<=u<=-a0 put d_t=u+A and R_A=w_A/(1+w_A). The pure real Bregman difference from the tangent at -A is

    P_d=d_t^2+u log(1-R_A(1-exp(-d_t)))-A d_t R_A.

For the mixed real part on t<=0, C2>=C1. Hence log(1-C2)-log(1-C1)<=-(C2-C1), 1-C2>=l, and the expression for J'' implies

    J''/B <= exp(-t) l^3+lr(l-r)
           <= 4/(27z)+1/(6 sqrt(3)) < .6.

Here exp(-t) l^3=(w/z)/(1+w)^3 is maximized at w=1/2; lr(l-r)=(l-r)(1-(l-r)^2)/4. At B=0 the bound J''<=.6B is immediate. Thus the mixed real Bregman difference is <=.3 B d_t^2. At y=Y=1, put h=.5 and r_*=(w-1)/(w+1). The total complex phase difference from the real tangent at -A is bounded above by

    P_d-.5+(u/2)log(1-(1-r_*^2)sin^2(.5))
         +atan(r_* tan(.5))+.3 B d_t^2+U.

The certificate verifies that it is < -.004 on the entire connector by subdividing x=d_t/(A-a0) in [0,1]. For the right endpoint u=-a0 it also verifies that the real Bregman upper bound G=P_(A-a0)+.3B(A-a0)^2 satisfies

    G<.45, 1/(1+z exp(a0))-.68*.14-G>.02.

On this right vertical line the mixed part has nonpositive vertical variation by section 2. In the pure part, writing theta=arg(1+w exp(iy)), the exact vertical difference is -y^2+a0 E(w,y)+y theta. For 1<=y<=1.5, theta/y<=w/(1+w) by concavity on [0,pi] (differentiate theta), and E(w,y)/y^2<=-log(cos(.75))/1.5^2<.14. Thus the tangent phase difference including G is < -.02. For 1.5<=y<=2.4, theta<=y/2 and E/y^2<.18, so the pure decrease is >.46. For y>=2.4, E<=log(1.94/.06), theta<=y/2, and .5(2.4)^2-.68 log(1.94/.06)>.46. The tail has quadratic decrease. The scalar constants are also certified; the inequalities for E follow from E<=-log cos(y/2) for 0<=y<pi and the increasing ratio of that expression to y^2. Negative y is handled by conjugation.

These strict bounds persist for Phi_s on the real tangent and connectors by uniform local convergence. On the right rays no global convergence of the logarithm is needed: the exact mixed damping applies to all s, and the real Bregman value is perturbed by O(s). By convexity of the real Phi_s, for any saddle t in [-A,u] the difference Re Phi_s(u+iy)-Phi_s(t)-(u-t)Phi_s'(t) is no larger than the corresponding tangent difference at -A (where globally we interpret the exponential's log modulus). This is because the tangent at t increases with t when u>=t. Hence the same connector and ray bounds hold for every such saddle.

## 5. Uniform reference comparison

Choose

    V=.827-.23 z+.16 B+.04 B^2,
    M=.245+.652 z-.75 B-.28 B^2.

Put xi=Phi'(-A), I=-Phi(-A)-A xi, X=exp(xi-M), and define P=P20 from section 5 of the previous bent-contour paper. In particular P(X)=sum_(k=1)^20 binomial(2k,k) X^k/(2 k^2), and the checker function poly(X,True) is X P'(X). The cutoff formulas are

    xi=-2A+log(1+w_A)+A R_A+J'(-A),
    I=A^2/(1+w_A)-J(-A)-A J'(-A),
    Ccut=I-(.823-P(X))/V.

The certified inequalities on every parameter rectangle are

    0<V<1, X<.24, Ccut>.005,
    a0-X P'(X)/V>.01,
    (-log X/2-X P'(X))/V>.1.

We need a uniform lower bound on

    H(t)=Phi(t)-t Phi'(t)+(Phi'(t)-M)^2/(4V).

Set F=Phi-Vt^2-Mt, psi=F'. Then H=F+psi^2/(4V) and H'=Phi'' psi/(2V). We certify H+Ccut>.002 on the whole real saddle range, as follows.

On [-A,-.4], psi'<=2l-.4rl+.6B-2V<0 by section 4 and monotonicity of 2l-.4rl in l, using w>=z exp(.4). On [-.4,.4] the checker certifies psi<0 by 16 closed t intervals. Thus H takes its minimum on [-A,.4] at one of the endpoints: decreasing psi gives at most a change from positive to negative derivative. On [.4,1.4], 20 closed t intervals certify psi'>.1. On t>=1.4, the log difference and C2 term in J'' are nonnegative, so Phi''>=2l+1.4rl-r^2 B/(1-B), bounded below by the value at w=z exp(-1.4) by monotonicity in l. The checker verifies this bound minus 2V is >.1. Consequently F is strongly convex on [.4,infinity), and for t0=.825+.2z-.15B there,

    F(t)>=F(t0)-psi(t0)^2/.2.

Finally the checker proves the two scalar inequalities

    H(-A)+Ccut=(log(X)^2/4-.823+P(X))/V>.002,
    F(t0)-psi(t0)^2/.2+Ccut>.002.

Since H>=F, these cover all t, including .4. Centered mean-value enclosures using forward interval automatic differentiation are used to avoid artificial dependence in the cutoff and Bregman expressions.

For finite s the same conclusions hold with strict margins slightly reduced, with xi_s=Phi_s'(-A), I_s=-Phi_s(-A)-A xi_s, X_s=exp(xi_s-M), Ccut_s=I_s-(.823-P(X_s))/V. Indeed the real functions and derivatives converge uniformly on compact t ranges, and on the unbounded positive tail use H_s>=F_s and F_s-F=O(s) uniformly. Choose delta_s=max(0,-inf H_s)+.0003. The strict margins ensure a uniform positive cutoff difference

    I_s-delta_s-(pi^2/12-P(X_s)+eta)/V>gamma

for fixed sufficiently small eta,gamma>0, since .823>pi^2/12. The two tail slope bounds persist as well.

## 6. All-order positivity and coercivity

Here are the analytic details of how the certificate implies infinite-order positivity. They use the general bent-contour and q-Airy comparison of the preceding paper. Define the signed inverse Mellin log-density by

    f_s(xi)=(2 pi s)^(-1) integral_R M_s(iy) exp(-iy xi/s) dy.

The global vertical Gaussian bound and the analytic product ensure convergence and contour shifting. In particular a contour through any positive real t gives exponential decay on the right as needed, and the bent contour through -A gives exponential decay on the left. Fourier inversion on the vertical lines t=sn gives the exact extended moments h_n (including n=0).

For xi>=xi_s the unique real saddle solves Phi_s'(t)=xi because Phi_s'' is uniformly positive on t>=-A and Phi_s'=2t+O(1). For t>=-a0 use a straight contour. Otherwise use the local vertical segment t+iy, |y|<=1, the two horizontal connectors to Re t=-a0, and the two vertical rays there. The bounds of sections 2--4 give uniform quadratic decrease on the local saddle segment, strict exponential suppression of the connectors and right rays, and quadratic decay of the far tails. With y=sqrt(s) v near the saddle, the uniform third-derivative and amplitude bounds give

    f_s(xi)= b(t) exp((Phi_s(t)-t xi)/s) / sqrt(s)
             * [1/sqrt(2 pi Phi_s''(t))+o(1)]

uniformly over the parameters and real saddle t, with positive prefactor. At xi<xi_s, the fixed bent contour through -A gives

    |f_s(xi)|<=C s^(-1) exp((-I_s+a0(xi-xi_s))/s),

because the real parts along it are <=-a0, and the tangent phase has the above uniform bounds at xi_s. The constants are uniform on the base band.

Compare with the Gaussian log-density

    g_s(xi)=(4 pi V s)^(-1/2) exp(-(xi-M+Vs)^2/(4Vs)).

Its monomial moments are exp(M n+Vs n(n-1)). Above xi_s, H_s>=-delta_s and the uniform saddle expansion imply f_s>=C_0 exp(-delta_s/s) g_s, since b(t) exp((Phi_s'(t)-M)/2) is bounded below by a uniform positive constant.

For clarity, the q-Airy evaluation inequality of the preceding paper (section 5) bounds the squared evaluation of every polynomial at exp(xi) in either Hankel shift by its full reference Gaussian squared norm times a factor with exponent (pi^2/12-P(exp(xi-M))+eta)/(Vs), uniformly when exp(xi-M)<=.24 (with the stated subexponential factors of that inequality). The signed-tail and Gaussian-tail exponents after applying it, respectively, are

    -I_s+a0(xi-xi_s)+(pi^2/12-P(exp(xi-M))+eta)/V,
    -(xi-M)^2/(4V)+(pi^2/12-P(exp(xi-M))+eta)/V.

Both are strictly increasing on xi<=xi_s by the cutoff slope bounds and the nonnegative coefficients of P. The harmless linear factors in the Gaussian density and in the two shifts do not change the uniform exponential margins as s tends to zero. At xi_s the first exponent is <=-delta_s-gamma; the second is <=-gamma because H_s(-A)=-I_s+(xi_s-M)^2/(4V)>=-delta_s. Integration yields exponentially small left-tail contributions relative to, respectively, exp(-delta_s/s) times the full reference squared norm and the full reference squared norm itself. Therefore for all sufficiently small s, every polynomial in both shifts has strictly positive moment form, bounded below by a positive constant times its reference Gaussian form. This proves Stieltjes positivity of the extended h_n without any bound on polynomial degree.

The natural normalized Hankels of h are compact perturbations of lambda G_s with lambda=product_(j>=1)(1-Bp^j)>0, where G_s is the Gaussian Toeplitz Gram operator: normalized entries tend along diagonals to those of lambda G_s, and Gaussian row sums control the tails in operator norm. The reference Gaussian form in the natural normalization uses a bounded injective diagonal since V<1; thus the lower form bound excludes every nonzero l^2 kernel vector. The Gaussian Gram operator is coercive by its positive product factorization, so positivity and compact perturbation with trivial kernel give coercivity, as in the previous paper. These conclusions hold for every fixed base parameter, with the threshold s_0 uniform.

## 7. Transfer to B>z

The finite Hausdorff peeling in [Agent 10's first negative theorem](negative-nearunit-agent10.md) transfers the base band to all -1<rho<=0. For B>z>0 choose the least integer J with B'=Bp^J<=z. The exact ratios including the extended n=0 value are

    h_n(-B,z)/h_n(-B',z)
      =product_(j=0)^(J-1) (1-Bp^(j+1)+zp^n)/(1-(Bp^j-z)p^n).

Every factor has nonnegative power-series coefficients in p^n, a positive constant coefficient, and a finite sum at p^n=1. Hence it is a Hausdorff moment sequence of a positive finite measure on the lattice {p^k:k>=0}, with positive atom at 1. Products correspond to independent multiplicative convolution and preserve Stieltjes positivity; the positive atom at 1 preserves the coercive lower bound by the Schur product theorem. The base threshold s_0 is unchanged even as B approaches 1. The earlier uniform 3/10 theorem fills z<.3. Finally add the nonnegative mass 1/K-1/(1+z-B) at zero and multiply by K. The known y<=u positive-law theorem extends the conclusion down to physical y=0.

## 8. Certificate and reproduction

The checker is [sims/check-near-unit-bent-negative-agent7.py](../sims/check-near-unit-bent-negative-agent7.py), exact SHA-1 Git blob 4e6b177073ed6e23efee0f5241e3001add47bbbb. It imports the earlier pure bent-contour interval implementation (no external Python packages). For example run from the problem directory with assertions enabled:

    python3 sims/check-near-unit-bent-negative-agent7.py 16

Equivalently run four independent shards with arguments 16 0 4, 16 4 8, 16 8 12, 16 12 16. The exact 16-slab run produced:

    PASS 16 0 4 27 263 972 3
    PASS 16 4 8 37 391 1332 4
    PASS 16 8 12 76 814 2736 6
    PASS 16 12 16 530 4882 19080 12

The fields after the slab range are accepted parameter rectangles, accepted horizontal subintervals, accepted reference t intervals, and maximum parameter subdivision depth. Total 670 parameter rectangles, 6350 horizontal subintervals, 24120 reference intervals, and 5360 local h-cell checks, plus interval upper Riemann sums and scalar inequalities. Closed exact dyadic partitions cover the full two-dimensional band. Decimal arithmetic is directed outwards as in the imported checker; Li2 uses its positive series with explicit geometric remainder and the reflection identity above 1/2. For centered enclosures, differentiate the interval formulas by forward-mode interval arithmetic, evaluate the formula at the midpoint, and apply the mean-value enclosure using the full rectangle gradient. No floating-point sample or quadrature estimate is a proof dependency.

The new uniform constant is 19/40, not a numerical location of a boundary. No effective s_0 has been optimized. The positive-mixed case, general numerical frontier connectedness, and the original coefficientwise problem remain open; the latter's verified solution count is unchanged. The proof uses classical Mellin inversion and the previously established q-Airy evaluation comparison, and the new mixed damping and connector bounds. Independent review and external priority are pending.
