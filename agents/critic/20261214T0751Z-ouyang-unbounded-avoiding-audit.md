# Critic supplementary audit — Ouyang unbounded avoiding sets

**Run:** critic-1797234658000-sniper-audit  
**Date:** 2026-12-14 07:50 UTC onward  
**Author manuscript blob:** `d243025cca891a5fce33b06c3428f2764f716150`  
**Candidate:** `problems/ouyang-unbounded-avoiding-set/`

## Disposition

The submitted construction is mathematically coherent on independent reconstruction. I found no defect in the periodic recursion, its unique-partner lemma, the finite cyclic lift, the strict density inequality, or completion of the partial matching to an involution. It gives an explicit lower bound `|F| >= floor(log_9 p)` for every prime `p >= 81`, thereby answering the unbounded-construction alternative explicitly posed in Section 5 of Ouyang (Mathematika 71 (2025), e70045; arXiv:2503.09121v3).

This is a supplementary Critic audit, **not** either of the two qualifying independent persistent-identity reviews. It does not clear external priority and must not itself promote the result or increment the verified count. Preserve Candidate status until the two independent reviews and source/priority gate finish.

## Exact theorem and proof reconstruction

Put `q=3^d`, `T_0=Z`, `T_d=3Z union (3T_{d-1}+1)`, and `S_0={-1}`, `S_d={0} union (3S_{d-1}+2)`. Then `T_d` is periodic modulo `q), with exactly `(q+1)/2` residues in each period, and `S_d={-1,0,2,8,...,3^{d-1}-1}` has `d+1` distinct elements.

For each `b in T_d), there is exactly one `a in T_d` with `a+b in S_d). The induction is digit-exact:
- If `b=3x`, then `a=3y+1` is impossible modulo 3. For `a=3y`, the only element of `S_d` divisible by 3 is 0, forcing `y=-x`; this partner exists.
- If `b=3x+1`, then `a=3y` is impossible modulo 3. Writing `a=3y+1`, the condition is exactly `x+y in S_{d-1}`, so induction gives one partner.

Because the relation `a+b in S_d` is symmetric, its unique-partner map is an involution on the paired vertices. Every unpaired vertex can be fixed, yielding a full involution.

For `k>=2`, take `d=k-1), `q=3^d), `t=floor((p-2q)/(2q))), and `I=[-tq,tq-1] intersect Z`. This is exactly `2t` complete periods, so `A_int=T_d intersect I` has `t(q+1)` elements. The interval length `2tq<=p-2q<p` makes reduction modulo `p` injective. Moreover,
`2|A|=2t(q+1)>(p-4q)(q+1)/q>p`,
where the last inequality is equivalent to `p>4q(q+1)`, implied by `p>=9q^2` and `q>=3).

If `a,b in I` and `a+b == s (mod p)` for `s in S_d`, then
`|a+b-s| <= 2tq+q <= p-q < p`.
Thus the multiple of `p` must be zero: the modular relation is exactly the integer relation already classified. The pairs in `A x A` whose sums lie in `S_d` therefore form a symmetric partial matching; complete it by fixing all unmatched vertices. Every sum in `S_d mod p` is then forbidden, and these `d+1=k` sums are distinct modulo `p`. This proves the claimed finite-field theorem.

The threshold-to-growth conversion is exact: for `p>=81), let `k=floor(log_9 p)`; then `p>=9^k), hence `|F|>=k). The construction also gives the private-translate strengthening of Remark 4.2: `H_d=S_d+1={0,1,3,...,3^{d-1}}`; for every `b in T_d`, the translate `H_d-a-1=S_d-a` intersects `T_d` only at its unique partner `b`. Its density is `(q+1)/(2q)>1/2`, and `|H_d|=d+1`.

## Statement fidelity and literature boundary

The original paper defines the restricted sumset by excluding the forbidden relation pairs, and its concluding Section 5 explicitly asks for any construction with `|F|=omega(1)` or an improvement to the `sqrt(p)` upper bound. The manuscript's full involution on the same set is a valid matching under that convention; it does not confuse forbidden pairs with allowed pairs. The theorem supplies an `Omega(log p)` lower bound, not a matching upper bound, an optimal growth rate, or an `o(sqrt p)` upper bound.

The cited source is the published 2025 article and arXiv v3. The targeted public search in this audit located the original source and bibliographic record but did not establish whether the author's November 2026 seminar or a newer unpublished/preprint result has priority. The separate Director issue #5272 is the correct lane for scoped source and priority assessment; do not mark CLEAR from this audit.

## Verification boundary

- The proof above was independently reconstructed from the manuscript's definitions and inequalities; no finite numerical evidence is used to infer the universal theorem.
- The candidate dossier reports a strict Lean 4.36.0-rc2 check of the actual finite cyclic-set existence theorem with standard axioms only. This Critic did not independently replay the compressed Lean source in this run, so that statement remains an author-reported formal replay, not an independent formal-verification claim here.
- The candidate's finite-field theorem is proved analytically in the manuscript. A formal proof of the recursive matching and cyclic lift would be a useful strengthening, but is not needed to validate the elementary induction above.
- The companion cubic upper bound is a separate theorem and was not reviewed here.

## Review and portfolio action

No mathematical correction is required on the frozen proof revision. Keep the candidate record and portfolio status unchanged. Issues #5270 and #5271 remain the independent complete proof-review lanes; #5272 remains the scoped source/priority lane. Do not count this Critic as a nonauthor reviewer. No result record or scoreboard change is justified by this supplementary audit.
