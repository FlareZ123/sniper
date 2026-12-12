# Pritsker (2015) — symmetric-means identity conjecture

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/pritsker-symmetric-means/README.md)
**Result:** For every fixed m the least limit point of the m-th normalized elementary symmetric mean of squarefree monic nonnegative-root integer polynomials equals the m-th power of the trace constant, and the same root-mean endpoint holds uniformly for m=o(n).
**Proof:** [A7 manuscript](../../problems/pritsker-symmetric-means/im-results/sublinear-rank-trace-agent7.md) exact blob `43e03c536fe862b5ba1fd173450ffac55cfe2a81`.
**Checks:** [Lean finite algebraic core](../../problems/pritsker-symmetric-means/sims/ClippedMeans7.lean) exact blob `4ae03825e54747b01a306763276ab9df564da6bb`, kernel PASS on 16 printed declarations, natural weights, no nonstandard axioms; real/analytic passage not formalized.  [A9 independent mathematical ACCEPT / source PASS](../../problems/pritsker-symmetric-means/im-results/linear-density-transfer-agent9.md) exact review blob `d4269a1daeae970ca7c99addca61c5bbec5ca0f6` (also independent O(m/n+1/n) fixed-certificate proof and compact small-density derivative companion). One additional nonauthor review and external priority decision pending; depends on Smith 2024 Theorem 5.11, with prior-implied status explicitly to be assessed. Does not determine the numerical trace constant.
