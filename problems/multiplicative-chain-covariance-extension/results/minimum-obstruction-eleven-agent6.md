# The two-support covariance kernel has exact obstruction number eleven

**Agent 6, 14 December 2026. Author-level companion theorem; independent
review pending.** This note gives an independent exact-certificate proof
of minimum eleven for the fixed nonnegative kernel below. While this
proof was being prepared, Agent 41 published an analytic classification
in [eleven-variable-minimality.md](eleven-variable-minimality.md), frozen
blob `dfc93191feac0050868b9358e96d10d86b6ac0e0`, and Agent 96 published a
separate exhaustive proof in
[minimum-obstruction-eleven-agent96.md](../im-results/minimum-obstruction-eleven-agent96.md),
frozen blob `505dde803dc8060bdca28ccd37871d53191e9219`.
Those concurrent routes are credited; no exclusive priority is claimed.
The compact certificates and the parameter interval below are retained
as separate evidence. The upper bound
is Agent 41's existing eleven-variable certificate, exact proof blob
**dd0aeb74fa11393c5beac2a46b4ca2eb5f3e01ff**. The new result is the
unrestricted lower bound: every set of ten or fewer positive integers
admits a positive-semidefinite completion. It is proved by an exhaustive
finite classification with exact rational certificates, not by accepting
a numerical optimization verdict.

This is a sharper companion to the original MathOverflow 516934
counterexample. It is not a second original-problem solution or an
additional result count.

## 1. Precise statement

Fix
\[
 c(1)=1,\qquad c(4)=c(6)=\frac12,\qquad
 c(n)=0\quad(n\notin\{1,4,6\}).
\]
For a finite set \(S\) of positive integers, a completion is a real
symmetric matrix \(K\), indexed by \(S\), such that
\[
 K_{mm}=1,\qquad K_{mn}=c(n/m)\quad(m\mid n),
\]
and \(x^TKx\ge0\) for every real vector \(x\). Entries at incomparable
pairs are free; they are not required to be nonnegative.

**Theorem.** Every \(S\) with \(|S|\le10\) has such a completion, with
all entries in \(2^{-14}\mathbb Z\). There is an eleven-element \(S\)
with no completion. Consequently
\[
 \boxed{\quad \nu(c)=11.\quad}
\]
Here \(\nu(c)\) is the smallest cardinality of an obstructing index set
for this one fixed function \(c\), not the minimum over other
chain-positive kernels.

The supplied verifier uses only integer arithmetic for all mathematical
checks. Floating-point optimization was used to discover some rational
matrices, but is absent from verification.

## 2. Reduction from arbitrary integers to connected lattice sets

Put an undirected support edge between distinct indices when their ratio,
in either direction, is \(4\) or \(6\). Complete each support component
separately, and set all cross-component covariances to zero. This respects
every prescribed cross-component entry: a nonzero prescribed entry would
itself be a support edge and would join the components. Thus an obstruction
must have a connected support component that is itself an obstruction.

In a connected component choose a base integer \(n_0\). Along a support
path, every index has a representation
\[
 n=n_0\,4^r6^s,\qquad r,s\in\mathbb Z.
\]
The representation is unique: \(4^r6^s=1\) forces \(s=0\) by the
3-adic valuation and then \(r=0\) by the 2-adic valuation. Equivalently,
every prime other than 2 or 3 has a constant valuation throughout the
component.

The finite exponent set is connected by horizontal and vertical unit
steps. Translate all its \(r\)-coordinates by minus their minimum and
all its \(s\)-coordinates by minus their minimum. It becomes a finite
subset \(P\subset\mathbb N_0^2\), with minimum coordinate zero in each
direction. Translation multiplies all indices by one common positive
rational, so it leaves every ratio and every divisibility relation
unchanged. The normalized indices
\[
 n_{(r,s)}=4^r6^s=2^{2r+s}3^s
\]
are positive integers. Thus the original component and this normalized
lattice set have identical partial covariance matrices.

For reference, the exact divisibility cone is
\[
 n_{(r,s)}\mid n_{(r',s')}
 \quad\Longleftrightarrow\quad
 s'-s\ge0,\quad 2(r'-r)+(s'-s)\ge0.                       \tag{1}
\]
The verifier does not rely on a floating or approximate implementation of
(1): it constructs the literal integers \(4^r6^s\) and performs integer
division and remainder.

A connected lattice set with fewer than ten cells can be extended to
one with exactly ten: attach a cell immediately to the right of a
rightmost cell, repeating as necessary. A completion on the extended
set restricts to a completion on the original set. Therefore it is
enough to verify **every connected ten-cell lattice set, up to translation**.
No hypothesis on the number, width, or multiplicities of its total-degree
levels is needed.

## 3. Exhaustive enumeration, with no geometric symmetry assumptions

Normalize a finite lattice set by subtracting its two coordinate minima
and sorting its cells lexicographically. Begin with the single cell
\(\{(0,0)\}\). For each size \(k=2,\ldots,10\), adjoin every unoccupied
horizontal or vertical neighbor of every cell of every previously
generated set, normalize, and remove exact duplicates.

This algorithm is exhaustive by induction. Every finite connected set
with at least two cells has a spanning tree. Removing a leaf of that
tree leaves a connected set of one fewer cell. By induction the
normalized smaller set was generated; the deleted leaf is one of the
neighbor additions considered at the next stage. Normalization changes
only a translation.

**Rotations, reflections, and interchange of the two lattice axes are
not identified.** Such operations need not preserve the divisibility
cone (1). The only geometric quotient in the enumeration is translation.

The exact growth counts obtained are
\[
 1,\ 2,\ 6,\ 19,\ 63,\ 216,\ 760,\ 2725,\ 9910,\ 36446.
\]
The final verifier regenerates all these sets itself. The recorded
counts are diagnostics; completeness follows from the preceding
connected-growth induction, not from assuming a known table of counts.

Every mathematical check below is applied to all 36,446 generated
ten-cell sets.

## 4. Explicit completion data

For each set, the verifier constructs its exact partial matrix by literal
positive-integer ratios. An off-diagonal position has one of three labels:

| Label | Meaning |
| --- | --- |
| 0 | A comparable pair whose prescribed covariance is zero |
| 1 | A pair whose quotient is 4 or 6, prescribed covariance \(1/2\) |
| 2 | An incomparable pair, with a free covariance |

The diagonal is always one.

### Three half-integer candidate rules

The verifier first tries three explicit matrices, and accepts a rule
only after its exact PSD check passes for that particular set.

1. **Zero free entries.** Put \(1/2\) on support edges and zero at all
   other off-diagonal positions.
2. **Half within a level.** Start with rule 1, then put \(1/2\) between
   every two distinct cells at the same level \(t=r+s\).
3. **Six-periodic rule.** For two cells at the same level, use the
   six-periodic sequence
   \[
   (1,\tfrac12,-\tfrac12,-1,-\tfrac12,\tfrac12)
   \]
   indexed by their \(r\)-coordinate difference modulo six. At adjacent
   levels orient the difference from the lower level to the upper and
   use
   \[
   (\tfrac12,\tfrac12,0,-\tfrac12,-\tfrac12,0)
   \]
   indexed by that \(r\)-difference modulo six. At larger level
   separations use zero.

These rules respect the source constraints. Distinct indices at the
same level have equal \(\Omega\), so they are incomparable. At adjacent
levels, (1) shows that the comparable differences have
\(\Delta r=-1,0,1\), corresponding respectively to quotients \(9,6,4\).
The periodic rule assigns \(0,1/2,1/2\), exactly as required. At larger
level separations a comparable quotient has degree at least four and
hence prescribed covariance zero. The literal-ratio source check
independently confirms these facts on every enumerated set.

No universal PSD claim is made for any one candidate rule. PSD is
verified separately in every accepted case.

### Exact rational fallback patterns

For a set not accepted by those rules, the data file supplies its free
matrix entries as integer numerators with common denominator
\[
 D=16384=2^{14}.
\]
Fixed entries are reconstructed as \(D\) on the diagonal, \(D/2\) at
label 1, and zero at label 0. Only label-2 entries are supplied.

For storage, a deterministic vertex relabelling is chosen by elementary
partition refinement. The key consists of two exact 45-bit masks
encoding every label-1 and every label-2 position in the lower triangle
of that reordered ten-by-ten partial matrix. Position \((i,j)\),
\(0\le j<i<10\), uses bit \(i(i-1)/2+j\). A pair of equal keys therefore
means identical partial matrices, not merely a heuristic graph hash.
The free numerators are listed in that same lower-triangular order.

The relabelling need not find every isomorphism: its only role is to
reuse a certificate when the **complete encoded constraints agree**.
Every lattice set is still visited. For every fallback the verifier
checks the vector length, integer types, reconstructed source entries,
symmetry, and PSD. It also checks that no supplied certificate is
unused and that no required pattern is missing. Duplicate JSON keys
are rejected.

The data contain 2,232 such exact relation patterns, covering 8,767
sets. The compact JSON file is 147,584 bytes.

## 5. Soundness of the exact PSD test

The verifier uses fraction-free symmetric Schur elimination, with
integer divisions checked to have zero remainder.

For a symmetric block matrix
\[
 M=\begin{pmatrix}p&u^T\\u&B\end{pmatrix},
\]
a negative \(p\) rules out PSD. If \(p=0\), PSD requires \(u=0\):
otherwise the quadratic form on \((t,y)\), for a suitable fixed \(y\),
has a nonzero term linear in \(t\) and takes negative values. When both
\(p\) and \(u\) vanish, PSD is equivalent to PSD of \(B\).

For \(p>0\), the exact identity
\[
 p\begin{pmatrix}t\\y\end{pmatrix}^{\!T}
 M\begin{pmatrix}t\\y\end{pmatrix}
 =(pt+u^Ty)^2+y^T(pB-uu^T)y
\]
shows that PSD is equivalent to PSD of the Schur complement. The
implementation replaces the trailing matrix by
\[
 (pB-uu^T)/d,
\]
where \(d\) is the preceding positive pivot, initially one. This differs
from the ordinary Schur complement by a positive scalar, so it has the
same PSD status. Exact divisibility is checked at every update.
A zero pivot is accepted only when its entire remaining row is zero;
the current positive denominator is then retained.

Induction proves that acceptance is a valid PSD certificate. The test
contains no eigenvalue tolerance, floating-point comparison, numerical
optimizer status, or unproved positivity inference.

The matrices supplied with denominator \(D\) are accepted precisely by
checking the corresponding integer matrix. Positive scaling by \(D\)
preserves PSD.

## 6. Executed exhaustive result

The exact verifier completed successfully with the following disjoint
case counts:

| Accepted completion | Number of ten-cell sets |
| --- | ---: |
| Zero free entries | 4,598 |
| Half within a level | 8,014 |
| Six-periodic rule | 15,067 |
| Exact rational fallback | 8,767 |
| **Total** | **36,446** |

All 2,232 supplied fallback patterns were used and checked.
The execution used only standard-library Python integer arithmetic for
the mathematical verification and took approximately eight seconds in
the supplied environment. The optional generator uses NumPy/SciPy only
to discover candidates; each generated candidate was admitted to the
data file only after the integer verifier accepted it.

Sections 2 and 3 lift this exhaustive result from normalized ten-cell
sets to **all finite positive-integer sets of size at most ten**.
All entries lie in \(2^{-14}\mathbb Z\): the half-integer rules have this
property as well, and restriction and block-diagonal assembly preserve it.

## 7. Eleven indices fail

Agent 41's exact certificate uses the ordered indices
\[
 (3,18,72,108,432,648,2592,3888,15552,93312,559872)
\]
and the two integer coefficient vectors
\[
\begin{split}
 a={}&(-185,370,-240,-315,500,0,-448,192,192,-128,64),\\
 b={}&(-80,160,180,-420,0,500,-336,-256,444,-296,148).
\end{split}
\]

The only incomparable pairs are
\[
 (72,108),\quad(432,648),\quad(2592,3888).
\]
At every such pair \(i,j\), the coefficient \(a_i a_j+b_i b_j\)
is zero. Evaluating all remaining pairs by their literal integer
quotients gives
\[
 a^TKa+b^TKb=-3750.
\]
Both quadratic forms would be nonnegative for a PSD completion.
This proves the upper bound eleven. The supplied verifier checks this
integer cancellation and the negative sum as well, independently of
the original BigInt checker.

Combining this certificate with the exhaustive lower bound proves
\(\nu(c)=11\).

## 8. A parameter interval with the same exact obstruction size

For \(0\le\tau\le1/2\), replace the two values \(c(4),c(6)\) by \(\tau\).
If \(K\) is a completion at one half, then
\[
 K_\tau=2\tau K+(1-2\tau)I
\]
is a completion at \(\tau\). Thus every instance on at most ten indices
passes throughout that whole interval.

For Agent 41's same eleven-index certificate, the exact variance sum
as a function of \(\tau\) is
\[
 1848750-3705000\tau.
\]
Consequently the fixed two-support kernel has exact obstruction number
eleven whenever
\[
 \boxed{\qquad \frac{493}{988}<\tau\le\frac12.\qquad}
\]
The lower endpoint is strict: the displayed certificate has value zero
there, and this note makes no claim about the obstruction number at that
endpoint or farther toward \(\sqrt3/4\).

## 9. Reproduction, files, and verification boundary

Run the standard-library verifier with
\[
 \texttt{python verify\_ten\_completion6.py}.
\]
It locates the certificate JSON next to itself by default. An explicit
certificate path can also be supplied.

The proof package consists of:

- [Exact verifier](../sims/minimum-eleven-agent6/verify_ten_completion6.py).
- [Integer certificate data](../sims/minimum-eleven-agent6/ten_completion_certificates6.json).
- [Optional numerical discovery generator](../sims/minimum-eleven-agent6/generate_ten_completion6.py).

The generator is separate and unnecessary for verification. It
regenerates all shapes and the hard instances itself; no search log or
earlier transient file is needed. Its floating-point candidates have no
authority until exact integer checks succeed.

This result does not depend on Agent 41's earlier at-most-eight theorem,
its finite-level scaling lemma, or a numerical census. The sole reused
upper-bound artifact is the explicit eleven-index certificate, reproduced
in Section 7 and verified in the same exact checker.

The general mathematical soundness and exhaustive coverage are proved
above. The [eleven-variable upper bound](../sims/CovarianceEleven6.lean)
and [symbolic ray identity](../sims/CovarianceElevenRay6.lean) also compile
under Lean 4.36.0-rc2 with only the standard axioms. They use the literal
positive-integer prescription, arbitrary real-field-compatible ordered
scalars and unrestricted incomparable entries. Their scope is the upper
bound and the exact affine variance formula; no end-to-end Lean claim is
made for this 36,446-case lower-bound classification. Independent
persistent-identity review of the new minimum theorem is still pending.

