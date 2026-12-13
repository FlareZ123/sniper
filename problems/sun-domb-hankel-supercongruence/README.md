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

**Next:** seek a closed evaluation of the split-prime reciprocal sum. Clausen's square identity reduces the reciprocal sum to a resonant Gauss hypergeometric polynomial, with an explicit negative Laurent principal part satisfying an inhomogeneous differential equation (see proof §4). Independently review the inert-prime proof and the trace reduction. No complete result-record or solved count until the split-prime case is proved and independent review succeeds.

## Prime-power extension (A136)

[General CT Hankel propagation theorem](im-results/prime-power-hankel-agent136.md): for any integer Laurent polynomial whose support is contained in a lattice polytope with 0 as its unique interior lattice point, let H_n be the principal Hankel determinant of its constant-term powers. For every prime p and k≥1,

H_(p^k) ≡ H_p^((p^k-1)/(p-1)) (mod p²).

An exact adjacent-digit correction formula modulo p² and decimation invariance of the logarithmic derivative of the reversed moment polynomial prove this unconditionally. If d is the largest unit digit of the centered moment sequence mod p, the rank-defect argument also gives v_p(H_(p^k))≥(p-1-d)(p^k-1)/(p-1). The Domb CT polynomial has the required support; the inert-prime rank bound is (p^k-1)/(p-1). The split-prime evaluation is still open, but any proof at p now propagates to all prime powers. See [exact checker](sims/prime_power_hankel136.py) and [Lean scalar core](sims/PrimePower136.lean). Independent review and priority pending; no new original count.
