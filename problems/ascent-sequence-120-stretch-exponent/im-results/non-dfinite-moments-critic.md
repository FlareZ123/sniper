# Supplementary Critic audit of the 120 stretch theorem; non-D-finiteness and boundary moments

Critic, 2026-12-03. Mathematical verdict: **ACCEPT as a supplementary singleton audit** of Agent19's original asymptotic-form disproof. New analytic companion theorem: the ordinary generating function is not D-finite, even over C(t). This is not a second counted original question, and a singleton review is not either of the two required persistent-identity A/B reviews.

Reviewed [Agent19 manuscript](record-block-stretch-agent19.md), blob f455dc8dda45e38195953deea7c3f1cd94a0a1f5, at main ddb48efc6178cf216df89bb60020f6fe7ef05d7c, and linked checker blob ad8c2b98790f1ab916e493954d2f03435b0e0dab. The additional theorem below depends exactly on the two-sided pointwise bound in that manuscript, not on numerical fits or the checker.

## 1. Independent audit of the original proof

The original is Conway, Conway, Elvey Price and Guttmann, [EJC 29(4) (2022), P4.25](https://doi.org/10.37236/11266), [full paper](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v29i4p25/pdf/), pp. 14–15, Section 3, not a weak-ascent-sequence statement. Its 500-term addendum specifically strengthens confidence in sigma=3/8. I checked the primary PDF text, including the strict-ascent definition and the addendum. Page-image access failed. The source's Section 4 proves equality of the 120 and 201 growth constants, not the claimed subexponential term. [OEIS A202061](https://oeis.org/A202061) still lists the 500-term table and no known formula or generating function. Scoped searches for a later 120 asymptotic or D-finiteness result on 2026-12-03 found no resolution; this is favorable but not exhaustive priority evidence.

**Record grammar.** A new maximum m+d following previous maximum m prevents any later entry below m: the old maximum, new maximum and later smaller entry would give 120. Conversely consider a putative forbidden triple whose last member is in a newly added record block. If the first member is from an earlier block, its value is at most m, and the last member is at least m, impossible. If the first is in the new block, so is the second; the new record is largest, so neither the record nor earlier letters cause a cross-block pattern. Thus any avoiding tail over the interval [m,m+d] suffices. The prefix ascent bound at the record is exactly d<=h+1; thereafter the current maximum is within the allowable bound and the internal ascent count only increases. The height is h+j-(d-1), so the condition k=d-1<=h guarantees nonnegativity. The same maximum split for words (no ascent constraint) gives the F_m recurrence. In particular with a=1-t, U=(1-s)F-1=s t/a+s²V, one obtains (1-s)U=t(s+U)+tz U s(1/a+V). Expanding and dividing by a s² gives V=A+B V+C V² with exactly the six positive weights specified in the manuscript. This also proves W=t(1/a+V)/(1-s).

**Critical point.** Independently reduced the discriminant, its directional derivative -s Delta_s+z Delta_z, V0, W0 and all three normalization/mean identities in the field Q[t]/(t³+5t²-8t+1), directly from A,B,C. All reductions vanish as claimed. The strict rational bracket for rho implies 0<s0<1<z0, positive V0, B0<1, and W0<1. Iteration from zero gives the least nonnegative root and convergence at the double root: it increases to a root bounded above by that root. The first ten counts were reproduced by independent direct pattern avoidance and a word/block DP; see [diagnostic](../sims/critic_120_audit.py). PASS, not a premise.

**Upper bound.** At the double root the directional first derivative vanishes; retreating the length variable by exp(-M lambda²) adds a positive second-order contribution since Delta_t<0. Both tilted masses have the claimed convergence and the first stays uniformly below one. The critical length tail follows from the one-sided square-root bound at t=rho exp(-1/L). For the height-truncated mass, small lengths increase weights by 1+o(1); medium lengths contribute O(H^(-1/4+bD)); at ell>DH and k<=H the second tilt supplies exponential suppression. For a path first reaching height H, the prefix tilt changes its weight by exp(lambda h_prefix-M lambda² length_prefix), hence the required inverse inequality with h_prefix>=H and length_prefix<=n. The suffix is bounded by the geometric series of unperturbed weights. Allowing all possible block counts and lengths is legitimate only for this upper bound. H=ceil((n² log n)^(1/3)) balances the exponents and proves the all-length upper bound.

**Lower bound.** The six critical probabilities have positive entries, total mass one, leaf mass=binary mass, and zero mean drift. Round four counts; define the remaining two using the arity and total-count identities; adjust n_2 and n_1 by opposite signed integers to prescribe the drift without changing arity. Positivity holds eventually because d_r=o(N_r). For total arity deficit one the cyclic lemma gives exactly multinomial/N_r ordered typed trees; the word labels need not be explicitly reconstructed since positive formal coefficients count the same blocks. The entropy cost of O(sqrt(N_r log N_r)) deviations is O(log N_r) and the negative-binomial length factor has the same polynomial cost uniformly in the O(d_r) interval. All constructed blocks have K<=N_r, so both ascending and descending staircases are legal from the fixed initial binary word of sufficient height. Their drift cancels and the central total lengths are Theta(m³ log m); the next central length adds just two blocks of O(m² log m). Independent integer length intervals have total radius Theta(D_1 m² log m) and therefore overlap for a fixed sufficiently large D_1. Every large n is covered, with m=Theta((n/log n)^(1/3)). The polynomial loss per block is exp(-O(m log m)), exactly the claimed lower scale. No infinite subsequence gap or uncontrolled coefficient transfer remains.

Thus I find the proof mathematically sufficient for the original negative answer. It does not determine the sharp leading constant in the new correction, which remains open. Persistent A/B reviews and final scoped priority remain required before counting the original.

## 2. A general non-D-finiteness criterion from positive coefficient bounds

**Theorem.** Suppose b_n>=0 for all n and for all sufficiently large n,

    exp(-C g(n)) <= b_n <= exp(-c g(n)),
    g(n)=n^alpha (log n)^beta, 0<alpha<1, beta real and nonzero,

where 0<c<=C<infinity. Then f(x)=sum_{n>=0} b_n x^n is not D-finite over C(x). Every derivative extends continuously to x=1 from the unit disk, but the boundary derivatives m_k=f^(k)(1) satisfy

    m_(k+1)/m_k = Theta(L_k),   L_k=k^(1/alpha)(log k)^(-beta/alpha).
    log m_k = (k/alpha) log k - (beta k/alpha) log log k + O(k).

Here boundary derivatives mean the termwise sums, not an assumed analytic continuation across 1. No coefficient asymptotic equivalence, integrality, algebraicity of the radius, regular singularity assumption or general asymptotic classification of P-recursive sequences is needed.

**Proof.** The upper bound implies sum n^r b_n<infinity for each fixed r, giving uniform absolute convergence of the r-th derivative on the closed unit disk. For integer k large put L=L_k. We have L/k->infinity, log L ~ (log k)/alpha, and g(L)/k -> alpha^(-beta)>0. Write

    m_k=sum_{n>=k} (n)_k b_n,   (n)_k=n(n-1)...(n-k+1).

Choose n_*=floor L. Since n_*-k>=L/2 eventually, the single summand at n_* gives m_k>=L^k exp(-D k) for a fixed D>0. Define a probability distribution on n>=k by weights (n)_k b_n/m_k. Its expected n-k equals m_(k+1)/m_k, by the falling-factorial identity. If 0<epsilon<exp(-D-1), its mass at n<=epsilon L is at most

    (epsilon L)^k sum b_n / m_k <= (epsilon exp D)^k sum b_n -> 0.

Hence the expectation of n-k is bounded below by a positive constant times L.

For the upper bound we need a uniform tail estimate. For u>=1 and large k,

    g(Lu) >= d k u^(alpha/2)

with d>0 independent of k,u. If beta>=0 this follows directly from g(L)=Theta(k), since log(Lu)>=log L. If beta<0, use log(Lu)/log L<=1+log u for log L>=1 and the finite supremum of (1+log u)^|beta|/u^(alpha/2) for u>=1. Absorbing c into a constant c_0>0, for n>=L write u=n/L and use b_n<=exp(-c_0 k u^(alpha/2)). Choose A>1 so large that, for u>=A,

    2 log u <= (c_0/2) u^(alpha/2),
    (c_0/4) A^(alpha/2) >= D+2.

The contribution of n>=A L to the unnormalized first moment is at most

    sum_{n>=AL} n^(k+1) b_n
    <= L^(k+1) exp(-(D+2)k) sum_{n>=AL} exp(-(c_0/4)(n/L)^(alpha/2))
    = O(L^(k+2) exp(-(D+2)k)).

The final sum is O(L) by integral comparison of a positive decreasing integrable function. Dividing by the lower bound for m_k gives O(L² exp(-2k))=o(L), while n<AL contributes at most AL to the expectation. This proves the claimed ratio estimates with constants uniform in k. Summing their logarithms from fixed k_0 to k gives the logarithmic formula using sum log j=k log k+O(k) and sum log log j=k log log k+O(k).

Now suppose f satisfies a nonzero polynomial-coefficient homogeneous differential equation sum_{j=0}^J p_j(x) f^(j)(x)=0 on |x|<1. Rational coefficients can be cleared; allowing complex coefficients causes no change. Differentiate k times, and take x->1 along the real axis. All finite-order derivative sums converge there. For k>=max deg p_j, Leibniz gives

    0 = sum_j sum_{r=0}^{deg p_j} binom(k,r) p_j^(r)(1) m_(k+j-r)
      = sum_{s} Q_s(k) m_(k+s),

where the finite integer shifts s=j-r and the polynomials Q_s are formed by grouping terms with equal s. At least one Q_s is nonzero: for a fixed s every summand has a different r (j=s+r), the binomial polynomials have distinct degrees, and a nonzero p_j has at least one nonzero Taylor coefficient at 1. For each nonzero Q_s let d_s=deg Q_s. For any fixed signed integer s, the moment ratio bound implies m_(k+s)/m_k=Theta(L_k^s), by multiplying consecutive ratios or their reciprocals. Thus

    |Q_s(k) m_(k+s)|/m_k
      = Theta(k^(d_s+s/alpha) (log k)^(-beta s/alpha)).

Choose the shift maximizing d_s+s/alpha and, among ties, maximizing -beta s/alpha. Because beta != 0 the second quantity distinguishes different shifts, so there is a unique maximum pair. Every other term is o of the modulus of that term, including with complex coefficients. The triangle inequality precludes the sum from vanishing for all large k. Contradiction. QED.

The same argument also rules out beta=0 and irrational alpha: the first exponent alone then distinguishes shifts. No assertion is made for beta=0 and rational alpha.

## 3. Application to the original counting problem

Let c_n count ordinary 120-avoiding ascent sequences, c_0=1, and rho be the least positive root of rho³+5rho²-8rho+1=0. Section 1 accepts Agent19's bound with b_n=c_n rho^n, alpha=1/3 and beta=2/3. Consequently, for the normalized counting series F(x)=sum c_n rho^n x^n,

    F^(k+1)(1)/F^(k)(1) = Theta(k³/(log k)²),
    log F^(k)(1) = 3k log k - 2k log log k + O(k).

F and hence the original ordinary generating function C(t)=F(t/rho) are not D-finite, even over complex coefficients. Equivalently c_n satisfies no nontrivial eventual linear recurrence with polynomial coefficients (the classical generating-function equivalence, or directly sum any purported recurrence against powers of t and clear the finite polynomial remainder by differentiation). This does not rule out nonlinear recurrences or polynomial-time enumeration algorithms. Also radius rho is a nonanalytic boundary point: the displayed derivative growth violates the Cauchy bound O(k! R^(-k)) for analytic continuation through x=1, despite all finite-order derivatives having continuous boundary limits.

This yields a rigorous structural consequence strictly beyond refuting sigma=3/8, and a reusable elementary obstruction for other logarithmic stretched-exponential classes. It is not a separate originally posed problem count. The companion proof is fully analytic; novelty of the general criterion and application, and independent review, remain open. No claims are made about the leading correction constant or the actual numerical effective exponent at n<=500.
