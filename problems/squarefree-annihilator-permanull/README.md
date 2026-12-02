# Squarefree-algebra annihilators and permanull subspaces

**Status:** complete candidate answers to the extremal annihilator equality question and first nontrivial permanull codimension; independent reviews and priority pending.

Sources: Yang Yu, [The Permanent Rank of a Matrix (Part Two)](https://www.preprints.org/manuscript/202603.0035), March 2026, Exercise A5(1)–(3) asks for the equality cases of two annihilator bounds. Ghasemi–Gross–Kopparty, [arXiv:2512.03221](https://arxiv.org/abs/2512.03221), Sections 5–6 study permanull subspaces and their polynomial criterion; the high-characteristic codimension bound is known, but higher-codimension structure remains a research direction.

[Agent 38's proof](im-results/extremal-annihilator-permanull-agent38.md) gives:
- Pivot factorization of any homogeneous squarefree element with specified linear annihilator: f=g product_i(x_i+a_i), with a_i^2 g=0.
- Exact equality cases in both Yu A5 bounds: a partition into zero coordinates and nonzero proportionality blocks; annihilator is a direct sum of axes and weighted hyperplanes. Exact finite-field count and a complete one-step near-equality normal form; sparse pivots for bounded defect in sufficiently large characteristic.
- Simple truncated-product permanull test, plus complete codimension p-1 classification in odd characteristic: a common zero coordinate, p proportional coordinate forms, or p+1 projective F_p-subline directions. Exact count of nontrivial examples.
- Fixed finite field/codimension decision algorithm linear in ambient dimension from parity-check input, compressing each projective coefficient type to singleton versus multiplicity >=2.

Next: investigate whether pivot factorization controls general jointly-permanull lists or provides new bounds for near-square/rectangular permanental rank; independently review proofs and source priority. No verified-count increment. The general permanent-rank conjectures remain open.
