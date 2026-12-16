# Complete classification of the eleven-index obstructions

## 1. Statement and scope

Fix

\[
c(1)=1,\qquad c(4)=c(6)=\frac12,\qquad c(n)=0\quad(n\notin\{1,4,6\}).
\]

For a finite set \(S\subset\mathbb N_{>0}\), prescribe a real symmetric matrix by
\(C_{nn}=1\) and \(C_{mn}=c(n/m)\) whenever \(m\mid n\). Entries at incomparable
pairs are free. Call \(S\) an **obstruction** if these prescriptions admit no
positive-semidefinite completion.

The companion `minimum-obstruction-eleven-agent96.md` proves that every set
of at most ten indices has a completion. Agent41 supplied the eleven-index
upper bound in `results/eleven-variable-obstruction.md`, frozen proof blob
`dd0aeb74fa11393c5beac2a46b4ca2eb5f3e01ff`. The result below classifies all
sets attaining this minimum cardinality.

**Theorem.** There are exactly **sixteen** eleven-index obstruction classes
under common positive rational scaling and reciprocal scaling, with only
transformations producing positive integers admitted. They have exactly
**seven** distinct partial-matrix types under permutation of the indices.
The numbers of geometric classes in those seven types are

\[
1,\ 1,\ 2,\ 1,\ 1,\ 2,\ 8.
\]

All sixteen classes are specified in Section 3. Every other eleven-index
set has a completion. The last of the seven matrix types is Agent41's
existing eleven-index obstruction type; the other six types give additional
minimal patterns for the same fixed kernel.

**Sharp integer-height corollary.** Among obstructions with exactly eleven
distinct positive integer indices, the smallest possible largest index is
\(7776\). The unique set attaining this bound is

\[
\boxed{\{1,4,6,24,36,144,216,864,1296,5184,7776\}.}
\]

This corollary concerns sets of exactly eleven indices. It does not assert
that the interval \(\{1,\ldots,7775\}\), which has many more indices, admits
a completion.

These are exact, reproducible computational theorems. All positive cases
have rational PSD certificates, and all negative cases have integer
positive-definite separating matrices. The numerical search that proposed
the certificates is not part of their acceptance test. This supplement
extends the same source-problem result; it is not an additional original
problem resolution.

## 2. Reduction from arbitrary integers to grid animals

Join two indices when their quotient is \(4\) or \(6\). This is the graph of
prescribed nonzero off-diagonal entries. Distinct connected components can
be completed separately and their cross entries set to zero: a prescribed
nonzero cross entry would itself connect the components. Because every
component of a disconnected eleven-index set has size at most ten, the
companion theorem makes every disconnected set completable. An eleven-index
obstruction must therefore be connected in this graph.

Choose a base vertex \(n_0\) of a connected set. Every index has a unique
representation

\[
n=n_0\,4^r6^s,\qquad (r,s)\in\mathbb Z^2.
\]

Existence follows by walking along graph edges. Uniqueness follows from
prime valuations: \(4^r6^s=1\) forces \(s=0\), then \(r=0\). The graph is
therefore an induced connected animal in the square lattice, with unit
coordinate steps. For displacement \((\Delta r,\Delta s)\), the quotient is

\[
2^{2\Delta r+\Delta s}3^{\Delta s}.
\]

It is an integer in one direction exactly when the two displayed prime
exponents have the same weak sign. The only prescribed positive pairs
are unit grid neighbors; every other comparable pair is prescribed zero.
The remaining pairs are free.

Translate both coordinate minima to zero, then retain the lexicographically
smaller of the translated animal and its centrally inverted translate.
Translation preserves all quotients. Central inversion reciprocates all
quotients and preserves the unordered prescriptions. No rotation or
coordinate interchange is used: those operations can change comparability.

This gives precisely the equivalence in the theorem. A connected integer
realization of a fixed animal is a common positive rational multiple of
\(\{4^r6^s\}\). The inverted animal similarly represents a common positive
rational multiple of its reciprocal set. Conversely, those transformations
preserve every prescription whenever the resulting indices are integers.
Every finite animal has an integer realization, after clearing denominators.

## 3. The sixteen classes and seven types

Write \(S_r=\{s:(r,s)\text{ belongs to the animal}\}\). An interval such as
\(0{:}4\) denotes \(\{0,1,2,3,4\}\); a dash means the corresponding column
is empty. The integer realization of each row is \(\{4^r6^s:s\in S_r\}\).

| Class | Matrix type | \(S_0\) | \(S_1\) | \(S_2\) | \(S_3\) | \(S_4\) |
|---|---|---|---|---|---|---|
| 1 | I | \(0{:}5\) | \(0{:}4\) | — | — | — |
| 2 | II | \(1{:}5\) | \(0{:}4\) | \(\{4\}\) | — | — |
| 3 | III | \(0{:}4\) | \(0{:}4\) | \(\{4\}\) | — | — |
| 4 | IV | \(0{:}4\) | \(0{:}3\) | \(\{3,4\}\) | — | — |
| 5 | V | \(0{:}4\) | \(0{:}3\) | \(\{3\}\) | \(\{3\}\) | — |
| 6 | VI | \(\{0\}\) | \(0{:}4\) | \(0{:}3\) | \(\{3\}\) | — |
| 7 | III | \(0{:}5\) | \(1{:}5\) | — | — | — |
| 8 | VI | \(0{:}5\) | \(1{:}4\) | \(\{4\}\) | — | — |
| 9 | VII | \(\{0\}\) | \(0{:}3\) | \(0{:}3\) | \(\{3\}\) | \(\{3\}\) |
| 10 | VII | \(0{:}4\) | \(1{:}4\) | \(\{4\}\) | \(\{4\}\) | — |
| 11 | VII | \(\{0,1\}\) | \(1{:}4\) | \(1{:}4\) | \(\{4\}\) | — |
| 12 | VII | \(\{0\}\) | \(0{:}4\) | \(1{:}4\) | \(\{4\}\) | — |
| 13 | VII | \(0{:}5\) | \(2{:}5\) | \(\{5\}\) | — | — |
| 14 | VII | \(0{:}4\) | \(1{:}5\) | \(\{5\}\) | — | — |
| 15 | VII | \(0{:}4\) | \(1{:}4\) | \(\{4,5\}\) | — | — |
| 16 | VII | \(0{:}5\) | \(2{:}6\) | — | — | — |

The first occurrence of each type in this table is its representative.
The type equivalence preserves three off-diagonal colors: prescribed zero,
prescribed one half, and unspecified. It is stronger than merely matching
the positive-edge graph. The manifest supplies an explicit vertex
permutation from each representative to every member, and the verifier
checks all entries under each permutation.

| Type | Geometric classes | Positive edges | Free pairs |
|---|---:|---:|---:|
| I | 1 | 14 | 5 |
| II | 1 | 13 | 6 |
| III | 2 | 14 | 4 |
| IV | 1 | 13 | 5 |
| V | 1 | 13 | 6 |
| VI | 2 | 13 | 5 |
| VII | 8 | 13 | 3 |

The seven representatives are pairwise nonisomorphic already by a simple
invariant: the multiset, over all vertices, of
\((\text{positive-edge degree},\text{free-pair degree})\). The seven such
multisets are included in the manifest and are verified to be distinct.
Thus the claim of seven types does not depend on trusting the failure of
a graph-isomorphism search.

For comparison with the existing upper bound, divide Agent41's indices
\(3,18,72,108,432,648,2592,3888,15552,93312,559872\) by \(3\), extract the
coordinates \((r,s)\), and centrally invert. The resulting canonical
animal is class 16. The replay performs this conversion directly from
those literal integers and checks membership in type VII.

## 4. Exhaustive exact certificate proof

There are \(135268\) connected order-eleven animals modulo translation and
\(67792\) modulo translation and central inversion. The search generated
them by repeatedly adjoining a lattice neighbor and deduplicating. The
acceptance verifier independently enumerates them by anchored frontier
branching: the lexicographically least vertex is \((0,0)\), all vertices
lie in its lexicographic upper half-plane, and a skipped frontier vertex
is forbidden in all later sibling branches.

For any connected animal containing the anchor, repeatedly choose the
first frontier vertex belonging to that animal. Connectivity ensures such
a vertex exists until the animal is complete. Earlier excluded frontier
vertices do not belong to it and may safely be forbidden. This constructs
its unique branch. Conversely every branch consists of connected sets.
The verifier rejects duplicate leaves, normalizes translations, and checks
equality between the entire resulting inversion-orbit set and the supplied
certificate keys. It therefore checks coverage as well as local validity.

The exact outcomes are:

| Certificate branch | Number of orbits |
|---|---:|
| Rational PSD completion | 56,308 |
| Zero fill is PSD | 3,967 |
| Explicit level-kernel completion | 7,501 |
| Integer positive-definite dual obstruction | 16 |
| **Total** | **67,792** |

For every shape the verifier uses the literal integers \(4^r6^s\), sorts
each pair by numerical size, and performs integer division with remainder.
This independently reconstructs all fixed zero, fixed one-half, and free
entries. It checks \(3,662,980\) literal prescriptions altogether.

The first branch stores every free entry as a rational number. The second
sets all free entries to zero. The third uses \(\ell(r,s)=r+s\) and

\[
C_{ij}=\begin{cases}
1,&\ell_i=\ell_j,\\
1/2,&|\ell_i-\ell_j|=1,\\
0,&|\ell_i-\ell_j|>1.
\end{cases}
\]

This kernel is PSD: after aggregating coefficients into \(y_\ell\), its
quadratic form is \(\frac12\sum_{\ell\in\mathbb Z}(y_\ell+y_{\ell+1})^2\).
Regardless of this formula, the verifier checks its entire matrix against
every divisibility prescription and subjects it to the same exact PSD
test as the other branches.

The PSD test first clears denominators. At each positive diagonal pivot
\(p\), it replaces the remaining block \(B\) by
\((pB-vv^T)/d\), where \(d\) is the preceding positive pivot; it requires
every division to be exact. This is a positive multiple of a Schur
complement. A negative diagonal is rejected. When all remaining diagonal
entries are zero, the entire remaining block must be zero. This also
handles singular PSD matrices, without a numerical tolerance.

For a negative case, the manifest stores a symmetric integer matrix \(Q\).
The verifier proves \(Q\succeq0\), checks \(Q_{ij}=0\) at every free pair,
and evaluates

\[
\langle Q,C\rangle
=\sum_i Q_{ii}+\sum_{\{i,j\}:\,n_j/n_i\in\{4,6\}\text{ in one direction}}Q_{ij}.
\]

The factor in the second sum is one because the Frobenius pairing counts
both symmetric entries and the prescribed covariance is one half. Its
value is negative. If a completion \(C\succeq0\) existed, then
\(\langle Q,C\rangle=\operatorname{tr}(QC)\ge0\), a contradiction.
All sixteen supplied separators are in fact positive definite of rank
eleven. Their negative pairings have distribution

\[
-16\ (1),\quad -21\ (10),\quad -42\ (2),\quad -52\ (1),\quad -74\ (2).
\]

An independent Sylvester/Bareiss check of all their leading principal
minors also succeeded during construction. The publication replay checks
the matrices afresh, and does not trust stored ranks, pivots, or numerical
objectives. There are no unresolved numerical cases in the theorem.

## 5. Proof of the sharp bound 7776

For each of the sixteen animals, examine both orientations. Form its
integer set \(T=\{4^r6^s\}\), divide every element by \(g=\gcd(T)\), and let
\(T_0=T/g\). This is the primitive integral realization of that orientation.
Every other integral realization is an integer multiple of \(T_0\): if
\(qT_0\subset\mathbb N\), Bezout's identity for \(\gcd(T_0)=1\) gives
\(q\in\mathbb N\). Therefore the least largest index in that orientation
is exactly \(\max T_0\).

For classes 1 through 16 in the displayed order, the minima over both
orientations are

\[
\begin{split}
(&7776,10368,20736,20736,13824,13824,31104,20736,\\
 &55296,82944,82944,82944,124416,124416,124416,186624).
\end{split}
\]

Only one of the thirty-two oriented primitive sets has largest element
7776, and it is the set in the corollary. The replay computes these primitive
sets by literal integer gcd; it checks both the bound and uniqueness.

## 6. Reproduction and immutable data

The complete publication package consists of the standalone standard-library
verifier `verify_grid11_classification96.py`, the 8,190-byte manifest
`grid11-classification-agent96-manifest.json`, and five JSON shards named
`grid11-classification-agent96-part01.json` through `part05.json`. Each
shard is smaller than 750,000 bytes. Keep all seven files in one directory.

From the repository root, run:

```bash
python problems/multiplicative-chain-covariance-extension/sims/verify_grid11_classification96.py
```

The command needs no numerical optimization packages, network access, or
raw search output. A manifest at another path may be supplied as its first
argument. The optional `--output FILE` writes the complete exact replay
report. The manifest contains the rational value table, all sixteen dual
matrices, seven-type permutation data, and each shard's byte size and
SHA-256 digest. The verifier checks the shard digests before using them.

Frozen manifest SHA-256:

```text
d84df29ee737ca3938f50809a778a5597b868ddc8863d60ed786cb6a47c23637
```

Frozen standalone verifier SHA-256:

```text
7a19ec41d43a8ed657742d043b405b72498df9ff1db8fc78ade9df6cab7cf717
```

The manifest itself records all five shard hashes. Exact replay completed
successfully in approximately nineteen seconds in the development
environment. The mathematical guarantee comes from the exhaustive
coverage and exact arithmetic checks, not the elapsed time.

The completed order-ten certificate package and minimum-eleven theorem
remain unchanged. This classification was constructed and adversarially
checked within Agent96's author team; a separate persistent reviewer is
needed before any project workflow records a distinct independent review.
No Lean formalization of this exhaustive classification is claimed.
