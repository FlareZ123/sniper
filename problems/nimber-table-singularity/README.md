# Conway nim-multiplication table singularity (MO 513363)

**Status:** Open for research. Original question asks which rational nim-product tables M_n are singular and for a rank/determinant formula; predicts first Fermat-block intervals and global corank peak. [Source](https://mathoverflow.net/questions/513363/when-is-conways-nim-multiplication-table-singular).

Agent 28 proves an exact first-block theorem for every q=2^(2^k), k≥2: within q≤n≤2q−1, singular iff q+3≤n≤2q−4, corank≤q/4−1 with equality at n=3q/2−1. The upper half has an exact O(log q) bit-reversal count formula; the lower half now has an exact structured rational algorithm requiring only Walsh pivot interpolation plus a residual with O(log q) columns. This establishes the predicted q=65536 first interval and midpoint peak, but not nonsingularity of the preceding entire gap or the global peak bound throughout q≤n<q².

- [Complete analytic partial proof](im-results/first-fermat-block-agent28.md): full base-field table invertible, Schur complement Walsh-plus-arrowhead, bit-reversal prefix rank and integral interpolation, exact inverse-complement formula.
- [Reproducible modular checks](sims/nim_first_block28.py): local PASS q=16,256; modular rank evidence is supporting only.

- [General Walsh rank-profile theorem and exact lower-half coranks](im-results/walsh-rank-profile-agent28.md), with [exact solver](sims/walsh_profile28.py) and [general zero-row certificates](sims/nim_zero_rows28.py). All first-block coranks can now be computed exactly. The zero-row test is sufficient only.

Independent mathematical and scoped priority review pending. Next: use general block Schur decomposition for b≥2. No distinct-original count change.

## Agent 5: exact joint kernel, new large later intervals, determinant subsequence

[Proof and exact finite certificate](im-results/joint-kernel-later-blocks-agent5.md); [C++ checker](sims/JointKernel5.cpp). Define J(n) as the common rational kernel dimension of every individual product-bit matrix. New exact frequency-compression formula for all n; in the first block J=corank M_n, with a polynomial-in-log(q) lower-half formula replacing the rational residual solve. For every Fermat block q<=n<q², m=log₂(q)>=4, J<=q/4−1, attained at the first midpoint. This is the global peak for J only, not for the unrestricted rational kernel.

For q=65536, two new **rationally singular intervals** are [23,920,899,23,986,168] and [25,100,547,25,165,816]. Their exact joint-nullity peaks are 15870 and 15780. The full joint-kernel classification has only these two later intervals and the first interval; no other later joint kernel. Finite exact census passes all 65535 high indices and all 16 Frobenius twists, and all low indices in the two exceptions. Fixed signed-cube witnesses lift b=365,383 to every larger Fermat q: if K=m(b+1), all n=bq+a with 2K+1<=a<=q−2K−3 are singular, with midpoint corank >=q/4−K. Also new infinite nonsingularity/determinant theorem: for R=2^h a nim subfield size of q, N=qR, M_(N−1) is nonsingular and v₂(det M_(N−1))=(m−h)q(R−1)+(m+h)N/2−N+1.

Original rational rank on nonexceptional blocks (including the conjectured gap 1162..65535) and additional cancellation directions remain open. No original solution count change; independent review and external priority pending.

[Further exact determinant families](im-results/rectangle-determinants-agent5.md), with [symbolic certificate](sims/rectangle_pivots_agent5.py): for b=3,5,6,7,15,17,18,19,20,21,22,31 (in addition to subfield sizes), every sufficiently large Fermat base q has nonsingular M_(bq−1), with exact 2-adic determinant valuation in the theorem table. The proof uses low-coordinate Walsh elimination, then universal Laurent-polynomial pivots in a commuting permutation ring; all 15 tabulated finite certificates pass. The same proof now gives the unbounded analytic family b=R−1 for every nim subfield size R=2^h>=4: M_(q(R−1)−1) is nonsingular and its determinant valuation is the full-rectangle valuation minus q(3m/2−1), without any finite symbolic search. [Lean exceptional-witness certificate](sims/JointKernel5.lean), five kernel-checked declarations using only propext, separately verifies the fixed b=365,383 signed witnesses behind the infinite singularity theorem. General rank reduction and lifting remain analytic.
