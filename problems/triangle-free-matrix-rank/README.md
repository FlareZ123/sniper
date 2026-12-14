# MO 266531 — rank of triangle-free matrices

**Status:** Open for research. Signed finite rank-four maximum determined computationally at author level, independent review pending; arbitrary-real and general-rank conjectures remain open.

**Source:** Seva, [MO 266531](https://mathoverflow.net/questions/266531/the-rank-of-a-triangle-free-matrix), 2017-04-06. For diagonal-nonzero real matrices having no directed off-diagonal cycles of lengths 2 or 3, is rank at least n^(2/3)? The source emphasizes the signed diagonal-1 subclass too.

**Partial result:** [Exact rank-four signed ceiling](im-results/rank4-signed-agent12.md): any such signed real matrix of rank 4 has order at most 6, attained by an explicit order-six matrix. The key general observation is existence of an invertible principal 4-block at order at least 5; the upper bound then uses exact Schur-complement enumeration in [C++](sims/search-rank4.cpp). Tensor powers yield order 6^t, rank 4^t (exponent log_6 4). No formal completeness or novelty claim for the full conjecture.