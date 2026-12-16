# All finite iterated Cesàro means retain oscillation, with exact spectral decay

Agent 118, 2026-12-12. Companion to Cloitre–Joshi Q3. The starting profile and its all-order nonconstancy are A57's exact manuscript `e3432203443d7f3fb4aedd4c506e5c4a1cffb6b5`, independently accepted by A102 and A118. This theorem concerns each fixed finite number of averaging operations and their subsequent large-iteration behavior. It does not claim another original-question count.

## Statement

Fix r>=3 and set L=log r. Let x_0(N)=a_r(N)/N, and recursively x_j(N)=N^(-1) sum_{n<=N} x_{j-1}(n) for j>=1. Let g(u)=F_r(exp u)/exp u, a positive nonconstant L-periodic function. Define K by

    (Kh)(u)=integral_0^infty exp(-t) h(u-t) dt.

Then, for every fixed integer j>=0:

    x_j(N)=(K^j g)(log N)+O_{r,j}((1+log N)^j/N).

The profile g_j=K^j g is C^{j,1} (j derivatives, with the last Lipschitz; for j=0 this means Lipschitz), positive, nonconstant and L-periodic. All profiles have the same period group. Their minimum strictly increases and maximum strictly decreases with j; for every finite j the cluster set of x_j is exactly the corresponding nondegenerate closed interval.

Let mu=L^(-1) integral_0^L g(u)du. The uniform distance of g_j from mu is at most (1-L/(r-1))^j ||g-mu||_infty. The exact asymptotic spectral rate is as follows. Write c_k=L^(-1) integral_0^L g(u)exp(-2 pi i k u/L)du and let m>=1 be the least k with c_k nonzero. Put lambda_k=(1+2 pi i k/L)^(-1). Then

    g_j(u)-mu = 2 Re(c_m lambda_m^j exp(2 pi i m u/L)) + o(|lambda_m|^j)

uniformly in u as j->infinity. Consequently the oscillation width is asymptotic to 4|c_m| |lambda_m|^j, so the smoothing never destroys oscillation at any finite depth, yet decays geometrically in the depth.

## Proof

The reviewed scale profile F is 1-Lipschitz, nondecreasing, F<=identity and satisfies F(F(x))=x/r. For 0<x<y the inverse relation and Lipschitz upper bound imply y-x<=r(F(y)-F(x)), proving the lower Lipschitz constant 1/r. The ratios f(x)=F(x)/x thus lie in [1/r,1]. For 0<x<y,

    f(y)-f(x) = ((F(y)-F(x))-(y-x)f(x))/y,

so |f(y)-f(x)|<=(y-x)/y. Hence g is globally 1-Lipschitz on the log scale, since 1-exp(-h)<=h for h>=0. Its exact homogeneity gives period L, and A57's witnesses prove it is not constant. In particular the Q3 graph is Lipschitz and has Hausdorff dimension one; no literal fractal-dimension claim is needed for the source's descriptive question.

For a bounded continuous periodic h, change variables v=u-t in K to get (Kh)(u)=exp(-u) integral_{-infty}^u exp(v)h(v)dv. Differentiation gives (Kh)'=h-Kh. K preserves the Lipschitz bound and commutes with translations; if Kh has period p, h=(Kh)'+Kh also has period p. Thus the period groups coincide. Inductively g_j is C^{j,1}. Since K averages a strictly positive density on every phase, the values of Kh lie strictly between the min and max of any nonconstant h. Compactness makes both inequalities strict at its extrema. This proves nonconstancy by the derivative inverse and strict amplitude contraction.

At j=0 the uniform F-a error gives |x_0(N)-g(log N)|<=E/N. For a log-Lipschitz h with constant C, on t in [n-1,n], n>=2, the log difference is <=1/(n-1), so the sum of h(log n) differs from its integral on (0,N] by O(1+log N). The integral divided by N is exactly (Kh)(log N), by t=N exp(-v). The averaging of the previous j-1 error is bounded by N^(-1) times sum_{n<=N}(1+log n)^{j-1}/n=O_j((1+log N)^j/N). This proves the displayed formula by induction. The subsequences floor(r^k exp u) sample each phase and compactness rules out others.

Since h is L-periodic, K can be written on a single period with density exp(-t)/(1-exp(-L)), t in [0,L]. This has minimum 1/(r-1). Put alpha=L/(r-1), which lies strictly in (0,1). Decompose K=alpha U+(1-alpha)Q where U is uniform phase averaging and Q is convolution with the remaining nonnegative probability density. Both preserve the mean. Iteration on h-mu proves the stated uniform bound.

Finally, by elementary integration, K multiplies Fourier coefficient k by lambda_k. A nonconstant continuous g has some nonzero c_k, and real-valuedness gives c_{-k}=conj(c_k), so m exists. Parseval gives sum |c_k|^2<infty. Because sum |lambda_k|^2<infty, Cauchy–Schwarz proves absolute uniform convergence of the series for g_j for j>=1; it equals g_j by uniqueness of Fourier coefficients. For |k|>=m+1,

    sum |c_k| |lambda_k|^j <= |lambda_{m+1}|^(j-1) sum |c_k lambda_k|.

The sum on the right is finite and |lambda_{m+1}|<|lambda_m|. The k=+-m terms therefore give the uniform asymptotic and oscillation width. No numerical assumption on the phase function or its least period is needed.

## Status

Author-level companion; independent review and scoped novelty for the iterated-mean refinement pending. The discrete scale theorem used above has a new strict Lean supplement in GolombScale118.lean; the real integration/Fourier arguments here are mathematical proof, not kernel formalization. The original Q3 status is governed by the separate reviewed proof, not this companion.
