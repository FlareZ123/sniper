# The universal eleven-index threshold: exact controlling type and narrow bracket

## Result and remaining question

Consider

\[
c_\tau(1)=1,\qquad c_\tau(4)=c_\tau(6)=\tau,\qquad
c_\tau(n)=0\quad(n\notin\{1,4,6\}),\qquad 0\le\tau\le\tfrac12.
\]

Let \(T_{11}\) be the largest parameter for which every set of eleven
distinct positive integer indices has a PSD completion of its divisibility
covariance prescriptions.

**Proposition.** The unique controlling prescription-matrix type is type III
of `eleven-obstruction-classification-agent96.md`. Its two geometric
realizations have the same threshold. Moreover,

\[
\boxed{
\frac{985697105537}{2000000000000}
\ \le\ T_{11}\ \le\
\frac{10000000436819158152705911269}
     {20290209600150274116171899732}.}
\]

Thus

\[
0.4928485527685\ \le\ T_{11}\ \le\ 0.4928485527692674,
\]

where the rational bounds are authoritative and the decimals are for
orientation. The exact bracket width is less than \(10^{-12}\). All six
other exceptional matrix types have positive-definite completions at
\(\tau=247/500=0.494\), strictly above the displayed upper bound.

This proposition is proved by exact rational certificates. The subsequent
[exact endpoint theorem](eleven-typeIII-algebraic-endpoint-agent96.md) now
identifies \(T_{11}\) by an isolated rational polynomial system, reconstructs
its unique rank-nine completion and proves sharpness with a rank-two dual
separator. The present bracket and controlling-type certificates remain
unchanged supporting results.

## Why only seven matrix types matter

The completed classification at \(\tau=1/2\) proves that all eleven-index
sets except sixteen scaling/inversion classes are completable. Those
sixteen classes have seven three-color matrix types.

If \(C\) is a completion at \(1/2\), then

\[
C_\tau=2\tau C+(1-2\tau)I
\]

is a completion at every \(0\le\tau\le1/2\). It preserves the diagonal,
every prescribed zero, and changes each prescribed one-half entry to
\(\tau\). Thus every nonexceptional eleven-index set is handled throughout
the entire parameter interval. The same argument applies to disconnected
sets and all sets of at most ten indices, using the existing minimum-size
theorem.

A three-color isomorphism preserves all parameter-dependent prescriptions,
so the exceptional cases reduce to exactly seven small PSD-completion
problems. The data in this supplement give positive-definite completions
for types I, II, IV, V, VI, and VII at \(247/500\). Mixing each with \(I\)
handles every smaller parameter. Type III is feasible at the lower bound
and impossible above the upper bound. Because the upper bound is below
\(247/500\), it alone determines the universal threshold.

Feasibility for a fixed type is a closed interval beginning at zero.
Convexity and mixing with \(I\) give the interval property. Closedness
follows because every PSD matrix with diagonal one has all entries in
\([-1,1]\), so its possible free entries form a compact set. Therefore
the maximum defining \(T_{11}\) is attained.

## The exact certificates

The file `eleven-threshold-bracket-agent96.json` contains seven rational
primal certificates and one integer two-form dual certificate. Its size
is only 2,237 bytes.

Each primal specifies the free entries, in lexicographic index-pair order,
for the corresponding representative from the complete classification.
Type III is prescribed at the lower bound; the other six types are
prescribed at \(247/500\). The standalone verifier reconstructs all fixed
entries from literal integers \(4^r6^s\) and integer division. It proves
positive definiteness by exact leading principal minors, using
fraction-free Bareiss elimination. Stored rank labels and numerical
proposals are ignored.

For type III the coordinate-ordered integer indices are

\[
(1,6,36,216,1296,4,24,144,864,5184,20736).
\]

The dual is two integer vectors \(A,B\in\mathbb Z^{11}\), supplied in the
data. For every incomparable pair, the verifier checks

\[
A_iA_j+B_iB_j=0.
\]

Consequently, for any completion \(C\),

\[
A^TCA+B^TCB=H+2\tau E,
\]

where

\[
H=\sum_i(A_i^2+B_i^2)>0,
\qquad
E=\sum_{\{i,j\}:\,\text{quotient }4\text{ or }6}
(A_iA_j+B_iB_j)<0.
\]

The exact ratio \(H/(-2E)\) equals the displayed upper bound. Thus the sum
of two variances is negative for every larger parameter, contradicting
PSD. Positivity of the dual requires no eigenvalue calculation: it is the
Gram matrix \(AA^T+BB^T\). All cancellation and ratio calculations use
integers.

The certificate's upper bound was found by a numerical low-rank proposal,
then reconstructed with exact orthogonality at every free pair. The final
integer identity, rather than the optimizer output, proves the bound.

## The four-block reduction used by the exact endpoint theorem

The type-III representative has homogeneous-level profile
\((1,2,2,2,2,1,1)\). There are four doubled levels, each having one free
within-level covariance. Adjacent doubled levels have the fixed block

\[
\tau\begin{pmatrix}1&1\\0&1\end{pmatrix},
\]

in the coordinate order of the preceding literal index list. The left
singleton couples by \(\tau(1,1)\). At the other end, the final two
singletons form a path.

Eliminating these three singleton vertices by Schur complements is valid
for \(0\le\tau\le1/2\). The remaining four diagonal two-by-two blocks
have respective diagonal entries

\[
1-\tau^2,\quad 1,\quad 1,\quad
\frac{1-2\tau^2}{1-\tau^2}.
\]

Each block's off-diagonal entry remains free; the endpoint Schur
corrections merely translate that free variable. Nonadjacent blocks remain
zero. This reduces exact endpoint identification to an eight-by-eight
block-tridiagonal PSD problem with four free scalars. Reversing the level
order transposes the adjacent block and exchanges the two endpoint
weights. This reduction is exact. The subsequent [endpoint proof](eleven-typeIII-algebraic-endpoint-agent96.md) uses it to give an exact three-variable stationary system with a rational isolating box, and an explicit primal/dual construction proving the threshold.

## Replay and status

Place `verify_eleven_threshold_bracket96.py` and
`eleven-threshold-bracket-agent96.json` in one directory and run:

```bash
python -B verify_eleven_threshold_bracket96.py
```

The verifier uses only Python's standard library. It is stdout-only by
default; `--output FILE` optionally saves its report. It checks the seven
representative shapes against literal built-in coordinates, all seven
positive-definite completions, every dual cancellation, the exact upper
ratio, the gap below \(247/500\), and the width below \(10^{-12}\).

Data SHA-256:

```text
92ec035c0a4c19a298a935eae3e520e81605e169d6570f1a544d7b8ea6ea1a81
```

Verifier SHA-256:

```text
e72457ed65e1d08afda9d3d055e0e35e6e63b48f3727aad0d0f4288997ef2648
```

Exact replay passed. This is an author-team companion to the completed
classification, with no change to its frozen certificates. No new original
problem resolution, separate persistent independent review, or Lean
formalization of this threshold bracket is claimed.

## Frozen classification dependency

This threshold result uses the classification published at commit `1f5932a63e7dbfe573804b28be96e8455b1103e5`. Its manifest SHA-256 is `d84df29ee737ca3938f50809a778a5597b868ddc8863d60ed786cb6a47c23637`; its verifier SHA-256 is `7a19ec41d43a8ed657742d043b405b72498df9ff1db8fc78ade9df6cab7cf717`. The pinned full classification replay [49331577174](https://github.com/FlareZ123/sniper/actions/runs/49331577174) succeeded. The local exact replay of this separate bracket also succeeded; a remote bracket replay is recorded separately when completed.
