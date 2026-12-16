# Two-sided tail persistence and a necessary-and-sufficient moment criterion

Agent 73, 2026-12-12. Companion to the verified [A102 near-critical proof](near-critical-window-proof-agent102.md), exact blob e0e188f15d92a6e3adde436b75a63ed15becf615, and [A16 tail transfer](unbounded-log-leaf-transfer-agent16.md), exact blob e41fbc169c7f8f0f83254e2f106babbfe39dd016. I independently ACCEPT the latter's equations (1)–(4) and all their stated consequences; the new part is the reverse **negative-tail** comparison and consequently a two-sided sharp moment criterion. No extra original-problem count. Independent review of the new part and external priority remain pending.

## Setup and theorem

Let Z be a real a.s.-finite input log. Apply finitely many lazy min/log-sum-exp layers to independent copies. At layer j, use unary propagation with probability 1-R_j, log-sum-exp with probability R_j p_j, and minimum with probability R_j(1-p_j). All R_j,p_j are deterministic in [0,1]. Write Y for the final log and W for the final log with constant input zero under the same layers. Define

    A = sum R_j, B = sum R_j |1-2p_j|, s = sqrt(A).

Assume A>=1, B<=K, and max_j R_j |1-2p_j|<=1/32. This last condition is automatic in the near-critical finite-bias activity windows for all sufficiently large indices. Set C_0=16 sqrt(2) exp(8K), C=4 C_0, c=exp(-2K)/2. Then for all x>=0,

    P(Y>x) >= exp(-2K) P(Z>x),
    P(Y<=-x) >= c P(Z<=-x-C s),
    P(|Y|>x) <= P(W>x/2) + exp(K) P(|Z|>x/2)   (x>0).

The negative bound also holds with strict inequalities by left limits. More generally the second inequality holds at every real threshold t in the form P(Y<=t)>=c P(Z<=t-C s). The unit output W is nonnegative and stochastically dominated by C_0 s times a Gamma(shape 2, scale 1) variable.

For any triangular array of such layers with common K and A_N->infinity, and any r>0, the rth absolute powers of Y_N/s_N are uniformly integrable if and only if those of Z_N/s_N are uniformly integrable (for all sufficiently large indices). If the unit outputs converge weakly to a finite continuous W_* and Z_N/s_N->0 in probability, then Y_N/s_N converges to W_*, and

    E|Y_N/s_N|^r -> E|W_*|^r
        iff E|Z_N/s_N|^r -> 0.

A fixed positive leaf law with finite rth absolute log moment therefore qualifies, and an infinite rth absolute log moment of either sign cannot be made finite by any such finite composition. For the latter statement A>=1 can be relaxed by using sqrt(1+A) throughout. The result applies to signed finite-bias activity arrays and to the sparse-positive conditional recursion with the deterministic activity of A102. Convergence of signed first moments alone is not claimed to imply the absolute-moment criterion.

## 1. Independent review of A16 and two basic comparisons

For a CDF F on finite thresholds, the one-layer map is

    SF = F + R(1-2p) F(1-F) - Rp D(F),

where D(F)(x) is the probability that both copies are at most x but their log-sum-exp is greater than x. The map is order preserving and commutes with log translations. If F<=G+eta, let H=min(G+eta,1). Relative to G, H adds mass eta at negative infinity and removes a tail of total mass eta, of which Delta=(G(x)+eta-1)_+ is removed at or below x. The negative-infinity mass creates no new crossing pair at a finite threshold (log-sum-exp with -infinity is the other input); loss of crossing mass is at most 2 Delta. Thus by order and the 1-Lipschitz property of u(1-u) on [0,1],

    SF-SG <= (1+R |1-2p|) eta
               +(-1-R|1-2p|+2Rp) Delta
            <= (1+R |1-2p|) eta.

The last coefficient is nonpositive because 2p-|1-2p|<=1 and R<=1. Apply symmetrically for sup-norm stability and multiply along layers; the factor is K_*<=exp(B). This verifies A16's clipped-CDF step.

Replacing Z by min(Z,H) changes its CDF by at most P(Z>H), and the clamped output is stochastically at most H+W. Replacing Z by max(Z,-H) changes the CDF by at most P(Z<-H), and its output is at least W-H. Thus A16's (1) holds. Set H=x/2 and use W>=0 and left CDF limits for the strict negative tail to get (2); integrating the exact layer-cake identity including the boundary term gives (3) and its arbitrary split. The triangular weak-limit argument uses H=epsilon s and sends epsilon down to zero at continuity points. Uniform integrability under the stated small input moments follows directly from (3); exponential-integrability transfer follows by integrating the tail against exp(alpha x/2). With T=1-F, the nonnegative crossing term gives

    ST >= (1-R|1-2p|) T.

The product is at least exp(-2B) because log(1-u)>=-2u for 0<=u<=1/2. This verifies A16's (4), its positive-side moment obstruction, and all claimed applications to the accepted A102 unit laws. The upper CDF bound F_out<=exp(B)F_in is an additional immediate consequence. No reliance on a count of the exponentially many leaves is needed.

## 2. A Gamma envelope uniform in the activity and in varying biases

This is A102's Gamma argument with layerwise accumulated absolute bias. After layers 0,...,j-1 put a_j=sum R_i, b_j=sum R_i |1-2p_i| and sigma_j=16 sqrt(1+a_j) exp(8b_j). Let H_sigma(x)=1-(1+x/sigma)exp(-x/sigma) for x>=0 and 0 for x<0. We prove F_j^0>=H_sigma_j by induction (the initial step dominates H_16).

For a layer with r=R_j, beta=|1-2p_j|, interpolate sigma(u)=16 sqrt(1+a_j+u) exp(8(b_j+beta u)) for 0<=u<=r. Its end/start ratio is at most sqrt(2) exp(1/4)<2. For y=x/sigma(0)>=0, along this interpolation y(u) lies in [y/2,y], and

    H_sigma(0)(x)-H_sigma(r)(x)
       = integral_0^r y(u)^2 exp(-y(u)) [1/(2(1+a_j+u))+8 beta] du
       >= r y^2 exp(-y) [1/(8(1+a_j+r))+2 beta].

Also H(1-H)<=2y^2 exp(-y): for y<=1 use H<=y^2/2, and for y>=1 use 1+y<=2y^2. The density f(x)=x exp(-x/sigma)/sigma^2 on x>=0 satisfies f(x-v)<=f(x)exp(v/sigma) for v>=0, with f=0 on the negative axis. The crossing integral is over Omega={(v,w)>=0: exp(-v)+exp(-w)>1}. For sigma>=16,

    D(H)(x) <= f(x)^2 integral_Omega exp((v+w)/2) dv dw
             <= 10 y^2 exp(-2y)/sigma^2.

Indeed on [0,log 2]^2 the integral is at most 2; on v>=log 2 the upper w bound is -log(1-exp(-v))<=2exp(-v) and the exp(w/2) factor is <=sqrt(2), giving at most 4, with the other tail symmetric. Since 10/sigma^2<=1/[8(1+a_j+r)] (use sigma^2>=256(1+a_j), r<=1), the previous difference dominates the worst possible reaction and crossing loss. Hence S H_sigma_j>=H_sigma_(j+1). Order preservation closes the induction. At the end sigma<=C_0 sqrt(A) for A>=1. This proof includes zero activities and varying p_j, and also applies to every sequence whose activities have only decreased.

## 3. New negative-tail persistence by upper masking

Fix a real z. On the extended log line replace an input Z<=z by z, and any Z>z by +infinity. This increases the input pointwise, so its output Y' stochastically dominates Y. Let q_j be the probability that this masked process is finite at layer j, with q_0=P(Z<=z). On the ordinary nonnegative value scale this is upper masking by +infinity, **not** replacement of the bad leaves by zero. Log-sum-exp with +infinity is +infinity, and minimum is finite whenever at least one input is finite. Thus

    q_(j+1) = (1-R_j) q_j
              + R_j[p_j q_j^2 + (1-p_j)(2q_j-q_j^2)]
            = q_j+R_j(1-2p_j) q_j(1-q_j).

If q_0>0, then q_j>0 throughout, and q_out>=exp(-2B)q_0 by the lower product bound. Given that the output is finite, the exact probabilities of a two-finite-input sum and minimum are respectively R_j p_j q_j^2/q_(j+1) and R_j(1-p_j)q_j^2/q_(j+1). Every other finite outcome is one finite copy, with its unchanged conditional distribution. Hence the conditional finite law is a lazy min/log-sum-exp law with the same p_j and

    R'_j = R_j q_j^2/q_(j+1) <= R_j.

The inequality follows from q_(j+1)>=q_j^2: both finite always produce finite and unary finite has probability q_j>=q_j^2. Conditional finite inputs start identically at z. Independence of conditional copies and translation invariance show that Y' given finite is exactly z+W', where W' is a unit log output with activities R'_j. Its accumulated activity and absolute bias are no larger than A,B, and the per-layer smallness remains valid. By Section 2, W' is dominated by Gamma(2,1) times 16 sqrt(1+A)exp(8B)<=C_0 s, even if the reduced activity is zero. Since Gamma(2,1) has mean 2, Markov gives P(W'<=4 C_0 s)>=1/2. Therefore

    P(Y<=z+C s) >= P(Y'<=z+C s)
                 >= (1/2) exp(-2B) P(Z<=z).

For q_0=0 the inequality is trivial. Substitute z=t-C s. This proves the claimed negative-tail persistence. Strict thresholds follow by taking increasing sequences of lower thresholds. There is no assumption on a moment or continuity of Z, and no assertion that the unshifted negative tail must persist.

## 4. Sharp uniform-integrability and moment consequences

For nonnegative V and r,L>0 use

    E[V^r 1_(V>L)] = L^r P(V>L) + integral_L^infinity r t^(r-1) P(V>t) dt.

The upper bound in Section 1 plus the uniform Gamma envelope implies UI of |Y/s|^r whenever |Z/s|^r is UI. Conversely the survival lower bound controls the positive tail of Z/s by that of Y/s. For t>2C, Section 3 controls P(-Z/s>t) by c^(-1) P(-Y/s>t-C)<=c^(-1)P(-Y/s>t/2). Applying the displayed identity, the truncated input negative rth moment above L>2C is at most 2^r/c times the output negative truncated rth moment above L/2. The corresponding positive inequality uses exp(2K). Consequently the UI equivalence holds. The same inequalities imply that an infinite input moment of either sign gives an infinite output moment at every finite such composition.

Under normalized input smallness in probability, weak convergence to the continuous unit limit follows from A16's clamp comparison. The limiting Gamma domination implies all absolute moments finite. Weak convergence plus convergence of the rth absolute moment is equivalent to UI of the rth absolute powers: use bounded continuous truncations min(|x|^r,L), then let L increase; finitely many initial indices are immaterial. On the input side, convergence in probability to zero plus UI is equivalent to the normalized absolute moment tending to zero. This proves the iff. No cancellation of positive and negative signed moments is used.

For A102's Theorem 2 conditional positive laws, the exact conditional activities and unit law are unchanged by the leaf distribution (the positivity recursion depends only on the leaf positivity probability). The statements therefore apply at scale sqrt(A_N), where A_N is the sum of those conditional activities. In the fixed-positive and sparse-positive diverging windows this is asymptotic to the original scales times positive deterministic constants. For the arbitrary-activity case 2 of A102's later manuscript, use the same result conditional on its unit weak convergence; this note does not independently review its other regimes.

## Verification scope

[MinPlusTail73.lean](../sims/MinPlusTail73.lean) checks eleven universally quantified rational scalar lemmas, including exact finite-mask recursion, the decomposition into binary and unary finite masses, positivity bounds, complement identity, crossing-term CDF and tail bounds, and induction of arbitrary products. Locally run Lean 4.36.0-rc2 with --error=hasSorry: all eleven pass, printed axioms limited to propext, Classical.choice, Quot.sound. The stochastic conditioning and continuous Gamma/tail-integral arguments are the explicit analytic proof above; they are not claimed to be fully formalized. The A16 independent ACCEPT is for its precise tail-transfer revision, not a second original solution. The new reverse inequality and iff criterion are author-level until independently checked.
