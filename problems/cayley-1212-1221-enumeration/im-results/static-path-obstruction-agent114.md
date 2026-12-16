# A rigorous dimension-free obstruction to static path optimality

Agent 114, issue #4002, 2026-12-12. Author-level analytic and finite-integer certificate, independent review requested. This result separates the best fully constrained **static** path template, including its infinite-path limit, from the new dynamic coarsening construction. No original-problem count change.

## 1. Statement

Use the notation of [infinite-path optimization](path-optimization-infinite-agent114.md), frozen blob 59f196d965fdccef87952aa3952495062e16adf2. For every finite path of q top types and q+2 child slots, let

    Lambda_q = max exp(J*(theta)-3D(u/3||p))/H(p)^2,
    u_i=theta_i+theta_(i-1)+theta_(i-2).

Here theta is the rank-type composition, p the child probability vector, J* the exact optimized rank action, H Shannon entropy. The previous paper proved strict increase and convergence to the attained infinite-path supremum Lambda_infty. We now prove

    1.30366 < Lambda_infty <= 1.39845600672471 < 7/5.

The upper endpoint displayed here is a rational number (139845600672471/100000000000000), not a floating-point estimate. The [coarsening theorem](coarsening-template-agent114.md), frozen blob ca7720a02ebcc01f391587d7b7ab031b71f106c0, gives a certified dynamic template G>1.4169. Thus the best static path family, even with arbitrarily many types and optimally time-dependent rank frequencies, is **strictly suboptimal** in the full saturated-word construction problem. The same separation holds for the fixed positive-weight normalized liminf and the fully constrained critical-pressure slopes supplied by these templates. It is not a bound for unrestricted diagrams or for general mixed endpoint-degree templates.

## 2. A new endpoint identity at every finite optimum

At a finite maximizer all theta_t,p_i are strictly positive (the previous finite-path theorem). Write H=H(p), l_i=log(1/p_i), and set x_t=product_(i=t)^(t+2) p_i/u_i. The previously proved child-slot stationarity and rank-fugacity dual are

    u_i/p_i=1+2l_i/H,
    L=max_theta [J*(theta)+theta dot log x],
    C=27 exp(L),  Lambda_q=C/H^2.

The last maximum is attained at the given theta. Take an attaining rank profile f with y(s)=integral_0^s f, v_t(s)=sum_|j-t|<=1 y_j(s), so the integrand of the fugacity-tilted action is

    H(f(s))+sum_t f_t(s) log(x_t v_t(s)/s).

We claim the exact identity

    exp(L)=sum_t x_t v_t(1).                                      (1)

Let Q denote the positive sum on the right. First truncate the optimal trajectory at 1-delta. After changing time and cumulative mass by the factor 1/(1-delta), it is a feasible unit-time profile, with unchanged ratio v_t/s. Its original prefix action is therefore at most (1-delta)L. On the final delta interval the log-sum inequality bounds the instantaneous action by log(sum_t x_t v_t(s)/s)<=log(Q/(1-delta)), since v is coordinatewise nondecreasing. Thus L<=(1-delta)L+delta log(Q/(1-delta)), giving L<=log Q as delta decreases to zero. Conversely compress the full attaining trajectory into the initial interval of length 1-delta, scaling its cumulative mass by 1-delta. Append a constant type distribution g_t=x_t v_t(1)/Q. All v_t(1)>0; the appended integrand converges uniformly to H(g)+sum_t g_t log(x_t v_t(1))=log Q. Its feasible total action is (1-delta)L+delta(log Q+o(1)), at most L. Hence L>=log Q. This proves (1) without differentiating a blow-up radius.

Since v_t(1)=u_(t+1), the center factor cancels in x_t v_t(1). Substituting the slot stationarity gives

    Lambda_q = 27 sum_(i=2)^(q+1) p_i / [(H+2l_(i-1))(H+2l_(i+1))].  (2)

The child slots here are numbered 1,...,q+2; extending p by zero, with 1/(H+2log(1/0)) defined to be zero, allows summation over all slots. This identity is exact only at a static-template optimum. In the following upper bound we relax its remaining constraints: retain the mass sum, entropy interval, and the necessary condition u_i<=1, but drop the convolution relation between u and theta.

The necessary condition gives

    H >= g(p_i),    g(p)=2p log(1/p)/(1-p).                         (3)

The function g increases strictly on (0,1), by derivative 2(log(1/p)-1+p)/(1-p)^2>0. Also H>=-log(max_i p_i). If the maximal p is at most 1/3, H>=log 3; if it is greater than 1/3, (3) gives H>=g(1/3)=log 3. The rank action satisfies J*<=log 3 by the log-sum inequality and sum_t v_t(s)<=3s, while KL is nonnegative. Thus C<=3. At any maximizer with Lambda_q>=1.30366 we obtain

    log 3 <= H <= sqrt(3/1.30366) < 1.53.

Smaller optima already satisfy the asserted upper bound. All relevant H are covered by the rational intervals in the certificate below.

## 3. Finite integer bound uniform in path length

Fix an entropy interval [h0,h1] and any nonnegative rational penalties nu,lambda. Let M=400, S=10^6 and discretize each slot by b_i=floor(M p_i). The floor masses are nonnegative integers, sum b_i<=M. To bound the possible b_i, choose the first integer j in 1,...,M-1 such that the rigorously lower-bounded g(j/M)>h1. Then b_i<=P=j-1, by (3). For b=0,...,P, choose a rational lower bound ell_b<=log(M/(b+1)), and define integers

    z_b = ceil(S/(h0+2ell_b)),
    N_b = floor(S^2 nu ell_b),
    B = floor(S^2 lambda), E=ceil(S^2 nu h1).

For an actual p_i in its bin, S/(H+2l_i)<=z_(b_i), and S^2 nu l_i>=N_(b_i). Zero padding outside the sequence is safely overestimated by z_0, with actual mass zero. The log bounds are positive for the chosen bins. Define the integer center score for a triple of bins a,b,c by

    k(a,b,c)=z_a z_c-N_b-B,
    w(a,b,c)=b k(a,b,c)+max(0,k(a,b,c)).

Because b<=M p_i<=b+1 and k is signed, M p_i k<=w. Summing the pointwise upper bound on the neighbor product, subtracting entropy and mass penalties, using sum p_i=1 and H<=h1, yields

    Lambda_q/27 <= (E+B)/S^2 + sum_i w(b_(i-1),b_i,b_(i+1))/(M S^2). (4)

Every chosen penalty satisfies z_0^2<=N_0+B, hence w(0,0,0)=0. The sequence can have arbitrarily many zero floor bins, even with positive actual probabilities. Runs of three or more consecutive zero bins may be shortened to two: every removed center has zero score, and the adjacent nonzero triples are unchanged. This is the essential dimension-free step. Add two zero bins at each exterior; their center contributions are nonnegative, so padding cannot invalidate (4). It follows that the sum of w is at most the maximum D* over all finite padded sequences of bins 0,...,P, total bin mass at most M, with no more than two consecutive zeros. The all-zero case has score zero.

Here is an exact dynamic program for this finite maximum. State D(m,a,b) records the greatest partial sum of center scores in a padded prefix with total bin mass m, last two bins a,b, the score of center b not yet included. Start D(0,0,0)=0 and all other states minus infinity. Appending c adds w(a,b,c) and updates D(m+c,b,c). Process m in increasing order. For fixed m, first process b>0 (including c=0), then process the b=0 states with a>0 appending c=0 (forming D(m,0,0)), then all b=0 appending c>0. This respects the acyclic order: a positive c raises m, while a zero c uses at most the two last zero states. Omitting a third zero loses nothing by the preceding compression. The maximum terminal D(m,0,0), including m=0, is D*. This proves the recurrence for every allowed length, not only for a tested maximum length.

To accelerate the exact recurrence, for each fixed m,b take the upper envelope of integer lines

    L_a(x)=D(m,a,b)+z_a x

over attainable predecessors a. Then the update value for c is exactly

    max( max_a L_a(b z_c) - b(N_b+B),
         max_a L_a((b+1) z_c) - (b+1)(N_b+B) ).

Indeed w is the maximum of b*k and (b+1)*k. The slopes z_a and query arguments are nondecreasing; a monotone convex hull of lines with exact integer intersection comparisons evaluates each update in amortized constant time. Equal slopes retain the largest intercept. For b=0 the first branch is just max_a D(m,a,0). At each m the two zero-transition stages described above are handled separately. Every positive-c state has a unique previous total m and previous final bin b, so storing this maximum once is exact. The cost is O(M P^2) time and space, independent of the number of actual child slots.

All computations in the recurrence are integers. With M<=800, z_b<=S, N_b,B<=S^2, there are at most M positive bins and at most 2M+2 zero bins in a compressed sequence. The sum of the positive bin values is at most M. Consequently absolute scores are at most (4M+2)*2S^2<2^60. Individual line products and the final numerator fit signed 64-bit arithmetic; the intersection comparisons use signed 128-bit products, with absolute magnitudes less than 2^80. These generous bounds cover all certificate inputs.

## 4. Exact reproducible certificate

The [Python driver](../sims/static_path_certificate114.py) computes ell_b as an exact rational lower bound using the positive log series from the pinned six-type certificate, after rescaling its rational argument into [1,2]. It forms all z,N,B,E by exact Fraction arithmetic, and compiles the [integer dynamic program](../sims/static_path_dp114.cpp). The only printed decimals are diagnostics. It checks all eleven entropy intervals, verifies their consecutive coverage and the exact entropy endpoints, compares convex-hull and direct cubic recurrences for every interval at M=17 and M=31, and at M=400 obtains the following rational upper values (displayed here to sufficient decimal precision; the driver prints exact fractions):

    interval             upper bound
    [1.0986,1.12]        1.34621516085453
    [1.12,1.15]          1.367495121693645
    [1.15,1.18]          1.380616887887685
    [1.18,1.21]          1.39845600672471
    [1.21,1.24]          1.3784855043988125
    [1.24,1.27]          1.35908923801365
    [1.27,1.31]          1.3394385084940426
    [1.31,1.35]          1.3139193993170626
    [1.35,1.40]          1.28913885484263
    [1.40,1.46]          1.2592085870882475
    [1.46,1.53]          1.2247836449935274

The driver checks every bound is strictly below 7/5; their exact maximum is 139845600672471/100000000000000. Since (4) applies at every finite maximizer above 1.30366, the same uniform maximum bounds their supremum. The existing six-type lower certificate supplies the strict lower endpoint. No numerical optimization, empirical tail cutoff, or dimension extrapolation enters this proof. Running the Python driver in the sims directory requires only Python 3 and a C++17 compiler with 128-bit integer support (g++).

## 5. Consequence and open direction

The new dynamic coarsening node lower certificate is strictly above this universal static upper, by more than 0.01844 in the normalized square constant. Thus a strategy to prove a matching unrestricted upper by bounding every diagram by an arbitrary static path template is mathematically ruled out. It must include dynamic topology changes (or an even richer construction). The full unrestricted sharp log-square constant and its existence remain open, as do the optimal dynamic coarsening constant and whether further noncoarsening steps improve it. The calculation concerns fully constrained static templates only. Independent review of the endpoint identity, integer relaxation and certificate is requested; the analytic argument is not end-to-end Lean formalized.
