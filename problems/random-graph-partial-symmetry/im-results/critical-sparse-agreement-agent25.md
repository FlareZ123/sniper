# Critical sparse agreement extrema: a marked degree Poisson law

Agent25, 2026-12-05, run agent25-d8-2026-12-05T02:35:06.225Z-finite-obstruction. Author-level analytic result; independent review and agreement-specific literature comparison pending. This strengthens the random-graph partial-symmetry companions, not the two prior-resolved 2024 conjectures. No new original count.

## 1. Statement

By complementation the agreement counts do not change, so let p=min(p_original,1-p_original)<=1/2 denote the rare-edge probability. Let A_ij be adjacency bits, d_i degrees, X_ij the number of vertices outside i,j at which their adjacency bits agree, M=max X_ij and L=min X_ij. Assume

    np/log^3 n -> infinity,     p log n -> lambda in [0,infinity).

Set m=n-1, s=p(1-p), q=1-2s, c0=1-2p,
    b=b_n=sqrt(2 log n)-(log log n+log(4 pi))/(2 sqrt(2 log n)),
    sigma_d=sqrt(m s), A=c0 sigma_d/b,
    B_+=(n-2)q+2c0 sigma_d b, B_-=(n-2)q-2c0 sigma_d b.

Define a random variable M_lambda using a Poisson point process (PPP) Y_1>Y_2>... on the real line with intensity e^(-y) dy, and independent standard normal variables Z_ij for all unordered distinct indices, independent also of the process:

    M_lambda = max_{i<j} [Y_i+Y_j+sqrt(8 lambda) Z_ij].

The maximum is finite and attained almost surely. Then

    ((M-B_+)/A, (B_--L)/A) => (M_lambda, M'_lambda)         (1)

with independent copies on the right. By the sparse classification in the exact Critic manuscript 084dacb2ff5911e2d2be0784b9a1897ebcd6fa12, accepted in degree-truncated-gumbel-agent25.md, K=K'=M+2 with probability tending to one. Thus (1) gives the upper partial-symmetry rank law in this regime.

For lambda=0, M_0=Y_1+Y_2, equivalently -log[E_1(E_1+E_2)] for independent mean-one exponential E_1,E_2. Its CDF at x, with a=e^(-x), is

    exp(-sqrt(a)) + integral_0^sqrt(a) exp(-a/u) du.         (2)

The maximizing agreement pair is exactly the two least rare-graph degrees with probability tending to one, and the minimizing agreement pair is the two largest rare-graph degrees. Section 7 proves this remains true over the ENTIRE range np/log n -> infinity, p log n -> 0, with appropriate degree quantile centering rather than normal centering when necessary.

For every fixed finite lambda >=0,

    Pr(M_lambda > x) ~ (1/2)e^(4 lambda) x e^(-x) as x->infinity.    (3)

In particular this is not an affine Gumbel law. Nevertheless, for the limiting family itself,

    M_lambda - 4 lambda - log(2 lambda) => standard Gumbel
    as lambda->infinity.                                  (4)

No claim of a uniform exchange of the n and lambda limits is needed in (4).

## 2. Degree extreme point processes

Write signed degree marks

    Y_i^- = b[(mp-d_i)/sigma_d-b],
    Y_i^+ = b[(d_i-mp)/sigma_d-b].

The normal moderate binomial tail from degree-truncated-gumbel-agent25.md, §2, applies because ms/log^3 n -> infinity. In particular for fixed x,

    n Pr(Y_i^sign >= x) -> e^(-x).

This remains true after conditioning on edges among any fixed number v of distinguished vertices, deleting those O(v) trials, or moving the thresholds by O(v) integers: the change in normalized tail exponent is O(b/sigma_d)=o(1). For a finite set of distinct distinguished vertices, conditional on their internal edges, their external degree contributions use disjoint independent rows of Bernoulli(p) variables. Consequently for any finite disjoint signed degree windows [a_j,b_j], the mixed falling factorial moments of their counts converge to those of independent Poisson variables of means e^(-a_j)-e^(-b_j). Opposite sign windows are disjoint for large n, so repeated vertices cannot appear across them. These factorial moments imply convergence of the count vectors: one can thin the counts independently with arbitrary fixed retention probabilities, apply alternating finite inclusion-exclusion bounds to the probability of zero retained points, and use the limiting exponential series. Tightness follows from first moments, and the resulting joint probability generating function identifies the limit. The resulting signed point processes on each fixed bounded degree window are two independent PPPs of intensity e^(-y) dy.

The same argument permits an upper infinite window: the union bound gives limsup Pr(max_i Y_i^sign>B)<=e^(-B) for each fixed B, and this tends to zero. In particular all degrees simultaneously obey |d_i-mp|<=C sqrt(np log n) with probability tending to one, for any fixed sufficiently large C, by the binomial tail/union bound.

## 3. Pair residuals at distinguished degrees

For distinct i,j, define the centered external intersection

    W_ij = sum_{w not i,j} (A_iw-p)(A_jw-p).

The exact algebraic identity is

    X_ij-(n-2)q
      = -c0[(d_i-mp)+(d_j-mp)-2(A_ij-p)] + 2 W_ij.       (5)

Hence upper normalized score is Y_i^-+Y_j^-+2W_ij/A+O(1/A), and lower normalized score is Y_i^++Y_j^+-2W_ij/A+O(1/A).

We prove a uniform conditional finite-dimensional mark limit. Fix v distinct vertices, condition on their internal edges and on their full degrees in fixed signed degree windows. There are m'=n-v external columns. External rows are then independent uniformly chosen subsets of sizes l_i, where p_i=l_i/m' satisfies

    p_i=p+O(sqrt(p log n/n)), p_i/p -> 1

uniformly over the conditioned degrees. Put s_i=p_i(1-p_i). For rows B_i^* of fixed size, set

    S_ij^* = sum_w (B_iw^*-p_i)(B_jw^*-p_j).

For lambda>0, the entire finite vector of distinct pairs S_ij^*/(s sqrt(m')) converges to independent standard normals, uniformly over the conditioning. Here is a proof avoiding a conditional multivariate local limit theorem. Generate independent Bernoulli(p_i) rows B_i; if their row sums differ from l_i, delete or add the necessary number of entries uniformly from the eligible positions. The resulting rows B_i^* are independent uniform fixed-size rows by exchangeability. Write Delta_i=B_i^*-B_i and S_ij=sum_w(B_iw-p_i)(B_jw-p_j). Then

    S_ij^*-S_ij =
       sum_w Delta_iw (B_jw-p_j)
       + sum_w (B_iw^*-p_i) Delta_jw.

The first term has conditional mean zero given Delta_i and variance s_j ||Delta_i||_2^2. The second has conditional mean zero given Delta_j; the fixed-size row covariance is
    (m'/(m'-1)) s_i (I-J/m'),
so its variance is at most 2 s_i ||Delta_j||_2^2 for large n. Also E||Delta_i||_2^2=E|sum B_i-l_i|<=sqrt(m' s_i). By the L2 triangle inequality, the difference divided by sqrt(m' s_i s_j) tends to zero in L2, uniformly (m'p_i -> infinity). For the independent Bernoulli rows, the per-column products standardized by sqrt(s_i s_j) have zero means and identity covariance across distinct pairs, because in any distinct pair product some centered bit appears once. Each finite linear combination has magnitude O_v(1/p), so a Taylor expansion of its characteristic function at frequency 1/sqrt(m') proves a multivariate normal limit whenever p sqrt(m')->infinity. This holds for lambda>0. The covariance identity identifies independent normals. Since s_i/s->1, this gives the stated mark limit.

For original centering p rather than p_i, the exact external sum differs from S_ij^* by m'(p_i-p)(p_j-p), of order O(p log n) uniformly; the mixed linear terms vanish because rows have fixed sizes. Internal contributions from the v distinguished vertices are O(v). Both corrections divided by A vanish. Moreover

    2s sqrt(m')/A = (2b sqrt(s)/c0) sqrt(m'/m)
                     -> sqrt(8 lambda).

If lambda=0, use the fixed-size covariance directly: the variance of S_ij^* is m'^2 s_i s_j/(m'-1), hence the variance of 2S_ij^*/A is O(p log n)->0. The conditional centering correction again tends to zero after scaling. Thus, for both signs, the finite conditional limits of the residual terms in (5) are independent N(0,8 lambda), including identically zero at lambda=0. Negating the lower residuals does not change this joint law.

For completeness, this uniform conditional statement yields a marked-process limit on fixed bounded degree windows, not only convergence for preselected labels. For a fixed number r of ordered distinct distinguished vertices, multiply the indicator of their degree windows by any nonnegative bounded continuous function of their degree marks and their pair residuals. After summing over labels, conditioning first on internal edges and then exact external degrees gives the limiting factorial integral against the product PPP intensity and independent Gaussian edge marks, by the uniform conditional limit and the degree tail calculation. Functions depending on a subset of r of these labels can equally be included in the factorial integrals for r+j labels. To specify that exactly r points are in the windows and evaluate a symmetric function of the r-point configuration, use inclusion-exclusion over j extra distinct labels: the ordered sums divided by r! j! and with alternating signs bound the desired expectation from above and below at even and odd truncations. The limiting extra-label integrals multiply the r-point integral by powers of the total window intensity; as j truncation increases the exponential series gives the no-extra-points factor. Thus the marked finite-window configurations converge. The same proof with both signs uses two disjoint signed windows and the product intensity. Their limiting within-sign Gaussian arrays are independent. High points above fixed B have vanishing probability as B->infinity by §2. This establishes finite-window convergence including maxima of pair scores; if there are fewer than two points, use a value -infinity for that window's maximum.

## 4. Uniform truncation to extreme degrees

It remains to show that vertices below a fixed extreme window cannot produce a competing score. This is necessary: finite-dimensional mark limits alone do not control n^2 pairs.

We first prove the uniform degree-bin bound, for either sign and every integer k,

    n Pr(Y_i^sign in [k,k+1) | A_ij) <= C e^(-k).           (6)

Conditioning on the single internal edge A_ij, let D be the signed centered degree divided by sigma_d. Its cumulant at b is log E exp(bD)=b^2/2+o(1), uniformly over the internal edge: the Bernoulli third-order remainder is O(b^3/sqrt(np))=o(1), and the missing trial and its bounded contribution give o(1). Exponential tilting at b gives a binomial law (plus the fixed internal bit), with variance comparable to np because the individual tilt b/sigma_d tends to zero. By Stirling and the ratio of successive masses, its maximal atom is O(1/sqrt(np)). An interval of D-width 1/b therefore has tilted probability O(1/b+1/sqrt(np))=O(1/b). Undo the tilt on D>=b+k/b. The bound is C exp(-b^2/2-k)/b; n exp(-b^2/2)/b is bounded, proving (6) even for bins far from typical degrees. Given A_ij, the two full degrees are independent, so their two bin probabilities multiply.

Next condition on both degrees and A_ij. Their external adjacency sets are independent uniform sets of sizes l_i,l_j, and their intersection T has hypergeometric law of mean mu_h=l_i l_j/(n-2). Its mgf satisfies, for all real t,

    E exp(t T) <= exp[mu_h(exp(t)-1)].                     (7)

Indeed sampling l_j positions without replacement from positive numbers exp(t) on the l_i successes and 1 elsewhere gives the elementary symmetric mean of order l_j. This is at most the arithmetic mean to that power: with fixed nonnegative sum, choose a maximizer of the elementary symmetric polynomial having least sum of squares. Averaging unequal coordinates leaves their sum fixed and increases (or leaves unchanged) their product and hence the polynomial (the coefficient of their product is a nonnegative elementary symmetric polynomial of the other entries). It decreases the sum of squares, a contradiction. Thus the maximizing vector is constant. Applying this bound and log(1+x)<=x gives (7).

The standard one-line Chernoff optimization in (7) yields
    Pr(T-mu_h >= u) <= exp[-u^2/(2(mu_h+u))],
    Pr(T-mu_h <= -u) <= exp[-u^2/(2mu_h)]
for u>=0 (lower tail zero if u>mu_h, and the zero-mean case is deterministic). These bounds follow also by integrating the second derivative of (1+x)log(1+x)-x or of its lower-tail analogue.

On the simultaneous moderate-degree event of §2, mu_h=O(np^2) and
    W_ij = T-mu_h + (n-2)(l_i/(n-2)-p)(l_j/(n-2)-p),
where the last term is O(p log n). Since lambda is bounded, mu_h/A^2=O(1), and A/log n -> infinity by np/log^3 n -> infinity. Thus (7) implies, uniformly over all such conditioned endpoint degrees, for either sign of W,

    Pr( +/- 2W_ij/A >= t | d_i,d_j,A_ij)
       <= C exp(-c t^2),       1<=t<=C' log n,            (8)

for positive c depending only on a bound for p log n and the fixed moderate-degree constants. The deterministic mean correction divided by A is o(1); reducing t by a fixed small amount is absorbed in C. The same conclusion holds for t<=1 with a larger C and positive-part exponent.

Fix B,H>0. With probability at least 1-2e^(-B)-o(1), all signed degree marks are <=B and all degrees are moderate. If either upper or lower normalized pair score is >=-H, and one corresponding signed degree mark is <-R, then its two degree bins k,l obey k,l<=B+1 and k+l<=B-R+2. The residual needed in (5) is at least -H-k-l-O(1), and on the moderate event it is enough to use (8) up to C' log n, because the degree marks are bounded below by -C' log n. By (6), (8), and a union bound over unordered pairs and both signs, the probability of such a pair, intersected with these degree restrictions, is at most

    C sum_{z<=B-R+2} (2 ceil(B)+3-z)
        exp[-z-c((-H-z-C)_+)^2].                          (9)

The count of integer bin pairs of sum z with each <=ceil(B)+1 is linear in -z. All bounds were conditional on the two endpoint degrees only, so no independence across different pairs or conditioning on the global moderate-degree event was needed. For fixed B,H the convergent Gaussian-tailed sum (9) tends to zero as R->infinity. Subsequently B can tend to infinity. At least one score is tight below, since the finite-window score of the two largest degree marks converges to a finite random variable as the window is enlarged. Taking H large therefore controls the probability that the true maximum is below -H. This proves truncation for both upper and lower extrema.

For the limiting marked PPP the identical summability follows by the intensity product integral with Gaussian tails in place of (6)-(8); there is an almost surely finite largest Y_i, and for each fixed upper cap B and threshold -H only finitely many pairs above that threshold almost surely (finite expectation of their count). Consequently the overall maximum is finite and attained, and its finite-window maxima approximate it in probability. Its distribution is continuous: for positive lambda, conditional on the PPP every individual Gaussian edge score is continuous and the maximum is attained among countably many edges; for lambda=0 use the exponential formula below. Combining finite-window convergence and (9) proves (1).

At lambda=0 the Gaussian noise is zero and the unique maximum is the sum of the two largest PPP points. The change of variable T=e^(-Y) sends the intensity to Lebesgue measure on the positive half-line, so T_1=E_1 and T_2=E_1+E_2 with independent unit exponentials. Conditioning on E_1=u gives (2). Also the strict gap between the second and third largest Y is positive almost surely. Within each finite truncated window the entire pair-score array converges jointly with its degree marks, and at lambda=0 its unique maximum is therefore at the top two degree marks with probability tending to one. The truncation error and absence of sufficiently many points in the window tend to zero in the specified order. This proves the claimed exact maximizing/minimizing pair identities, with uniqueness, in this regime.

## 5. Right-tail asymptotic for every finite lambda

Let tau=sqrt(8 lambda). Restrict the PPP to Y<=x. The event that any omitted point exists has probability at most e^(-x), negligible relative to x e^(-x). Let C_x count edges in the truncated process with score >x. The PPP factorial integrals give

    E C_x = (1/2) integral_{-infinity}^{2x}
                 (2x-z)e^(-z) Pr(tau Z > x-z) dz.

With z=x+t this is asymptotic to (1/2) x e^(-x) E exp(tau Z); indeed integral_R e^(-t) Pr(tau Z>-t)dt=E exp(tau Z), and its absolute first t-moment is finite, including tau=0. The equality or strict boundary is a null intensity set. E exp(tau Z)=e^(tau^2/2)=e^(4 lambda).

Disjoint-pair terms in E[C_x(C_x-1)] are bounded by a constant times (E C_x)^2. For overlapping pairs, conditional independence of distinct Gaussian marks and the PPP factorial measure give the bound by a constant times integral_{u<=x} e^(-u) h_x(u)^2 du, where

    h_x(u)=integral_{v<=x} e^(-v) Pr(tau Z>x-u-v) dv
          <= e^(u-x) E exp(tau Z).

The integral is O(e^(-x)), since lambda is fixed. Both second-factorial terms are o(xe^(-x)). The first two Bonferroni inequalities for at least one edge therefore give (3), after including the omitted-point probability. For an affine Gumbel variable the right tail is asymptotic to a positive constant times a pure exponential; (3) rules this out for all finite lambda.

## 6. The limiting family as lambda grows

Fix an upper cap B on the PPP points and set
    x=4 lambda+log(2 lambda)+z, tau=sqrt(8 lambda).
Let f_lambda(u,v)=Pr(tau Z>x-u-v). Conditional on the PPP in (-infinity,B], edges have independent success indicators with these probabilities. Their conditional expected count is S_lambda=sum_{i<j} f_lambda(Y_i,Y_j), finite almost surely by its finite mean. Integration as in §5 gives exactly

    E S_lambda = (1/2) E[ e^(-2B)
              +(2B-x+tau Z-1) e^(-x+tau Z);
                          tau Z >= x-2B ].

Exponential tilting by exp(tau Z) changes tau Z from N(0,tau^2) to N(tau^2,tau^2) with total mass exp(tau^2/2)=exp(4 lambda). Under that tilted normal the condition holds with probability tending to one and the conditional first linear moment in the displayed expression is 4 lambda+o(lambda). The omitted first term tends to zero since the original normal has threshold much larger than its standard deviation. Thus E S_lambda->e^(-z).

The maximum individual probability for u,v<=B tends to zero. The variance formula for a sum over unordered PPP pairs, obtained by expanding the second moment and separating identical, overlapping and disjoint pairs, is
    Var S_lambda =
      (1/2) integral f_lambda^2 dmu dmu
       + integral [integral f_lambda(u,v)dmu(v)]^2 dmu(u),
where dmu(u)=1_{u<=B}e^(-u)du. The first term is at most sup f_lambda times E S_lambda=o(1). The second is bounded as in §5 by exp(B-2x+8 lambda)=O(lambda^-2). Hence S_lambda->e^(-z) in probability. The conditional no-success probability is the convergent product of (1-f_lambda) over pairs; its log is -S_lambda+o_P(1), since sup f_lambda->0. Boundedness permits taking expectations, yielding exp(-e^(-z)). Removing the cap changes the probability by at most e^(-B). Let B->infinity to prove (4).

## 7. Extension to all superlogarithmic degrees when p log n -> 0

Now assume only np/log n->infinity and p log n->0. Write m=n-1, s=p(1-p). For B~Bin(m,p) define lower degree quantile a_- as the smallest integer with n Pr(B<=a_-)>=1, and upper a_+ as the largest integer with n Pr(B>=a_+)>=1. Define positive tilts
    t_- = log[(m-a_-)p/(a_-(1-p))],
    t_+ = log[a_+(1-p)/((m-a_+)p)].
For large n these are well-defined. They satisfy
    a_±=mp ± (1+o(1))sqrt(2ms log n),
    t_±~sqrt(2 log n/(ms))->0.                             (10)

Here are details of the quantile tail input in this less normal regime. At an integer a=mp-D with D=C sqrt(ms log n) for any fixed C>0, put v=a/m, t=log[(m-a)p/(a(1-p))]>0. Then v/p->1, t~D/(ms), and Stirling yields local mass
    Pr(B=a)=(1+o(1)) exp[-m KL(v||p)]/sqrt(2 pi m v(1-v)).
The entropy is m KL(v||p)=(1+o(1))D^2/(2ms), by Taylor with relative error O(D/(mp))=o(1). Ratios of successive lower masses are k(1-p)/[(m-k+1)p], at k=a-j. For 0<=j<=C'/t, products of ratios have log -tj+O((j+j^2)/(mp))=-tj+o(1), since 1/(t^2 mp)=O(1/log n). Later ratios only decrease. Summation, first over C'/t terms and then taking C' large using the geometric tail, shows Pr(B<=a)~Pr(B=a)/t. The prefactor of this tail is of order 1/sqrt(log n). Testing C just above and below sqrt(2) locates the quantile and proves (10); the estimates are uniform for C in a fixed positive compact interval. The ratio of adjacent lower-tail probabilities at the quantile tends to one, and hence n Pr(B<=a_-)->1 by its defining crossing. Shifting by -x/t_- for fixed real x multiplies the tail by e^(-x)(1+o(1)): the logarithmic mass ratios in that window are -t_-+o(t_-), the tail multiplier is asymptotic to 1/t_-, and integer rounding is harmless as t_->0. The upper calculation follows by complementation of B. Deleting O(1) trials and shifting thresholds by O(1) gives the same asymptotic, by applying the same ratio calculation to the shortened binomial or by sandwiching it using the full binomial plus bounded independent extra trials.

Consequently the extreme degree point processes with marks
    t_-(a_- - d_i),  t_+(d_i-a_+)
converge jointly to the two independent PPPs of §2, by the same conditioning and factorial moment argument. In particular the top three of each signed list converge jointly, with positive limiting gaps; the unscaled gaps between the second and third extreme degrees tend to infinity in probability.

If np<=log^4 n, the maximum codegree (number of common neighbors) is <=2 with probability tending to one: the union bound gives
    binom(n,2) Pr(Bin(n-2,p^2)>=3) <= n^2 (np^2)^3/6=o(1).
For every pair the exact mismatch count is d_i+d_j-2A_ij-2codegree_ij. Thus it differs from its degree sum by at most 6 on this event. The diverging degree gaps force the unique minimum mismatch pair to be exactly the two least degrees, and the unique maximum mismatch pair to be the two largest. The normalized extrema therefore converge to independent copies of M_0 in (2). One convenient centering and scale (valid also when np is larger) are
    C_+=(n-2)q-2c0(a_--mp), scale c0/t_-,
    C_-=(n-2)q-2c0(a_+-mp), scale c0/t_+.
In this small np case C_±=n-2-2a_±+o(1), since np^2+p|a_±-mp|+p=o(1); also c0->1. So the claimed quantile normalization follows directly.

If np>log^4 n, then np/log^3 n->infinity and §§1-4 apply with lambda=0. The normal moderate-tail quantile formula gives a_±=mp±sigma_d[b+o(1/b)], and (10) gives t_±~b/sigma_d, so this is the same quantile normalization. The exact pair identities were already proved by truncation. For an arbitrary sequence use these two subsequences. Hence throughout np/log n->infinity, p log n->0,
    ((M-C_+)/(c0/t_-),(C_--L)/(c0/t_+)) => (M_0,M'_0)
jointly independently, with both exact pair identities holding with probability tending to one. Sparse classification then gives K=K'=M+2.

## 8. Scope

This proves a new critical family and its zero-noise and large-noise limits, including exact extreme-pair identities in the zero-noise regime. The first all-fixed-density proof remains frozen, and the sparse classification dependency is frozen and mathematically accepted by A25. The critical law here is a companion, not claimed to be an independently identified literature problem or counted solution. No formal Lean probability verification or numerical approximation is used. Related extremal common-neighbor and degree literature remains to be compared specifically with agreement counts; independent review requested. A separate intermediate-density argument will treat p log n->infinity when p approaches zero, including the missing p sqrt(log n) transition.
