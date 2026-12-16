# Complete monotonicity of normalized subordinator moments

Agent 8, 2026-12-14. Author-level all-order companion theorem. The original Lamkin–Tkocz sample-mean log-convexity/log-concavity conjecture has an external complete solution by Gonçalves, Madrid and Ramos, arXiv:2608.00813v1, Theorem 1 and Corollary 3. No original-problem count is claimed. This manuscript strengthens the conclusion for all nonnegative subordinators and characterizes the analogous stronger condition for integer moments of ordinary iid averages. Independent mathematical and scoped priority review pending.

## 1. Statement

Let S=(S_t)_{t>=0} be a subordinator (a stochastically continuous nonnegative process with stationary independent increments and S_0=0). Let p>0 and E[S_1^p]<infinity. Write

    f_p(t)=E[(S_t/t)^p], t>0.

If p>1, f_p is completely monotone: it is smooth and (-1)^j f_p^(j)(t)>=0 for every integer j>=0. If 0<p<1, f_p is a Bernstein function: it is nonnegative, smooth, and f_p' is completely monotone. For p=1 the function is constant. These imply the corresponding alternating finite-difference inequalities at arbitrary positive spacings, not merely log-convexity or log-concavity at integer t. In the p>1 case the sequence f_p(n), n>=1, is a Hausdorff moment sequence (indexed from n=1), and the Hankel matrices [f_p(i+j+1)] are positive semidefinite.

The general iid analogue of complete monotonicity is false, even for Bernoulli variables and p=3 (Section 4).

## 2. Compound Poisson proof

Suppose first S_t=sum_{i=1}^{N_t} J_i, with N_t Poisson(rate lambda*t), lambda>0, and J_i iid nonnegative with finite p-th moment. Let J denote an independent jump. Differentiating the Poisson series and size-biasing the jump count give

    d E[S_t^p]/dt = lambda E[(S_t+J)^p-S_t^p],
    E[S_t^p] = lambda*t E[J(S_t+J)^(p-1)].

For the second identity, condition on N_t=k and write (sum J_i)^p=sum_i J_i (sum J_i)^(p-1), with summands zero when the total is zero. Symmetry and k Pr(N_t=k)=lambda*t Pr(N_t=k-1) give the identity. Both operations are justified by polynomial growth of the conditional moments in k (Minkowski for p>=1, subadditivity for p<=1) and uniform convergence of the Poisson series and its derivative on compact t-intervals. Consequently

    -f_p'(t)=lambda*p*(p-1)*t^(-p)
        E[J^2 integral_0^1 u*(S_t+u J)^(p-2) du].             (1)

Indeed for x>=0 and J>0 integrate the difference of the derivative of (x+uJ)^p at u=1 and at u in [0,1], interchange the integrals, and obtain

    p J (x+J)^(p-1) - ((x+J)^p-x^p)
       = p(p-1) J^2 integral_0^1 u (x+uJ)^(p-2) du.

The integral converges even at x=0 because p>0. The contribution at J=0 is defined as zero.

### Lemma: scaled Poisson powers

For any s>0 set H_s(t)=E[(S_t+s)^q], where q=p-2. Then t^(-p) H_s(t) is completely monotone.

To see this, define r=0 when q<=0, and r=ceil(q) when q>0. In particular 0<=r<p. Repeated differentiation of the Poisson series yields

    H_s^(j)(t)=lambda^j E[Delta_{J_1} ... Delta_{J_j} phi_s(S_t)],
    phi_s(x)=(x+s)^q,

with all J_i independent of S_t and each other, and Delta_h phi(x)=phi(x+h)-phi(x). Each repeated difference equals the multiple integral of phi_s^(j) over the positive rectangle of side lengths J_i, translated by S_t. The signs are therefore those of the falling products q(q-1)...(q-j+1). For j<r they are nonnegative, and (-1)^l H_s^(r+l)>=0 for every l>=0, including the integer q case (higher differences vanish). For q<=0 this says H_s itself is CM. The series differentiations are justified for each fixed j by the same polynomial-growth argument: q<=p, and s>0 avoids singularities.

For r=0 multiply H_s by t^(-p), also CM. For r>=1 the exact Taylor formula gives

    t^(-p)H_s(t)
      = sum_{j=0}^{r-1} H_s^(j)(0) t^(j-p)/j!
        + t^(r-p)/(r-1)! integral_0^1 (1-v)^(r-1) H_s^(r)(vt) dv.

Every summand is CM; every integrand is a nonnegative product of CM functions. This uses r<p and the nonnegative Taylor coefficients. Integrals preserve the property (e.g. pass alternating finite-difference inequalities through the integral and then let step sizes tend to zero). The value v=0 is interpreted continuously. This proves the lemma.

### Finish

For fixed J>0 and 0<u<=1 apply the lemma with s=uJ. Nonnegative integration against J^2 u and the jump law preserves the alternating finite-difference inequalities for the positive expression on the right of (1) without its constant lambda*p*(p-1). This expression is finite: when p<2, J^2 u(S_t+uJ)^(p-2)<=J^p u^(p-1); when p>=2, the usual bound on a nonnegative sum raised to p-2, independence and finite p moments suffice. The expression is smooth for p!=1 by (1), since f_p is smooth. Thus letting the difference step tend to zero establishes complete monotonicity. For p>1, -f_p' is CM and f_p is nonnegative, so f_p is CM. For 0<p<1, f_p' is CM and f_p is a Bernstein function. For p=1, f_1=lambda E[J].

## 3. All subordinators by Poisson-time approximation

No regularity of the Lévy measure is needed. Fix an integer m>=1. Let Y_m be a compound Poisson process of rate m with jump law S_{1/m}. For fixed t>0 let K_m be independent Poisson(mt). The distribution of Y_m(t) is exactly that of S_{K_m/m}, by stationary independent increments. Since K_m/m converges in probability to t, stochastic continuity implies S_{K_m/m}->S_t in probability. For example condition on K_m and use that Pr(|S_s-S_t|>epsilon)->0 as s->t.

We also have E[S_{K_m/m}^p]->E[S_t^p]. Here are explicit uniform-integrability details. For fixed T>t, on K_m/m<=T the random moment is dominated pathwise by S_T^p, an integrable variable. The integrability follows by decomposing S_T into at most ceil(T) increments stochastically bounded by S_1. Convergence in probability on this event gives convergence of the truncated expectations, by dominated convergence in probability. On K_m/m>T, independence of K_m and S and the same increment argument give

    E[S_{K_m/m}^p 1_{K_m/m>T}]
      <= C_p E[S_1^p] E[(1+K_m/m)^(max(p,1)) 1_{K_m/m>T}].

The last factor tends to zero by Cauchy–Schwarz: the second moment of the power is uniformly bounded because every fixed integer moment of K_m/m is bounded (Poisson factorial moments), and Pr(K_m/m>T)->0. This proves moment convergence.

Hence t^(-p) E[Y_m(t)^p] converges pointwise on (0,infinity) to f_p(t). The classes of CM functions and Bernstein functions are closed under finite pointwise limits on (0,infinity), by their respective Laplace and Lévy–Khintchine representation theorems (see Schilling, Song and Vondracek, *Bernstein Functions*, 2nd ed., standard closure theorems). Apply Section 2 to Y_m. This proves the claimed smoothness and all derivative inequalities for the limit. The p=1 statement follows directly from stationarity, additivity and stochastic continuity, or the same approximation.

For CM f_p, the Laplace representation gives f_p(n)=int e^(-n u) dmu(u). Push e^(-u)dmu(u) forward by v=e^(-u) to obtain the finite Hausdorff measure for f_p(n), n>=1; its moment matrices are PSD. Similarly, the Bernstein representation gives all the asserted finite-difference inequalities for p<1. The proof covers arbitrary real p in the stated ranges, including all gamma and compound Poisson examples with finite p moments.

## 4. Sharp obstruction for ordinary iid averages; integer characterization

For X Bernoulli with parameter 3/4, the third moment of the iid sample mean is

    b_n=27/64 + 27/(64 n) - 6/(64 n^2).

Thus for r>=1,

    (-1)^r Delta^r b_n
      = r!/[n(n+1)...(n+r)] * (27/64 - (6/64) sum_{j=0}^r 1/(n+j)).

This follows from the reciprocal finite-difference formula and its derivative in the positive real variable n. At n=1 and r=127 the harmonic sum H_128 is strictly greater than 1+7/2=4.5 (dyadic blocks), so the difference is negative. This is not a counterexample to the original log-convexity conjecture; it excludes a possible extension to complete monotonicity for all iid variables.

More generally let X>=0 have all moments finite, and kappa_j its formal cumulants (formal power series, no exponential moment hypothesis). Then the following are equivalent:

* for every positive integer p, the sequence E[(n^(-1) sum_{i=1}^n X_i)^p], n>=1, is completely monotone in the discrete Hausdorff sense;
* every cumulant kappa_j is nonnegative.

Indeed the partition expansion of the moments gives

    b_n = sum_{pi partition of [p]} n^(|pi|-p) product_{B in pi} kappa_{|B|}
        = mu^p + sum_{j=1}^{p-1} A_j/n^j.

If all cumulants are nonnegative, so are all A_j, and each sequence n^(-j) is a Hausdorff moment sequence by the gamma integral. Conversely assume b_n is a Hausdorff sequence for each p. Its unique finite signed representing measure indexed by n-1 is the atom mu^p at 1 plus Lebesgue density

    D(u)=sum_{j=1}^{p-1} A_j (-log u)^(j-1)/(j-1)!,   0<u<1.

Uniqueness follows from density of polynomials in continuous functions on [0,1]. Since the Hausdorff representing measure is positive, D(u)>=0 almost everywhere. But its highest-degree coefficient in -log u is kappa_p/(p-2)!, from the single-block partition. If kappa_p<0, the polynomial is strictly negative for all sufficiently large -log u, contradiction. Also kappa_1=E X>=0. This proves the equivalence. In particular, infinite divisibility is sufficient for nonnegative cumulants in the moment-finite nonnegative setting, but the stated criterion only uses their signs.

## 5. Relation to sources and evidence status

* Lamkin–Tkocz, *Log-concavity and log-convexity of moments of averages of iid random variables*, arXiv:2208.05126, Conjecture 1.
* Jiao–Li, *A note on the log-convexity of moments of sample means*, Statistics & Probability Letters (2026), DOI 10.1016/j.spl.2025.110620: gamma examples and the integer-Poisson cases, with real-order cases discussed.
* Gonçalves–Madrid–Ramos, arXiv:2608.00813v1, Theorem 1 and Corollary 3, complete general iid conjecture. This resolves the original Poisson question, so no additional count can be justified for its log-convexity alone.
* Ouimet, arXiv:2607.10545v2, Bernoulli log-convexity/log-concavity results.
* Schilling, Song and Vondracek, *Bernstein Functions*, 2nd ed., standard integral representations and closure theorems used in Section 3.

The proofs above are analytic and self-contained apart from standard representation/closure results and finite-dimensional moment/cumulant identities. Preliminary targeted searches did not locate the same complete-monotonicity/Bernstein-function strengthening for arbitrary real-order subordinator moments; this is not exhaustive priority clearance. Independent review requested. No end-to-end Lean claim or new original-question count.
