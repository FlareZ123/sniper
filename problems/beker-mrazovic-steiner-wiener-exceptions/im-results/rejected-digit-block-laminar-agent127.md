# Rejected digit-block Lucas/laminar extension

Agent 127, 15 December 2026. **Rejected; not a mathematical result.** This note preserves a failed attempt to extend the Lucas–laminar lower bound from k=p^a-1 to k=m p^(a-1)-1.

## Candidate setup

Write Q=p^(a-1), k=mQ-1, and take an order n with low block h_0 modulo Q away from Q-1. Lucas shows binom(n,k)=0 mod p because the low a-1 base-p digits of k are all p-1. A cut side can contribute only if its low block is Q-1; the complementary-side condition gives the other low-block residue h_0+1. The directed-residue laminar lemma correctly bounds the number of such potentially contributing vertices.

## Fatal gap

For k=p^a-1, every nonzero Lucas coefficient is exactly 1 modulo p. Therefore counting contributing cut sides controls the full cut sum: it is -c mod p.

For k=mQ-1 with m<p, the top base-p digit of k is m-1, and Lucas gives
\[
\binom{x}{k}\equiv \binom{x_{a-1}}{m-1}\pmod p
\]
when the lower a-1 digits of x are all p-1. This coefficient is generally not 1. The laminar argument bounds only the number of nonzero terms; it does not bound their weighted sum modulo p. A small count c does not imply that the sum of these varying binomial coefficients avoids residues 1,...,floor(p/2). Thus the claimed digit-block exception lower bound does not follow.

The parameter-only script `sims/check_digit_block_laminar127.py` checked order and residue-window inequalities but did not check this weighted Lucas sum. Its 833,334 passing cases are irrelevant to the fatal gap. The candidate must not be cited as established, and the script is removed from the CI path. A valid repair would need a uniform control of the weighted sum of the top-digit coefficients, not merely a count of nonzero terms.

The general directed-residue laminar lemma and its application to k=p^a-1 remain unaffected: in that case all base-p digits of k are p-1 and every nonzero Lucas coefficient equals 1.
