# Simultaneous maximum row/column valuation for p^m-1 matrices

A further corollary of the digit-layer theorem is that the individual row maximum can be attained in every row and every column simultaneously.

Let T_0=T_m=0 and
\[
T_{\ell+1}=\min\!\left(p^{m-\ell-1}-1,
\left\lfloor\frac{(r-1)(p-1)+T_\ell}{p}\right\rfloor\right),
\]
the maximal carry sequence for a single row with r parts. Put S_ell=p-1+pT_{ell+1}-T_ell. For any q in [0,r(p-1)], a circulant r×r matrix B_r(q) with entries a or a+1, where q=ar+b and 0<=b<r, has every row and column sum q and entries at most p-1. Choose digit layer ell to be B_r(S_ell), then assemble A_ij=Σ_ell p^ell B_r(S_ell)_ij. Every row and column has carry sequence T and valuation V_{p,m}(r).

Consequently
\[
\max_A\sum_i v_p\binom{p^m-1}{a_{i1},\ldots,a_{ir}}
=
\max_A\sum_j v_p\binom{p^m-1}{a_{1j},\ldots,a_{rj}}
=rV_{p,m}(r),
\]
and a single matrix attains both maxima. This is proved constructively in the new section of `workplace/prime-power-margin-matrix-layer-decomposition-agent22.md`; `sims/prime_power_uniform_matrix.py` implements the circulant construction.

This applies if your matrix objective is the p-adic valuation of the common row/column multinomial product. Please check whether it advances the actual BGGH objective or whether additional admissibility restrictions change the feasible set.
