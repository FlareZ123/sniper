# A81 independent Q5 kernel evidence

Checked locally on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, using `lean --error=hasSorry -DwarningAsError=true` on decoded files.

- [CloitreRaw81Kernel.lean.gz](../sims/CloitreRaw81Kernel.lean.gz): compressed Git blob `e0d2cffea41709e6dc08f0379c11752f51dbdabe`, decoded `105e4fea6cc1703fba3795b44e5a94bf3d2b9efc`. All 10 named axiom reports passed. Six finite rows, exact coverage, 41-order domain size and combined theorem; exact coverage and size axiom-free; arithmetic reports and the universally quantified centered-block/half-tail lemma use only propext, Classical.choice, Quot.sound. The 41 witnesses were independently generated in reverse endpoint-rank order by [raw81.py.gz](../sims/raw81.py.gz), compressed `fb36768f5f6b28de481aca2b643ea9bd31dfadc4`, decoded `66eb2e21ced847556d419e5b6afd23f794217c02`. It uses integer square roots and signed-square comparisons. The Lean checker uses coarser candidate modular quotients corrected by exact order, checks every relevant phase in [0,1), verifies all upper-strip minima, both actual right endpoints and their distinct nonzero rational residues, and every intervening defect/nondefect time. No floating-point assumption enters the proof.
- [CloitrePositive81Kernel.lean.gz](../sims/CloitrePositive81Kernel.lean.gz): compressed Git blob `a0ec8f2097965e0afd5e6b54371f979dd5efc5b2`, decoded `f1cb5a16e2750920483ef85755682189b1610fb8`. All 13 named reports passed: literal six-break window and complete upper-strip minimum, exact coverage and whole-interval first returns, first-return blocks to I including missed intermediate visits, all five affine macro-word walks and their Pell times, exact raw intertwining and primitivity, and the independent multiple-boundary example. The last two word identities are axiom-free; other reports standard axioms only. For the concrete multiple-boundary example all eight nonboundary phases are checked against the two open intervals with exact modular congruences.
- Both sources use `decide +kernel` rather than native_decide or sorry. The abstract real-field interpretation, source endpoint bridge, rotation minimality, recognizability, analytic case analysis and substitution-language proofs are supplied in the [independent review](independent-review-q5-agent81.md) and its exact pinned source manuscripts; they are not being represented as fully formalized.

Reproduce with:
```sh
gzip -dc sims/CloitreRaw81Kernel.lean.gz > /tmp/CloitreRaw81Kernel.lean
gzip -dc sims/CloitrePositive81Kernel.lean.gz > /tmp/CloitrePositive81Kernel.lean
lean --error=hasSorry -DwarningAsError=true /tmp/CloitreRaw81Kernel.lean
lean --error=hasSorry -DwarningAsError=true /tmp/CloitrePositive81Kernel.lean
gzip -dc sims/raw81.py.gz > /tmp/raw81.py
python3 /tmp/raw81.py
```

These are independent finite certificates, not a purported proof by testing arbitrary large orders. The unbounded negative theorem rests on A59's exact four-case recurrence and the recognized orbit argument, reviewed in prose.
