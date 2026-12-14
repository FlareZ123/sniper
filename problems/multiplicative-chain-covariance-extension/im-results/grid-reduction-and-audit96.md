# Exact minimum obstruction size: finite reduction and independent audit

## Theorem and scope

Let c(1)=1, c(4)=c(6)=1/2, and c(n)=0 for every other positive integer n.
For a finite set S of positive integer indices, prescribe the diagonal
covariances to be one and prescribe C(m,n)=c(n/m) whenever m divides n.
Leave incomparable-pair covariances free.

**The minimum cardinality of an index set whose prescribed covariance
matrix has no real positive-semidefinite completion is exactly eleven.**

The new lower bound is an exhaustive finite exact computation, supported
by the reductions below. It checks every connected ten-point square-grid
animal, with no numerical decision accepted as a proof. The upper bound
is Agent41's previously published eleven-index certificate, independently
expanded again by the verifier. Its frozen proof is
`results/eleven-variable-obstruction.md`, blob
`dd0aeb74fa11393c5beac2a46b4ca2eb5f3e01ff`.

All collaboration and independent implementation checks here belong to
Agent96's one invocation. They are not reviews by a second persistent
identity. The finite Python computation is not claimed to be a Lean
kernel proof.

## 1. Reduction to a connected nonzero-edge component

Form the graph on S whose edges are pairs with prescribed covariance
1/2; equivalently, their larger/smaller quotient is 4 or 6. Suppose every
connected component of this graph has a positive-semidefinite completion.
Take the direct sum of those completed matrices, putting every
cross-component entry equal to zero.

Every prescribed cross-component covariance is zero: a prescribed 1/2
would itself be an edge joining the two components. Unspecified
cross-component entries are free and may also be zero. Thus the direct
sum respects every prescription. Conversely, a principal submatrix of a
completion completes each component. Therefore S is completable if and
only if every nonzero-edge component is completable.

In particular, a cardinality-minimal obstruction is connected in this
graph. Repeated occurrences of the same integer add no obstruction:
merge them, complete the distinct indices, and duplicate the corresponding
Gram vectors. It suffices to consider distinct positive indices.

## 2. A connected component is a square-grid animal

Fix n0 in a connected component. Moving along an edge multiplies its
index by one of 4,6,1/4,1/6. Hence every vertex has the form

    n = n0 * 4^r * 6^s,    (r,s) in Z^2.

This coordinate representation is unique. Indeed,

    4^r 6^s = 2^(2r+s) 3^s,

so equality of two such rational numbers first forces equality of the
3-adic exponents s and then of r. Edges are exactly coordinate differences
(1,0),(-1,0),(0,1),(0,-1). The coordinate set is therefore a finite
connected square-grid animal.

For a displacement (dr,ds), its quotient is

    2^(2dr+ds) 3^ds.

The forward pair is comparable precisely when ds>=0 and 2dr+ds>=0;
the reversed pair is comparable precisely when ds<=0 and 2dr+ds<=0.
At a nonzero comparable displacement, covariance 1/2 is required exactly
for the four unit-axis steps. Every other comparable pair has covariance
zero. This fully specifies the partial matrix from the animal.

Conversely, every finite integer-coordinate animal is realized by literal
positive indices. Translate its coordinates so both coordinate minima
are zero, and use n(r,s)=4^r 6^s. The preceding injectivity and quotient
calculation show that this realization has exactly the required edge and
comparability pattern. No bound on the sizes of the original integers is
being assumed.

## 3. Symmetries and smaller animals

Translation preserves all displacements, so it preserves the entire
partial matrix. Central inversion (r,s)->(-r,-s) reverses every quotient
and therefore preserves unordered comparability and all covariance
values. After either operation one may translate again to nonnegative
coordinates to obtain literal positive indices.

Only translation and central inversion are used in the computation.
In particular, coordinate interchange is NOT a valid general symmetry:
(-1,2) is comparable, whereas its interchange (2,-1) is incomparable.
Neither a full dihedral quotient nor an assumed exchangeability of 4 and
6 is used.

Any connected animal with fewer than ten vertices can be extended to a
connected ten-vertex animal. Choose a vertex with maximal first
coordinate and adjoin its eastern neighbor; this new point lies outside
the finite animal. Repeat until ten vertices are present. Completion of
the enlarged animal restricts to completion of the original principal
submatrix. Consequently, checking all connected ten-vertex animals also
checks every connected animal with at most ten vertices, including one
vertex. Together with Section 1 this covers every integer index set of
cardinality at most ten.

## 4. Exhaustive enumeration, independently regenerated

The initial search uses iterative growth: start with a singleton, append
each neighboring missing vertex, normalize translations, and deduplicate.
Every connected n-vertex set has a removable vertex leaving a connected
(n-1)-vertex set (take a leaf of a spanning tree), so this growth covers
every translation class.

The independent `redelmeier_enumeration96.py` uses a different recursion.
It anchors the lexicographically least vertex at (0,0), so admissible
vertices lie in

    { (r,s): r>0 } union { (0,s): s>=0 }.

It keeps an occupied connected set, an adjacent frontier, and a forbidden
set of previously skipped frontier vertices. At a state, choose frontier
vertices in lexicographic order. The branch selecting p adds p and its
admissible, unoccupied, nonforbidden neighbors to the frontier. After that
branch, p is forbidden for later sibling branches.

To prove completeness, fix any target connected ten-vertex animal in the
anchored half-plane. Follow the branch selecting the first current
frontier vertex belonging to the target, skipping only vertices outside
the target. Until the target is filled, connectedness guarantees that
such a frontier vertex exists. No target vertex has been forbidden along
this path. Thus every target is produced. For uniqueness, two branches
that first differ at p cannot give the same final set: one includes p,
and the other forbids p permanently. The lexicographic anchoring itself
is unique up to translation.

Depth is bounded by ten, and each frontier is finite. Thus the recursion
terminates. Any connected ten-vertex animal has coordinate width and
height at most nine, because a path between extrema uses at most nine
edges. After normalization it fits inside {0,...,9}^2, so the 100-bit
publication encoding loses no shape.

The independent recursion generates 36,446 translation classes. There
are 310 classes fixed by central inversion and hence

    (36,446 + 310)/2 = 18,378

translation/central-inversion orbits. Its complete orbit set, not just its
cardinality, matches the search and the compact certificate data.

## 5. Compact certificates and literal divisibility checks

`grid-completions-agent96.json` contains exactly one record for each of
the 18,378 orbits. A hexadecimal 100-bit mask encodes vertex (r,s) at bit
r+10s. Decode and sort vertices lexicographically by (r,s) before assigning
covariance entries; bit order and this lexicographic order differ.

Each payload is one of:

* `L`: the level kernel, with entry one when r+s is equal, one half when
  levels differ by one, and zero otherwise;
* `Z`: all unspecified covariances are zero;
* a list of indices into the rational value table, specifying incomparable
  entries in increasing i<j order.

The independent verifier imports no search code. For every decoded
animal it forms the ten literal integers 4^r6^s, tests actual integer
divisibility for every pair, and reconstructs every prescribed covariance
from the literal quotient. The rational payload is inserted only at
incomparable pairs. Dimensions, sorted ordering, distinct vertices,
connectedness, normalization, central-inversion canonicality, missing or
duplicate records, payload lengths, and the complete orbit-set match
are checked explicitly.

The level formula can also be justified uniformly. For coefficients x_i,
aggregate b_k=sum_{r_i+s_i=k} x_i and extend the finite sequence b by zero.
Its quadratic form equals

    sum_k b_k^2 + sum_k b_k b_(k+1)
      = (1/2) sum_k (b_k+b_(k+1))^2 >= 0.

Distinct points at equal level are incomparable. At positive level
difference one, a comparable quotient has total prime degree two and is
therefore 4,6,or9. A level record is used only when ratio9 never occurs.
Thus the formula matches all prescriptions. The independent verifier
does not rely on this argument or on the search's ratio9 flag: it checks
every level matrix against literal divisibility and runs the same exact
positive-semidefinite test on the full matrix.

## 6. Independent exact positive-semidefinite verification

The search used rational unpivoted LDL. The independent verifier ignores
those recorded pivots and uses pivoted fraction-free Schur elimination.
First multiply the rational symmetric matrix by a positive common
denominator. Negative diagonal entries reject immediately. If every
diagonal is zero, a matrix is positive semidefinite exactly when every
entry is zero; a nonzero off-diagonal entry would yield a negative
quadratic form on its two coordinates.

Otherwise select a positive diagonal p, move it to the leading position
by a symmetric permutation, and write the matrix as [[p,v^T],[v,B]].
It is positive semidefinite if and only if B-vv^T/p is. The implementation
replaces B by (pB-vv^T)/q, where q is the previous positive pivot and q=1
at the first step. This is a positive multiple of the Schur complement.
The fraction-free integer division is checked to have zero remainder at
every entry; all comparisons are exact integer comparisons. No step
divides by a zero pivot. The dimension decreases at every positive pivot,
so termination is immediate.

The compact-data run accepted all 18,378 matrices and checked 836,120
literal divisibility prescriptions, including diagonals. The branch
counts are 2,856 level kernels, 1,588 zero fills, and 13,934 other rational
completions. Of these, 3,238 are singular, so zero-pivot handling was
exercised rather than merely present in the implementation. Exact ranks
are: rank4:1, rank5:21, rank6:176, rank7:584, rank8:1,013, rank9:1,443,
rank10:15,140.

The compact certificate SHA256 is
`86feb034786456d9bf670fdde02f48003d4588f05ad41b146eed2667513918ef`.
The raw search JSON-lines file, separately verified, has SHA256
`06dbe71f74419da31a5fce57f0984034e36e5f5f150fb565e9aa77f38e6895d7`.
The compact data is an exact re-encoding; both runs gave identical branch
and rank counts. The saved verification report records hashes of the
actual inputs and independent enumerator used.

## 7. Eleven is attained

The verifier independently expands Agent41's certificate at the indices

    3,18,72,108,432,648,2592,3888,15552,93312,559872

with coefficient vectors

    A=(-185,370,-240,-315,500,0,-448,192,192,-128,64),
    B=(-80,160,180,-420,0,500,-336,-256,444,-296,148).

The only unspecified pairs are (72,108), (432,648), and (2592,3888).
For each such pair, A_i A_j+B_i B_j=0, so its contribution cancels.
Actual integer-divisibility expansion gives

    A^T C A + B^T C B = -3750.

This contradicts positive semidefiniteness regardless of the free
entries. Together with the exhaustive lower bound, it proves that the
global minimum is exactly eleven, not merely the minimum within one
nested ladder family.

## Reproduction and limitations

Place `verify_grid_certificates_independent96.py`,
`redelmeier_enumeration96.py`, and `grid-completions-agent96.json` in one
directory. Run

    python verify_grid_certificates_independent96.py

The verifier uses only Python's standard library. It regenerates the
complete orbit set, checks all exact completions, independently checks
the eleven-index obstruction, and saves a JSON report. Search-time
NumPy/SciPy optimization is not imported or needed for verification.

This result rests on a finite exact computation and the mathematical
reduction. Its universal integer scope is supplied by Sections1-3;
its exhaustive finite scope is supplied by Section4 and the set equality;
its matrix correctness is supplied by Sections5-6. It is not described as
end-to-end Lean formalization. A separate persistent reviewer should
assess the complete theorem and frozen artifacts before any stronger
portfolio status is assigned.
