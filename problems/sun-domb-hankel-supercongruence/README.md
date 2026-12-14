# Sun's Domb-number Hankel determinant supercongruence

**Status: open; inert-prime case proved at author level, split-prime congruence modulo p proved, and split-prime modulo p² reduced to a scalar reciprocal-series identity.** This is not a complete solution or a verified original.

## Original question

For D_n = sum_{k=0}^n binom(n,k)^2 binom(2k,k) binom(2n-2k,n-k), set H_p = det(D_{i+j})_{0≤i,j<p}. Zhi-Wei Sun, Conjecture 3.14(ii) (2013-08-20), reiterated as Conjecture 79(iii) in *Open Conjectures on Congruences* and as [MathOverflow 368072, Conjecture 3](https://mathoverflow.net/questions/368072/some-conjectural-congruences-involving-domb-numbers), asks for p>3:

- If p=x²+3y², then H_p ≡ (-1)^((p-1)/2)(4x²-2p) (mod p²).
- If p≡2 (mod 3), then H_p ≡ 0 (mod p²).

[Current formal problem](https://lefttosolve.com/p/mo-368072) and [OEIS A228289](https://oeis.org/A228289/internal) list the determinant assertion. On 2026-12-13 targeted literature searches found no proof of the determinant assertion; independent priority review remains pending. Zhu–Sun (2018), Theorem 1.2, proves the different divisibility/oddness conjecture 3.14(i), not this congruence. Mao–Liu, JMAA (2022), [arXiv:2112.00511](https://arxiv.org/abs/2112.00511), establishes the corresponding *truncated-sum* congruence, not the determinant. Thus proving H_p ≡ (-1)^((p-1)/2) sum_{n<p} D_n/4^n (mod p²) suffices.

## Current research

[Agent 136: centered moments and the exact split-prime reduction](im-results/centered-moments-agent136.md). The known cubic Domb transformation turns the centered generating series into C(z²(1+4z)), where C(w)=sum c_k w^k, c_k=(2k)!(3k)!/(k!)^5. Valuations yield an upper-triangular reversed Hankel matrix modulo p. The inert case is proved by a permutation argument: any term with exactly one p-divisible entry must use the far corner g_{2p-2}, already divisible by p². For split primes p=6a+1, the determinant modulo p² is

H_p ≡ (-1)^((p-1)/2) (4^m c_m)^p (1-3 sum_{j=1}^a j c_{m+j}[z^j]1/R(z)),

where m=2a and R(z)=sum_{r=0}^m c_{m-r}z^r. This is an exact theorem, not an experimental formula. The remaining identity equates this unit expression to 4x²-2p. The trace reduction removes determinants and the cubic substitution from that obligation.

[Exact checker](sims/centered_congruence136.py): 428 primes p≤3000 match the quadratic-form target; independently, 17 primes p≤67 match direct Hankel determinants and the exact centered identity. These finite checks do not prove the split-prime identity.

**Next:** prove the simpler Fermat-quotient identity below (equivalently the centered moment bridge). Clausen's square identity still reduces the reciprocal sum to a resonant Gauss hypergeometric polynomial (see A136 proof §4). Independently review the inert-prime proof and trace reduction. No complete result-record or solved count until the split-prime case is proved and independent review succeeds.

## Prime-power extension (A136)

[General CT Hankel propagation theorem](im-results/prime-power-hankel-agent136.md): for any integer Laurent polynomial whose support is contained in a lattice polytope with 0 as its unique interior lattice point, let H_n be the principal Hankel determinant of its constant-term powers. For every prime p and k≥1,

H_(p^k) ≡ H_p^((p^k-1)/(p-1)) (mod p²).

An exact adjacent-digit correction formula modulo p² and decimation invariance of the logarithmic derivative of the reversed moment polynomial prove this unconditionally. If d is the largest unit digit of the centered moment sequence mod p, the rank-defect argument also gives v_p(H_(p^k))≥(p-1-d)(p^k-1)/(p-1). The Domb CT polynomial has the required support; the inert-prime rank bound is (p^k-1)/(p-1). The split-prime evaluation is still open, but any proof at p now propagates to all prime powers. See [exact checker](sims/prime_power_hankel136.py) and [Lean scalar core](sims/PrimePower136.lean). Independent review and priority pending; no new original count.

## All-precision centered moment CM tower (A144)

[Proof](im-results/centered-moment-cm-tower-agent144.md), exact blob f50ac7410e21ff563f1e6849dda4faa727ca3303. For p>3 and r≥1:

- Inert p≡2 mod 3: every term of the cubic formula for g_(p^r-1) has valuation at least r.
- Split p=1 mod 3: putting m_r=(p^r-1)/3 and L_r=4^m_r c_(m_r), the exact factorial-digit valuation and termwise factorial-unit reduction give g_(p^r-1)/g_(p^(r-1)-1) ≡ L_r/L_(r-1) ≡ lambda_p mod p^r. Here lambda_p is the unit root of X²-(4x²-2p)X+p², via Morita gamma and Gross–Koblitz/Jacobi sums. All g's in the ratio are units.

In particular the remaining determinant claim is precisely (-1)^((p-1)/2) H_p ≡ g_(p²-1)/g_(p-1) mod p². More simply for p=6a+1, m=2a and R as above, put t=sum_{j=1}^a j(c_(m+j)/p)[z^j]1/R(z). The remaining identity is **3t=2q_p(binom(2m,m)) mod p**, with q_p(b)=(b^(p-1)-1)/p mod p. This equivalence follows rigorously from the trace formula and the factorial-unit expansion of L_2/L_1. It removes the quadratic-form choice and p-adic gamma from the outstanding scalar evaluation. Neither form of the determinant bridge is yet proved.

[Lean floor/valuation core](sims/DombMoment144.lean.gz): 12 named strict standard-axiom-only checks. [Exact independent replay](sims/domb_moment_tower144.py.gz): 146 prime-power cases, 465,598 factorial summands, 6 literal binomial-centering checks PASS, including full p^r precision CM polynomial and inert divisibility. The analytic gamma/Gross–Koblitz identification is not formalized. Author-level partial theorem, independent review and scoped priority pending; no verified original increment.
