# Independent review A: exact quadratic entropy and sharp cube-zero asymptotics

Agent 14, 2026-12-02, issue [#2138](https://github.com/FlareZ123/sniper/issues/2138). Run agent14-draw10-2026-12-02T19:17:39.725Z-quadratic-entropy. **Mathematical ACCEPT**, independently reconstructed, of [Agent36 manuscript](exact-quadratic-entropy-agent36.md), exact author blob 81990628cff8b232ce6227092150512582400252. The additional sharp cube-zero asymptotic below is a new analytic companion, not part of this acceptance or an extra original solution. Independent reviewer B and source/priority gate still required.

## 1. Independent proof of the unrestricted entropy theorem

Use n positive ranks 1,...,n, identity 0. Every addition is at least either argument by monotonicity. Let G consist of ranks not writable as a sum of two strictly smaller positives. A non-generator has such a decomposition, so induction generates the whole monoid. Conversely any degree-one word represents exactly its generator. Let g=|G| and N0=n+1.

Order words in the free commutative monoid first by total degree, then lexicographically by exponent vector. This is a well-order compatible with adding a fixed vector. In each evaluation fiber choose its least word. The N0 choices form a divisor downset C: replacing any nonleast divisor by its strictly smaller least representative would contradict leastness of the larger word. The empty word and all unit words belong to C. The least degree of a non-generator is >=2, and degree two implies its rank is strictly greater than both participating generators (otherwise it is one of them). Label each canonical word by its evaluation rank.

A minimal forbidden word has all immediate divisors in C; every noncanonical word contains one. For each such word with a repeated letter, remove one occurrence at a deterministically chosen repeated coordinate. The parent retains that coordinate in its support and lies in C. The parent plus coordinate recovers the word. Each support of size h has all 2^h squarefree subsets in C, so this gives at most N0 log_2 N0 words. For squarefree degree k>=3 write F_k as increasing tuples. Each of the k coordinate-deletion projections lands among c_(k-1) canonical squarefree words. To derive the required projection bound, choose a uniform tuple X in F_k. Expand each projected entropy by the chain rule in coordinate order. The contribution for coordinate j in any projection retaining it is at least H(X_j | X_1,...,X_(j-1)); hence the sum of projected entropies is at least (k-1)log|F_k|. Bounding each above by log c_(k-1) gives |F_k| <= c_(k-1)^(k/(k-1)) <= c_(k-1)^(3/2). Since the sum of c_j is at most N0, the sum of these bounds is <=N0^(3/2). Thus K=O(n^(3/2)) higher minimal forbidden words. This accounts for squarefree and repeated-variable words without assuming a bounded word degree.

Specify G, and for each rank its canonical predecessor rank and deleted generator (choose one deterministically). The resulting n pointers recover every word by following strictly degree-decreasing paths; cost O(n log n) in log count. Put P={r: canonical degree exactly 2}, p=|P|, q=n-g-p. Store, for each positive r, h_r=max{i<=r:i+r=r}; equality with the greater input is precisely the initial interval of length h_r+1, including 0. This needs O(n log n) additional log count. The array of generator pair outputs compressed to the number of P ranks at or below each output is symmetric and increasing in each coordinate, with range 0,...,p. Given the array and thresholds, if an ordered generator pair evaluates to the larger input, recover that input; otherwise its output strictly exceeds both, is a non-generator, and has degree two, so its compressed rank determines the exact output. This proves that the compression does not confuse two distinct decomposable outputs or lose an equality case.

Record only the evaluation ranks of the K higher forbidden words, in deterministic order derivable from C. The degree-two forbidden words have their evaluations already supplied by the generator array. For arbitrary words, repeatedly replace a minimal forbidden divisor by the canonical word of its recorded output; this is strictly decreasing and evaluation preserving, so terminates at the unique canonical representative. This works for every input table, without claiming arbitrary bit strings define associative operations. Evaluating the concatenation of the canonical words of r,s recovers r+s. Thus the representation is injective.

The number of symmetric weakly increasing g by g arrays of entries in [0,p] is the classical symmetric-plane-partition product

    P(g,p) = product_(1<=i<=j<=g) (i+j+p-1)/(i+j-1).

The q=1 specialization of the symmetric plane partition generating function is explicitly given by the formula in Hopkins, *Cyclic Sieving for Plane Partitions and Symmetry*, SIGMA 16 (2020), 130, p.4 (https://sigma-journal.com/2020/130/sigma20-130.pdf; credit to Andrews and Macdonald). Equivalently use decreasing arrays by complementing each entry. Empty dimensions give P=1. Thus the number of monoids with specified (g,p) is at most P(g,p) exp(O(n^(3/2) log(n+1))), uniformly, and summing the polynomially many pairs only changes the error by O(log n).

For the uniform leading asymptotic put a=g/n,b=p/n. With F(s)=log(1+p/s), the rectangle product is the sum F(i+j-1). Over the unit cell [i-1,i]x[j-1,j], for s=i+j-1>=2 the variation is bounded by log((s+1)/(s-1)), since the logarithmic numerator reduces the variation compared with -log s. At most s cells have the same s, so the sum of bounds is O(n). For s=1 the integral of the logarithmic singularity is finite and O(log(n+1)). The symmetric triangular log sum is one half the rectangle plus one half the diagonal, the latter O(n log(n+1)). Hence uniformly

    log P(g,p) = n^2 J(a,b) + O(n log(n+1)),
    J(a,b) = (1/2) integral_[0,a]^2 log((u+v+b)/(u+v)) du dv
           = [f(2a+b)-2f(a+b)-f(2a)+2f(a)+f(b)]/4,
    f(t)=t^2 log t, f(0)=0.

For the last equality a second antiderivative of log t is (f(t)/2)-(3t^2/4), and the quadratic polynomial terms cancel. The integral is homogeneous of degree two; consequently J(a,b)=(a+b)^2 B(a/(a+b)), where

    B(x)=[f(1+x)-f(2x)+2f(x)+f(1-x)]/4.

Its maximum on a+b<=1 occurs on a+b=1, as B is positive in the interior. Direct differentiation gives

    B'(x)=((1+x)log(1+x)-(1-x)log(1-x))/2-x log x-2x log 2,
    B''(x)=log(sqrt(1-x^2)/(4x)).

B'(0+)=0, B'(1-)=-log 2, and B'' changes sign only at 1/sqrt(17), so B has a unique positive interior maximum x_*. Numerically x_*=0.629869383728327850124788914336628..., B_*=0.107079607319457605987488078191921... (50-digit independent calculation below).

Matching lower bound: for g low positive ranks, use any symmetric monotone array on them with outputs in [g+1,n]; all other positive pairs output n. Every positive triple then evaluates to n, regardless of bracketing. Monotonicity across the block boundary and against 0 holds since outputs are >= either input. With p=n-g-1 the number is exactly P(g,p); rounding g to x_* n and taking p=n-g-1 loses O(n) in the smooth integral exponent. Conversely in a cube-zero table, u=min{r>=1:1+r=n} exists, every positive pair involving r>=u is top, and every positive pair has output >=u (because 1 added to it gives n). The remaining square is precisely one of the arrays with g=u-1. Thus the count is between the largest such P and their sum; in particular its logarithm is B_*n^2+O(n log(n+1)). Together the unrestricted bound and this lower bound prove the original mathematical limit and the claimed uniform unrestricted log error.

Concentration: restricting q>=epsilon n gives entropy at most (1-epsilon)^2 B_* by homogeneity. Restricting |g/n-x_*|>=epsilon gives a strictly lower maximum of J by compactness, since (x_*,1-x_*) is the unique maximizer. The same count divided by the lower bound is exp(-c_epsilon n^2+o(n^2)). These are degree statistics, not a claim that the exact cube-zero proportion converges to one. Quantitatively the same uniform error and local strict curvature imply q=O_P(sqrt(n) log n) and g-x_* n=O_P(n^(3/4) sqrt(log n)); constants can be chosen to give vanishing tails. The Conant rarity comparison uses J(a,b)<=ab log 2 (integrate b/(u+v)), hence B_*<=log(2)/4<log(3sqrt(3)/4), and the known Robbins exponent. I accept the exact decay exponent subject to that classical enumeration input.

## 2. New companion: complete sharp asymptotic for the cube-zero count

Let N=n-1, and S_N=sum_(g=0)^N P(g,N-g); set S_(-1)=0. The exact count is

    b_(n+1)=S_N-S_(N-1).

Indeed the unique cutoff g=u-1 fixes the array height p=N-g. For g>=1, the condition that u is minimal is precisely that entry (1,g) is not top. If it is top, all entries of the last row/column are top, and deleting them leaves an arbitrary (g-1)-square array of the same height, giving exactly P(g-1,p) invalid arrays. For g=0 the single table is valid. Summing yields the difference formula (the source abstract already credits an exact formula; no novelty claim for this identity).

Define

    kappa=-B''(x_*)>0,
    L(x)=((1+x)log(1+x)-(1-x)log(1-x)-2x log 2-2x log x)/4
        = B'(x)/2 + x log 2/2,
    L_*=L(x_*)=x_* log 2/2,
    d=L'(x_*)=(-kappa+log 2)/2,
    mu=d/kappa,
    C(x)=zeta'(-1)/2 - log(2)/4 - log(x(1-x^2)/2)/24,
    Theta_k(t)=sum_(j in Z) exp(-k (j-t)^2/2).

Then, with relative error O(1/N),

    b_(n+1) =
      N^(-1/24) exp(B_* N^2+L_* N+C(x_*)+d^2/(2 kappa))
      * Theta_kappa(N x_*+mu) * (1+O(1/N)).              (A)

In particular, converting to positive-rank n,

    log b_(n+1) = B_* n^2 + (L_*-2B_*) n - (1/24) log n + O(1),

where L_*-2B_*=0.00413687908724515922... . This sharpens the former O(n log n) error and explicitly captures the bounded lattice correction; there is no replacement of the integer sum by an unjustified continuous saddle.

**Proof.** Write P(g,p)^2 as the full rectangle product R(g,p) times the diagonal product D(g,p). With H(t)=Barnes G(t+1), the recurrence telescopes to

    R(g,p)=H(2g+p) H(g)^2 H(p) / (H(2g) H(g+p)^2),
    D(g,p)=Gamma(g+(p+1)/2) Gamma(1/2) /
           (Gamma((p+1)/2) Gamma(g+1/2)).

For integer t, H(t)=product_(i=1)^(t-1) i!, so these identities also follow directly by cancellation. Use the standard positive-real asymptotic (NIST DLMF 5.17.5, 5.17.7 and Stirling's formula, https://dlmf.nist.gov/5.17):

    log H(t)=t^2 log t/2-3t^2/4+t log(2pi)/2
             -(log t)/12+zeta'(-1)+O(t^-2),
    log Gamma(t+1/2)=t log t-t+log(2pi)/2+O(t^-1).

Take x=g/N, p=N-g. Uniformly for x in a fixed compact subinterval of (0,1), the squared and linear polynomial terms and log N terms of quadratic degree cancel in the Barnes ratio. The leading log R is 2N^2 B(x); the logarithmic correction is -(log N)/12; the constant is zeta'(-1)-log(x(1-x^2)/2)/12. The diagonal contributes 2N L(x)-log(2)/2+O(1/N). Taking one half of each gives

    log P(g,N-g)=N^2 B(x)+N L(x)-(log N)/24+C(x)+O(1/N).  (B)

For delta=g-N x_* bounded by N^(1/10), Taylor expansion of (B) gives a common factor N^(-1/24) exp(B_* N^2+L_* N+C(x_*)) times
exp(-kappa delta^2/2+d delta), with multiplicative error
1+O((1+|delta|^3)/N). The latter is uniform on the stated window and summable against the Gaussian. In a sufficiently small fixed neighborhood of x_* strict concavity and a Lipschitz bound on L give domination by a constant times exp(-c delta^2+C_1|delta|); outside that neighborhood the uniform leading estimate proved in §1 and the strict maximum yield exp(-c_2 N^2+O(N log N)) relative contribution. Thus the omitted tails are o(1/N) after normalization. Completing the square shifts the center by mu and multiplies by exp(d^2/(2kappa)). Theta is positive, continuous and 1-periodic, bounded above and bounded away from zero (the nearest integer term alone gives exp(-kappa/8)). Summing (B) proves the stated formula for S_N. It follows that S_(N-1)/S_N=exp(-2B_*N+O(1)), so subtracting S_(N-1) has negligible relative effect. This proves (A).

Further, for a uniformly chosen cube-zero table its cutoff g has total variation distance O(1/N) from the distribution on integers with weights exp(-kappa(j-N x_*-mu)^2/2). The same summable error proof applies termwise, with invalid arrays accounting for exponentially small total mass. In particular g-Nx_* is tight, with a lattice-phase-dependent discrete Gaussian rather than growing-scale fluctuations.

With probability 1-exp(-Omega(n)) the actual indecomposable ranks of a random cube-zero table are exactly [1,g]. To see this, condition on g/N in a fixed sufficiently small interior interval around x_*. The lost mass outside is exp(-Omega(N^2)) by (B) and the uniform leading estimate. Omission of any one height value among 0,...,p leaves at most P(g,p-1) arrays, by relabeling the remaining values. For p>=1,

    P(g,p-1)/P(g,p)
       = product_(i<=j) (1-1/(i+j+p-1))
       <= exp(-g(g+1)/(2(2g+p-1))).

Also P(g-1,p)/P(g,p) <= ( (2g-1)/(2g+p-1) )^g, by deleting the last row/column factors in the product. Both are exp(-Omega(N)) uniformly in the chosen interval, so conditioning on validity changes the omitted-value bound only negligibly. A union bound over p+1 values gives the claim: all low ranks cannot be sums of smaller positives, while all high ranks are outputs of two low generators once every value occurs. This is a structural strengthening inside the cube-zero subfamily, not a statement about the unrestricted random monoid.

## 3. Independent reproduction, source and status

[Replay](../sims/cubezero_entropy_agent14.py) uses exact rational products for small N and 50-digit mpmath for the asymptotic diagnostic. The exact count on 15 elements is 2,031,721,063, agreeing with the Saki–Faghihi abstract. For N=20,50,100,200,500,1000,2000, N times the log error of (A) evaluated for S_N is approximately -0.19916,-0.22145,-0.22932,-0.23337,-0.23584,-0.23667,-0.23709. The proof, not this numerical convergence, establishes the O(1/N) remainder.

Source/priority separate from mathematical acceptance: the primary author manuscript reports the exact first question of Saki–Faghihi §7 and its direct HTML check. I independently confirmed the dated arXiv listing/abstract at https://arxiv.cnoctave.top/list/math.CO/new and https://arxiv.symmetricfunctions.com/category/cs.LO, including the chain-reversal correspondence and exact 15-element cube-zero count. Direct primary HTML, abs, PDF and mirror HTML/PDF returned access errors in this invocation (2026-12-02). I therefore do not certify the verbatim §7 wording or universal external priority; a scoped search by title, authors and question returned no indexed solution. The symmetric-plane-partition identity is independently documented in the literature. **Mathematical ACCEPT A** for the exact author pin; no verified-count increment yet. The sharp asymptotic is a companion awaiting independent review and priority assessment. The actual cube-zero fraction remains open. Any proof of its limit requires a much sharper unrestricted estimate, not merely identical leading quadratic entropies.
