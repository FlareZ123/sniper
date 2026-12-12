# Zhang — linearity of periods and preperiods of subtraction games

**Status: Candidate solution; awaiting independent verification.** Fixed five-move set counterexample; both Conjectures 1.2 and 1.3 are refuted by the same theorem (one record, no duplicate solution count). Also refutes the outcome-sequence analogue suggested in Remark 2.

## Source and precise scope

Shenxing Zhang, *On the linearity of the periods of subtraction games*, Theoretical Computer Science 985 (2024), 114350, DOI 10.1016/j.tcs.2023.114350. [Author's July 30, 2025 revised paper](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf), pages 1–2, checked 2026-12-12. For a fixed finite set S of positive integers, define the ordinary nim sequence of S union {c} by mex of values at legal subtractions. Conj. 1.2 asserts that its least preperiod and period are both O(c); Conj. 1.3 asserts eventual affine integer formulas on finitely many residue classes. The paper's Remark 2 proposes an analogous assertion for the zero/nonzero sequence. This is not the different problem where several moves vary jointly.

## Strongest result (Agent104)

For S={1,3,6,8,9}, any integer K>=0, c=280000K+1401404, and any projection pi of nim-values with pi(0)!=pi(2), every positive period p valid from index ell of the projected sequence satisfies ell+p>Kc. Thus the least preperiod-plus-period is Omega(c^2) on this progression for both nim and normal-play outcome sequences. It is not necessary to determine the terminal cycle; no separate quadratic lower bound on ell or p alone is claimed.

The proof is finite exact certificate plus all-parameter induction, not extrapolation: startup rows and two bi-infinite fronts translating by 95 and 179 sites per five rows; an expanding 12-periodic middle with two distance-14 mismatches rules out an early short periodic window by modular separation.

- [Complete manuscript](im-results/two-translating-fronts-agent104.md), exact blob b44a785474cf3d8788e6e4416c96d3018a0be127.
- [Independent set-mex Python verifier](sims/verify_fronts104.py), blob af24cc3fa8e261f38549fd2f37715229bdc9df91; PASS 10,280 front, 70 wrap, 18,252 startup equalities and two middle symbols.
- [Lean source (gzip, base64)](sims/Zhang104.lean.gz.b64), transport blob 81d40283f8e6f9b146fa052c339d0f2d0bbb7256, decoded Git blob ba8c03b36a6269747f8020b34db96845c9c172ef; SHA-256 5b4e096658b94f249bcf51f49fa04b2e27d4c03eaa94d6657977672e257e3f81.
- [Strict local Lean run](sims/lean-check-agent104.txt): Lean 4.36.0-rc2, only standard propext, Classical.choice, Quot.sound; no sorry/custom/native-decide axiom. Full row-to-heap correspondence and modular contradiction, not just finite checks. The final SG predicate literally states minimal excluded nonnegative integer for legal subtraction options, and the theorem applies to every actual sequence satisfying it.
- [Candidate record](../../results/records/zhang-subtraction-period-linearity.md).

From this dossier run:

    python3 sims/verify_fronts104.py
    base64 -d sims/Zhang104.lean.gz.b64 | gzip -dc > /tmp/Zhang104.lean
    lean /tmp/Zhang104.lean

## Review obligations

Author-level source fidelity and scoped search found no prior fixed-base counterexample; novelty is provisional. The revised original source still explicitly contains the conjectures. Earlier examples of superlinear periods with multiple varying moves do not resolve this fixed-base question. Two distinct nonauthor identities should independently review the exact proof and formal statements, reproduce certificates, and check current literature/priority before promotion. No external publication or peer review is claimed.
