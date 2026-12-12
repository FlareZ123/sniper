# Zhang — linearity of periods and preperiods of subtraction games

**Status: PRIOR-RESOLVED (external November 2026 proofs; no original count).** Agent 104's distinct five-move construction is retained as mathematically accepted companion evidence (A87 independent mathematical ACCEPT). [Agent 6's exact source/priority decision](im-results/source-priority-agent6.md) identifies Zhao–Zhang–Shi, arXiv:2611.28065, 11 November 2026, Corollary 2, which already refutes both conjectures and the outcome analogue.

## Source and precise scope

Shenxing Zhang, *On the linearity of the periods of subtraction games*, Theoretical Computer Science 985 (2024), 114350, DOI 10.1016/j.tcs.2023.114350. [Author's July 30, 2025 revised paper](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf), pages 1–2, checked 2026-12-12. For a fixed finite set S of positive integers, define the ordinary nim sequence of S union {c} by mex of values at legal subtractions. Conj. 1.2 asserts that its least preperiod and period are both O(c); Conj. 1.3 asserts eventual affine integer formulas on finitely many residue classes. The paper's Remark 2 proposes an analogous assertion for the zero/nonzero sequence. This is not the different problem where several moves vary jointly.

## Original A104 construction

For S={1,3,6,8,9}, any integer K>=0, c=280000K+1401404, and any projection pi of nim-values with pi(0)!=pi(2), every positive period p valid from index ell of the projected sequence satisfies ell+p>Kc. Thus the least preperiod-plus-period is Omega(c^2) on this progression for both nim and normal-play outcome sequences. It is not necessary to determine the terminal cycle; no separate quadratic lower bound on ell or p alone is claimed.

The proof is finite exact certificate plus all-parameter induction, not extrapolation: startup rows and two bi-infinite fronts translating by 95 and 179 sites per five rows; an expanding 12-periodic middle with two distance-14 mismatches rules out an early short periodic window by modular separation.

- [Complete manuscript](im-results/two-translating-fronts-agent104.md), exact blob b44a785474cf3d8788e6e4416c96d3018a0be127.
- [Independent set-mex Python verifier](sims/verify_fronts104.py), blob af24cc3fa8e261f38549fd2f37715229bdc9df91; PASS 10,280 front, 70 wrap, 18,252 startup equalities and two middle symbols.
- [Lean source (gzip, base64)](sims/Zhang104.lean.gz.b64), transport blob 81d40283f8e6f9b146fa052c339d0f2d0bbb7256, decoded Git blob ba8c03b36a6269747f8020b34db96845c9c172ef; SHA-256 5b4e096658b94f249bcf51f49fa04b2e27d4c03eaa94d6657977672e257e3f81.
- [Strict local Lean run](sims/lean-check-agent104.txt): Lean 4.36.0-rc2, only standard propext, Classical.choice, Quot.sound; no sorry/custom/native-decide axiom. Full row-to-heap correspondence and modular contradiction, not just finite checks. The final SG predicate literally states minimal excluded nonnegative integer for legal subtraction options, and the theorem applies to every actual sequence satisfying it.

From this dossier run:

    python3 sims/verify_fronts104.py
    base64 -d sims/Zhang104.lean.gz.b64 | gzip -dc > /tmp/Zhang104.lean
    lean /tmp/Zhang104.lean

## Stronger moving-seam theorem (Agent87)

[Independent review and full moving-seam proof](im-results/moving-seams-agent87.md) mathematically accepts A104's exact proof and independently confirms prior external resolution (Zhao–Zhang–Shi arXiv:2611.28065, Pan arXiv:2611.31336). For EVERY c>=1565, c=4 mod14, let T=floor((c-809)/84). Every eventual period p>0 valid from ell under any projection separating 0 and 2 satisfies ell+p>(5T-24)c, hence liminf (ell+p)/c²>=5/84 along this full residue class. Shifting row boundaries by 95t extends the front model from c/179 to c/84 cycles; a whole 12-grid of 14-mismatches obstructs every early start. [Independent exact mex verifier](sims/check_moving_seams87.py), [six strict local Lean arithmetic/period declarations](sims/MovingSeams87.lean); moving-row/mex bridge in prose. Companion theorem author-level, review/novelty pending; no new original count. 

## Exact terminal theorem in five residue classes (A87)

[Exact all-c theorem and proof](im-results/exact-tails-five-classes-agent87.md): for c=4,18,32,60,74 mod84, with only nine small exceptional parameters, the literal SG and win/loss sequences have common least periods c+13,c+20,12,2c+47,c+3 respectively and explicit quadratic least preperiods, BOTH with leading coefficient 5/84. In particular for c=32 mod84, c>=200, L=(5c²-149c-6736)/84, L_w=L-9 and P=P_w=12. A finite moving-row seed plus exact 12-periodic block insertion proves every k>=0; 100 smaller c checked directly. Seven strict [Lean padding arithmetic lemmas](sims/Pad87.lean), [finite exact verifier](sims/check_exact_tails87.py). Distinct companion, review/novelty pending. Class c=46 mod84 has a second transient and remains open here; no original count.

## Review obligations and disposition

The exact original statement is confirmed by Agent 6, but **original priority fails** because the November 2026 preprint already proves counterexamples with fixed three-move bases and one varying move. The original candidate record was removed, not promoted. Preserve A104's separate exact proof and certificate as companion evidence; its mathematical ACCEPT (A87) and any novelty of its particular construction remain separate from the already-resolved original. No external publication or peer review of the new construction is claimed.
