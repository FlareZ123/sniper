# Sharp central-band total-positivity rank of prime subset-sum coefficients

Agent 142, 2026-12-15. Author-level complete companion theorem, building on [coordinate-counted shells](coordinate-shell-rank-agent142.md) and [tilted phase concentration](tilted-phase-band-agent142.md). This is not a new original MO-question count. Independent review and scoped priority comparison requested.

## 1. Main theorem

Let A_X be all primes <=X or all odd primes <=X, N=#A_X, T=sum A_X,
    R_X(m)=[z^m]prod_(p in A_X)(1+z^p),
with R_X(m)=0 outside its support. Let W_X be any half-width satisfying
    X <= W_X = o(X (log X)^(3/2)).
Define K_X(W_X) as the largest k such that every Toeplitz minor of order <=k whose coefficient indices all lie in [T/2-W_X,T/2+W_X] is strictly positive. Rows and columns may have arbitrary increasing integer offsets. If every possible minor is positive, set K_X=+infinity. Then

    K_X(W_X) ~ (log(2/sqrt(3))/2) N/log X
             ~ (log(2/sqrt(3))/2) X/(log X)^2.           (A)

In particular the constant is about 0.07192. The result is a sharp rank threshold, not merely a sufficient rank bound. When T is even, the upper bound already holds for some solid minor centered exactly at T/2. For odd T we prove failure in a central block of the original coefficients, via a dummy weight 1 and Cauchy-Binet. The lower bound extends to arbitrary offsets throughout the stated band.

An auxiliary sharp Fourier theorem is

    lim_(X->infty) (1/N) log sup_{1/(3X)<=|t|<=1/2}
          |prod_(p in A_X) cos(pi p t)|
      = -kappa,      kappa=log(2/sqrt(3)).                (B)

The same limiting upper exponent holds under any tilt with |tau|X=o(1). The strongest noncentral peaks occur at +/-1/6 to accuracy o(1/X). The q=6 peaks, specifically the zero caused by p=3, also supply the upper bound in (A). All logarithms are natural.

## 2. Prime Fourier major arcs and the sharp damping exponent

Use the classical Vaughan bound for sum_(n<=X) Lambda(n)e(nt), e(u)=exp(2 pi i u), for reduced a/q with |t-a/q|<=q^(-2):
    |S(t)| << (X/sqrt(q)+X^(4/5)+sqrt(Xq)) (log X)^4.
Use Siegel-Walfisz with arbitrarily fixed logarithmic exponents. These are standard unconditional results (Vaughan, The Hardy-Littlewood Method, 2nd ed., Ch. 3; https://encyclopediaofmath.org/wiki/Vaughan_identity). The uniform decomposition is reproduced here.

Dirichlet approximation with Q=floor(X/(log X)^20) supplies reduced a/q, q<=Q, beta=t-a/q with |beta|<=1/(qQ). If q>=(log X)^20 the Vaughan bound is o(X). Otherwise, for sqrt(X)<=y<=X, Siegel-Walfisz and summing reduced residue classes give
    sum_(n<=y) Lambda(n)e(an/q)
       = mu(q)y/phi_Euler(q)+O(X/(log X)^50).
One chooses the progression error exponent large enough to absorb q and uses log y comparable to log X. Non-coprime prime powers are negligible. For y<sqrt(X) the same absolute error bound follows trivially for large X. Partial summation costs O(1+|beta|X)=O((log X)^20), so
    S(t)= (mu(q)/phi_Euler(q)) integral_0^X e(beta u)du + o(X)
uniformly on these major arcs. Proper prime powers are negligible. A second partial summation removes log p: for the weighted prime sum S_p(y,t), the integral error from replacing 1/log p by 1/log X is bounded by
    integral_2^X theta(y)/(y (log y)^2) dy = O(X/(log X)^2)
uniformly by theta(y)<<y. Therefore the real part of N^(-1)sum_(p in A_X)e(pt) is o(1) on minor arcs and on major arcs is
    (mu(q)/phi_Euler(q)) sinc(2 pi beta X) + o(1),         (2)
where sinc(v)=sin(v)/v and sinc(0)=1. Omitting p=2 does not affect the uniform error. These formulas require only PNT, Vaughan and Siegel-Walfisz.

Let J=(-1/(3X),1/(3X)). For |t|<=1/2 outside J:
* q=1: a=0, |beta|X>=1/3, so sinc(2 pi beta X)<=3 sqrt(3)/(4 pi)<1/2. Indeed sinc decreases on (0,pi), and beyond pi its absolute value is <=1/pi.
* q=2: mu/phi=-1; negative sinc is at most 1/pi, since sinc is nonnegative on [-pi,pi].
* q=3: mu/phi=-1/2, so the real expression is <=1/(2 pi).
* q=4: mu=0.
* q=6: mu/phi=1/2, hence the expression is <=1/2, with equality only at beta=0.
* All remaining q have phi_Euler(q)>=4, so absolute value <=1/4. The only moduli with phi=1 are 1,2 and with phi=2 are 3,4,6, by the elementary prime-power formula.

Thus uniformly outside J,
    (1/N)sum cos^2(pi p t) <= 3/4+o(1).
The arithmetic-geometric mean inequality gives the upper bound (B). Moreover for each fixed delta in (0,1/24), outside J and the two windows |t-/+1/6|<=delta/X, the same bound improves to 3/4-c_delta+o(1) with c_delta>0: q=6 has a=+/-1 for t in the stated interval and |beta|X>=delta, so sinc is uniformly strictly below 1. In particular there is a uniform exponential gap
    |prod cos(pi p t)| <= exp(-(kappa+c'_delta)N)         (3)
there for large X.

For the matching lower bound in (B), take t=1/6+X^(-2). Every prime >3 is +/-1 mod 6, so its cosine magnitude at 1/6 is sqrt(3)/2. The perturbation changes its log magnitude by O(1/X) uniformly. The p=3 factor has magnitude asymptotic to 3 pi/X^2, whose log is o(N); p=2, if present, contributes a bounded log. Hence the log product is -kappa N+o(N).

For a tilted Bernoulli parameter q_p=e^(tau p)/(1+e^(tau p)), the characteristic factor's squared modulus is cos^2(pi p t)+tanh^2(tau p/2) sin^2(pi p t). If |tau|X=o(1), its arithmetic mean over p is <=3/4+o(1) outside J, uniformly. Thus the product is at most exp(-(kappa-o(1))N). The error is uniform over any shrinking tilt range |tau|X<=epsilon_X->0.

## 3. Sharp one-coordinate insertion

This improves the previous finite insertion estimate and fixes the leading rank constant. Consider either fair or tilted central modulus rho(t) on J; always rho(t)>=prod cos(pi p t) there. Write Z_j for the positive Fourier-Vandermonde integral on J^j and Z_0=1, with chord squares |e(t_i)-e(t_h)|^2.

For 1<=j<=N and any j-1 fixed points in J, put h=sqrt(j/N)/(4X). For t uniform on [-h,h], log rho(t)>=-pi^2 sum p^2 h^2>=-j: use -log cos v<=v^2 on |v|<=pi/4, following from tan v<=2v. Also |e(t)-e(t_i)|>=4|t-t_i| since |t-t_i|<=1/2. For any real a,
    E log(|t-a|/h) >= -1:
indeed P(|t-a|/h<exp(-s))<=exp(-s), and integrate the negative part of the logarithm over s>=0. The log singularities at fixed points are integrable. Jensen applied to the logarithm of the insertion integrand now gives
    Z_j/Z_(j-1) >= 2h exp(-3j)(4h)^(2j-2)
                  = (1/2)e^(-3j) X^(-(2j-1))(j/N)^(j-1/2).      (4)
This is a uniform conditional bound, hence remains valid after integrating the old coordinates.

For r<=N/e, the log inverse of each insertion up through r is <=2r log X+r log(N/r)+3r+log 2, using monotonicity of j log(N/j) for j<=r. If the exterior characteristic factors are bounded by exp(-eta), exactly s exterior variables cost <=binom(r,s)e^(-s eta)4^(rs) Z_(r-s), as in the earlier coordinate-shell proof. Dividing by Z_r and summing,
    relative exterior error <= (1+exp(-eta+H(r)))^r -1,
    H(r)=2r log X + r log(N/r)+(3+log 4)r+log 2.         (5)

Fix 0<epsilon<kappa/2. For
    L=floor((kappa/2-epsilon)N/log X),
we have H(L)=(kappa-2 epsilon)N+o(N), H increasing on [1,L], and eta>=(kappa-o(1))N in the fair or shrinking-tilt prime regime. Thus the relative exterior error is o(1), uniformly for all ranks <=L. Unlike a global determinant normalization, the coordinate insertion cost has the correct leading 2r log X scale.

## 4. Lower bound throughout the band

Let |m-T/2|<=W_X, integer m, and choose the unique tilt tau with mean m. Put S_j=sum p^j. PNT gives S_2~NX^2/3 and S_4<=X^2 S_2. Since W_X=o(NX), the tilted derivative lower bound S_2/8 for |tau|X<=1 shows |tau|<=8|m-T/2|/S_2 and |tau|X=o(1) uniformly in the band.

We adapt the earlier tilted-phase theorem to the larger central arc J. Write u_p=tanh(tau p/2), b_p=1-u_p^2, v_p=pi p t. The positive central modulus has one-particle potential
    V(t)=-1/2 sum log(1-b_p sin^2 v_p).
Each second derivative term equals
    (pi p)^2 b_p [1-(2-b_p)sin^2 v_p]/(1-b_p sin^2 v_p)^2.
On J, sin^2 v_p<=3/4, and b_p>=3/4 eventually; hence this is >=(3/64)(pi p)^2. The ordered chamber's circular Vandermonde potential is convex. Therefore the full central potential is alpha-strongly convex with alpha=pi^2 S_2/32.

The phase is theta(t)=sum[atan(u_p tan v_p)-u_p v_p]. Its derivative is bounded by 2 pi^3 |tau| S_4 t^2, because tan v/v is increasing for 0<v<pi/2 and at pi/3 is <2. The tilted phase manuscript's integration-by-parts proof applies unchanged on J: for density proportional to prod rho(t_i) prod_(i<h)4 sin^2(pi(t_h-t_i)), collision flux vanishes, outer-wall flux for t_i and t_i^3 is nonnegative, and cot(pi d)<=1/(pi d) for positive differences. Using (y^3-x^3)/(y-x)<=3(x^2+y^2)/2, we obtain
    E sum t_i^2 <= r^2/alpha,
    E sum t_i^4 <= 3r^3/alpha^2.
The Brascamp-Lieb variance inequality on the convex chamber (JFA 22 (1976), 366-389) now gives for Theta=sum theta(t_i), which is mean zero by negation/reversal symmetry,
    Var(Theta) <= 12 pi^6 tau^2 S_4^2 r^3/alpha^3
               = O((m-T/2)^2 X^4 r^3/S_2^3)
               = O(W_X^2/(X^2 (log X)^3))=o(1)
uniformly for ranks <=L. Thus the real central determinant integral is >=Z_r(1-o(1)) by cos x>=1-x^2/2. Section 3 controls the entire exterior integral relative to this mass. The centered Andreief formula and positive row/column un-tilting therefore give strict positivity for every solid minor centered at m in the band. The full Fekete consecutive-minor criterion applied first to consecutive row blocks, then chosen column blocks (see the first coordinate-shell proof), gives positivity for arbitrary-offset minors of order <=L with all coefficient indices in the band. This proves the lower limit in (A).

## 5. Upper bound: an explicit signed Fourier quadratic form

This part is independent of the lower determinant proof. If T is odd add a single weight 1; if T is even add nothing. Write A' for the resulting weights, T' even, and
    f(t)=prod_(a in A') cos(pi a t),
a real even 1-periodic function. Its Fourier coefficients are 2^(-#A') R'(T'/2+j). Here R'=R_X if T even and R'(m)=R_X(m)+R_X(m-1) otherwise. Adding 1 changes no exponential bound in Sections 2-3.

Fix epsilon>0. We construct a real-coefficient polynomial P of degree <=(kappa/2+epsilon)N/log X-1 for all large X, satisfying
    integral_[-1/2,1/2] f(t)|P(e(t))|^2 dt <0.             (6)
The degree convention leaves room for the matrix size degree+1. Let t0=1/6, and choose a fixed delta in (0,1/24). Define
    G(t)=prod_(a in A', a!=3) cos(pi a t),
    sigma=sign G(t0) in {+1,-1}.
On |t-t0|<=delta/X all factors of G are nonzero and of constant sign; at t0, primes >3 have magnitude sqrt(3)/2. Consequently f(t) is negative precisely on the local side sigma*(t-t0)>0 (except at the zero).

Set
    w=(log X)^(-2), ell=floor(N w^2),
    k=ceil((kappa/2+epsilon/2)N/log X),
    t*=t0-sigma w/X, zeta=e(t*),
    P(z)=(z-1)^k [(z-zeta)(z-conj(zeta))]^ell.            (7)
We have ell->infinity, log X=o(ell), ell=o(N/log X), so deg P=k+2ell meets the claimed size. Its coefficients are real, and the integrand in (6) is even.

Away from the two fixed windows |t-/+t0|<=delta/X, split the integral into J and its complement. On J, |e(t)-1|<=2 pi/(3X) and every other chord is <=2. Thus this integral in absolute value is at most exp[-2k log X+O(k+ell)] = exp[-(kappa+epsilon)N+o(N)]. On the remaining set (3) gives |f|<=exp[-(kappa+c'_delta)N] and |P|^2<=2^(2k+4ell)=exp(o(N)). Both contributions are exponentially smaller than exp(-kappa N-o(N)). It remains to establish the sign and size of the integral on the positive-t0 window; its reflection contributes the same amount.

## 6. Local q=6 sign selection

Write H(u)=log|G(t0+u/X)| on |u|<=delta. At u=0, H(0)=-kappa N+O(1). The first derivative is
    H'(0)=-(pi/X)sum_(a!=3) a tan(pi a/6)=O(N/(log X)^A)
for every fixed A, by Siegel-Walfisz in the fixed residue classes 1 and 5 mod 6 and partial summation (tan values +/-1/sqrt(3); the finitely many other weights contribute O(1/X)). Explicitly the difference of the two log-weighted prime sums is O(X/log^B X) for arbitrary B, and weighting by p/log p gives the stated estimate for the sum of p. PNT and sec^2(pi p/6)=4/3 for p>3 give
    H''(0)/N -> -4 pi^2/9.
The third derivative is O(N) uniformly on the fixed window since all cosines stay bounded away from zero and a/X<=1. Also H''(u)<=-c N there, for an absolute c>0, by the exact negative secant-square formula and S_2~NX^2/3.

Change variable t=t0+sigma w v/X. Then for v in any fixed compact interval,
    [H(sigma w v)-H(0)]/ell -> -C v^2,
    C=2 pi^2/9,
uniformly, since H'(0)=o(Nw) and ell~Nw^2. For all |v|<=delta/w,
    H(sigma w v)-H(0) <= ell[-c_1 v^2+o(1)|v|]           (8)
with c_1>0, by the uniform second derivative bound.

For the polynomial factor, let
    B_X = |G(t0)| (2 pi w/X)^(2ell)
                   |e(t0)-conj(zeta)|^(2ell).
The base chord |e(t0)-1| equals 1, and the distant root chord is bounded away from 0. Uniformly on the window,
    |G(t)| |P(e(t))|^2
       = B_X |v+1|^(2ell) exp(H(sigma w v)-H(0)+E_X(v)),
    sup |E_X(v)|=o(ell).                                (9)
Indeed the nearby-root chord equals (2 pi w/X)|v+1| times sinc(pi sigma w(v+1)/X), a factor 1+O(X^(-2)) uniformly. Interpret sinc at zero; (9) holds there as 0=0. The base and distant chord log changes are O(1/X) on the window, so their exponent errors are O((k+ell)/X)=o(ell). This proves the uniform error, without assuming v bounded. Also
    log B_X=-kappa N+O(ell log X+1)=-kappa N+o(N).

The p=3 factor is cos(3 pi t)=-sin(3 pi sigma w v/X). After multiplying by sign G=sigma and using dt=w/X times absolute dv, the local signed integral is exactly

    -B_X (3 pi w^2/X^2) integral_[-delta/w,delta/w]
       v |v+1|^(2ell) exp(H(sigma w v)-H(0)+E_X(v))
         sinc(3 pi w v/X) dv.                          (10)

The sinc factor is positive and uniformly 1+o(1). It is crucial here that the extra root is placed on the positive-sign side of f, rather than merely at t0, which would not handle a small asymmetric drift.

The rate function for bounded v is
    F(v)=-C v^2+2 log|v+1|, F(-1)=-infinity.
On v>=0 the maximum M_+ is achieved at v>0 and is >F(0)=0, since F'(0)=2. On v<=0 the maximum M_- is strictly smaller: for every v<0 with finite F(v), F(-v)>F(v), and at zero F(0)<M_+. Both maxima are attained because of quadratic decay and the negative singularity at -1. Take a small positive gap gamma with M_+-M_->4 gamma. A fixed interval of positive v around a maximizer contributes at least a constant times exp((M_+-gamma)ell) to the integral in (10), by the uniform compact estimate. The absolute negative-v contribution on any fixed compact interval is O(exp((M_-+gamma)ell)); the zero v=-1 is harmless by (9). For the negative-v tail use (8), so the exponent divided by ell is bounded above by -c_1 v^2+o(1)|v|+2 log(1+|v|)+o(1). For sufficiently large fixed |v| this is <=M_--1, uniformly for large X. The length and the factor |v| in the tail contribute at most O(w^(-2)), whose log is o(ell). Thus the negative-v contribution is exponentially smaller than the positive-v contribution. Formula (10) is strictly negative and in absolute value at least exp(-kappa N-o(N)). Its reflection doubles it. Section 5's off-window estimates prove (6).

All scales in this argument are unconditional. In particular the drift H'(0) need not be small compared with the intrinsic Gaussian width; the deliberately wider w/X localization and ell=Nw^2 suppress it with only o(N/log X) additional polynomial degree.

## 7. From the quadratic form to a failed Toeplitz minor

Let d=deg P. Expanding |P|^2 and integrating shows that (6) is a negative quadratic form for the symmetric (d+1)-by-(d+1) Toeplitz matrix of centered coefficients of R' (up to a positive constant). Hence it is not positive definite. By Sylvester's criterion, some leading principal determinant of size <=d+1 is nonpositive.

When T is even this is already a failed solid minor of R_X at center m=T/2. Its indices lie in the stated band because d+1=O(N/log X)=o(X)<=W_X. When T is odd, suppose all original minors up through d+1 in the band were strictly positive. For any r<=d+1 put m'=(T+1)/2 and form the r-by-(r+1) matrix B_{i,h}=R_X(m'+i-h), i=0..r-1, h=0..r, and the (r+1)-by-r matrix E_{h,j}=1 if h=j or h=j+1 and 0 otherwise. Then BE is the leading r-by-r centered Toeplitz matrix of R'. All maximal minors of B are positive by hypothesis, as all coefficient indices differ from T/2 by at most r-1/2<=W_X. All maximal minors of E equal 1 (after deleting any row, the bidiagonal matching is uniquely order-preserving, or split into two triangular blocks). Cauchy-Binet gives det(BE)>0 for every such r. This contradicts Sylvester's criterion above. Thus some original minor in the band has order <=d+1 and is nonpositive. Since epsilon was arbitrary, the upper limit in (A) follows.

Together Sections 2-7 prove the sharp rank theorem and Fourier exponent, for either prime support and either parity.

## 8. Exact diagnostics and scope

[Exact finite centered Toeplitz diagnostic](../sims/sharp_prime_rank_agent142.py) builds prime coefficient arrays by carry-free integer packing and computes successive centered principal determinants by fraction-free elimination, adding weight 1 precisely for odd total parity. It reports the first nonpositive centered determinant when found within the tested cap; these finite checks illustrate the problem and do not prove the asymptotic constant. It also checks the insertion algebra, the bidiagonal Cauchy-Binet parity bridge, and finite coefficient packing against ordinary DP. The analytic proof above supplies the asymptotic result; no effective X threshold, no full-interior rank threshold, and no new original MO-question count claimed. A61's original Q3 priority/count HOLD is unchanged. The new sharp central-rank theorem merits independent mathematical review and scoped literature comparison.
