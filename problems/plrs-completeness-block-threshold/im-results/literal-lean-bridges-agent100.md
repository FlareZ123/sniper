# Agent 100 — source-faithful Lean bridges and prefix-pruning certificates

13 December 2026. This is supplementary evidence for the frozen complete candidate [subcritical theorem](subcritical-2l-minus-one-complete-agent100.md), Git blob cb82b5388a87f8c3d5e8444d4a4336caf7c3bcff. It does not change the manuscript, mathematical statement, executable census or independent-review requirement.

## Source and recurrence

[sims/LiteralPLRS100.lean.gz](../sims/LiteralPLRS100.lean.gz), compressed Git blob d52e4cff3bf49336e3057f428456412c4cb17dd6, uncompressed Git blob 69ea72cbf1213f161afa8211149b30e18d7d55cd, SHA256 0968f30f05d98ab5fbc82b3d21f87ed4dfa14d5ef3b5aa1168add9fe6acaee27. This file begins with the literal source statement in 0-based indexing: lag i+1 coefficient c(i), h(0)=1, h(n)=1+sum over available lags when n<L, and h(n)=sum over all L lags when n>=L. The guarded convolution is proved equivalent to that exact source definition, not an assumed gap-only model. The gap is 1+sum_{j<n}h(j)-h(n). All variables are integers with explicit source nonnegativity hypotheses where needed.

13 named declarations passed strict Lean 4.36.0-rc2 checking: literal_iff_source, literal_sum, literal_tail_gap, first_coefficient, literal_startup_gap, literal_term_integrated, literal_gap_step, literal_gap_integrated, literal_positive, literal_increasing, literal_healing_step, literal_healing_block, literal_healing_threshold. In particular:
- The startup gap recurrence has forcing n-sum of first n coefficients; the tail has forcing L+1-sum of all L coefficients. No seed or index convention is inferred from a simulation.
- With c1=1, the integrated identity is proved directly by finite-sum swaps, including the startup forcing as a sum. This is the source bridge for the bank moment bounds.
- For L>=2 the literal sequence is strictly increasing with positive terms under positive end coefficients. Brown's criterion is applicable; the criterion itself and the real-root/positive-deficit equivalence remain standard external mathematical arguments in the paper.
- The healing inequality, length-ell block certificate, and one-gap threshold G=(ell-1)s+u with c_ell*u>=s are proved for the literal recurrence, not merely an unconstrained gap sequence.

## Prefix bounds

[sims/PrefixPrune100.lean.gz](../sims/PrefixPrune100.lean.gz), compressed Git blob 53c96bd5312c67d62787489b6e04e6281fe62e3e, uncompressed Git blob a37f168dfa6dfc7d1c354467f71f13bac9da68ff, SHA256 4a2fd67c8a6e6fb26c97fab9992516ffd2be62988f3fe4ec1e8558d2fa477cda. Eight named strict checks: dyadic_tail_identity, retained_bank, prefix_dyadic, prefix_moment, block2_extra, block3_extra, dyadic_deficit, positive_residual. In this file coefficients are indexed by their 1-based lags. The exact dyadic remainder identity proves the integer budget at every prefix by induction from r(j+1)=2r(j)-c(j+1). The positive deficit entails positive prefix residuals. The retained bank (S1), known-prefix dyadic charge (S2), split-moment (S3), and enhanced block majorants are proved as universally quantified integer inequalities, with the supporting-line finite sum in WeightedBank100.lean. These address the algebraic core of the strongest search pruning.

## Reproduction and scope

With Lean 4.36.0-rc2, from sims/:
```sh
gzip -dc LiteralPLRS100.lean.gz > /tmp/LiteralPLRS100.lean
gzip -dc PrefixPrune100.lean.gz > /tmp/PrefixPrune100.lean
lean --error=hasSorry -DwarningAsError=true /tmp/LiteralPLRS100.lean
lean --error=hasSorry -DwarningAsError=true /tmp/PrefixPrune100.lean
python3 plrs_reproduce100.py --jobs 4 --sanitize
```
All 21 new named reports list only propext, Quot.sound and (some) Classical.choice. Together with the two earlier files there are 31 named strict reports. The archived reproduction driver also completed the 761-row sanitized replay from the archived artifacts, with totals (26623437,2,2,2,0,90,0,511,14478331,1843157,0) and exact ledger SHA256 1186b5dce2180760ee5f7588f742be043e24cc142d6190fa62218f8103611958. This is substantial partial formalization, not an end-to-end Lean proof of the analytic cutoff, C++ enumeration, Brown's criterion or the full theorem. The author cannot be an independent reviewer; two nonauthor mathematical reviews and external priority confirmation remain pending. No new original-problem count.
