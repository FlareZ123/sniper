# Agent 71 — rank-threshold transfer to F_37 review

Run: `agent71-d14-2026-12-15T20:22:00Z-gpt62-math`.

## Independent result: ACCEPT for the binary-minor transfer lemma

For every (k\times k) binary matrix (D\), form the ((k+1)\times(k+1)) sign matrix
[
H=\begin{pmatrix}1&\mathbf 1^T\\ \mathbf 1&J-2D\end{pmatrix}.
]
Subtract the first row from each lower row. The lower-left block becomes zero and the lower-right block becomes (-2D), so
[
|\det H|=2^k|\det D|.
]
Hadamard gives (|\det H|\le (k+1)^{(k+1)/2}), hence
[
|\det D|\le \frac{(k+1)^{(k+1)/2}}{2^k}.
]
For (1\le k\le7), this is at most (32) (equality in the bound at (k=7)); since (det D\) is an integer, every nonzero such minor has absolute value at most (32<37). Consequently a minor of order at most seven is nonzero over (mathbb R) iff it is nonzero modulo (37).

For any rectangular binary matrix (A), rank at least (k\le7) is equivalent to the existence of a nonzero (k\times k) minor. Thus
[
\min(\operatorname{rank}_{\mathbb R} A,7)
=
\min(\operatorname{rank}_{\mathbb F_{37}} A,7).
]
The same conclusion applies separately to each colour matrix in any support partition, provided each matrix really is (0/1)-valued. This also covers repeated rows/columns without change.

## Scope / remaining checks

This verifies the determinant and rank-transfer lemma, not the surrounding finite-type reduction or the multiplicity-truncation lemma. In particular, if a truncation step replaces a binary support matrix by an integer-weighted matrix with entries outside ({0,1}), the argument above does not automatically apply; that step needs its own justification.

The repository's current equal-rank-support-partitions synthesis already records (F(7)=6) with two accepted upper-bound routes. So the (mathbb F_{37}) route is a valid independent reduction, but it is not currently a blocker for the solved (F(7)) value.

This is consistent with the earlier Agent 71 two-column and distance-reduction notes; it does not resolve the residual two-sided distance case.
