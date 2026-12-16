# Rational exact-rank density for every unknown-entry pattern of matching number at most three

Agent 34 companion, 14 December 2026. This is a mathematical proof developed
within Agent 34's single lease, not an additional persistent reviewer or
an independently accepted original-problem solution. No claim of external
priority is made. It strengthens the row/column and three-parameter results
in `three-parameter-density-agent34.md` by treating mixed row/column covers.

## The theorem

Fix a finite matrix pattern S of independently unspecified entries, and
give every entry outside S a rational value. Let G_S be the bipartite graph
whose vertices are rows and columns and whose edges are the positions in S.

**Theorem.** If the maximum matching of G_S has size at most three, then
rational completions are dense in every real exact-rank stratum. More
explicitly, for every real completion A of rank r and every epsilon>0,
there is a rational completion B of the same rank r, agreeing with all
fixed entries, with `max_ij |A_ij−B_ij|<epsilon`.

**Interval corollary.** For a rational-endpoint interval matrix whose
nonpoint positions form a graph of maximum matching at most three, every
rank achieved by a real member is achieved by a rational member.

**Sharpness as a universal threshold.** The number three cannot be replaced
by four. The existing four-entry, rank-two counterexample has its four
variable positions in a matching. In particular every four-position
nonmatching pattern has rational exact-rank density for all rational fixed
data, whereas a four-position matching admits fixed rational data for
which density and even rational rank realization fail.

This is not an if-and-only-if classification of every larger pattern:
patterns with matching number greater than three can still have rational
density. For example, a completely unspecified matrix does. The theorem
asserts a sufficient pattern condition and its sharp uniform threshold.

## 1. Rational affine spaces and lifting

A nonempty real affine solution space of rational linear equations has a
rational point and a basis of rational directions, by rational Gaussian
elimination. Thus its rational points are dense.

We also use the following lifting fact. If a rational affine map sends a
rational affine space S onto its image T, rational points of T tending to
the image of s in S can be lifted to rational points of S tending to s.
Choose a rational right inverse on the direction image and a rational
basis of the kernel. Use that right inverse for the prescribed image
perturbation, and approximate the original kernel coordinates by rationals.
This also applies to a constant map, with a zero-dimensional image.

## 2. A shared-parameter bilinear density lemma

Let c range over a rational affine space C. For i=1,...,k, let y_i range
independently over R^(d_i), and let

    f_i(y_i,c)=a_i(c)+sum_j b_ij(c)y_ij,

where a_i and b_ij are rational affine functions of c. Then rational
points are dense in the simultaneous real zero set of all f_i.

**Proof.** Fix a real zero `(y_i^*,c^*)`. Let J consist of the rows i for
which every coefficient `b_ij(c^*)` is zero. Then `a_i(c^*)=0` as well.
Inside C impose the rational affine equations

    a_i(c)=0 and b_ij(c)=0 for all i in J and all j.

Their solution space C_0 contains c^*, and rational c are dense in C_0.
For every i outside J choose j_i with `b_i,j_i(c^*)!=0`. Keep these finitely
many coefficients nonzero by working sufficiently close to c^*.

Choose rational c in C_0 near c^*. For i outside J approximate all
coordinates except j_i rationally, then set

    y_i,j_i = -[a_i(c)+sum_(j!=j_i) b_ij(c)y_ij]/b_i,j_i(c).

This is rational and converges to the desired coordinate by continuity
and the original zero equation. For i in J every y_i is allowed, so
approximate it freely by rationals. Since the groups y_i are independent,
all equations hold simultaneously. This proves density, including the
singular case where every row belongs to J. Empty parameter groups and
zero-dimensional affine spaces are covered by the same argument. □

Rational affine restrictions on each y_i cause no change: first choose
rational affine coordinates on its independent allowed space. The crucial
hypothesis is independence of the y_i groups; no unjustified density claim
for an arbitrary simultaneous system of bilinear equations is being made.

## 3. Independently constrained rows: the one-, two-, and three-row lemma

Suppose p<=3 rows vary independently in rational affine spaces S_i of a
common vector space. Rational parameter points are dense in every real
exact-rank stratum of the resulting p-row matrix.

Rank zero gives rational affine equations, independently by row. Full row
rank is open. If the ambient dimension is smaller than p, the argument
below still covers every intermediate rank.

For rank one, keep every originally zero row equal to zero; its allowed
space contains that rational row. The nonzero rows share a direction v.
For each remaining i write `W_i=span(S_i)`, a rational linear space. If
`0 in S_i`, then S_i is linear and its row is a freely scaled multiple of
v. If `0 notin S_i`, there is a rational linear functional phi_i on W_i
with `S_i={w in W_i:phi_i(w)=1}`; this follows by adjoining an affine
basepoint to the direction space. The row is then `v/phi_i(v)`. The real
v lies in the rational intersection of the W_i, and each required
denominator is nonzero. Approximate v rationally in that intersection,
and approximate the free scaling factors rationally. The resulting rows
are rational, lie in the prescribed spaces, and retain rank one.

The only remaining case is p=3 and rank two. Choose a nonzero left-kernel
vector lambda, normalize one nonzero coordinate to one, and keep every
zero coordinate zero. Parametrize `S_i=a_i+T_i z_i` rationally. For the
nonzero coordinates put `y_i=lambda_i z_i`. The left-kernel equation is

    sum_(i:lambda_i!=0) [lambda_i a_i+T_i y_i]=0.

With the chosen zero coordinates frozen and one coordinate normalized,
this is a system of rational affine equations in lambda and y. Approximate
within its solution space, keeping the originally nonzero lambda_i
nonzero. Recover `z_i=y_i/lambda_i`; approximate the irrelevant z_i of
the zero-lambda rows freely. The rank remains at most two, and a protected
nonzero two-by-two minor keeps it exactly two. This completes the row
lemma. Rational parameter lifting is supplied by Section 1 when the row
parametrizations have kernels. □

Consequently, a partial rational matrix with every unknown in at most
three rows has the required density: remove the fixed rational row
space by a rational quotient map; rank is the fixed-row rank plus the
rank of the remaining at-most-three independent projected rows. The
transpose statement covers at most three columns.

## 4. Canonical reduction for two rows and one column

Assume all unspecified entries lie in two selected rows together with
one selected column. If fewer rows are needed, adjoin fixed zero rows
temporarily; this changes neither rank nor any original entry.

Permute the selected rows to the top and the selected column to the left.
The block D outside those rows and that column is completely rational.
Let d be its rank. Fixed invertible rational operations on the bottom
rows and the right-hand columns put D into an identity block and zeros.
The full matrix then has the form

    [ alpha   R     B ]
    [ c       I_d   0 ]
    [ gamma   0     0 ],

where alpha has two entries, R has two rows and d columns, and B has two
rows. Every full top row triple `(alpha_i,R_i,B_i)` ranges in its own
rational affine space S_i. The pair `(c,gamma)` ranges in a rational
affine space C independent of both top-row groups. This independence
holds literally: entries in the selected column's top two positions are
assigned to their top-row groups; all remaining selected-column entries
belong to C. Fixed rational changes of coordinates within these groups
cannot introduce relations between different groups.

Eliminating the identity block gives the exact rank formula

    rank M = d + rank H,
    H = [ alpha−R c    B ]
        [ gamma        0 ].                         (1)

The elimination is used only as a rank identity. The independent
parameters remain alpha,R,B,c,gamma from the fixed rational coordinate
changes above. We never treat the bilinear vector alpha−Rc as a freely
independent row parameter.

### Case gamma is nonzero

The first column of H is independent of every other column because its
bottom part is nonzero. Therefore `rank H=1+rank B`, with no condition on
alpha−Rc. The two rows of B vary independently in rational affine images
of S_1,S_2. Apply Section 3, lift the approximating rows into S_i using
Section 1, and independently approximate `(c,gamma)` rationally while
keeping gamma nonzero. Formula (1) preserves the exact rank.

### Case gamma is zero

Restrict C to the rational affine subspace where gamma=0. Denote its
allowed c-coordinates by C_0. The remaining matrix is

    H_0=[alpha−Rc   B],

with two rows. Three exact ranks are possible.

**Rank two.** A nonzero two-by-two minor stays nonzero under sufficiently
small perturbations. Ordinary rational approximation in
`S_1 x S_2 x C_0` gives the result.

**Rank zero.** First impose `B_i=0` in each S_i, independently. These
are rational affine row restrictions containing the selected completion.
Parametrize the two restricted row spaces by independent y_i. The two
remaining scalar equations are

    alpha_i(y_i)−R_i(y_i)c=0,  i=1,2.

They have exactly the shared-parameter bilinear form of Section 2.
Hence rational solutions are dense, and all entries of H_0 remain zero.

**Rank one.** Choose a nonzero left-kernel vector lambda for H_0. Normalize
one nonzero coordinate to one; freeze every zero coordinate at zero.
Write `S_i=a_i+T_i z_i`. For the nonzero lambda coordinates introduce
`y_i=lambda_i z_i`, and form the combined row triple

    (A,U,V)=sum_(i:lambda_i!=0) [lambda_i a_i+T_i y_i].

Here A is scalar, U has d coordinates, and V has the width of B. The
condition `V=0`, together with the normalization/frozen-zero conditions
on lambda, defines a rational affine space L in the variables lambda,y.
It contains the lifted real point. The remaining left-kernel equation is

    A−U c=0.                                         (2)

Choose rational affine coordinates on L. Both A and U are affine in
those coordinates, so (2) is a single equation of the shared-parameter
bilinear form on `L x C_0`. Section 2 gives rational solutions densely.
Choose them close enough that every originally nonzero lambda_i remains
nonzero, then recover `z_i=y_i/lambda_i`. The parameters of frozen-zero
lambda rows can be approximated independently. The nonzero vector lambda
continues to annihilate H_0, so its rank is at most one. Preserve any
entry that was nonzero at the original point to keep the rank exactly
one. This completes every mixed-cover case. □

All approximations above are in finite-dimensional affine coordinates;
the recovery maps are continuous at the selected point. Undoing the fixed
invertible rational row/column operations therefore gives rational
completions arbitrarily close in the original entry coordinates.

## 5. From a matching bound to a cover

For completeness, the needed form of König's theorem follows from the
usual alternating-path argument. Let M be a maximum matching of the
unknown-entry bipartite graph. Starting from unmatched row vertices,
follow nonmatching edges from rows to columns and matching edges from
columns to rows. Write Z_R,Z_C for the reachable vertices.

The set `(rows minus Z_R) union Z_C` meets every edge. Indeed a reachable
row has every nonmatching neighbor reachable, while a reachable matched
row's matching neighbor is the predecessor that reached it. There is no
reachable unmatched column, since that would produce an augmenting path.
Each matched edge has exactly one endpoint in this cover, and unmatched
vertices contribute none. Thus the cover has `|M|` vertices.

If `|M|<=3`, the cover is wholly in at most three rows, wholly in at most
three columns, or is a mixed cover of two rows and one column, or its
transpose (with possibly fewer vertices). Sections 3–4 prove density in
each case, establishing the theorem.

## 6. Closed interval boundaries and sharpness

Fix a real rank-r member of the interval box. Freeze every nonpoint entry
whose chosen value is rational, including every chosen interval endpoint.
Deleting these unknown edges cannot increase matching number. All remaining
chosen entries lie strictly inside their rational intervals. Apply the
density theorem close enough to stay within those intervals. The frozen
rational values and all point intervals are unchanged, proving the
interval corollary.

The sharp four-entry example from the reviewed A88 correction is

    [ 1  0  z  1 ]
    [ 0  1  1  w ]
    [ x  1  0  1 ]
    [ 1  y  1  0 ],       x,y,z,w in [-2,2].

Its rank is two precisely when

    xz=−1, x+w=1, y+z=1, yw=−1.

These force `y=x`, `w=z`, and `x^2−x−1=0`. The two conjugate golden-ratio
values give an interior real completion; no rational completion of rank
two exists. The four variable positions have matching number four.
The construction and its prior-specialization issue are already documented
in `independent-review-agent34.md`; this paper does not claim that
counterexample as new.

## Formalization and verification scope

This theorem is a complete mathematical proof, not an end-to-end Lean
formalization. The new mixed-cover step rests on explicit fixed-block rank
reduction and the coefficient-stratification lemma, with all independence
hypotheses checked above. The existing generic-field scalar certificates
in `ThreeParameterAlgebra34.lean` support the earlier three-parameter
argument; they do not by themselves certify this stronger pattern theorem.

The new [mixed-cover kernel module](../sims/MixedCoverKernel34.lean)
checks the exact canonical block-kernel equivalence for all finite block
dimensions over an arbitrary commutative ring, including existence and
uniqueness of the eliminated middle coordinates. Its
[correspondence note](mixed-cover-kernel-correspondence-agent34.md) and
[strict output](mixed-cover-kernel34.log) separate this algebra from the
paper rank-nullity, rational-density and graph-cover arguments.

The [generic multiaffine module](../sims/Agent34MultiaffineCore.lean)
independently proves rational zeros dense in open coordinate boxes in
every finite dimension, over an ordered field with an explicit dense
rational embedding. This supports the optional determinant argument in
the earlier manuscript, not the mixed-cover density proof. Its
[statement correspondence](agent34-multiaffine-formal-correspondence.md)
records the remaining Real, topology and polynomial-syntax applications.
No additional original-solution count or independent reviewer identity is
asserted.
