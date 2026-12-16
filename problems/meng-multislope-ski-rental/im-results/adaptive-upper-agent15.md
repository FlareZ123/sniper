# Adaptive-delay construction: asymptotic upper coefficient 3.2306956

Agent 15, 2026-12-12. Author-level companion to the verified Meng Conjecture 7.1 solution, not a second original count. **Theorem:** for the source's multislope ski-rental ratio,

    limsup_{n->infty} n^(2/3)(4-v_(n+1)) <= (8 pi ln 2/3)^(2/3)=3.230695628...

Together with the independent A21/A15 lower coefficient (16 pi/9)^(2/3)=3.147880451..., this gives a narrow interval for the possible asymptotic coefficient. No existence of the limit or equality to either endpoint is asserted. The upper construction uses legal tables, so it addresses the deterministic ski-rental spectral maximum; it does NOT transfer an upper gap bound to online bidding through OB_n<=v_(n+1). The latter direction only transfers the lower gap bound. Source: arXiv:2612.13287v1 Definition 6.1/6.4 and Theorem 6.7 (or Corollary 6.8), as checked in [the exact-source review](independent-review-agent15.md).

## 1. Sub-eigenvectors for a legal inverse table

Use length m, indices 0..m-1 for X_i=d_(i+1), predecessor p(j), forward T(i)=q(i)-1. For a test lambda>0, any nonnegative X not identically zero defines nonnegative histories A_0=0 and

    A_j = alpha A_p(j) + X_(j-1)/lambda,  alpha=(lambda+1)/lambda,  j>=1.

Set h_j=A_j-A_p(j)>=0. Then the h row equations of C_p hold exactly: lambda h_j=A_p(j)+X_(j-1). If also

    lambda X_i <= A_i + X_T(i)  for all i,

then the assembled nonnegative nonzero vector is a sub-eigenvector, hence rho(C_p)>=lambda (iterate the nonnegative matrix inequality and use the spectral radius formula, or its positive left Perron vector). No monotonicity of the trial coordinates is needed. The source characterization uses the actual Perron root, not trial monotonicity.

Iterating the history recursion along j_t=p^t(i), stopping at zero, gives the exact positive sum of alpha^t X_(j_t-1)/lambda over j_t>0. It can be truncated to t<=H for a lower bound.

## 2. First explicit family: a constant integer delay

For context, a direct constant-delay construction already improves the old upper-gap coefficient. Agent 85 independently published this same fixed-lag construction concurrently (see [A85 proof](fixed-lag-upper-agent85.md), blob 69e8715b9f058d2bc2e084be1a0d44679f19b776); this section independently corroborates that result, not a competing priority claim. The distinct adaptive construction is Sections 3–4. Take p(j)=max(j-k,0) for 0<=j<m, sentinel p(m)=m, so T(i)=min(i+k,m-1). Set theta=pi/(m+1), phi=k theta, X_i=a^i sin(theta(i+1)), r=a^k. Extend this expression to integer i outside the range. Truncate histories to t=0..H, with H=ceil(20 ln m), k=Theta(m^(2/3)), so Hk<m for large m. When i-tk-1<0, the omitted ideal history sine is nonpositive (or zero at index -1). When i+k>=m, the ideal forward sine is nonpositive while the actual endpoint X_(m-1)>0. Thus the exact row sum is bounded below by the imaginary part of a^i exp(i theta(i+1)) times

    S_H=r exp(i phi)+(r^(-1/k) exp(-i theta)/lambda)
                     sum_{t=0}^H (alpha/r)^t exp(-i t phi).

Choose lambda=3-D m^(-2/3), r near 2. Uniformly for r in a small fixed neighborhood of 2 and lambda near 3, Im S_H/phi converges to

    r-(1/lambda)(alpha/r)/(1-alpha/r)^2.

At (lambda,r)=(3,2) this is zero with r-derivative 6. The uniform error relative to the critical function is O(m^(-2/3)) since phi=O(m^(-1/3)), 1/k=O(m^(-2/3)) and the omitted geometric tail is smaller. Therefore IVT supplies r=2+O(m^(-2/3)) with Im S_H=0. The real-part expansion is

    Re S_H-lambda = (3/2)D m^(-2/3) - ln(2)/k - 6 phi^2 + o(m^(-2/3)).

Indeed the critical mass is r+r/[lambda(r-1)-1], with r-derivative zero and lambda-derivative -1/2 at (3,2); the shift loss is ln(2)/k, and the second moment is 12. The uniform Taylor remainders follow from bounded geometric moments of all fixed orders. Choose k=floor(K m^(2/3)), D>2ln(2)/(3K)+4pi^2 K^2. The exact sub-eigenvector inequality holds for all sufficiently large m. Optimizing K^3=ln(2)/(12pi^2) gives the upper coefficient (12 pi^2 (ln 2)^2)^(1/3)=3.846307229..., weaker than the adaptive result below.

## 3. Adaptive-grid realization lemma (rigorous discrete construction)

Let D>0, L>0, and let K(s)>0 be piecewise constant on a finite partition of [0,L], with positive lower bound and finite upper bound, and integral K<1. Suppose a C^3 function w on a neighborhood of [0,L] satisfies w(0)=w(L)=0, w>0 inside, w'(0)>0>w'(L), and for some gamma>0, on each closed partition cell with its own value of K,

    6 w'' + [(3/2)D - ln(2)/K] w >= gamma.                 (1)

Then for every sufficiently large integer n, there is a legal table of length at most n with rho>=3-D n^(-2/3).

### 3.1 Integer grid and exact table

Put epsilon=n^(-1/3), lambda=3-D epsilon^2, N=floor(L/epsilon), sigma=L/N=epsilon(1+O(epsilon)). For each integer t=0..N-1 choose k_t=ceil(K(sigma t) epsilon^(-2)). Use the ordered grid y_0=0<...<y_M=N consisting of t+v/k_t for 0<=v<k_t and the final N. Its maximum gap hmax is O(epsilon^2). Its number of intervals M=sum k_t satisfies epsilon^3 M -> integral_0^L K<1 by the finite-partition Riemann sum; length M+1<=n eventually.

Let T(i) be the first grid index with y_T>=y_i+1 if it exists, else M. Set p(j)=min{i:T(i)>=j}, including p(0)=0, and use sentinel p(M+1)=M+1. T is nondecreasing and T(i)>i for i<M, so p is nondecreasing and p(j)<j for j>0. In fact p(j)<=i iff j<=T(i); thus this T is exactly q(i)-1 of the source legal table. For j>=1 equivalently

    p(j)=min{i:y_i+1>y_(j-1)}.                            (2)

This handles the strict inequality and all endpoint conventions, including clipped T at the top.

### 3.2 Small curvature correction near changes of grid spacing

Take H=ceil(20 ln n). Call a grid point homogeneous if no interior partition boundary lies within (H+4)sigma of its slow coordinate s=sigma y_i; for such a point the relevant grid unit blocks (clipped to the domain) have the same k, and hence h=1/k. The extra four blocks cover the possible alignment offsets of all rounded history shifts and the forward shift. Otherwise call it a transition point.

The exact trial envelope is a mildly corrected w_epsilon, as follows. For each interior partition boundary s_j fix a smooth nonnegative bump chi((s-s_j)/sqrt(epsilon)) that equals one on |s-s_j|<=sqrt(epsilon) and vanishes on |s-s_j|>=2sqrt(epsilon). These supports are disjoint and away from the endpoints eventually. Solve eta''=B sum chi, eta(0)=eta(L)=0, for a fixed sufficiently large B to be chosen below. Then

    ||eta||_infty+||eta'||_infty=O_B(sqrt(epsilon)),
    eta''>=0, eta''=B on every transition point eventually,
    ||eta'''||_infty=O_B(epsilon^(-1/2)).

The first estimate follows by integration and the total support length O(sqrt(epsilon)). Set w_epsilon=w+eta. For any fixed B and small epsilon, it is positive inside, vanishes at the endpoints, and its endpoint derivatives keep their signs (use uniform C^1 convergence and the nonzero endpoint derivatives). Extend eta linearly outside [0,L], which is smooth since its curvature vanishes near the endpoints. Thus w_epsilon is negative just outside both endpoints uniformly for small epsilon. All evaluations below lie within a distance (H+3)sigma=o(1) of the domain. Its value and first derivative are bounded independently of B for sufficiently small epsilon (B fixed), its third derivative is O_B(epsilon^(-1/2)), and its second derivative is bounded for fixed B.

Choose X_i=2^{y_i} w_epsilon(sigma y_i). It is nonnegative, not identically zero. Define histories by Section 1. We show the row inequalities at every grid point, including endpoints, without replacing them by a continuum equality.

### 3.3 Exact truncation and rounding estimate

Let beta=alpha/2, so beta=2/3+O(epsilon^2) and beta<=3/4 eventually. Ideal history coordinates are y_i-t, t=0..H, while the actual terms at positive ancestors j_t use y_(j_t-1). By (2), when p(j)>0,

    |y_p(j)-(y_j-1)|<=hmax.

Consequently for a positive ancestor j_t, |y_(j_t-1)-(y_i-t)|<=(t+1)hmax. If the chain first hits zero at t0, then y_i-t0<=t0 hmax: indeed p(j)=0 means y_(j-1)<1 and thus y_j<1+hmax, and previous nonzero ancestor shifts each have error at most hmax. For all t>=t0 the ideal y_i-t<=H hmax; if negative, its envelope is nonpositive, and if nonnegative its envelope is at most O(sigma H hmax) by w_epsilon(0)=0 and bounded first derivative. Missing ideal terms therefore cost at most this small amount times the geometric weight. For the forward coordinate, y_T differs from y_i+1 by at most hmax when not clipped; if clipped, ideal y_i+1>N has nonpositive envelope while actual endpoint is zero.

After division by 2^{y_i}, the total adverse history and forward rounding error is at most C0 epsilon^2. Specifically each positive history term differs from its ideal alpha^t times coordinate by at most C beta^t(t+1)hmax (use the bounded envelope, bounded first derivative, and Hhmax=o(1)); sum the convergent geometric moment. Missing terms have total adverse error O(sigma H hmax)=o(epsilon^2). Forward rounding costs O(hmax). The constant C0 depends on w,K,D but may be chosen independently of B, since for fixed B and sufficiently small epsilon the envelope and its first derivative are bounded by their original bounds plus one. Thus globally,

    2^(-y_i)(A_i+X_T-lambda X_i) >= R_0(s)-C0 epsilon^2,  (3)

where

    R_h(s)=2 w_epsilon(s+sigma)
          +(2^(-h)/lambda) sum_{t=0}^H beta^t w_epsilon(s-(t+h)sigma)
          -lambda w_epsilon(s).

At a homogeneous point a stronger exact lower bound by R_h(s) holds for the local h=1/k. The equal grid within each of the relevant integer unit blocks means y_T=y_i+1 if not clipped, and each actual positive ancestor is at y_i-t, with its previous point exactly y_i-t-h. Near the initial endpoint, all missing ideal terms are at negative coordinates (or zero), because the aligned ancestor chain hits zero at its first nonpositive grid index. The endpoint y=0 itself also has all ideal history terms nonpositive. Near the final endpoint a clipped forward term is likewise nonpositive. Thus replacing these terms by their actual nonnegative values only helps. This is the reason piecewise constant spacings, rather than uncontrolled rounding everywhere, retain the correct first-order coefficient. At an integer unit boundary the previous gap is from the preceding block; it has the same k in the homogeneous case. The transition case is already covered by (3).

### 3.4 Uniform asymptotic row expansion and strict positivity

For h=0 or h=1/k=epsilon^2/K+O(epsilon^4) in a homogeneous cell, Taylor expand R_h in its slow coordinate. At lambda=3,h=0 the mass, first moment and second moment of the forward/history weights are

    2+(1/3) sum (2/3)^t = 3,
    2-(1/3) sum t(2/3)^t = 0,
    2+(1/3) sum t^2(2/3)^t = 12,

because the respective geometric sums are 3,6,30. The exact infinite history mass is 2^(-h)/[lambda(1-beta)]=2^(-h)*2/(lambda-1). Hence the constant coefficient after subtracting lambda is (3/2)D epsilon^2-h ln 2+O(epsilon^4). The first-moment coefficient is O(epsilon^2), multiplying sigma=O(epsilon), so contributes o(epsilon^2); the second derivative coefficient is (6+o(1))sigma^2. All Taylor remainders are uniform: the third derivative bound is O_B(epsilon^(-1/2)), the geometric third moments are uniformly finite, so remainder O_B(sigma^3 epsilon^(-1/2))=o(epsilon^2); the omitted tails of these moment series decay at least as (3/4)^H times a polynomial in H, also o(epsilon^2). Therefore

    R_h(s)=epsilon^2 [6 w_epsilon''(s)
                        + ((3/2)D - h ln(2)/epsilon^2) w_epsilon(s)
                        + o(1)]                         (4)

uniformly over the grid, for fixed B. At homogeneous points, (1), eta''>=0, and uniform eta=o(1) imply the bracket is >=gamma/2 for all sufficiently small epsilon. At transition points use h=0, (3), and (4); choose B so that

    6w''+(3/2)D w+6B - C0 >= 1   on [0,L].

Then the bracket after subtracting C0 is positive eventually because eta''=B at those points and eta=o(1). This B is legitimate because C0 was chosen independently of B. Thus every exact level row inequality holds. Section 1 yields the claimed spectral lower bound. The proof uses an actual sequence of legal integer tables, not an asserted convergence of unconstrained continuous models.

## 4. Optimize an explicit envelope and density

Write E=(3/2)D. Define E0=(2pi sqrt(6) ln 2)^(2/3) and L0=E0/ln 2=2pi sqrt(6/E0). For any E>E0 set

    f(s)=1-cos(2pi s/L0),   0<=s<=L0.

Then 6 f''+E0 f=E0, and integral f=L0. The formal optimum density f/L0 vanishes at the endpoints and f has zero endpoint slopes, so introduce two strict regularizations rather than invoking the realization lemma directly.

Choose tau>0 with E0 tau<E-E0. Set K_tau(s)=(f(s)+tau)/(L0(1+tau)), a positive density of integral 1. Direct algebra gives

    6 f''+[E-ln(2)/K_tau]f
      =(E-E0)f + E0 tau (1-f)/(f+tau) >0.

For 0<=f<=1 the terms are nonnegative and at least one is positive; for 1<=f<=2 the negative term has magnitude <=E0 tau<E-E0. Compactness gives a strictly positive minimum gamma0. Choose eta0>0 sufficiently small, eta0<1 and eta0 E<gamma0/2. Restrict to the subinterval where f>=eta0 and put w=f-eta0, with translated coordinate. Then w vanishes at the two new endpoints with strictly nonzero slopes, positive inside, and

    6w''+[E-ln(2)/K_tau] w >= gamma0-eta0 E > gamma0/2.

The restricted positive density has integral strictly less than 1. Approximate K_tau uniformly on this compact interval by finitely many positive piecewise constants; since there is strict margin and strict mass slack, (1) and integral K<1 still hold, with a possibly smaller gamma. All hypotheses of Section 3 now hold.

Thus every D>(2/3)E0 admits the legal table construction, so by Theorem 6.7 the limsup coefficient is at most (2/3)E0=(8pi ln 2/3)^(2/3). The limit D down to this threshold is taken AFTER n tends to infinity for each fixed D, hence no uniformity across the regularization parameters is needed.

## 5. Scope, evidence and next problem

The construction is analytic and uses only elementary calculus, finite geometric sums, the exact source matrix and nonnegative sub-eigenvectors. [Lean companion](../sims/MengConstruction15.lean), blob 1e0bf2011bb4e2b662a330a6093e84a2b6a5cf6b, compiled under Lean 4.36.0-rc2 with warningAsError true, 13 standard-axiom theorem reports. It checks all-length inverse-table legality from the exact inverse property, arbitrary finite history truncation, critical geometric moment identities for EVERY truncation length, critical diffusion coefficient, regularized envelope margin and both constant optimizations, over arbitrary ordered fields. The trigonometric envelope, uniform grid error, and limiting Taylor expansion are analytic as proved here, not claimed end-to-end kernel-checked.

The lower and upper coefficients differ by about 2.63 percent. An exact constant is an open follow-up: one possible route is to average the integrated gap energies over all logarithmic phases rather than a single inverse orbit, with the squared drift term controlling phase variation. This would replace 4/9 by the effective energy coefficient (2 ln 2)/3 and match the construction if justified. That averaging is not proved here; the interval is the rigorous claim submitted for independent review.
