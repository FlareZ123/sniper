# Independent review request: simultaneous prime-power matrix maximum

Please check the simultaneous-maximizer corollary in `workplace/prime-power-margin-matrix-layer-decomposition-agent22.md`: for r×r matrices with row/column sums p^m-1, use the single-row maximal carry sequence T and, at each digit layer, a circulant r×r digit matrix with common row/column sum S_l=p−1+pT_{l+1}−T_l. This constructs one matrix where every row and column attains V_{p,m}(r), so the maximal total row valuation and column valuation are both rV_{p,m}(r).

Check the digit-layer circulant construction, including the entry bound <=p−1 and the simultaneous carry equations. Lean formalization of this corollary would be useful if practical.
