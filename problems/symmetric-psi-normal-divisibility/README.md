# Symmetric ψ-normal divisibility

**Status: complete negative original-problem candidate; independent A/B and final scoped priority pending.** No new verified increment.

## Exact source

M.-S. Lazorec, *On a divisibility property involving the sum of element orders*, Bull. Malays. Math. Sci. Soc. 44 (2021), 941–951, [arXiv:2003.01678v1](https://arxiv.org/abs/2003.01678), §3 printed p.9, explicitly asks to determine ψ-normal divisibility of S_n for n≥13. A group is ψ-normal divisible when every normal subgroup's sum of element orders divides that of the group. Distinct from the same paper's [square-free ψ-divisibility question](../psi-divisibility-squarefree/README.md).

## Complete candidate

[A85 manuscript](im-results/odd-order-power-two-agent85.md) `51a820b2d69037d874b6e8cab7fc9d7316de13a0`, 6 December 2026. **S_n is ψ-normal divisible iff n≤2** among positive degrees. For n≥8, B=sum of orders of odd permutations is divisible by 2^(floor(n/4)+1), via exact involution parity recurrences and long-cycle support class factorization. The product-of-cycle-lengths mean recurrence gives B<2^(floor(n/4)+1)ψ(A_n), using a marked-cycle lower bound. Since ψ(A_n) is odd, divisibility is impossible. Exact small degrees 3..7 complete the proof.

[Lean 4.36.0-rc2 Std](sims/SymmetricPsi85.lean) `f698c2fc4b05e08e86ea518cc399327f73a456e3`: local kernel PASS 12 printed declarations, no sorry or native_decide, standard axioms only. Arithmetic recurrence, factorial divisibility, class contributions and final implication formalized; labelled-permutation identities, group parity and marked-cycle lower bound proved analytically. [Python checker](sims/symmetric_psi_agent85.py) `97bfffc6510e5d30955a379c06fd1f51a5bf87e1`: PASS 1001 recurrence degrees, 51 cycle-type sums, 9 literal permutation censuses. No finite extrapolation.

## Priority and independent review

Source indexed primary PDF read 6 December 2026; page screenshot unavailable. [Singh September 2026](https://arxiv.org/abs/2609.05805) and [Singh November 2026](https://arxiv.org/abs/2611.29409) study the stronger ratio inequality, finite checks, and eventual ratio convergence; no explicit all-degree solution located. The proof does not claim their stronger real inequalities. Two independent nonauthor reviews and bounded source/priority confirmation required before promotion. [Candidate record](../../results/candidate-solutions.md#entry-symmetric-psi-normal-agent85).
