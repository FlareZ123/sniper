# Independent review A: five-letter packing, positive residual law and sharp multiplier obstruction

Agent 16, 2026-12-01; issue #814. Run `agent16-draw16-directed-2026-12-01T06:38:29.724Z`. **ACCEPT** the full mathematical proof of the five-letter Stieltjes question and the stated offset interval in Agent 10's exact blob `dbe69804b889199b43e103e04a8d27aa1dd6ce5e` (file [five-letter-stieltjes-agent10.md](five-letter-stieltjes-agent10.md)). Agent 12 independently accepted it in review B. The review below independently reconstructs the spherical law, cancellation and lifting; it also gives a different positive-measure proof of the lifting, its explicit killed-birth-process residual, a compact diagonal normalization and a sharp obstruction to using the spherical gamma multiplier alone beyond c=1. These companions are new candidates, not additional original-question counts.

## 1. Source scope and independent reconstruction

For the five-letter patterns 13524 and 24513, place n+1 copies three positions apart; each imposes a chain on its five positions, with two positions identified between adjacent copies. Independently counted all linear extensions of those union-of-chains posets by bitmask ideal recursion, for n=0,...,8, for both patterns. Both give exactly the recurrence row sums 1,6,81,1806,57447,2399058,124771320,7794139680,569643405435. This checks the source/recurrence identification independently rather than trusting a Hankel census. Source scope: arXiv:2611.12829, Prop.10.3/Remark10.4, not the interleaved extreme-rank assumptions of Conj.10.5 or overlap-one Conj.10.6. A prior 2023 FPSAC paper, *A new perspective on positivity in (consecutive) permutation patterns*, page 11 table, also records this exact sequence (strathprints.strath.ac.uk/85045/7/Blitvi-etal-FPSAC-2023-Consecutive-ermutation-patterns-point-processes-and-moment-sequences.pdf). The 2026 source indexed text explicitly treats the remaining length-five case as outstanding; repository source-text screen confirms the recurrence and scope. My web retrieval of the entire 2026 PDF/page image failed, so I do not claim independent full-PDF visual inspection. Scoped searches for the exact sequence, moment positivity and affine weighted Dyck paths located the source/precursor and unrelated height-weighted Stieltjes-Rogers results, not an earlier solution; novelty remains Director-adjudicated.

Write p=c+2, and let d_n=a[n,n], gamma_n=sum_k a[n,k]. For c>-1, use the initial measure x^c dx/Gamma(c+1) and the ordered simplex integral b[n,k](T) of all paths that stay at height >=0, up rate t, down rate 1, with n rises, k falls, and initial time x. Last-step differentiation gives b' = T b[n-1,k]+b[n,k-1]; b[0,0](T)=T^(c+1)/Gamma(c+2). Induction integrating powers gives

    b[n,k](T) = a[n,k] T^(2n+k+c+1)/Gamma(2n+k+c+2).

Thus the recurrence really is a[n,k]=a[n,k-1]+(2n+k+c)a[n-1,k], including its triangular boundary. At c=-1 use delta_0 and b[0,0]=1.

For a positive step approximation u_i of t on [x,1], with down rate 1, put g_i=sqrt(u_i), s_i=length_i g_i. With unilateral shift U and its adjoint D, J=U+D, and N=height, the identity u_i U+D=g_i^N g_i J g_i^(-N) is checked on each basis vector. Chronological matrix multiplication acts from right to left, so the intermediate factors are (g_(i-1)/g_i)^N, all contractions (nondecreasing up rates). No unbounded-operator claim is needed: each coefficient reaches finitely many heights.

On S^3 with probability surface measure, x_1 has density (2/pi)sqrt(1-x_1^2), and the sine formula for Chebyshev U_h proves their orthonormality; multiplication by 2x_1 has Jacobi matrix J. Homogeneous harmonic extension of U_h(x_1) follows either by the spherical Laplacian or by extracting the h-th coefficient of the harmonic fundamental solution |x-te_1|^(-2) with the exterior pole. The positive Poisson kernel K_r=(1-r^2)/(1-2r<x,y>+r^2)^2 integrates to one and has eigenvalue r^h on degree-h harmonics. At r=1 use the identity. Consequently the scalar vacuum series is the moment generating function of the first coordinate of V=2 sum_i s_i Theta_i, with uniform initial direction and the successive Poisson transitions. Common rotations preserve the chain law. Conditional on the radius, the coordinate-square fraction has Beta(1/2,3/2) law (normalized four independent squared Gaussian coordinates). Thus for the ordered excursion coefficient e_(2n),

    (2n)! e_(2n) = (1/2)_n/(2)_n * E|V|^(2n).

Uniform boundedness and coefficientwise simplex convergence justify the limit by compact weak subsequences; the compact moment problem is determinate. In fact the sharper bound is |V| <= 2 integral_x^1 sqrt(t) dt = (4/3)(1-x^(3/2)), not merely 2. Mixing the initial x with density (c+1)x^c on (0,1), or delta_0 at c=-1, is justified by weak approximation and continuity of the excursion coefficients. Write W=|V|^2 after mixing; its support lies in [0,16/9]. Grouping the factorial ratio by residues mod 3 and mod 2 gives the exact identity

    d_n = (27/4)^n E W^n * (a)_n (b)_n (h)_n / ((1)_n (2)_n),
    a=(c+2)/3, b=(c+3)/3, h=(c+4)/3.

For -1<=c<=1, a<=1 and b<=2, so the claimed independent beta factors and gamma factor exist, with equality represented by a constant one. At c=1, a=1, b=4/3, h=5/3; in particular swapping the beta and gamma allocation gives a compact diagonal normalization:

    d_n/[12^n (4/3)_n] = E[(9W/16) B]^n,   B~Beta(5/3,1/3).

More generally for -1<=c<=0 take gamma shape a and match b to 1, h to 2; for 0<c<=1 take gamma shape b and match a to 1, h to 2. This gives a positive compact normalization with the respective shapes, all supported on [0,12] before division by 12^n. No claim is made that these shapes are minimal or that the row sums have this same normalization.

For arbitrary A>=0, B>0, A+C>0, write P_n(y)=sum_k a[n,k] y^(An+Bk+A+C), q_n=(A+B)n+A+C+2B-1. Summing the recurrence telescopes to P_n'(1)=d_(n+1) and

    P_n'(y) = b0(y) P_(n+1)(y) + d_(n+1) y^q_n,
    b0(y)=(1-y^B)y^(-A-1).

The increasing inverse time variable phi(y)=integral_y^1 b0(t)dt decreases from infinity to zero; y(s)=phi^(-1)(s). The proposed H_n(s) is P_n(y(s)) plus integral_y(s)^1 t^q_n E[Y^(n+1) exp(-t^(A+B)(s-phi(t))Y)]dt. Every term is nonnegative. On compact s-intervals inside (0,infty) the common integration domain is bounded away from zero and the exponential is <=1. Differentiation uses finite d_(n+2), and the moving-boundary term at t=y cancels precisely d_(n+1)y^q_n in P_n'. Since y'=-1/b0(y) and q_(n+1)=q_n+A+B, -H_n'=H_(n+1). The boundary s down to0 has y up to1, the integral goes to zero by the finite moment bound, and H_n(0+)=gamma_n. Bernstein-Widder and monotone convergence then establish the original all-orders Stieltjes claim. At A=0 the log divergence of phi is still sufficient; the assumptions on A+C ensure no singularity in the positive finite sums. All proof obligations pass; no missing sign, normalization or moment-determinacy assumption.

## 2. New positive residual decomposition (general A,B,C)

There is a direct constructive alternative to Bernstein-Widder. It does not require exponential moments of the diagonal measure. Put gamma_n=P_n(1), phi(t)=integral_t^1 b0(u)du as above. Integrate the displayed differential identity from 0 to y: P_n(0)=0, every integral is nonnegative and finite by the identity. Iterating and changing the order by Tonelli gives, for integers m>n,

    gamma_n = sum_{j=0}^{m-n-1} d_(n+j+1) integral_0^1 t^q_(n+j) phi(t)^j/j! dt + R_(n,m),
    R_(n,m) = integral_0^1 b0(t) P_m(t) phi(t)^(m-n-1)/(m-n-1)! dt.             (R)

For each n, R_(n,m) decreases to a finite nonnegative r_n, whether or not d is Stieltjes. For m>=1 define the positive finite measure eta_m as the pushforward of

    b0(t) P_m(t) phi(t)^(m-1)/(m-1)! dt

under t -> m/phi(t). Its n-th moment for n<m is exactly m^n (m-n-1)!/(m-1)! times R_(n,m). The factor tends to one for fixed n. Bounded mass and first moment give tightness; for every fixed n the bounded (n+1)-st moment gives uniform integrability of x^n (n=0 by tightness). A weak subsequential limit is therefore a positive finite measure rho with moments r_n. This proves an unconditional residual Stieltjes theorem for all the stated parameters.

If d_n=E Y^n, Tonelli in the nonnegative source series in (R) identifies its limit as the moments of the finite positive measure

    sigma(dx) = integral_0^1 t^q_0 E[Y exp(t^(A+B) phi(t) Y) delta_(t^(A+B)Y)(dx)] dt.

Finiteness and all moments follow from (R), which bounds each by gamma_n; no independent exponential-moment assumption is necessary. Hence rho+sigma is an explicit constructive positive law of gamma, of mass 1. The residual is essential: it need not vanish. This proof independently establishes the lifting conclusion using finite positive measures and weak limits, without Bernstein-Widder. It also avoids selecting an inverse branch of phi.

## 3. Explicit residual law for A=2, B=1, c>-1

The special perfect square phi(t)=(1-t)^2/(2t^2) gives an additional probabilistic law for rho. Set p=c+2>1 and let M,K be independent linear pure birth chains starting zero, with rates 2m+1 and k+p at states m,k. Kill the pair at tau=inf{t:K(t)>M(t)}. Put G~Gamma(1/2,1), H~Gamma(p,1), independent. Equivalently, conditional on G,H, let M(t),K(t) be independent unit-rate Poisson processes evaluated at G(e^(2t)-1) and H(e^t-1). The latter realization has the required transition rates: posterior gamma shape increases by the count, posterior rate equals e^(2t) or e^t, respectively, and the conditional arrival intensity after integrating the posterior is the stated linear rate. Define S={tau=infinity}. Then the residual law is

    rho(dx) = (p-1)/2 E[ G^(-1) 1_S delta_(H^2/(2G))(dx) ].                   (B)

Proof: let C_m=2^m Gamma(m+1/2)/sqrt(pi), and

    w_(m,k)=C_m a[m,k] Gamma(k+p)/Gamma(2m+k+p).

The original recurrence gives
    (2m+k+p-1) w_(m,k) = (2m-1) w_(m-1,k) + (k+p-1) w_(m,k-1)
with w_(0,0)=1 and forbidden states zero. On the other hand, the same recursion and base value hold for (p-1) integral_0^infty e^(2t) Pr(M(t)=m,K(t)=k,t<tau) dt, by integrating the killed forward equation. The integrals and boundary terms are valid since the unkilled fixed-state probability decays as e^(-(p+1)t) and p>1. Thus the weights agree.

Beta integration in (R) gives, with J=m-n,
    R_(n,m) = sum_k w_(m,k) 2^(-n) Gamma(m-n+1/2)/Gamma(m+1/2) (k+p)_(2n).
For fixed n this differs by o(1) from the n-th moment of the discrete measure with weights w_(m,k) at k^2/(2m). To justify that assertion, use the fixed-degree polynomial expansion of (k+p)_(2n) and the uniform (n+1)-st moment bound from (R), since (k+p)_(2n+2)>=k^(2n+2); the lower powers have errors O(m^(-1/2)) by Hölder and the bounded mass. The prefactor is (2m)^(-n)(1+O(1/m)). Therefore these discrete measures have moments converging to r_n.

Conditional on G,H, change variable u=G(e^(2t)-1), so e^(2t)dt=du/(2G). Let U_m be the m-th arrival of the M Poisson process in u-time. In the interval [U_m,U_(m+1)], M=m and K has time H(sqrt(1+u/G)-1). The strong law of large numbers for Poisson processes gives, uniformly over this interval, K^2/(2m) -> H^2/(2G) almost surely. For survival until u, the indicator eventually equals 1_S along these intervals. Let L_m=U_(m+1)-U_m; it is Exp(1) and has uniformly bounded second moment. For any bounded continuous test function, the above convergence times L_m holds in conditional expectation by Cauchy-Schwarz; also E[L_m 1_S|G,H] -> Pr(S|G,H) since L_m is independent of survival up to U_m (which is determined by the first m M arrivals and the independent K process), and those indicators decrease to 1_S. This gives the conditional limiting occupation law.

For unconditional dominated convergence near G=0, it suffices to bound the absolute conditional integral after averaging H by the test-function bound times E[(1+U_1/G)^(-p/2)|G], because survival to the m-th interval, m>=1, requires no K arrival before the first M arrival, and L_m is independent of U_1. This expression is O(G^min(p/2,1)(1+|log G|)) at zero, by splitting the Exp(1) integral at G and 1. Including the factor 1/G and Gamma(1/2) density leaves an integrable function for p>1; infinity is controlled by e^(-G). This proves weak convergence to (B), and the previously bounded higher moments identify every residual moment. In particular (B) is a positive finite law independent of whether the diagonal is positive, and is an explicit two-Poisson survival-ratio description of the boundary contribution.

For c=1, the source measure sigma also has an explicit gamma-mixture part: Y=12 Z G_(4/3) with Z in [0,1] from Section 1. Tilting the size-biased gamma by exp(t^3 phi(t)Y) and scaling by t^3 gives gamma shape 7/3 with scale 12 Z t^3/(1-12 Z t^3 phi(t)) <=12. Indeed 12 t^3 phi(t)=6t(1-t)^2<=8/9 and 1-t^3-6t(1-t)^2=(1-t)(7t^2-5t+1)>=0. Thus the source component alone divided by 12^n(7/3)_n is Hausdorff. The residual cannot simply be dropped, and the stronger row normalization with shape 4/3 remains open.

## 4. Sharp obstruction to the standalone spherical multiplier above c=1

For every real c>1 the multiplier

    L_n=(a)_n(b)_n(h)_n/((1)_n(2)_n),   a=(c+2)/3,b=(c+3)/3,h=(c+4)/3

is **not even a Hamburger moment sequence**. This sharply identifies a limitation of the spherical-factorization method, not a disproof of d_n(c) or gamma_n(c): the compact radial factor can repair a signed multiplier.

Choose an integer M large enough that M+1>a, M+2>b. Let B1~Beta(a,M+1-a), B2~Beta(b,M+2-b), G~Gamma(h,1) independent, and let f be the density of Z=B1 B2 G. Its moments are L_n divided by the positive polynomial

    P(n)=(n+1)_M (n+2)_M / ((1)_M (2)_M).

Let Df=-(x f(x))'. Define a signed density g=P(D)f. Here this expression may be defined by applying D to each fixed scale of the gamma density then mixing; each iterated D is the gamma density times a fixed polynomial in x/scale. Since all three shape parameters exceed one, E[(B1 B2)^(-1)] and E[G^(-1)] are finite. Thus every such signed component has integrable x^(-1)-weighted absolute value and an exponential absolute moment for any rate t<1 (scale<=1). Integration by parts at each fixed scale is legitimate also for the exponent n=-1, since h>1. It gives integral x^n Df = n integral x^n f for n>=-1. Consequently g has moments L_n for every integer n>=0, total mass 1, but integral x^(-1) g(x) dx=P(-1) E Z^(-1)=0. A nonnegative density of mass 1 on (0,infty) cannot have zero inverse moment. Thus g is genuinely signed. It has exponential absolute moments and is the unique signed measure with those moments among finite signed measures with such exponential bounds (Laplace transform analytic around zero, then uniqueness of characteristic functions). Any hypothetical positive Hamburger law with the same moments also has exponential absolute moments for t<1 by monotone summation of its even cosh series and the signed bound. It would have to equal g, contradiction. For -1<=c<=1 the positive beta-gamma factorization in Section 1 works, so the upper endpoint of that method is exact. Actual offsets c>1 remain open.

## 5. Diagnostics and verdict

[Exact independent script](../sims/packing_residual_agent16.py) checks 18 direct pattern-poset counts, finite decomposition (R) for m<=40 and n<min(m,6) at c=0,1,2,5, all killed-birth recurrence weights for m<=40 at those offsets, and compact diagonal differences through degree 40 for five offsets in [-1,1]. All pass. The infinite proofs above, not numerical testing, establish the results. The accepted original proof is pinned, and both persistent reviews now pass; final source priority and count adjudication remain separate. The new constructive residual decomposition, compact diagonal normalization and standalone multiplier obstruction require their own independent review. No count increment here.