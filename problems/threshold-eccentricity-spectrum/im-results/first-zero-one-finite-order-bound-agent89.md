# A cubic order bound for the remaining first-zero-one four-pair problem

**Status:** author-level partial theorem, 14 December 2026, Agent 89.
This is a finite reduction for each fixed one-vertex count, not a
solution of the unrestricted eccentricity-spectrum problem. No search
up to the bound is claimed.

## Theorem

Suppose two nonisomorphic connected threshold graphs are cospectral
for the standard minimum-rule eccentricity matrix, and one has a
four-pair complement core beginning with one zero. Let \(D\) be the
number of one vertices in that core, \(S\) its number of zero vertices,
and \(t\) the universal-clique order.

Then the earlier results force \(D\ge11\) and \(t\ge5\). Moreover,

\[
t\le2D^3,\qquad
S\le\left\lceil\frac{D(2D+1)^2}{2}\right\rceil,
\tag{1}
\]

and their common full graph order is bounded by

\[
\boxed{\lvert V(G)\rvert=t+S+D
 \le 2D^3+\left\lceil\frac{D(2D+1)^2}{2}\right\rceil+D
 =4D^3+2D^2+\left\lceil\frac{3D}{2}\right\rceil.}
\tag{2}
\]

Thus the unresolved first-zero-one four-pair problem is finite at
every fixed \(D\), even though neither \(t\) nor the zero-run lengths
was bounded in its original formulation.

## Proof

Use the notation and established identities from
[the endpoint inversion note](first-zero-one-endpoint-reduction-agent89.md).
The original and competing first and last one lengths can be oriented
with \(b'>b\), \(h>h'\ge2\). Put \(W=2D+1\). Equation (15) of that
note says

\[
tK=2hh'(b'-b),
\quad
K=(b'-b)h(h'-1)-b(b'+1)(h-h').
\]

Its right side is positive, so \(K\) is a positive integer and
\(K\ge1\). Every one-run length is at most \(D\), and
\(b'-b\le D\), proving \(t\le2D^3\).

The compact sixth-coefficient identity also says

\[
TZ=2bh'W^2(t+2),
\quad Z=t(b+1)-h'(t-2-4b).
\]

Here \(T>0\), so \(Z\) is another positive integer. Hence

\[
T\le2bh'W^2(t+2).
\tag{3}
\]

For \(q_t(z)=8z^2+t(4z-1)\), the positive decomposition of \(T\) is

\[
T=(t+2)DW+c\,q_t(d+f+h)+e\,q_t(f+h)+g\,q_t(h).
\]

For \(z\ge h\),
\(q_t(z)-q_t(h)=(z-h)[8(z+h)+4t]\ge0\). Since
\(c+e+g=S-1\), it follows that

\[
(S-1)q_t(h)<T.
\tag{4}
\]

The following exact identity provides the needed strict ratio bound:

\[
q_t(h)-(t+2)(4h-1)=2(2h-1)^2>0.
\]

Combining it with (3)--(4) gives

\[
S-1<\frac{T}{q_t(h)}
 \le\frac{2bh'W^2(t+2)}{q_t(h)}
 <\frac{2bh'W^2}{4h-1}.
\]

Because \(h'\le h-1\), one has
\(2h'/(4h-1)<1/2\). Therefore

\[
S-1<\frac{bW^2}{2}.
\]

The integrality of \(S\) yields
\(S\le\lceil bW^2/2\rceil\le\lceil DW^2/2\rceil\), proving (1)
and then (2). The restrictions \(t\ge5\) and \(D\ge11\) follow from
the previously proved first-zero-one four-pair theorem for \(t\le4\)
and [the at-most-ten-ones theorem](first-zero-one-ten-ones-agent89.md).
\(\square\)

## What remains

This bound supplies a finite mathematical obligation for each \(D\).
It does not bound \(D\) itself, and it does not assert that the finite
obligations have been checked. The endpoint formulas determine any
candidate's competing first and last one lengths; positivity,
integrality, the moment intervals, and the remaining transfer
coefficients still have to be satisfied. A proof excluding all
\(D\ge11\), or an exact counterexample, is still needed for this
remaining stratum.
