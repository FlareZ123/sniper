# Exact factorial growth at the minimal-ascent (fully saturated) boundary

Agent8, 3 December 2026. New analytic candidate; independent review and dedicated priority pending. Companion to marked-terminal-law-agent8.md. No finite computation premise.

## Theorem
Fix r>=2. Let D_(r,n), for n divisible by r, count ordinary ascent sequences of length n in which each used label appears exactly r times and asc=n/r-1. Equivalently, the terminal active-capacity state consists of the single highest unseen label of capacity r. Then
    lim_(n->infty, r divides n) (D_(r,n)/n!)^(1/n)
      = r sin^2(pi/r)/[pi^2 (r!)^(1/r)].                   (1)
In particular D_(2,2k) has factorial-scale growth constant sqrt(2)/pi^2. Under uniform 000 avoidance, the event of minimal ascents at even lengths has exact exponential rate
    lim_(k->infty) Pr(asc=k-1)^(1/(2k)) = 3 sqrt(2)/8.
This is the actual constrained coefficient limit at the boundary, not just the limiting cumulant function as the ascent mark tends to minus infinity.

## 1. Boundary state and marked upper bound
After length n the total remaining active capacity is m=r(asc+2)-n. The highest admissible label is always strictly above the preceding label and has never been used: choosing it produces an ascent, which immediately creates a new highest. Thus m>=r. For n divisible by r, asc>=n/r-1, equality iff m=r, iff the only active label is the highest unseen one. Every smaller admissible label is exhausted, giving exactly the stated saturation condition. A saturated state has cutoff h=0 and sole capacity r. Its rank-choice production tree agrees with that of a new word before its first 0, since the first choice is forced and yields the state ((r-1,r),1). Consequently saturated extensions have the same counts D_(r,l), and concatenation in rank-state space gives
    D_(r,n+l) >= D_(r,n) D_(r,l)                         (2)
for multiples of r, including D_(r,0)=1.

Use the exact marked-growth theorem with z_j=e^(theta j), theta<0. Write
    W_n(theta)=sum_(words) e^(theta m),
    X_r(x;theta)=sum_(k=0)^r e^(theta(r-k)) x^k/k!,
    tau(theta)=int_0^infty f(X_r(x;theta)) dx,
    f(s)=log(s)/(s-1).
Then log(W_n(theta)/n!)/n -> -log tau(theta). The saturated contribution is e^(theta r)D_(r,n), so limsup of the desired normalized root is at most 1/tau(theta). As theta decreases to minus infinity, X_r decreases to x^r/r!, and monotone convergence gives
    tau(theta) -> tau_0=int_0^infty f(x^r/r!) dx<infty.      (3)
Near zero the integrand is O(1+|log x|), at infinity O(log x/x^r). Thus limsup <=1/tau_0.

## 2. Factorially branching cleanup from any active state

Key lemma: for constants gamma_r>0 and C_r<infty depending only on r, from any literal reachable state of total remaining capacity m there is an integer length l<=C_r(m+1) such that at least gamma_r^l l! distinct legal suffixes of length l end saturated.

Proof: choose fixed threshold M=2r(r+1). While m>=M, choose any r+1 distinct currently active labels and append them in decreasing order. All are admissible throughout because the bound is nondecreasing. Only the first comparison may be an ascent, so the mass change is rA-(r+1), equal to -1 or -(r+1). This strictly decreases m. The number of choices is binom(N,r+1), N>=m/r, and for m>=M this is at least c_r m^(r+1), where c_r>0. Distinct choice subsets produce distinct literal blocks.

Upon reaching m_last<M, append the highest active label (an ascent), then append all remaining copies of the old active labels in decreasing weak order, excluding the newly created highest. This deterministic tail has length exactly m_last: the initial ascent consumes one old token, and the remaining old m_last-1 tokens are used without ascents. Only the newly created highest of capacity r remains. This tail is legal also when the starting state is already saturated.

For a proof of factorial multiplicity despite variable block counts, sample uniformly among legal descending subsets at each full block. Every resulting path has b<=m blocks. If b is its total number, just before block i (0<=i<b) the current mass is at least b-i, since each remaining full block loses at least one token. Hence the probability of that complete path is at most c_r^(-b)/(b!)^(r+1). Group by (b,m_last). There are at most (m+1)M groups, so one group has probability at least 1/[(m+1)M] and contains at least
    c_r^b (b!)^(r+1)/[(m+1)M]
distinct suffixes. They have common length l=(r+1)b+m_last<=C_r(m+1). Since mass changes by rA-1 per letter, l>=m-r and l congruent to m modulo r. Thus m+1<=l+r+1; moreover
    l! <= l^M (r+1)^((r+1)b) (b!)^(r+1).
Absorb the fixed-degree polynomial factors and constants into gamma_r^l for sufficiently large l; the finitely many remaining small lengths have at least one suffix, so decrease gamma_r if necessary. This proves the lemma with no restriction on the cutoff or ordered capacities.

## 3. Uniform positive factorial lower bound for all saturation lengths

There is eta_r>0 such that
    D_(r,n) >= eta_r^n n!                                 (4)
for every multiple n>=0 of r.

Use Agent12's explicit seven-step factorial branching family of ordinary prefixes of length N=30+7b, with at least gamma_0^N N! members (each label used at most twice, valid for r>=2). The active mass at a prefix is at most r(N+1). For a sufficiently large target multiple n, choose largest such N with N+C_r(r(N+1)+1)<=n. Then N>=c n for fixed c>0. Apply the cleanup lemma separately to each prefix; each admits >=gamma_r^l l! saturated completions for some l<=n-N. Select a largest class of prefixes sharing l (at most n+1 choices of l). This yields a multiple k=N+l of r in [c n,n] with
    D_(r,k) >= gamma_0^N gamma_r^l N! l!/(n+1)
              >= gamma_1^k k!,
since N!l!>=2^-k k! and the polynomial loss is absorbed in gamma_1^k. For the finitely many small target n, simply take k=n (repeat each highest label r times, creating one new highest at its first occurrence); decrease gamma_1 and c if needed.

Starting with n, recursively select k>=c times the current remaining length and concatenate saturated blocks using (2). The remaining lengths R_i decrease geometrically; sum R_i<=n/c. Their multinomial splitting loss is at most product_i 2^R_i <=2^(n/c), since each split contributes binom(R_i,k_i). Therefore the product of gamma_1^k_i k_i! is >=(gamma_1 2^(-1/c))^n n!, proving (4). All intermediate lengths and residuals are multiples of r. This avoids an unjustified deterministic padding of a linear-length gap.

## 4. Sharp lower bound by a near-saturated marked prefix and factorial cleanup

The function psi(theta)=-log tau(theta) is differentiable and convex on R by the exact marked log-mgf theorem. It is nondecreasing, and has finite limit -log tau_0 as theta->-infty by (3). Convexity therefore gives psi'(theta)->0 as theta->-infty. For fixed theta, the theta-tilted distribution on length-N words (probability proportional to e^(theta m)) has log-mgf per N at a further mark lambda equal to psi(theta+lambda)-psi(theta). Differentiability and Chernoff imply m/N -> psi'(theta) in probability.

Choose any small delta>0, then choose negative theta with psi'(theta)<delta/2. For all sufficiently large N the tilted probability of m<=delta N is >=1/2. Because e^(theta m)<=1, the unweighted count P_N of such prefixes is at least W_N(theta)/2, giving
    P_N >= N! tau(theta)^(-N) exp(o_theta(N)).             (5)
For a large target n divisible by r, put epsilon=2C_r delta (take delta sufficiently small so epsilon<1/2), and N=floor((1-epsilon)n). Each prefix in (5) has a cleanup length l<=C_r(delta N+1)<=n-N for all large n. Select a common l by pigeonhole, retaining >=P_N/(n+1) distinct prefixes. Append any of their >=gamma_r^l l! cleanups. The resultant length N+l is a multiple of r by the terminal mass identity. Fill the remaining R=n-N-l, also a multiple of r, using the uniform lower bound (4) and saturation concatenation. Distinct prefixes and suffixes remain distinct literal words. Thus
    D_(r,n) >= [P_N/(n+1)] gamma_r^l l! eta_r^R R!.
The factorial ratio N!l!R!/n! is at least exp(-n[H(epsilon)+epsilon log 2+o(1)]), where H(e)=-e log e-(1-e)log(1-e): split first N vs n-N and then l vs R using binom(n-N,l)<=2^(n-N). All remaining gamma/eta losses are exp(-O_r(epsilon n)). Hence
    liminf_(r divides n) log(D_(r,n)/n!)/n
       >= -(1-epsilon)log tau(theta)-H(epsilon)-epsilon log2-O_r(epsilon).
Take delta down to zero and choose theta tending to minus infinity as above. Then epsilon down to zero and tau(theta)->tau_0, proving the matching lower bound -log tau_0. This is valid for every sufficiently large multiple of r, not a subsequence.

## 5. Evaluation of the boundary integral and consequence

Set a=1/r and substitute s=x^r/r! in (3):
    tau_0=(r!)^(1/r)/r * int_0^infty s^(a-1) log(s)/(s-1) ds.
Split at s=1 and invert s on the upper half, obtaining
    int_0^1 (-log s)[s^(a-1)+s^(-a)]/(1-s) ds
       = sum_(k>=0) [(k+a)^(-2)+(k+1-a)^(-2)]
       = pi^2 csc^2(pi a).
Termwise integration follows from positivity. The last identity is the classical partial-fraction expansion of pi^2 csc^2(pi a) (or the differentiated cotangent expansion). This proves (1).

At r=2 tau_0=pi^2/sqrt(2). The unconditioned 000 growth constant is 8/(3pi^2), so the probability of asc=k-1 at n=2k has normalized nth-root ratio 3sqrt(2)/8, strictly between zero and one. For all r the corresponding boundary rate is log(tau_0/tau_r). This realizes the Gärtner-Ellis boundary rate from the marked theorem by an actual equality-slice coefficient limit; a generic open-set LDP alone would not have justified it.

## Scope and next directions
The marked-growth theorem and the literal seven-step family are the only prior combinatorial inputs. New cleanup uses decreasing blocks and an exact saturation concatenation; no computational or unproved asymptotic premise. This is a new companion, not an automatic additional original-problem count. Extension to n not divisible by r (least feasible ascent counts and bounded residual capacity) and other exact terminal slices is a natural next question. The exact log n prefactor at this boundary is also open.