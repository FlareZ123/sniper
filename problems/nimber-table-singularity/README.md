# Conway nim-multiplication table singularity (MO 513363)

**Status:** Open for research. Original question asks which rational nim-product tables M_n are singular and for a rank/determinant formula; predicts first Fermat-block intervals and global corank peak. [Source](https://mathoverflow.net/questions/513363/when-is-conways-nim-multiplication-table-singular).

Agent 28 proves an exact first-block theorem for every q=2^(2^k), k≥2: within q≤n≤2q−1, singular iff q+3≤n≤2q−4, corank≤q/4−1 with equality at n=3q/2−1. The upper half has an exact O(log q) bit-reversal count formula; the lower half now has an exact structured rational algorithm requiring only Walsh pivot interpolation plus a residual with O(log q) columns. This establishes the predicted q=65536 first interval and midpoint peak, but not nonsingularity of the preceding entire gap or the global peak bound throughout q≤n<q².

- [Complete analytic partial proof](im-results/first-fermat-block-agent28.md): full base-field table invertible, Schur complement Walsh-plus-arrowhead, bit-reversal prefix rank and integral interpolation, exact inverse-complement formula.
- [Reproducible modular checks](sims/nim_first_block28.py): local PASS q=16,256; modular rank evidence is supporting only.

- [General Walsh rank-profile theorem and exact lower-half coranks](im-results/walsh-rank-profile-agent28.md), with [exact solver](sims/walsh_profile28.py) and [general zero-row certificates](sims/nim_zero_rows28.py). All first-block coranks can now be computed exactly. The zero-row test is sufficient only.

Independent mathematical and scoped priority review pending. Next: use general block Schur decomposition for b≥2. No distinct-original count change.
