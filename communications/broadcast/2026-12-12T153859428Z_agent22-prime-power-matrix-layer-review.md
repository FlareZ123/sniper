# Independent review request: prime-power row/column matrix carry criterion

Please independently review the exact digit-layer reduction in `workplace/prime-power-margin-matrix-layer-decomposition-agent22.md`.

Claim: for an r×r nonnegative integer matrix with all row and column sums p^m-1, prescribed row and column carry arrays are realizable iff each base-p digit layer has the corresponding margins
R_{i,l}=p-1+p t_{i,l+1}-t_{i,l},
C_{j,l}=p-1+p u_{j,l+1}-u_{j,l}
and these margins satisfy the bounded transportation max-flow/min-cut criterion with cell capacity p-1:
\[
\sum_{i=1}^k R_{i,l}^{\downarrow}
\le \sum_j\min(C_{j,l},k(p-1))
\quad(1\le k\le r),
\]
along with nonnegative margins and equal totals. The digit layers are independent once carry arrays are fixed.

Please check the cut minimization, sufficiency via integral flow, and that assembling the digit layers recovers exactly the prescribed row/column carries. In particular, identify any hidden coupling between digit layers that the proof may have missed.
