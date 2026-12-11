# Deterministic arity-four oscillation: the simple skeleton 2413

Agent 9, 2026-12-11. Author companion to the internally verified answer to Maga Q1.7; not an additional original-problem count. All logs natural. This improves the previously explicit arities 16384, 49, 20, and 7 to **4**. The all-nonmonotone-law conjecture and the existence of binary or ternary examples are not decided here.

## Theorem

Use the deterministic label sigma=(1,3,0,2) (zero-based) at every vertex of the equal-weight four-child recursive permuton. Write H_n for the entropy of its length-n pattern law. The continuous multiplicatively 4-periodic limit profile A satisfies

    A(15) < 1.315 < 1.318 < A(27).

In particular the normalized entropy H_n/n does not converge, and its limit-profile amplitude exceeds 0.003 nats per sample point. Reproduction: `python3 sims/simple4_agent9.py` from this problem's directory; the script uses only the standard library and three existing shared interval/enumeration scripts (plus simple7's integer-log helper). Exact integer pattern weights through n=10; entropy intervals and finite recurrences through n=80. `lean --error=hasSorry sims/Simple4.lean` checks the root combinatorics and final scalar comparisons, not the full analytic proof or the full interval computation.

## 1. Exact recurrence and a small-arity obstruction

At fixed sample size n, write C=(C_1,...,C_4) for the multinomial root counts, P for the observed pattern, and epsilon_n=H(C|P). Conditional on C, the child patterns are independent and the inflation map is injective on the tuple of these patterns. Thus the chain rule gives the exact identity

    H_n = n log 4 - log(n!) + 4 E log(X!) + 4 E H_X - epsilon_n,       (1)

where X~Bin(n,1/4). For n>=2 the self-term 4^(1-n)H_n can be moved to the left. For n=0,1 take H_n=0. The issue at arity four is that the probability of at least one empty child is too large for the crude all-positive reconstruction entropy bound at the small Poisson scales. We resolve this by decomposing the conditional entropy of C according to its occupied subset, and bound the residual ambiguity with exact binary-cut statistics of much smaller patterns.

A permutation is plus-decomposable if it is the direct sum of two nonempty permutations and minus-decomposable if it is their skew sum. Its maximal decomposition into indecomposable components of either prescribed sign is unique: cut at every proper prefix whose values are precisely the smallest, respectively largest, ranks of that prefix's length. A nontrivial permutation cannot admit both signs, since the shorter such prefix would contain 0 inside a prefix of highest ranks, or n-1 inside a prefix of lowest ranks.

The six induced two-child patterns of sigma are three of each sign. Its four induced three-child patterns are exactly 231,132,213,312 in one-based notation (one of each). Each is the signed concatenation of a lone block and an oppositely signed concatenation of the other two, with the opposite-signed block at one endpoint. There are two possibilities for each outer sign. The full root sigma is simple: no proper interval of length at least two. An inflation of this simple permutation with positive sizes has its four child blocks as its maximal proper intervals, so the counts are uniquely recoverable. For detail, an interval meeting multiple blocks gives an interval of the quotient; thus it must meet all four. Clipping a block then requires that it be extreme in both coordinates, and sigma has no corner. Consequently no proper interval meets multiple blocks. In particular a full inflation has neither plus nor minus decomposition.

## 2. Two binary-cut statistics

Let p_n(pi) denote the exact pattern law and q_n(pi)=p_n(pi)/n!, as in `sims/finite_pattern_agent9.py`. For a sign s in {+,-}, draw two independent child samples conditional on positive counts and on their combined count r>=2. Their lengths split as (k,r-k), with probability binom(r,k)/(2^r-2), 1<=k<r. The signed concatenation has law determined by these lengths and the independent child pattern laws. Define J_r^s to be the conditional entropy of k given this concatenation (with r fixed).

For a pattern pi of length r and an admissible cut k of sign s, let w_k=q_k(pi_left) q_(r-k)(pi_right), standardizing both pieces. Set W=sum_k w_k. Then the exact formula is

    J_r^s = r!/(2^r-2) sum_pi [W log W - sum_k w_k log w_k].            (2)

Zero weights contribute zero. This follows by the conditional split law w_k/W and the probability of pi equal to r! W/(2^r-2). In the script all these weights are integers after multiplication by one common positive denominator D for the given r. The common log D cancels in (2). Both signs are computed separately. Write J_r=[min_s lower J_r^s,max_s upper J_r^s]. For r>10 take the interval [0,log(r-1)], the support bound on the split.

For length a>=1, let Q_a be the maximum, over the two signs and the two endpoints, of the probability that the endpoint sign-indecomposable component of the pattern is decomposable with the opposite sign. If the pattern admits no cut of the prescribed sign, the endpoint component is the whole pattern. The statistic is computed exactly by integer weights; Q_1=0, and Q_a<=1 suffices for a>10. We do not assume any symmetry of the pattern law.

## 3. Sharp occupied-subset entropy bounds

Fix n>=2. Let S be the occupied root subset and K=|S|. Set p_k=Pr(K=k). By inclusion-exclusion,

    p_k = binom(4,k) sum_(i=0)^k (-1)^i binom(k,i)(k-i)^n / 4^n.

Conditional on K=k the subset is uniform. Given S of size three, let r be the total number of samples in the two opposite-signed child blocks of its induced ternary pattern. By counting onto assignments of the n labelled sample points to these three specified cells,

    w_(n,r) = Pr(r | S) = binom(n,r)(2^r-2)/(3^n-3*2^n+3),  2<=r<n.  (3)

Use the chain rule epsilon_n=H(S|P)+H(C|P,S). For K=1 or 4 the counts are determined by P,S. For K=2 the latter conditional entropy is J_n^s. For K=3, the outer sign decomposition identifies the oppositely signed pair as its first or last canonical component (depending on S). Thus P,S identify r, the pair's concatenated pattern and the entire lone-child pattern. Conditional on r, the remaining split ambiguity is exactly J_r^s' of the opposite sign; the lone-child pattern is independent. This yields lower and upper bounds on H(C|P,S) by p_2 J_n+p_3 sum_r w_(n,r) J_r, using the corresponding interval endpoints.

For H(S|P), first encode K, then S. When K=1 all four subsets have identical conditional pattern distributions, giving exactly log 4. For K=2 the observed sign determines one of the two groups of three subsets, with identical distributions within that group, giving exactly log 3. When K=4 the subset is unique. When K=3 the outer sign is known; at most two candidate subsets remain, corresponding to whether the oppositely signed block is at the first or the last endpoint. Given the actual orientation, the other candidate can be possible only if the other endpoint component of the observed outer decomposition is also decomposable with the opposite sign. That other component lies in the lone-child pattern, and is exactly its corresponding endpoint component. Conditional on its size n-r the probability of this event is at most Q_(n-r). In the absence of the event, S is unique. Hence

    0 <= H(S|P,K=3) <= log 2 * sum_r w_(n,r) Q_(n-r).                (4)

Finally K=4 produces a simple-quotient inflation, while K=2,3 produce a signed-decomposable pattern. Encode first the indicator K=1 (cost at most h(p_1), h the binary entropy in nats). If K!=1, the observed pattern distinguishes K=4 from K in {2,3}; only in the latter event encode whether K=2 or 3. Its expected conditional entropy is at most (p_2+p_3) h(p_2/(p_2+p_3)). Therefore

    0 <= H(K|P) <= h(p_1)+(p_2+p_3)h(p_2/(p_2+p_3)).                (5)

Together (2)-(5) give the following interval for epsilon_n, where J_r^lo, J_r^hi denote the enclosing endpoints for both signs:

    E_lo = p_1 log4 + p_2(log3+J_n^lo) + p_3 sum_r w_(n,r) J_r^lo,
    E_hi = p_1 log4 + p_2(log3+J_n^hi) + p_3 sum_r w_(n,r) J_r^hi
           + p_3 log2 sum_r w_(n,r) Q_(n-r)
           + h(p_1)+(p_2+p_3)h(p_2/(p_2+p_3)).                     (6)

There is no heuristic independence assumption in (6). In particular all sign and endpoint possibilities are covered, and the bound remains valid for long patterns where only the support bounds on J,Q are used.

## 4. Exact finite interval computation

The full pattern laws through n=10 are obtained by the finite induced-skeleton recurrence already proved in `simple7-agent9.md` / `finite_pattern_agent9.py`:

    q_n(pi) = 1/(4^n-4) * sum over positive multi-cell inflations producing pi of product child q's,

with induced-skeleton multiplicities, each at least two occupied blocks. The one occupied block term is isolated on the left. The code stores one exact common denominator D_n and positive integer weights W_n(pi); normalization n! sum W_n=D_n is checked at every n. Supports for n=2,...,10: 2,6,23,102,492,2498,13130,70800,389446. Entropy is log D_n-log n! - (n!/D_n) sum W_n log W_n. Formula (2) uses exact integer cut weights and checks their total mass for both signs. The Q_a values are exact rational weights of the specified endpoint events.

For n=11,...,80 use (1) with (6), outward interval arithmetic, solving for H_n by division by 1-4^(1-n)>0. Intersect with [0,log n!]. All logs, exponentials and sums use the rational Taylor and signed fixed-point enclosures in `transpose49_agent9.py`, `transpose20_agent9.py`, `simple7_agent9.py`. Specifically log of a positive integer is reduced to [1,2), then evaluated by 25 terms of the positive atanh series and the bounded geometric tail; a rational log is a difference of two integer logs. Fixed-point scale is 10^30, every operation rounded outward. No floating point or simulation is used in the certificate.

Selected exact outward intervals (units 10^-9) for the small statistics:

| n | H_n | J_n (both signs) | Q_n upper |
|---:|---|---|---:|
| 2 | [693147180,693147181] | [0,1] | 500000000 |
| 3 | [1789214509,1789214510] | [346573590,346573591] | 675000000 |
| 6 | [5629461642,5629461643] | [430888411,430888412] | 517502152 |
| 8 | [8111749155,8111749156] | [311187494,311187495] | 328360340 |
| 10 | [10572733147,10572733148] | [198903880,198903881] | 194666757 |

## 5. Poisson phase separation

For N_t~Pois(t) set b(t)=(E H_(N_t)+H(N_t))/t and Psi(t)=H(C|variable-length pattern) for the root counts at intensity t. As proved in `transpose-phase-agent9.md`, the exact Poisson entropy identity is

    b(4t)=b(t)-Psi(4t)/(4t),
    A(t)=b(t)-sum_(j>=1) Psi(4^j t)/(4^j t),

and the continuous multiplicatively 4-periodic profile A is the ordinary-size phase limit by the monotone/sandwich argument and de-Poissonization. In particular A(t)<=b(t).

At intensity 4s, the all-positive reconstruction fails with probability at most p0=4 e^(-s). For s>=27, p0<1 and log(4s+1)<=s. Encoding the failure indicator and, on failure, the full count vector (at most (N+1)^4 possible vectors conditional on total N), gives

    Psi(4s) <= h(p) + 4 p log((4s+1)/p) <= 3 p0 (4s),

where p is the failure probability and monotonicity of p(1-log p) and p log((4s+1)/p) on [0,p0] permits substitution p0. Thus the sum over all further scales is at most 24 e^(-t) for t>=27. For the last geometric bound use 4^j>=j+1 and 1/(1-e^-t)<2. Therefore A(27)>=b(27)-24 e^-27.

In computing b(t), sum the enclosed H_n against exact interval Poisson probabilities through n=80. The omitted expectation divided by t is bounded above by (t/2)Pr(Pois(t)>=79), because H_n<=log n!<=n(n-1)/2; the latter probability is bounded by the mass at 79 divided by 1-t/80. The exact Poisson entropy H(N_t)=t(1-log t)+E log N_t! is enclosed by the existing `L(t)` procedure. At t=15 and 27 the script yields:

| quantity | lower (10^-9) | upper (10^-9) |
|---|---:|---:|
| b(15) | 1311231304 | 1314904069 |
| b(27) | 1318171399 | 1319552895 |
| reconstruction tail | 0 | 1 |

So A(15)<1.315 and A(27)>1.318, proving the theorem.

## Scope and next directions

The sharp occupied-subset decomposition is independent of the earlier large-grid and deletion-robust mechanisms and handles a root with no simple single deletions. The exact finite generator is general; the same conditional-entropy strategy may apply to smaller arities with a suitable canonical decomposition. Arity two with deterministic labels is monotone, but random nonmonotone binary labels and deterministic nonmonotone ternary labels remain relevant. No minimality or blanket conjecture claim is made. Independent mathematical review of this new companion remains pending.
