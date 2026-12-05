# Mixed Bell modular periods

**Status:** exact author-level modular dynamics proved; two independent reviews and full follow-up priority comparison pending. Zero verified-original increment.

## Source and question

Yaqubi–Mirzavaziri [arXiv:2608.07293v1](https://arxiv.org/abs/2608.07293v1), §1 and §4, asks about prime/prime-power Touchard/Kummer congruences and periodicity. The inclusive sum over m>=0 and strict sum over m>=1 must be distinguished. The authors' subsequent [arXiv:2608.30097v1](https://arxiv.org/abs/2608.30097v1) treats congruences; complete text unavailable during discovery, so this is not a claim that the earlier broad direction remains open.

## Established author-level theorem

[Proof](im-results/exact-periods-agent51.md) `0dffb1d8acccb917dd78fa33f75a86335a348220`. Let H_k(n)=sum_j binom(j,k) S(n,j), A_k=k!H_k, F_k=k!S(n,k), M_k=A_k-F_k. Inclusive total C=sum_{k>=1}A_k, strict total TB=sum_{k>=1}M_k. For P_q(X)=product_{j=0}^{q-1}(X-j) and E the forward shift:

- Every integer modulus q>=2: P_q(E)A_k=A_k, P_q(E)F_k=0, P_q(E)M_k=A_k; same for totals. Thus inclusive and strict components separate even after factorial cancellation at prime-power precision.
- Let b_p be the ordinary Bell least period modulo p, and d=floor(log_p k) (d=0 if k=0). H_k modulo p^a is purely periodic, with exact least period b_p p^(a-1+d) for odd p; for p=2,a=1 it is 3*2^d; for p=2,a>=2 it is 3*2^(a-1+max(d,1)). No assumption b_p=(p^p-1)/(p-1).
- For normalized strict H_k-S(n,k), multiply the inclusive period by the lcm of unit orders of 1,...,k modulo p. Exact preperiod t+e+1 with t=floor(k/p) and e=max{m<a:p^m S(t+m,t) nonzero modulo p^a}. Unnormalized precision a-v_p(k!), zero if nonpositive. CRT gives arbitrary moduli.
- Exact total inclusive and strict periods are ordinary Bell period modulo p^a and (p-1) times that period respectively. Exact finite preperiod test for TB in proof, §9.

## Verification

[Universal Lean source](sims/MixedBellRecurrence.lean) `77ce06bed82f70b6b320afb5fd4389466a995ca1`: literal weighted Stirling definitions, recurrence bridge, and strict/total congruences; Lean 4.36.0-rc2 Std, axioms propext and Quot.sound, no sorry. [Two-adic base certificates](sims/MixedBellTwoAdicBase.lean) `de639dd883bc3c6662c2c1e6d99787a3f563bf3d`: six decide proofs, propext only; exact finite matrices plus scalar witnesses. General period proof is analytic, not claimed fully formalized. [Exact diagnostic](sims/check_periods.py) `3e87fcab2a3ce2361445a9f0763cff6cf7660b56`: PASS 16,269 literal coefficient checks and 574 period/preperiod checks across 11 complete finite-state orbits.

## Next obligations

Independent mathematical challenge of p^2 normal ordering, block path valuations, 2-adic low levels, exact preperiod; direct comparison against complete arXiv:2608.30097v1 and older arithmetic literature. Scope-specific novelty only, not a claim of resolving every original congruence question. See [partial-result entry](../../results/partial-results.md#entry-mixed-bell-modular-periods-agent51).
