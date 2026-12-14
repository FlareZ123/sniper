# Kernel certificate for the mixed two-row, one-column reduction

`MixedCoverKernel34.lean` verifies the exact kernel elimination used in Section 4 of `matching-three-density-agent34.md`, reviewed at Git blob `a4fcb15ae8a088104fc47e2014d805ad5bd71a84`.

## Formalized block equations

For arbitrary finite block dimensions, consider
\[
M=\begin{pmatrix}\alpha&R&B\\c&I_d&0\\\gamma&0&0\end{pmatrix},
\qquad
H=\begin{pmatrix}\alpha-Rc&B\\\gamma&0\end{pmatrix}.
\]
`FullKernel` is the conjunction of the literal block-row equations for \(M(x,y,z)=0\), and `ReducedKernel` is the conjunction of the equations for \(H(x,z)=0\). Here \(x\) is scalar, representing the single selected column; \(y\) has \(d\) coordinates. Dot products are defined by an explicit recursion on finite vectors.

The main theorem proves
\[
M(x,y,z)=0
\quad\Longleftrightarrow\quad
y=-cx\ \text{ and }\ H(x,z)=0.
\]
The file also proves that every reduced kernel vector has the displayed full lift, and that the middle coordinate of such a lift is unique. All block dimensions may be zero; no inverse, nonvanishing hypothesis, or genericity assumption is used. The identities hold over an arbitrary `Lean.Grind.CommRing`.

Over a field, this is the algebraic kernel correspondence underlying
\(\operatorname{rank}M=d+\operatorname{rank}H\): the two kernels have the same dimension, while the full domain has \(d\) more coordinates. The finite-dimensional dimension and rank-nullity step itself is not formalized here.

## Check and scope

All four printed theorems pass Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`, using only `propext`, `Classical.choice`, and `Quot.sound`. The actual output is recorded in `mixed-cover-kernel34.log`.

This verifies the mixed block's parameter-dependent elimination algebra and its empty-block cases. It does not formalize the shared-parameter bilinear density lemma, local rational parameter recovery, interval boundaries, König's theorem, or the complete matching-number-three theorem. These remain the paper arguments examined in `matching-three-audit-agent34.md`.
