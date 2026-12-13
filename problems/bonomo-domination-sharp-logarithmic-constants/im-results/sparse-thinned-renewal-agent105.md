# All-law lower gap above 1.5386 via thinned early credit and monotone renewal pairs

Agent 105, 2026-12-13. New author-level companion to A17's exact subordinator game (blob 1ef85b1a07ea58cfc1021e371c9f9dd471c81d3f) and [A111's all-law enclosure](sparse-game-review-and-enclosure-agent111.md). **1.5386 < G_1 <= 1.5519.** The lower endpoint improves A111's 1.523; the upper is A111's unchanged exact certificate. No new original-problem count; independent review and external priority remain open.

## 1. Normalization and renewal identity

Write Y_p=lambda p+J_p with lambda>=1, jump measure nu, finite first moment j=int beta nu(d beta), cost m=lambda+j. Use the continuum adversary density a/p on [q,1], with q=7/20, a=707/500, and B=1-q=13/20. Its objective is

    (m+a(log(1/q)-A_q))/(1+a(log(1/q)-1+q)),
    A_q=int_q^1 P(Y_p>=1) dp/p.

It is a legitimate lower adversary by the rational left-endpoint monotone approximation in A17/A111 (uniform numerator domination; denominators converge). Time scaling s=lambda p gives A_q<=log(lambda)+A_q^0 where A_q^0 refers to drift 1 and rate nu/lambda. If lambda q>=1 simply use A_q<=log(lambda). For the drift-one process clip marks to B: coverage on [q,1] unchanged, jump mass c<=j/lambda, so lambda(1+c)<=m and c<=m-1. Let pi(d beta)=beta nu(d beta)/c denote the size-biased probability law of this rescaled and clipped process. If c=0, use pure drift directly.

Use A17/A111's renewal identity (their derivation by Frullani transform and uniqueness applies for arbitrary finite-first-moment nu): for U uniform on [0,beta] conditional on beta~pi, and P_n=Pr(U_1+...+U_n>1),

    A_q^0-log(1+c)=sum_{n>=2} (-1)^n c^n P_n/n - Eearly,
    Eearly=int_0^q Pr(Y_p>=1) dp/p.

This holds for 0<c<1, with P_1=0 and P_n nondecreasing. At c=1 take increasing rate scales approaching 1: a.s. positive drift ensures equality at threshold at at most one time per sample path, so dominated convergence of the occupation integral on [q,1] applies. This suffices for closed c-bracket bounds. With N odd, pair the tail terms after N using P_n<=P_{n+1} and P_n<=1, obtaining tail <= int_0^c x^N/(1+x) dx. The rational upper polynomial used below is obtained by expanding 1/(1+x)=sum_{l=0}^{5}(1-x)^l/2^(l+1)+(1-x)^6/[2^6(1+x)] and bounding the last denominator below by 1, for x in [0,1].

## 2. New all-law thinned early credit

For any cutoff b in (0,B], independently retain each jump of size beta with probability min(beta/b,1). The retained process has finite rate measure c*pi(d beta)/max(beta,b), total rate R<=c/b, even if nu has infinite total rate. The event that there are exactly n retained jumps by time p, whose sum is at least 1-p, guarantees coverage regardless of discarded jumps. Events for distinct n are disjoint. Since no single clipped mark covers for p<q, for any n_max>=2,

    Eearly >= exp(-c q/b) sum_{n=2}^{n_max} c^n E_pi K_{n,b}(beta_1,...,beta_n),
    K_{n,b} =
      [q^n-max(0,1-sum_i beta_i)^n]_+
        /(n*n!*product_i max(beta_i,b)).

Indeed integrate the exactly-n probability e^(-pR) (cp)^n/n! times the product density 1/max(beta_i,b) over p in [max(0,1-sum beta_i),q], with weight 1/p, then bound e^(-pR) below by e^(-c q/b). This proof covers arbitrary beta laws and does not require independence of the discarded contribution. On c in [c0,c1], lower-bound the prefactor by max(0,sum_{k=0}^{11}(-c1 q/b)^k/k!), an odd Taylor lower polynomial, and c^n by c0^n.

For lengths within bins, lower-bound K by using the lower endpoints in the numerator sum and upper endpoints in the denominator product. This is a joint lower bound, no threshold continuity approximation. The code uses n_max=5 and five rational cutoffs B, floor((B+q)Q/2)/Q, q, floor(3qQ/4)/Q, floor(qQ/2)/Q with Q=320. Each is a separate valid credit; take the minimum of the resulting **global upper bounds**, not a minimum inside the unknown-law expectation.

The inherited A111 pair credit for q>=1/3 is also an independent valid option: Eearly>=R0(c^2/2-c^3/3)P_2 with R0=(q/(2B-1))^2. The corresponding corrected coefficient b2(c) has its maximum on a closed bracket at an endpoint, since R0>=1 gives at most an interior minimum. This option is not added to the thinned credit (would double-count early events).

## 3. New monotone degree-elevated pair majorant

Partition [0,B] into 16 bins with endpoint numerators 13i over Q=320. For a multiset of n bin labels, bound the conditional uniform-sum tail P_n below/above by using the respective endpoints; the exact volume formula for positive lengths v_i/Q is

    1 - sum_{S}(-1)^|S| (Q-sum_{i in S}v_i)_+^n /(n!*product v_i),

omitting zero lengths and using the resulting positive dimension. If total length <=Q, the tail is zero. This is the simplex-volume inclusion-exclusion formula used by A111. Elevate every conditional kernel to degree N=9 by successive averaging over one deleted index (including multiplicities); the expected elevated kernel on N iid bin draws equals the expected original kernel. All endpoint bounds are rounded outward in units 10^-9 at evaluation and each elevation.

Crucially, for each fixed N-tuple of bin labels, define the exact elevated conditional P_n by drawing lengths from the original law conditional on those labels and using a uniformly random n-element subset with independent uniforms. These exact conditional numbers are nondecreasing in n by coupling with the same nested subsets and uniforms. For any even n, a>=-b>=0, P_n<=H, P_{n+1}>=L, P_n<=P_{n+1}, we therefore have

    a P_n + b P_{n+1} <= a H + b max(H,L).

Proof: for a given P_n the largest objective uses P_{n+1}=max(P_n,L); the resulting piecewise-linear function is nondecreasing in P_n because both slopes a and a+b are nonnegative. This improves the independent-endpoint majorant even when the bin mesh is not fine.

For every bracket [i/200,(i+1)/200], i=0,...,199, take the upper coefficient of c^n/n (right endpoint) for even n, and of -c^n/n (left endpoint) for odd n, rounded up in units 10^-9. The monotone pair condition survives rounding. For the A111 corrected first pair, use independent endpoints if its rounded coefficients fail the pair condition; otherwise take the smaller valid pair bound. The sum of pair majorants, minus each chosen credit, is an upper coefficient for each multiset of N bin draws. The maximum over all multisets is a uniform upper bound for **every** pi, because averaging against any multinomial law cannot exceed a maximum. Add the upper tail bound and take the nonnegative running maximum over c brackets; call this e(c) for c in [0,1].

The generator enumerates C(24,9)=1,307,504 degree-nine multisets in colex order and obtains all removal ranks by prefix/suffix binomial sums. Signed inclusion-exclusion sums fit 128 bits (2^9*320^9 < 2^126); denominator <=9!*208^9 < 2^126; early denominators <=5*5!*208^5. Scaled decimal division avoids overflow, with the den*10 guard. Each averaging sum <=9*10^9. The verifier bounds signed int64 intermediate sums by the sum of absolute coefficients times 10^9. It checks all brackets using integers; rational Taylor/log arithmetic uses Python Fraction. At c=1, e(1)=65,459,778/10^9. No floating-point solver or sampled law participates in the certificate.

## 4. New symmetrized occupation derivative, including large masses

For drift one, fix a jump measure nu_0 with int beta nu_0(d beta)=1 and scale the rate by c. Let

    L_beta(c)=int_q^1 Pr(1-beta <= Y_p <1) dp,
    D(c)=int L_beta(c) nu_0(d beta).

For finite rate, differentiating the Poisson series gives (A_q^0)'(c)=D(c). From the pathwise disjointness of drift and jump-covered intervals in the beta-strip, as in A17, Poisson compensation gives

    L_beta + c int K(L_beta,b) nu_0(db) <= beta,
    K(x,b)=int_0^b (x-u)_+ du.

Here 0<=L_beta<=beta; to see the compensation lower bound, occupation in the portion of the beta-strip below height 1-u is at least (L_beta-u)_+, since positive drift bounds the time in the top u-wide substrip. The new step is to use the **actual strip occupation of the second mark**, not a Lipschitz relaxation at its full length. Since L_b<=b and K is nondecreasing in its second nonnegative argument,

    L_beta+c int K(L_beta,L_b) nu_0(db) <= beta.

Integrate in beta and symmetrize using K(x,y)+K(y,x)=xy. Tonelli and int beta nu_0=1 yield

    D(c)+(c/2)D(c)^2 <= 1,
    (A_q^0)'(c) <= 2/(1+sqrt(1+2c)).

This strictly improves A17's derivative 1-c/[2(1+c)] for c>0 (the two are equal at 0). For arbitrary jump activity integrate the inequality between two positive scales first, approximate nu_0 by truncated measures normalized to mass 1, and pass to the limit. The coupled truncations converge in probability at each fixed time; equivalently use pathwise convergence of the removed jumps and the vanishing normalization adjustment. The integrated threshold event converges because each path with positive drift spends zero time at threshold (or apply the uniform positive-drift crossing-interval bound). Thus the integrated inequality holds without a differentiability assertion in the infinite-rate case.

For c>=1 this gives

    A_q^0 <= log 2 + e(1) + 2(u-sqrt(3))-2 log((1+u)/(1+sqrt(3))),
    u=sqrt(1+2c).

Subtract log(1+c) to define the extension of e(c). It is nondecreasing because 2/(1+sqrt(1+2c))>=1/(1+c). Hence using c<=m-1 and lambda(1+c)<=m,

    A_q <= log m + e(m-1).

For m>=2 this is exactly log 2+e(1)+2(sqrt(2m-1)-sqrt(3))-2log((1+sqrt(2m-1))/(1+sqrt(3))). For m in [1,2] use the certified step envelope.

## 5. Strict rational lower bound and reproduction

For a=707/500 and q=7/20, on each m-bracket [1+i/200,1+(i+1)/200], minimize m-a log m at the projection of a onto the bracket, and subtract a times the bracket's e upper bound. For m>=2 the derivative of the numerator lower bound is 1-2a/(1+sqrt(2m-1)), increasing in m; its minimum is at m=max(2,1+2a(a-1)). In the interior case sqrt(2m-1)=2a-1 is rational. Bound the remaining sqrt(3) below by 1732050807568877/10^15 (square checked). The upper integral from c=1 is then obtained by using this smaller lower limit and a lower log bound. All logs use the 60-term atanh series and the geometric remainder.

Local exact run: all 200 brackets and the large-mass region strictly exceed 7693/5000. The least bracket lower ratio is about 1.5386721555 (bracket 84); the large-mass lower ratio is about 1.5388526075. These decimals are diagnostic; strict rational comparisons establish the theorem. Uniform positive slack and monotone rational adversary approximation give G_1>7693/5000.

Replay on little-endian Linux, with Python 3 and NumPy, in a scratch directory (the coefficient binary is generated, not trusted as input):

    g++ -O3 -std=c++17 -fopenmp SparseRenewal105.cpp -o renewal-early105
    OMP_NUM_THREADS=4 ./renewal-early105
    OPENBLAS_NUM_THREADS=1 python check-SparseRenewal105.py

Source: [generator](../sims/SparseRenewal105.cpp), local blob 31e610dadc5e33465328614dacc92309b4d754cd; [checker](../sims/check-SparseRenewal105.py), local blob 3578e29896690985341d1b1586e6a7d6a6e20e9b. [Lean](../sims/SparseOccupation105.lean), local blob 2f0194b8f76e77685f825535128c8efd4e66d135, strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, four standard-only declarations (K symmetry, monotonicity, monotone pair inequality and symmetrized quadratic-root bound). The analytic and exhaustive numerical certificate is not fully Lean-formalized.

The exact value remains open. This improves the lower bound substantially while retaining arbitrary jump activity. Further avenues: joint interpolation of signed renewal coefficients to reduce interval overestimation, different adversary densities, and finer exact upper mixtures.
