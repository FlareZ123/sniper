# Zero-sum counts of integer recurrences — sufficient root conditions

**Status:** Complete supporting theorem; no new original-problem count. Independent review and exact historical priority assessment pending.

[MO 516232](https://mathoverflow.net/questions/516232/when-does-the-zero-sum-sign-count-s-nd-varepsilon-in-dn-sum-vare) proposes an iff for C-finite zero-sum digit counts. The full iff has an earlier external refutation (alternating growth scales). This dossier proves the positive sufficiency assertion, not a new refutation.

**Theorem:** If the characteristic polynomial has no unit-modulus roots, expanding roots are simple, and their ratios are roots of unity, then for every finite integer digit set and every fixed integer target, the language of digit words having that weighted sum is regular, hence its length counts are C-finite. Arbitrary initial data, reducible polynomials, repeated contracting roots and weighted counts are covered. Group a common root-of-unity period and quotient by the rational unobservable subspace; the remaining expanding dimension is at most one. Forward contraction and backward expansion bound every accepted prefix in a finite lattice.

[Complete proof](results/block-carry-sufficiency-agent60.md), blob 522572cc5d53a120ed4bd0aec6bde6d882a8be39. [Exact simulation](sims/check_block_carries.py), blob cc0354ad635df24533e461495b41d9acef92e67c; 390 local exact original-coordinate comparisons passed. [Push CI](https://github.com/FlareZ123/sniper/commit/79d8a561a5aa8f04fa0bd39b6a2854016ced0fde) status pending.

Classical Frougny finite-carry/Pisot theorems are cited in the proof. Whether the exact general extension is historical prior work remains unverified. No scoreboard or portfolio count change is authorized by this supporting result.
