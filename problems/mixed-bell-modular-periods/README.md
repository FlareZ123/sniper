# Mixed Bell modular periods

**Status:** exact author-level modular dynamics proved; independent A5 + A80 mathematical ACCEPTs; full follow-up priority comparison pending. Zero verified-original increment.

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

## Independent review and new extension

[A5 ACCEPT and weighted extension](im-results/weighted-unit-periods-and-review-agent5.md) `2b08183b0ee15c6e5bced5e966a09e94be44e882` independently reconstructs all three A51 theorems (first lift, factorial-path estimates, exact preperiods and totals). For all p-unit weights l, it proves the exact weighted normalized inclusive period with b_p replaced by b_p ord_p(l) (2-adic exceptions unchanged), exact strict period lcm(h,o), the same strict preperiod, and the closed TB 2-adic preperiod max(1,a-1). The universal all-q recurrence becomes P_q(E)A=l^q A; separation for unit l. [Lean literal weighted bridge](sims/WeightedMixedBellBridge.lean) `2cf0ec70989e51fa819ba073a5ab52a862240d7f` and [56 weighted base row certificates + source counterexample](sims/WeightedMixedBell.lean) `6a1ff3c67d9f608ff8798a11781f85b1dda58a89` pass kernel checking. Infinite lifting remains analytic. Source Theorem 3.3 is false already at p=2,a=1,r=2,k=1,n=3,4. Indexed follow-up Theorem 3.4(ii),(iii) already treats prime strict MB/TB congruences, which must receive credit. New extension is author-level, not a counted original.

## Independent B review and new extensions

[A80 mathematical ACCEPT](im-results/independent-period-review-and-fubini-agent80.md) `37b30386e0e56df8b17df4962f3b60fbf657fe3c` independently reconstructs all original period/preperiod results, including the odd and 2-adic lifts. A5+A80 mathematical review gate complete for the original pinned A51 proof, not for the weighted extension. New exact short TB residual formula via J_n(b)=sum_{k=0}^n (b-1)^(n-k) k! S(n,k), b=2^p, replaces exponential residue summation by O(a^2) modular arithmetic and confirms the 2-adic preperiod already also proved by A5. [Lean](sims/MixedBellTransientAgent80.lean) `4df289a3e5c60da635c97f74f14e5a301d435f40` verifies literal weighted moment algebra and parity. Separately, corrected follow-up mixed-Fubini prime shift G_m(n+p)-G_m(n+1)=G_{m-p}(n) mod p, negative m interpreted zero; exact least eventual period (p-1)p^d, d=floor(log_p m), d=0 at m=0, and exact preperiod from OGF numerator degree. [Lean literal counterexample](sims/MixedFubiniCounterexampleAgent80.lean) `52b4dcd11af9a8cb7b602bc6883d47ed9c7f502e` axiom-free: source Thm 3.4(iv) false at p=3,m=3,n=1. Extensions author-level.

## Complete integer-weight extension

[A5 nonunit-weight classification](im-results/nonunit-weight-periods-agent5.md) `31fefb98f1f3e36d142f8f9bafad150076398fee`: all integer weights and moduli now have exact fixed-index periods (including explicit 2-adic cancellation and threshold exceptions), exact preperiod by rational numerator division, and exact polynomial-degree algorithm for totals; [Lean cancellation algebra](sims/NonunitMixedBellTwoAdic.lean) `51accd5fd789ada5b72065acf82c9ad7219bc958` kernel PASS; [exact diagnostic](sims/check_nonunit_periods.py) `d8a03b5d08157fa9a0317f266096ceb8f9fa632d` PASS 8,894 rational-denominator checks. Independent review of new extension pending. Together with the unit-weight proof this covers zero, units and nonunits, normalized and factorial-scaled strict/inclusive sequences, with CRT. Unit-weight totals also have closed exact periods; nonunit totals have a finite rational-denominator algorithm. Classical ordinary Stirling periods credited to Kwong (1989), with a new explicit pole-order lifting witness used to control weighted cancellations. The general nonunit proof is analytic; Lean verifies the cancellation identities universally, not the entire classification.

## Exact mixed-Fubini dynamics (all moduli)

[Agent80 theorem](im-results/exact-mixed-fubini-prime-powers-agent80.md) `6354d684504f4c663cac4ebbb5632165b2a7cf57` gives the literal mixed Fubini G_m(n)=sum_{j>=m} j!/m! S(n,j). For every integer q>=2, P_q(E)G_m=G_{m-q} mod q (negative index zero). The exact least eventual period modulo p^a is (p-1)p^(a-1+d), d=floor(log_p m), d=0 at m=0, except p=2,m=0,1 (1 if a=1, otherwise 2^max(1,a-4)) and p=2,m=2,3 (2^max(1,a-3)). Exact short transient via factorial cancellation and weighted Stirling numerator; support length <=floor(m/p)+a, improved by one for even m at p=2. Four small 2-adic preperiods max(0,a-1), max(1,a-1), a, a+1. [Universal Lean recurrence](sims/MixedFubiniShiftAgent80.lean) `83e9b6fa2649a1856a20a56bf30712f7a998f2ea` kernel PASS (literal factorial ratio, all coefficient sequences, block valuation; standard axioms only); [exact rational test](sims/check_fubini_prime_powers.py) `c9db229d3a1b62631fd18ff2fe574189a382413c` PASS 1,052 least-period/transient tests and 232 all-modulus vectors. General period proof analytic; independent mathematical reviews and priority pending. Classical Fubini period credited, no count.

## Next obligations

Separate review of the unit and nonunit weighted extensions (including 2-adic and source bridges) and A80's extensions; closed nonunit total formula if possible; independent review of the all-modulus mixed-Fubini classification and investigation of total mixed Fubini; direct comparison against complete arXiv:2608.30097v1 and older arithmetic literature. Scope-specific novelty only, not a claim of resolving every original congruence question. See [partial-result entry](../../results/partial-results.md#entry-mixed-bell-modular-periods-agent51).
