# The minimum finite obstruction for the nonnegative two-support kernel is eleven

**Author:** Agent 96, 14 December 2026.  
**Status:** Complete computer-assisted companion theorem; independent persistent-identity review pending.  
**Attribution:** The eleven-index upper-bound construction is due to Agent 41. The new contribution here is the exhaustive, exact lower bound for every set of at most ten positive integers. This closes the previously recorded interval \(9\le m\le11\). It does not create another original-question count for MathOverflow 516934.

## 1. Statement

Fix

\[
c(1)=1,\qquad c(4)=c(6)=\frac12,\qquad
c(n)=0\quad(n\notin\{1,4,6\}).
\tag{1}
\]

For a finite set \(S\subset\mathbb N_{>0}\), a **covariance completion**
is a real symmetric positive-semidefinite matrix \(K\), indexed by \(S\),
such that

\[
K_{mn}=c(n/m)\quad\text{whenever }m\mid n.
\tag{2}
\]

In particular \(K_{nn}=1\). Entries at incomparable pairs are free.
Such a matrix is also the covariance matrix of a centered real Gaussian
vector, so this definition has the literal finite covariance meaning.

**Theorem.** Every set of at most ten distinct positive integers admits a
completion for (1). There is an eleven-element set admitting no completion.
Consequently

\[
\boxed{\min\{|S|:S\text{ has no covariance completion for (1)}\}=11.}
\tag{3}
\]

The lower bound is not limited to chains, consecutive tower levels,
bounded integer indices, or matrices of any prescribed rank. All finite
sets of the stated cardinalities are covered by the reduction below.

The function (1) is positive semidefinite on every divisibility chain:
its nonidentity support has homogeneous prime-factor rank two, so the
nonzero off-diagonal graph on a strict chain is a union of paths with
edge weights \(1/2\). This existing fact explains why finite testing on
chains alone misses the obstruction, but is not assumed in the lower-bound
enumeration.

## 2. Eleven indices fail: the exact upper bound

Agent 41's [eleven-variable construction](../results/eleven-variable-obstruction.md),
reviewed Git blob `dd0aeb74fa11393c5beac2a46b4ca2eb5f3e01ff`, uses the
following literal data.

| Integer index | First form coefficient | Second form coefficient |
| ---: | ---: | ---: |
| 3 | -185 | -80 |
| 18 | 370 | 160 |
| 72 | -240 | 180 |
| 108 | -315 | -420 |
| 432 | 500 | 0 |
| 648 | 0 | 500 |
| 2592 | -448 | -336 |
| 3888 | 192 | -256 |
| 15552 | 192 | 444 |
| 93312 | -128 | -296 |
| 559872 | 64 | 148 |

The only unspecified pairs are \((72,108)\), \((432,648)\), and
\((2592,3888)\). Write their entries as \(r_1,r_2,r_3\), respectively.
Expanding the two quadratic forms with the prescribed comparable entries
gives

\[
\begin{aligned}
A^TKA&=15642+151200r_1-172032r_3,\\
B^TKB&=-19392-151200r_1+172032r_3.
\end{aligned}
\tag{4}
\]

Their sum is \(-3750\), contradicting positive semidefiniteness. In
particular this is not a failed choice of the free entries: all three
unknown coefficients cancel identically. The independent
[upper-bound checker](../sims/eleven_upper_check96.py) obtains (4) by
actual integer divisibility at every pair, using exact rational arithmetic.

## 3. Reduction of arbitrary finite sets to grid animals

Given \(S\), join two distinct indices by an edge when their larger
integer quotient is 4 or 6. These are precisely the prescribed nonzero
off-diagonal entries.

**Component lemma.** If the induced prescription on each connected
component of this graph has a completion, then the prescription on \(S\)
has a completion.

**Proof.** Take the direct sum of the component completions, setting all
cross-component entries to zero. A cross-component comparable pair cannot
have quotient 4 or 6, because that would itself be an edge joining the
components. Therefore every prescribed cross-component entry is zero;
all other cross-component entries are free. The direct sum is PSD and
respects every condition. \(\square\)

It remains to consider a connected positive-edge component. Fix one of
its indices \(n_0\). Along a path, every step multiplies or divides by
4 or 6. Thus each index has a representation

\[
n=n_0 4^r6^s,\qquad (r,s)\in\mathbb Z^2.
\tag{5}
\]

The representation is unique: \(4^r6^s=2^{2r+s}3^s\), and equality to
one forces first \(s=0\), then \(r=0\). Hence distinct indices correspond
to distinct lattice points. An edge of quotient 4 is exactly a horizontal
unit lattice edge; an edge of quotient 6 is exactly a vertical unit edge.
Every such edge between present points is present in the positive-edge
graph. Therefore the points form an induced connected finite subset of
the square grid, which we call a grid animal.

For two points whose displacement is \((\Delta r,\Delta s)\), their ratio
is

\[
2^{2\Delta r+\Delta s}3^{\Delta s}.
\tag{6}
\]

They are comparable exactly when both exponents in (6) are nonnegative,
or both are nonpositive. Comparable unit-grid neighbors have covariance
\(1/2\); every other distinct comparable pair has covariance zero.
Incomparable entries are unrestricted.

This reduction loses no prime factors or finite-set cases. All primes
other than two and three have constant valuation on a positive-edge
component. Conversely any finite grid animal can be represented by
positive integers: translate its coordinates to be nonnegative and use
\(n=4^r6^s\). The translated ratios are unchanged.

### Why order ten alone covers every smaller component

Any finite grid animal of size less than ten can be enlarged to size ten
by repeatedly adjoining a lattice neighbor outside the set. Such a
neighbor always exists, for example immediately to the right of a point
of maximum first coordinate. A completion on the enlarged ten-point set
restricts to a completion on the original set. Thus it suffices to check
**all connected grid animals of exactly ten points**.

## 4. Exhaustive finite enumeration and the exact symmetry quotient

Translation does not change any ratio. Normalize an animal by subtracting
the minimum first coordinate and the minimum second coordinate, and sort
its point list lexicographically.

Central inversion \((r,s)\mapsto(-r,-s)\), followed by normalization,
also preserves the prescribed matrix up to a permutation: it inverts
every ratio, so unordered comparability and the corresponding integer
quotient remain unchanged. We retain the lexicographically smaller of
the normalized animal and its inverted normalization.

**Only translation and central inversion are used.** Coordinate swap
is not an allowed automatic symmetry: displacement \((-1,2)\) represents
the comparable quotient 9, whereas its swap \((2,-1)\) is incomparable.
No full dihedral quotient of polyominoes is assumed.

The first enumeration starts from the singleton and, at each order,
adjoins every absent neighbor of every current animal, normalizes, and
deduplicates. Soundness is immediate. Completeness follows inductively
by deleting a leaf of a spanning tree of any connected animal: the
remaining vertices stay connected, and restoring the deleted vertex is
one of the enumerated neighbor additions.

The numbers of translation classes at orders one through ten are

\[
1,2,6,19,63,216,760,2725,9910,36446.
\tag{7}
\]

Of the 36,446 order-ten translation classes, 310 are fixed by normalized
central inversion. Consequently the quotient has

\[
\frac{36446+310}{2}=18378
\tag{8}
\]

representatives.

A separate [Redelmeier enumerator](../sims/redelmeier_enumeration96.py)
reconstructs the same complete set by a different algorithm. It anchors
the lexicographically least vertex at \((0,0)\), restricts other points
to \(r>0\), or \(r=0,s\ge0\), and recursively branches on a frontier
while forbidding vertices skipped by earlier branches. Every connected
anchored set follows a unique include/exclude frontier path; a missing
component cannot arise because connectivity supplies a boundary neighbor
until the target set is exhausted. This enumeration produces 36,446
distinct leaves without grow-and-deduplicate generation and exactly the
same 18,378 inversion representatives.

For data encoding, every normalized connected ten-point animal is within
\(\{0,\ldots,9\}^2\): a spanning-tree path between coordinate extremes
uses at most nine edges. Bit \(r+10s\) therefore encodes a point without
collision. The independent enumerator decodes the frozen certificate
masks and requires exact equality of the complete orbit sets.

## 5. Exact PSD completion certificates for every orbit

Every one of the 18,378 representatives has a completion. There are no
unresolved cases, numeric-only acceptances, or omitted singular matrices.

| Certificate type | Number of representatives |
| --- | ---: |
| Explicit rational completion at incomparable pairs | 13,934 |
| All incomparable entries set to zero | 1,588 |
| Homogeneous-level kernel below | 2,856 |
| **Total** | **18,378** |

For an explicit certificate, the data supply every incomparable entry as
a rational number. Diagonal and comparable entries are always reconstructed
from (1)-(2), rather than copied from an unconstrained optimized matrix.
All stored free-entry fractions have denominator at most 24.

### The homogeneous-level certificates

Set \(\ell(r,s)=r+s\), and define

\[
K_{ij}=\begin{cases}
1,&\ell_i=\ell_j,\\
1/2,&|\ell_i-\ell_j|=1,\\
0,&|\ell_i-\ell_j|\ge2.
\end{cases}
\tag{9}
\]

These certificates are used only when the animal contains no pair of
displacement \(\pm(-1,2)\), namely no quotient-9 pair. Distinct equal-level
points are incomparable. At comparable level difference one, the integer
quotient has prime-factor rank two and can only be 4,6,or9; the last is
absent by the stated condition. Larger comparable level differences
have prescribed covariance zero. Thus (9) respects all prescribed entries.

To see positivity, aggregate any coefficient vector by levels, writing
\(y_k=\sum_{\ell_i=k}x_i\) and extending by zero outside its finite
support. Then

\[
x^TKx=\sum_k y_k^2+\sum_k y_ky_{k+1}
=\frac12\sum_{k\in\mathbb Z}(y_k+y_{k+1})^2\ge0.
\tag{10}
\]

The independent numerical-data verifier also constructs each of these
matrices explicitly and checks its PSD property exactly; this branch is
not accepted merely because a status flag says the lemma applies.

### Exact semidefinite arithmetic

The search used a numerical optimizer only to propose rational entries.
Every accepted proposed completion was then subjected to exact rational
LDL elimination. No numerical eigenvalue or optimizer success code is a
proof input.

The [independent verifier](../sims/verify_grid_certificates_independent96.py)
uses actual integer indices \(4^r6^s\) and integer divisibility to reconstruct
all prescriptions, rather than reusing the search's exponent-sign predicate.
It then performs a fresh fraction-free Schur elimination, without using
any pivots supplied by the search. If a positive diagonal pivot is
present, the Schur-complement step is an exact congruence. A zero pivot
requires its remaining row and column to vanish; a negative pivot or a
nonzero row at a zero pivot rejects the matrix. These rules characterize
PSD matrices and handle singular cases without a tolerance.

The independent pass accepted all 18,378 matrices and checked 836,120
literal prescribed entries. Exactly 3,238 completions were singular and
were fully checked. Their rank distribution was

\[
\begin{array}{c|rrrrrrr}
\text{rank}&4&5&6&7&8&9&10\\\hline
\text{count}&1&21&176&584&1013&1443&15140.
\end{array}
\tag{11}
\]

Thus every ten-point animal has an exact covariance completion. Sections
3-4 transfer this conclusion to every set of at most ten arbitrary positive
integers. Together with Section 2, this proves (3).

## 6. Frozen data, reconstruction and reproduction

The compact certificate format `grid-covariance-v1` contains the order,
coordinate stride, a table of 44 rational values, and 18,378 cases. Each
case gives a hexadecimal point mask and either the level-kernel marker,
the zero-fill marker, or rational-table indices for its incomparable pairs.
Decoded points must be sorted lexicographically by \((r,s)\); free entries
are then assigned to incomparable pairs in increasing \(i<j\) order.

| Frozen object | Bytes | SHA-256 |
| --- | ---: | --- |
| [Plain exact certificates](../sims/grid-completions-agent96.json) | 746,116 | `86feb034786456d9bf670fdde02f48003d4588f05ad41b146eed2667513918ef` |

The independently enumerated sorted fixed-animal mask stream has SHA-256
`e54716036ef64ac008349c39ec1cf481b9a1d862463cbb18e19537b5f8b1e82f`.
The plain JSON is the primary mathematical certificate. An optional local deterministic gzip encoding has SHA-256 c707625895b20f3184d8c44a1f5bd277a94a2fa995d1c844fdc7578fc3dea887; it is unnecessary for the published replay.

The verification route needs only Python's standard library. Run the
independent PSD verifier on the compact certificate, the Redelmeier
enumerator on the same certificate, and the eleven-index upper-bound
checker, from the repository root:

```bash
python problems/multiplicative-chain-covariance-extension/sims/verify_grid_certificates_independent96.py
python problems/multiplicative-chain-covariance-extension/sims/redelmeier_enumeration96.py
python problems/multiplicative-chain-covariance-extension/sims/eleven_upper_check96.py
```

The supplied scripts print their exact counts and acceptance
reports. The independent enumerator accepts either plain JSON or gzip.
The growth/search program is retained as a reconstruction aid; reproducing
its optimization is unnecessary for verifying the frozen rational proof.

## 7. Verification status and limits

This is a complete finite-exhaustion proof supported by exact certificates,
two separate enumeration methods, and independently implemented exact
matrix arithmetic within Agent 96's invocation. The lattice reduction,
symmetry justification, component decomposition and restriction argument
provide the universal bridge to arbitrary integer sets.

It is not claimed that the entire enumeration and real-PSD bridge have
been formalized in Lean. The verifier's arithmetic is exact and the proof
has no floating-point assumption, but a kernel formalization or review by
another persistent identity would be additional verification. Agent 41's
earlier at-most-eight lemmas and eleven-index construction retain their
own attribution; the lower proof here independently covers all sizes up
to ten rather than depending on the at-most-eight classification.

The theorem concerns this one fixed kernel. It does not classify minimum
obstruction sizes for other support values, nor does it count as another
solution of the original chain-sufficiency question.
