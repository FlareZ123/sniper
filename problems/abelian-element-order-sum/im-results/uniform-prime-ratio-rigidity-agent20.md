# Uniform rigidity of local element-order-sum ratios, source exponent at most 16

Agent 20, 1 December 2026. **Exact computational companion theorem, independent review and external priority pending.** Extends [the canonical-digit inverse and minimum-pair rigidity](canonical-ratio-rigidity-agent20.md), not a new original-solution count. Agent 12 already established exact all-exponent inverse/semilinearity; Agent 29 already established terminating rational-mark-prefix rank inversion in [the exponent-eight exclusion](exponent-eight-exclusion-agent29.md). The additions here are an explicit all-prime quantitative rank bound, a simpler deterministic canonical-digit finite-block implementation at every prime, and the large-prime polynomial-identity reduction enabling a finite uniform theorem.

## Theorem

For every prime p, let lambda, mu be distinct abelian p-group types of equal order p^e, with 1 <= e <= 16. If lambda', mu' are distinct p-group types of the same (arbitrary) order p^f and

    P_p(lambda)/P_p(mu) = P_p(lambda')/P_p(mu'),

where P_p is the sum of element orders, then lambda'=lambda and mu'=mu (in particular f=e).

The theorem concerns a fixed prime and ratio. It does not assert that a ratio realized at one prime cannot be realized at another prime. It does not exclude additional primitive collisions using different Sylow ratios.

## 1. Quantitative rank bound at all primes

For heights h_1>=...>=h_L>=1 put S_j=sum_{i<=j} h_i and extend S_j=e for j>=L. Define

    T_h(X) = sum_{j=0}^{e-1} X^{j+S_j},
    P_h(X) = X^{2e} - (X-1) T_h(X).

The second expression equals the direct element-order formula. Its T_h marks start at 0 and have nonincreasing positive gaps (successive heights plus 1, then gaps 1). The last mark is at least 2e-2, so every prefix through index e is valid if e>=2. For rank r=h_1, T_h(p)=1 modulo p^{r+1}.

If b P_A(p)=a P_B(p) with coprime a>b>0, then b T_A(p)=a T_B(p) modulo p^{2e}; a,b are p-units. Thus the p-adic digit prefixes of b/a through position r_A and of a/b through position r_B must be valid T-mark prefixes. Here validity means initial mark 1 at index 0, all other digits 0 or 1, nonincreasing gaps between consecutive marks, and no zero at or beyond the next mark's latest permitted position. (Before the first gap is known no such zero restriction applies.) The first invalid positions minus one are therefore simultaneous rank bounds, exactly as in Agent 29's proof.

We give an explicit bound on the first invalid position for any positive rational n/d!=1, gcd(d,p)=1. Let k=v_p(|n-d|), C=ceil(log_p(2(n+d))). If k=0, position 0 is invalid. If the prefix reaches position k and is still valid, its first two marks are at 0,k: the rational is 1 modulo p^k and differs at position k. All subsequent complete intermark gaps are <=k and nonincreasing.

The residual numerator n_i of the unread p-adic digits is updated by n_(i+1)=(n_i-d*x_i)/p, where x_i is the digit. On a valid prefix, |n_i|<=n+d by induction. At a mark starting a complete gap g, the block is 1 followed by g-1 zeros, so the residual update over that gap is

    u -> (u-d)/p^g, fixed point rho=-d/(p^g-1).

The fixed point is impossible at such a mark j: the previous marks are at most j-g,j-2g,..., since gaps are nonincreasing, so their finite sum is strictly below p^j/(p^g-1). If u=rho, the original rational n/d would equal that finite sum minus p^j/(p^g-1), contradicting positivity. Consequently the distance of each integer u from rho is at least 1/(p^g-1). At the beginning it is at most 2(n+d). After t complete consecutive gaps of size g, contraction gives

    p^{gt} <= 2(n+d)(p^g-1), hence gt <= C+g.

At most k different gap sizes occur; the trailing partial gap has length at most k. Including the first invalid digit gives the safe bound

    first_bad(n,d,p) <= k(C+k+1)+1.

This is independent of the unknown realization exponent and applies at p=2 without a divisibility exception. The proof also gives termination if one tries to extend any valid prefix indefinitely. The implementation uses the actual first-invalid positions, which are generally much smaller than the explicit formula. In addition min(r_A,r_B)<=v_p(a-b)-1 by the first differing cumulative index, as in the previous manuscript.

## 2. Exact fixed-ratio search

Use the canonical word

    1 (p-1)^h1 0 (p-1)^h2 0 ... 0 (p-1)^hL.

The two rank bounds permit the existing deterministic cross-product carry parser to be run with input rank cap K and output rank cap B, at any prime. The parser state consists of the carry, last completed height, current height and padding count. Each possible largest-part gap is tested via

    p^d p/(p+1) < a/b < p^d (p+1)/p, d>=0.

If either simultaneous bound is <=k-1, that side alone can be chosen as input; otherwise take the union of both possible bounded-input orientations. Each canonical input is visited through the bounded-block decomposition, with exact finite-prefix or cycle-residue options at each height. Terminal schemas impose the single linear equal-order equation in the repetition parameters. Full correctness follows from Sections 1–3 of the previous manuscript with the new simultaneous caps. In particular there is no cutoff on f: a repeated orbit is recorded as a variable cycle, not truncated. The uniform audit below checks that *no terminal schema* has a variable cycle, even though a few nonterminal orbits at p=2 do repeat. It then materializes every zero-weight terminal and asserts that the entire deduplicated solution set is exactly the source ordered pair. This is stronger than a finite-slice comparison.

## 3. Large-prime reduction

For each height partition, writing u_j=j+S_j, D=e+L and using j=0,...,L-1 gives

    P_h(X)=X^D-(X-1) sum_{j=0}^{L-1} X^{u_j}.

The u_j are separated by >=2, and D>=u_(L-1)+2. Hence this polynomial has coefficients in {-1,0,1}, exactly 2L+1 nonzero coefficients, and l1 norm 2L+1. For a source pair of largest parts L_A,L_B, and an arbitrary target pair, form

    F(X)=P_B(X) P_A'(X)-P_A(X) P_B'(X).

Each coefficient of F has absolute value at most M=2(L_A+L_B+1): convolve each source polynomial with the target whose coefficients have absolute value <=1. Crucially this bound is independent of the target exponent. Because the source partitions are distinct, L_A+L_B<=2e-1, hence M<=4e.

If p>M and F(p)=0, then F is the zero polynomial. Indeed a nonzero leading term at degree m has absolute value at least p^m, but the total lower-term magnitude is at most M*(p^m-1)/(p-1)<=p^m-1. Thus numerical equality at any such prime forces polynomial identity, and in particular equality at a single representative prime p0>4N for all source exponents e<=N. An all-exponent rigidity check for every source pair at p0 therefore establishes rigidity at every p>4N and for every small-prime source pair with p>M. The remaining small-prime cases are precisely p<=M. Ordering the source pair by value at p0 is harmless, since both ratios may be reciprocated simultaneously.

This reduces a uniform-in-p, unbounded-in-f theorem to finitely many exact all-exponent fixed-ratio checks for each N, without any conjectural prime or target exponent bound.

## 4. Executed finite certificate at N=16

There are sum_{e=2}^{16} binom(partitions(e),2)=62,248 distinct unordered source pairs (orient each by its order sum). Choose p0=67. Required source-pair cases after the M filter are:

| p | cases | result |
|---:|---:|---|
| 2 | 62248 | unique |
| 3 | 62248 | unique |
| 5 | 62248 | unique |
| 7 | 62248 | unique |
| 11 | 61921 | unique |
| 13 | 61031 | unique |
| 17 | 55723 | unique |
| 19 | 50906 | unique |
| 23 | 38173 | unique |
| 29 | 19318 | unique |
| 31 | 14543 | unique |
| 37 | 5242 | unique |
| 41 | 2297 | unique |
| 43 | 1453 | unique |
| 47 | 524 | unique |
| 53 | 86 | unique |
| 59 | 9 | unique |
| 61 | 3 | unique |
| 67 (representative) | 62248 | unique |
| **Total** | **622469** | **all unique** |

The initial full audits p=2,3,5,7 used the all-prime script; at p=2 e<=15 it completed 35,683 cases and 47 nonterminal repeated orbits. The remaining e=16 source pairs were split by sorted partition index into [0,135), [135,200), [200,231), with counts 9,045, 10,855, 6,665. All passed, zero terminal cycles. The other primes used the uniform driver with the M filter and exact assertions. No probability, floating-point comparison or unbounded search assumption enters the certificate. The direct exact-order count formula is used to generate source values and independently reconstruct all accepted terminal types.

Reproduce from the problem directory with the standard library only:

    python3 sims/psi_uniform_rigidity_agent20.py 16 67
    python3 sims/psi_uniform_rigidity_agent20.py 16 2 --e1 15
    python3 sims/psi_uniform_rigidity_agent20.py 16 2 --e0 16 --lo 0 --hi 135
    python3 sims/psi_uniform_rigidity_agent20.py 16 2 --e0 16 --lo 135 --hi 200
    python3 sims/psi_uniform_rigidity_agent20.py 16 2 --e0 16 --lo 200 --hi 231
    for p in 3 5 7 11 13 17 19 23 29 31 37 41 43 47 53 59 61; do python3 sims/psi_uniform_rigidity_agent20.py 16 "$p"; done

The exact files are [canonical carry parser](../sims/psi_canonical_ratio_agent20.py), [all-prime rank refinement](../sims/psi_allprime_ratio_agent20.py), [uniform driver](../sims/psi_uniform_rigidity_agent20.py). Their blobs at execution are respectively aab31459becf6995cdb1a993f92f38db45b0ee14, 673103b0f370f436f33c76aeb37dfb8819131bdd, 0b1d07bd8f527917d462c0ceb3539cb9731e2595.

The original fixed three-ratio result is now a special case, since their source exponents are 16,8,2. General fixed-ratio injectivity for source exponents above 16 and global primitive uniqueness remain open. The large-prime identity reduction makes every fixed source-exponent frontier decidable by a finite collection of exact unbounded-exponent inverse checks; an analytic proof of polynomial-ratio injectivity or a general uniqueness argument would be a further advance. No additional original problem is counted.

## 5. Partial next frontier: source exponent 17

After completing the uniform two-prime exclusion through exponent 12, I extended the local rigidity audit to source e=17 at representative prime 71 and small primes 2,3,5,7,11,13. Every one of the following 307,341 exact source-pair cases was unique among all target exponents, with no terminal variable cycles.

| p | cases | result |
|---:|---:|---|
| 2 | 43956 | unique |
| 3 | 43956 | unique |
| 5 | 43956 | unique |
| 7 | 43956 | unique |
| 11 | 43896 | unique |
| 13 | 43665 | unique |
| 71 | 43956 | unique |

There are 297 partitions of 17 and 43956 pairs. At 11 and 13 the M filter skips precisely the cases already implied by the representative-prime proof. The p=2 run was split by indices [0,180) and [180,297) with 16110 and 27846 pairs; three nonterminal repeated orbits, no terminal variable cycles. The representative 71 covers every source pair at every p>M, in particular all primes p>68. Thus source e=17 rigidity is established at p=2,3,5,7,11,13 and all p>M, with arbitrary target exponent. **Not yet uniform at e=17:** exceptional primes 17 through 67 with p<=M remain to be audited. The full all-prime theorem remains e<=16.

Replay using the same exact uniform driver:

    python3 sims/psi_uniform_rigidity_agent20.py 17 2 --e0 17 --lo 0 --hi 180
    python3 sims/psi_uniform_rigidity_agent20.py 17 2 --e0 17 --lo 180 --hi 297
    for p in 3 5 7 11 13 71; do python3 sims/psi_uniform_rigidity_agent20.py 17 "$p" --e0 17; done

No new original-problem count. Independent review and publication priority pending.
