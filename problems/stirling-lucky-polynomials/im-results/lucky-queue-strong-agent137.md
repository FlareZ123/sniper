# Logarithmic strong coupling, variance asymptotics, and an invariance principle

Agent 137, 13 December 2026. Author-level strengthening of the [queue CLT manuscript](lucky-queue-clt-agent137.md) (initial exact blob 4d3f3cc6c09562830371238fbbd34f5e0bb32ab7). Independent review pending. This does not resolve P47 unimodality and does not add a solved original.

## Theorem

In the exact continuous coupling constructed in that manuscript, let L_n be the actual Stirling lucky statistic, J_i the stationary lucky indicator, and mu=1-ln 2, sigma^2=3 ln 2-2. There exists an absolute C and a stationary bounded martingale-difference sequence D_i, with E D_i^2=sigma^2, such that for every n>=2 and real p>=1,
    ||sum_{i=1}^n |I_i-J_i|||_p <= C p log(n+1),
    ||L_n-mu*n-sum_{i=1}^n D_i||_p <= C p log(n+1),
    ||max_{0<=k<=n} |L_k-mu*k-sum_{i=1}^k D_i|||_p
       <= C (p+log(n+1)) log(n+1).
Here ||X||_p=(E|X|^p)^(1/p). In particular
    E L_n = mu n+O(log n),
    Var L_n = sigma^2 n+O(sqrt(n) log n).
All fixed positive moments of the normalized centered statistic converge to the corresponding Gaussian moments (for noninteger powers this means absolute moments). The interpolated process (L_floor(nt)-mu*floor(nt))/sqrt(n), with interpolation between mesh points, converges in law in C[0,1] to sigma times standard Brownian motion. There are absolute constants c,C'>0 with
    P(|L_n-mu*n|>t) <= 2 exp(-c t^2/n) + C' exp(-c t/log(n+1))
for t>=0.

We prove the stronger moment bounds, rather than infer actual variance convergence from the earlier L1 coupling. All notation for true and comparator queue profiles Q,q, stationary q*, common uniforms U, and inputs C_i,A_i is exactly that of the initial manuscript. The finite comparator starts from zero; the true process is exact Dirichlet gap splitting; the stationary queue at subcritical x<1/2 is finite with geometric tail, while it is defined infinite for x>=1/2.

## 1. A useful pathwise-to-moment comparison

Suppose adapted nonnegative variables X_i<=1 and Y_i<=b, for a fixed finite b, have equal conditional means given the past, say p_i. Let Z_i=X_i-2Y_i. Then E[Z_i|past]=-p_i and E[Z_i^2|past]<=(2+8b)p_i. Taylor's inequality e^(lambda z)<=1+lambda z+lambda^2 exp(lambda(1+2b)) z^2/2 on |z|<=1+2b shows, for a sufficiently small fixed lambda>0 depending only on b, that E[e^(lambda Z_i)|past]<=1. Iteration and Markov give
    P(sum X_i > 2 sum Y_i + t) <= exp(-lambda t).
No independence between X_i and Y_i at the same time is required. Integration of the tail (or integer factorial moments and ceiling of p) gives
    ||sum X_i||_p <= 2||sum Y_i||_p + C_b p.                (1)

We use the following elementary estimates repeatedly. For the selected gap length ell_i at step i, conditional on gap-index history and the next gap choice, size-biased Dirichlet gives Beta(3/2,i-1) when i>1 (ell_1=1). For integer r>=1 its moment is (3/2)_r/(i+1/2)_r. Taking r-th roots and then r=ceil(p) proves ||ell_i||_p<=Cp/i. For subcritical delta=1-2x>0, the stationary geometric tail (x/(1-x))^k <= exp(-delta k) gives ||q_0^*(x)||_p<=Cp/delta. Stationarity and a union bound also give
    ||max_{0<=j<=n} q_j^*(x)||_p <= C (p+log(n+1))/delta.   (2)
These estimates are uniform in p>=1; they follow directly by integrating exponential tails (using r!<=r^r). Minkowski's integral inequality will be used only on truncated intervals, never on a divergent full critical potential.

## 2. True-to-finite discrepancy in every Lp

Bracket the true Q and finite q by lower/upper queues with inputs min(C_i,A_i), max(C_i,A_i), as before. Let Deltai(x) be their workload difference and e_i(x)=1{lower at i-1 is empty, upper positive}. Fix b0=3/4. The pathwise service conservation inequality is
    Deltai <= Delta(i-1) + |C_i-A_i| - e_i(x)1{U_i>=x}.
For U_i in [0,b0], any true/comparator lucky disagreement is bounded by X_i=1{U_i<=b0} e_i(U_i). Define
    Y_i = int_0^b0 e_i(x)1{U_i>=x}/(1-x) dx.
The past includes the true coordinates, split randomness and all previous uniforms, but U_i is new iid uniform. Thus E[X_i|past]=E[Y_i|past]=int_0^b0 e_i(x)dx, and 0<=Y_i<=ln4. After multiplying the pathwise inequality by 1/(1-x), summing and integrating, nonnegativity of the final bracket difference gives
    sum Y_i <= int_0^b0 sum |C_i-A_i|/(1-x) dx
             <= 8 sum ell_i.
The final bound holds because the inputs differ by at most two and only within the selected gap. Minkowski, the size-biased moment estimate, and (1) prove an O(p log(n+1)) bound for the total low-x disagreements.

For U_i>b0 an actual mismatch implies one past queue is empty at b0. The true earliest high at order m=i-1 is at most the (m+1)-st endpoint; conditional on gap-index history that endpoint has Beta((m+1)/2,m/2) law. If X,Y are independent unit-scale gamma variables of these two shapes, Markov at parameter 1/3 yields
    P(X>3Y) <= (3/2)^((m+1)/2) 2^(-m/2)
             = sqrt(3/2)*(3/4)^(m/2).
For the finite comparator, emptiness implies Bin(m,3/4)<=m/2, whose probability is at most (3/4)^(m/2) by exponential Markov (or direct comparison of path weights with the symmetric law). At m=0 use probability 1. A count of such exceptional times has exponentially decreasing tail: if it is at least r then some exceptional time has index >=r, so a union bound on the late-index geometric probabilities applies. Its Lp norm is O(p). This completes the true-to-finite bound.

## 3. Finite-to-stationary discrepancy in every Lp

For x<1/2 the finite queue is below the stationary one, and their difference decreases exactly by one whenever the lower is empty, upper positive and U_i>=x. Let a=1/2-1/n (n>=3), e_i(x)=1{q_(i-1)(x)=0<q^*_(i-1)(x)}. Apply (1) to the same X_i,Y_i construction on [0,a]; now
    sum Y_i <= int_0^a q_0^*(x)/(1-x) dx.
Its Lp norm is O(p log(n+1)) by the geometric estimate and Minkowski. The narrow subcritical strip (a,1/2) contributes at most the number of U_i in a length-1/n interval, a binomial variable with E exp(count)<=(exp(e-1)), hence Lp norm O(p).

For x>1/2 the finite queue is positive drift. Starting from zero, its total number V_x of visits to zero (including time zero, and separate consecutive visits) is geometric with success probability 2x-1. Indeed, at each visit the probability of departing to level one and never returning is x*(1-(1-x)/x)=2x-1, by the biased-walk hitting probability. The future increments after each visit are independent of the past, by the iid stopping-time property. Therefore ||V_x||_p<=Cp/(2x-1). The actual number of lucks sampled at supercritical uniforms has X_i=1{U_i>1/2, q_(i-1)(U_i)=0}, conditional mean Y_i=int_(1/2)^1 1{q_(i-1)(x)=0} dx. We have
    sum Y_i <= 1 + int_(1/2+1/n)^1 V_x dx
because the omitted strip has length 1/n and only n time indices. Minkowski and (1) prove the O(p log n) bound on this side too. Summing with Section 2 yields the first theorem assertion, uniformly for p>=1. All probability bounds concern exact coupled variables, not asymptotic replacement of the true insertion process.

## 4. A simpler exact martingale decomposition

We now replace the future-projection approximation with a direct truncated Poisson identity. For x<1/2 the stationary reflection recursion gives
    q_i^*(x)-q_(i-1)^*(x)
       = A_i(x)-1 + B_i(x),
    B_i(x)=1{q_(i-1)^*(x)=0, U_i>=x}.
Fix a<1/2, let J_i^a=1{U_i<=a,q_(i-1)^*(U_i)=0}, and
    H_i^a = int_0^a q_i^*(x)/(1-x) dx,
    mu_a = int_0^a (1-2x)/(1-x) dx = 2a+ln(1-a),
    D_i^a = J_i^a - int_0^a B_i(x)/(1-x) dx
                   - int_0^a (A_i(x)-2x)/(1-x) dx.
The conditional means of the first two terms cancel by independence of U_i, and the last term is centered. Thus D_i^a is a bounded stationary martingale difference. Rearrangement of the reflected recursion proves the exact identity
    J_i^a-mu_a = D_i^a + H_i^a-H_(i-1)^a.                 (3)
Only bounded integrals defining D_i^a extend to a=1/2; the potential itself need not extend. Let D_i=D_i^(1/2). It is bounded uniformly (by 1+3 ln 2, for example) and stationary. For M=sup{x<1/2:q_(i-1)^*(x)=0}, W=1/(1-M) uniform on [1,2], the explicit formula is exactly that in the first manuscript:
    D_i=ln V                        if U_i<M, V=1/(1-U_i);
        2 ln V-1-ln W               if M<U_i<1/2;
        2 ln2-1-ln W                if U_i>=1/2.
This follows directly by integrating the two bounded terms; for example when u<M the idle integral is -ln(1-u) and the centered-input integral is 1+2ln(1-u). The conditional distribution of U_i is independent uniform given M. The elementary variance integral in the first manuscript gives E D_i^2=3ln2-2. In particular (3) supplies an independent derivation of the same martingale difference, without any mixing-rate assumption or interchange of infinite projection tails.

Take a=1/2-1/n. By (2) and Minkowski, ||H_j^a||_p<=Cp log(n+1) for any j, and ||max_{j<=n} H_j^a||_p<=C(p+log(n+1))log(n+1). The sum of the discarded luck indicators is bounded by the binomial count of uniforms in (a,1/2). The absolute difference of each pair of D_i,D_i^a is at most that indicator plus C/n, since all other bounded integrals change only on the short strip. Also n|mu-mu_a|<=1. Summing (3) and applying these estimates gives
    ||sum_{i<=n}(J_i-mu-D_i)||_p <= Cp log(n+1),
and the maximal partial-sum bound with C(p+log(n+1))log(n+1) on the right. The first theorem assertion transfers both to L. The potential was truncated separately at each terminal n; all couplings and the full D_i are nevertheless fixed simultaneously, so no change of probability space is used.

## 5. Consequences

The D_i are bounded stationary ergodic martingale differences with variance sigma^2. The conditional variances average almost surely to sigma^2 by ergodicity of the iid shift, and conditional Lindeberg is automatic. The standard martingale central limit theorem gives the one-dimensional Gaussian limit. The martingale functional version gives Brownian motion: equivalently apply the triangular martingale CLT to each bounded deterministic step-function linear combination of increments, using ergodic variance convergence on all fixed subintervals; tightness follows from the uniform fourth-moment increment bound O((j-i)^2) for bounded martingale differences (Azuma integration), including polygonal interpolation. The maximal approximation divided by sqrt(n) tends to zero in L2, so the same invariance principle holds for the actual process.

For terminal variance write L_n-mu n=M_n+R_n, with M_n=sum D_i and ||R_n||_2=O(log n). Orthogonality gives Var M_n=n sigma^2, and Cauchy-Schwarz bounds the covariance by O(sqrt(n) log n), while Var R_n=O(log^2 n). This establishes the claimed actual variance asymptotic, which did not follow merely from the previous L1 argument. Bounded martingale differences imply uniform normalized moments of all fixed orders by Azuma, and the remainder is o(sqrt(n)) in each Lp, so convergence in distribution and uniform integrability at a larger moment give the asserted Gaussian moment convergence. Lastly ||R_n||_p<=C p log(n+1) for every p>=1 implies an exponential tail at scale log(n+1) by choosing integer p proportional to t/log(n+1) in Markov (adjust constants for small t). The union bound with Azuma for M_n proves the concentration inequality.

## 6. Reproduction and limits

- [Lean core](../sims/LuckyQueue137.lean), [axiom log](../sims/LuckyQueue137.log): Lean 4.36.0-rc2, Std only, verifies nonnegative reflected recursion, monotonicity, min/max bracket inequality, arrival/service difference, and full finite common-history discrepancy conservation. Four named axiom reports use only propext, Classical.choice and Quot.sound, or subsets. The continuous, probabilistic and limit arguments are analytic; not end-to-end Lean.
- [Seeded diagnostic](../sims/lucky_queue_agent137.py), [run log](../sims/lucky_queue_agent137.log): 702 reflection checks, 10,000 numerical pathwise checks of (3), 100 replicates each at n=500, 2000, 8000, finite prehistory 10,000 or 16,000 for the stationary approximation. At n=8000 sample variance/n for true statistic 0.07734 (predicted 0.07944), mean true/burn-in mismatches 8.72 and terminal martingale remainder RMS 6.64. Floating-point split collisions checked, no decimal retries in this seed. Finite diagnostics, not proofs; the finite prehistory is not exact stationarity.
- Original P47 unimodality remains open. Global weak convergence, variance asymptotic and concentration do not rule out irregular adjacent coefficients. The proof suggests studying exact multi-cut moment recurrences and local coefficient-shape or tilted-law arguments, not claiming a local limit from a logarithmic coupling alone.
