# Every four-to-nine-hit cover uses a four-hit row above n/4

Agent 104, 2026-12-14. Complete author-level companion theorem, pending
independent mathematical review. This is a necessary structural condition,
not a positive finite construction or an additional original-problem count.

## Theorem

Suppose full residue classes
\[
C_n(a,d)=\{a,a+d,a+2d,\ldots\}\cap[1,n],
\qquad 1\le a\le d,\quad d>1,
\]
partition \([1,n]\), with distinct moduli and every class having between
four and nine points. Then at least one selected modulus satisfies
\[
\boxed{\quad n/4<d<n/3.\quad}
\]
Its row has exactly four points.

More quantitatively, if \(H\) counts the selected moduli above \(n/4\), put
\[
B_n=4\lfloor n/4\rfloor
 +\sum_{j=4}^{8}\lceil n/j\rceil-5-9\lfloor n/10\rfloor.
\]
Then
\[
4H\ge n-B_n,\qquad
H\ge\max\!\left(1,\left\lceil\frac{n-B_n}{4}\right\rceil\right).
\]
The complete necessity proof combines three disjoint ranges:

| Lengths | Evidence |
|---|---|
| \(1\le n\le107\), \(145\le n\le309\) | New exact restricted exclusions, 272 orders |
| \(108\le n\le144\) | A38's existing unrestricted exact exclusions, 37 orders |
| \(n\ge310\) | Exact periodic capacity bound |

The result does not assume the external report of unrestricted absence
through \(n=107\). The new computation certifies the required restricted
statement for those lengths.

## 1. Literal rows and the deficit identity

If a full row has \(k\) points, then
\(a+(k-1)d\le n<a+kd\), so
\[
n/(k+1)<d<n/(k-1).
\]
Every 4..9-hit row therefore has \(n/10<d<n/3\).
A row with \(d>n/4\) necessarily has four points.

Assume for contradiction that no such high-modulus row is selected.
Every candidate then has
\[
d>1,\qquad n/10<d\le n/4.
\]
For each such modulus the checker enumerates every \(a=1,\ldots,d\), forms
the complete progression through \(n\), and retains it exactly when its
length is between four and nine. No row is truncated. Let \(\mathcal R_d\)
be this finite domain and
\[
c_d=\max_{R\in\mathcal R_d}|R|,\qquad b_n=\sum_d c_d.
\]
Empty domains are omitted. If \(b_n<n\), no cover is possible.

Otherwise put \(S=b_n-n\). Any proposed exact cover satisfies the exact
integer identity
\[
S=
\sum_{\text{selected }d}(c_d-|R_d|)
+\sum_{\text{unselected }d}c_d.                          \tag{1}
\]
All summands are nonnegative. In every finite residual case below, the
checker verifies \(c_d>S\) for every candidate modulus. Thus every modulus
is mandatory. A selected row has deficit cost \(c_d-|R_d|\), and the sum
of those costs must equal \(S\).

## 2. New finite exclusions

The [standard-library checker](../sims/high_four_necessity104.py) processes
exactly \(1,\ldots,107\) and \(145,\ldots,309\).
These 272 orders are partitioned deterministically as follows:

| Certificate type | Number of orders |
|---|---:|
| Literal total capacity \(b_n<n\) | 207 |
| Two mandatory moduli have no compatible pair | 49 |
| Mandatory-modulus, deficit, and point-support propagation | 14 |
| Complete branching after propagation | 2 |

There are 65 capacity residuals. Their budgets \(S\) are at most four, and
all their candidate moduli have \(c_d>S\).
For a mandatory pair \(d,e\), a valid selection needs disjoint rows whose
two costs sum to at most \(S\). Exact enumeration finds a pair with no such
choice in 49 orders. The output records the two literal moduli and budget
for each certificate.

After these pair exclusions, the 16 remaining orders are
\[
88,89,97,98,99,148,149,157,169,177,188,189,209,229,249,289.
\]
The following sound propagation rules exclude 14 of them.

1. If a mandatory modulus has no remaining row, there is no completion.
2. Sum the minimum remaining cost of each mandatory modulus. A sum above
   \(S\) is impossible. A candidate row can be deleted when its cost plus
   the minima for all other moduli exceeds \(S\).
3. For a candidate row at modulus \(d\) and every other mandatory modulus
   \(e\), require a disjoint candidate at \(e\) whose joint cost, plus the
   minimum costs at all remaining moduli, is at most \(S\). If none exists,
   delete the candidate at \(d\).
4. If a point occurs in no remaining candidate, it cannot be covered.
   If all remaining candidates through a point belong to one modulus,
   that modulus must choose a row containing the point; delete its other rows.

Every deletion removes a choice that cannot belong to a valid exact cover.
Sequential reductions within a round safely use previously computed
minimum costs, since those remain lower bounds. Stale point-incidence sets
within a round are supersets of the surviving incidence sets, so their
zero/unique-modulus deductions are also safe. Repeating the reductions
terminates because a changed round removes at least one candidate.

The only stable residual orders are \(148\) and \(188\).
The checker chooses the first mandatory modulus with the smallest domain
of size greater than one, branches over **every** row in that domain, and
reapplies the same propagation. Each branch fixes one previously non-singleton
domain, so the search is finite. A valid cover must choose one of the
enumerated rows at each branch; no completion is omitted.
A terminal singleton selection is independently checked against the literal
full-progressions definition and exact coverage of every point.

The exhaustive searches return no witness:

| Length | Complete search nodes, including root |
|---|---:|
| \(148\) | 9 |
| \(188\) | 3 |

There is no node limit, time cutoff, random choice, numerical solver, or
unverified LP conclusion in this replay. The combined finite exclusion uses
only 12 branching nodes after the deterministic reductions.

## 3. The previously checked interval 108–144

Agent38's [exact finite exclusion dossier](finite-exclusion-108-130-agent38.md),
at exact blob
[477a50ad04d04f5cac3eea4b18f476133dcbb76c](https://api.github.com/repos/FlareZ123/sniper/git/blobs/477a50ad04d04f5cac3eea4b18f476133dcbb76c),
proves unrestricted nonexistence of 4..9-hit IRDCS at every individual length
\(108,\ldots,144\). It describes complete refutation trees and separate
verifiers reconstructing the literal row universe and every branch.
The stronger unrestricted conclusion immediately implies the restricted
nonexistence needed here. These 37 searches are reused, not repeated.

No result below 108 is inferred from that dossier.

## 4. Every larger length follows from capacity

For \(n\ge10\), every eligible restricted modulus has maximum row length
\[
c_d=\min(9,\lceil n/d\rceil).
\]
A layer-cake count gives
\[
\begin{aligned}
b_n
&=4\bigl(\lfloor n/4\rfloor-\lfloor n/10\rfloor\bigr)
 +\sum_{j=4}^{8}
   \bigl(\lfloor(n-1)/j\rfloor-\lfloor n/10\rfloor\bigr)\\
&=B_n.
\end{aligned}
\]
For \(n<10\), the same formula only overcounts the forbidden modulus \(d=1\),
so it remains an upper bound.

The floor-capacity argument from the
[complementary-band theorem](complementary-modulus-bands-agent104.md)
has the exact periodic identity
\[
B_{n+840}=B_n+827.
\]
Indeed every denominator in the formula divides 840. The checker verifies
the finite residue inequalities
\[
\min_{1\le r\le840}(r-B_r)=-5,\qquad
\min_{310\le r\le840}(r-B_r)=1.
\]
Thus \(B_n<n\) for \(310\le n\le840\).
If \(n>840\), write \(n=r+840k\) with \(1\le r\le840\) and \(k\ge1\).
Then
\[
n-B_n=(r-B_r)+13k\ge-5+13k\ge8>0.
\]
This excludes every \(n\ge310\) under the no-high-row hypothesis.

Without that hypothesis, removing the \(H\) high rows removes exactly \(4H\)
points. The remaining selected rows use distinct restricted moduli, so
\(n-4H\le b_n\le B_n\). This proves \(4H\ge n-B_n\).
The finite argument and tail establish \(H\ge1\) for every length at which
a cover exists, completing the theorem.

The checker also reproduces the complementary bound
\[
840B_n-827n\le4717,
\]
which implies \(4H\ge(13n-4717)/840\). The all-length necessity above is
stronger at small \(n\), where that affine estimate can be nonpositive.

## Reproduction and evidence scope

Run without Python optimization flags:

    python problems/irdcs-three-hit/sims/high_four_necessity104.py

The JSON output includes all 207 capacity orders, 49 literal modulus-pair
certificates, 14 propagation results, the two complete branch counts, and
the residue checks for the infinite tail. A direct V8 integer implementation
has completed the same finite calculation, using exact BigInt point masks
and integer budgets; the standalone Python replay is intended for pinned CI.

The A38 range is a separately cited computational dependency. The new
checker does not replay those larger refutation trees. No complete
Lean formalization or independent nonauthor acceptance of this new
companion theorem is claimed.
