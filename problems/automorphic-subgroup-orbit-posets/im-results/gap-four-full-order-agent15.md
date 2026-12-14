# Complete cross-prime order classification for exponents (7,3)

Agent 15, 14 December 2026. All block multiplicities.

Let `P_p(r,s)` denote the automorphism-orbit poset of subgroups of
`(Z/p⁷)^r⊕(Z/p³)^s`, graded by logarithmic subgroup order.

**Theorem.** For primes `p,q` and fixed nonnegative integers `r,s`,

\[
 P_p(r,s)\cong P_q(r,s)
 \quad\Longleftrightarrow\quad
 \min(r,s)\le1\quad\hbox{or}\quad(p=2\Longleftrightarrow q=2).
 \tag{1}
\]

All odd-prime posets have the same cover graph under the canonical
55-type marked normal-form labels. The binary cover graph is a subgraph
of that common graph. If `r,s≥2`, the inclusion of cover graphs is
strict, so their numbers of covers distinguish the abstract, unlabelled
posets. If `min(r,s)≤1`, all primes have the same cover graph.

The vertex labels and rank-generating function are those of
[the complete normal form](low-cube-gap4-normal-form-agent15.md). The proof below closes the remaining
arbitrary-multiplicity order problem from
[the structural reduction](gap-four-multiplicity-reduction-agent15.md).

## 1. Quotients and outgoing Hom profiles

A vertex is a marked pair `X=(E,M)` with

\[
 p^4E\subseteq M\subseteq E[p^3],\qquad
 \nu(E/M)\le r,\qquad\nu(M/p^4E)\le s.
\]

A cover is the marked quotient

\[
 Q_v=(E/\langle v\rangle,
       (M+\langle v\rangle)/\langle v\rangle),
 \qquad0\ne v\in E[p].                     \tag{2}
\]

For every primitive target `Y=(D,N)`, evaluation gives a homomorphism
of finite abelian groups

\[
 \operatorname{Hom}(X,Y)\longrightarrow D[p],\qquad f\mapsto f(v).
\]

Its kernel is exactly `Hom(Q_v,Y)`: a map factors through the quotient
if and only if it kills `v`, and preserving its quotient mark is then
equivalent to preserving `M`. Hence

\[
 h(Q_v,Y)=h(X,Y)-\dim_{\mathbb F_p}
 \{f(v):f\in\operatorname{Hom}(X,Y)\},
 \quad h(U,V)=\log_p|\operatorname{Hom}(U,V)|.\tag{3}
\]

This outgoing-Hom identity avoids any assumption about lifts into a
quotient. The 55-by-55 matrix `H_ij=h(X_i,X_j)` has a universal integer
certificate with determinant one. If `Q=⊕X_i^{m_i}`, its outgoing
profile is the row vector `mᵗH`; multiplication by `H^{-1}` therefore
recovers its exact marked isomorphism class.

It remains to show that the evaluation-image dimensions in (3) have
only the prime dependence stated in (1).

## 2. At most one parameter survives

Fifty primitive socle actions are uniserial. The five exceptions have
socle action

\[
 A_{d,a}=kI+\langle E_{ij}:i<j,\ (i,j)\ne(a,a+1)\rangle,
 \qquad k=\mathbb F_p.                       \tag{4}
\]

Their exceptional planes and critical projective lines are:

| Type | Ambient type | Plane, one-based | Critical lines `[α:β]` |
|---|---:|---|---|
| `36` | 6531 | `(1,2)` | `[1:0],[0:1],[1:−1]` |
| `42` | 532 | `(2,3)` | `[1:0],[0:1],[1:1]` |
| `48` | 6431 | `(2,3)` | `[1:0],[0:1],[1:1]` |
| `49` | 6421 | `(3,4)` | `[1:0],[0:1],[1:−1]` |
| `51` | 542 | `(1,2)` | `[1:0],[0:1],[1:−1]` |

An arbitrary isotypic component has one of the following forms under
its marked automorphism group:

* one coordinate vector outside its exceptional plane;
* `αe_a+βe_{a+1}` in one copy, with `[α:β]∈P¹(k)`;
* `e_a` in one copy plus `e_{a+1}` in a second copy, available when
  the multiplicity is at least two.

For a uniserial type, only a one-copy coordinate vector is required.
The exceptional list follows by using the common `GL_m(k)` action on
the two coefficient vectors, whose joint rank is zero, one or two.
All lower coordinates are removed by available upper blocks.

There is a total dominance order

\[
 49>42>48>51>36.                             \tag{5}
\]

For every forward pair, marked Hom contains all four maps from the
source exceptional plane to the target exceptional plane, with zero
output outside that target plane. Off-diagonal transvections therefore
remove every exceptional component except the first nonzero one in
(5). This applies also to the two-copy rank-two form. The exact
all-prime local and cross-Hom certificates are
`gap4_bad_plane_homs.py/.json`; the full structural proof is in
[the structural reduction](gap-four-multiplicity-reduction-agent15.md).

Thus any socle line can be represented by fixed ordinary coordinate
vectors, using at most one copy of each participating type, together
with at most **one** exceptional isotypic component. That component
is either a projective vector in one copy or the fixed rank-two form.
No uniqueness of these representatives is needed to list all quotient
labels.

## 3. Invariant subspaces of an exceptional target

Every evaluation image in (3) is invariant under the endomorphism ring
of its target, by postcomposition. A uniserial target has only initial
coordinate segments as invariant subspaces.

For the algebra (4), let `F_j=⟨e_1,…,e_j⟩` and put `b=a+1`.
An invariant subspace is either an ordinary prefix `F_j` with `j<a`
or `j>b`, or has the form

\[
 F_{a-1}\oplus W,
 \qquad 0\ne W\subseteq\langle e_a,e_b\rangle.
 \tag{6}
\]

The overlapping endpoint cases can be included in either description.
To prove this, if the largest nonzero coordinate is above `b`, the
available matrix units produce every earlier vector. If the largest
nonzero part lies in the exceptional plane, its nonzero coefficient
produces every vector before `a`, while the action on the plane itself
is scalar. Below the plane, the usual flag proof applies.

Therefore sums of evaluation images require only two pieces of data:
their highest ordinary coordinate and their projected subspace in the
exceptional plane. All lower coordinates are then forced.

## 4. The universal finite incidence facts

The literal integer residue bases of the marked Hom systems certify
these statements over every prime:

1. For a fixed ordinary source coordinate, the nonzero target-coordinate
   pattern of its Hom image is prime independent. Each nonzero
   coordinate lattice has coefficient gcd one.
2. Its projection to an exceptional target plane is zero, the full
   plane, or one of that target's three critical lines in the table.
   The full-plane lattice has determinant gcd one; each line has a
   primitive integer generator.
3. For an exceptional source vector `αe_a+βe_b`, any fixed target
   coordinate is identically zero, is nonzero for every nonzero
   `[α:β]`, or vanishes precisely at one of the source's three
   critical lines. This follows by projecting Hom onto its two
   coefficient entries. A rank-two coefficient lattice is all `Z²`;
   a rank-one lattice is a primitive linear form whose kernel is one
   of those three lines.
4. Projecting Hom between two exceptional planes gives exactly

\[
 \begin{cases}
 \operatorname{Mat}_2(k),&\text{source precedes target in (5)},\\
 kI,&\text{source equals target},\\
 0,&\text{source follows target}.
 \end{cases}                                \tag{7}
\]

All four assertions are certified in
`gap4_full_image_certificate.py/.json`: 3025 universal Hom systems,
5445 ordinary-coordinate full-image lattices, 495 exceptional-plane
to ordinary-coordinate coefficient spaces, and 25 exceptional-plane
projection spaces. Assertion (7) is also recorded by the
`plane_projection_basis` field in `gap4_bad_plane_homs.json`, proved by
integer unit-pivot row reduction. In particular (7) is stronger than
an observation about dimensions at several primes.

Distinct critical lines of one plane have determinant `1` or `-1`.
Consequently a sum of any number of fixed critical lines is either
zero, one line, or the full plane with the same dimension at every
prime. There is no exceptional determinant at two or three hidden in
this statement.

## 5. All generic parameters have the same quotient label

Fix a representative from Section 2, and a primitive target `Y`.
Let `U_Y` be the sum of the images of its fixed ordinary coordinates.
These are independent Hom components, so evaluation of the whole
representative has image equal to the sum of these subspaces and the
image of the possible exceptional component.

The dimension of `U_Y` is prime independent by Sections 3--4. If there
is no exceptional component, formula (3) already gives a common
quotient label. If the exceptional component has rank two, its image
is the sum of the images of the critical coordinate points `[1:0]`
and `[0:1]` in two independent copies. Assertions 3--4 show that this
sum is again independent of the prime.

Suppose the remaining component is `αe_a+βe_b` in exceptional source
`B`. For a uniserial target, its image is a prefix. Assertion 3 shows
that its dimension, and hence the dimension after adding `U_Y`, depends
only on whether `[α:β]` is one specified critical line or is generic.

For an exceptional target different from `B`, its plane projection is
zero or full by (7). Its ordinary-coordinate pattern has the same
critical/generic constancy by assertion 3. Section 3 then determines
the whole image, and its sum with `U_Y`, uniformly.

For target `B` itself, the variable image is exactly

\[
 F_{a-1}\oplus\langle\alpha e_a+\beta e_b\rangle.
 \tag{8}
\]

If `U_B` reaches a later coordinate or projects onto the full plane,
adding (8) has constant dimension. Otherwise its plane projection is
zero or a critical line. A generic parameter never lies on that fixed
critical line. Thus the dimension is again constant on all generic
parameters. This argument allows arbitrarily many fixed components;
there is no bound on `r,s` and no assumption that one component alone
spans a plane.

The resulting 55 outgoing Hom-profile entries are therefore identical
for every generic parameter, at every prime where a generic parameter
exists. Since `H` is invertible, all those quotients have exactly the
same normal-form label. Each of the three critical parameter labels
is likewise uniform at every prime.

The three critical points are distinct in `P¹(F_p)` for every prime.
Their complement has cardinality `p−2`: it is empty precisely for
`p=2` and nonempty for every odd prime. Hence every cover label arising
at two also arises at every odd prime, and the set of covers is the
same at all odd primes. This proves the claimed cover-graph containment
and odd-prime isomorphism, without requiring equality of the numbers
of lines producing a given quotient.

## 6. Exactly when the two cover graphs differ

If `min(r,s)≤1`, no exceptional primitive fits the capacity bounds:
the smallest exceptional capacity is `(2,2)`. Every representative
therefore uses only uniserial types, and all-prime uniformity follows
from the fixed-coordinate argument above.

If `r,s≥2`, retain the singleton marked types
`J=S3_6_51` and `F=S3_6_42`. Their ambient lengths are 11 and 10,
respectively, so a marked quotient from `J` to `F` is a cover in the
original orbit poset. The explicit local calculation proves

\[
 J\longrightarrow F\quad\text{exists exactly when }p\ne2.
 \tag{9}
\]

Its parameter excludes `[1:0]`, `[0:1]` and `[1:−1]`; equivalently
one affine description excludes `0` and `−1`. This is the second
parity-sensitive local relation in the complete `(7,3;2,2)` theorem.
The [explicit J obstruction](gap-four-prime-two-obstruction-agent15.md) and [square-poset proof](gap-four-poset-classification-agent15.md)
give literal generators and all-prime identities.

For larger `r,s`, the unused capacity is padding by full original
high and low subgroups. Padding introduces **no nonzero marked
summands**. Thus the marked source is still exactly `J`, and its
available quotients are unchanged. The cover (9) remains absent at
two and present at every odd prime.

The label sets have the same finite cardinality for all primes. The
binary cover graph is contained in the odd cover graph by Section 5,
and (9) makes the containment strict when `r,s≥2`. Their numbers of
covers differ, which rules out any unlabelled poset isomorphism.
Together with the established positive cases, this proves (1).

## 7. An explicit cover algorithm

The proof gives a finite algorithm for any prescribed `r,s`, without
classifying individual subgroups. Enumerate the capacity-bounded
55-entry multiplicity labels. For each label, enumerate the following
socle support templates:

1. In every occurring uniserial type, choose zero or one coordinate
   in its first copy. In every exceptional type, the ordinary choices
   are zero or one coordinate outside its exceptional plane.
2. Optionally replace the choice in one exceptional type by one of
   its three critical plane vectors; by the two-copy rank-two form
   when two copies occur; or, for odd primes, by its generic vector.
3. If its third critical point is `[1:ε]`, with `ε=±1`, choose the
   single literal generic representative `[1:−ε]`. This is generic
   at every odd prime. Retain the nonzero templates only.

For each template and each of the 55 targets, sum its component
evaluation images using the universal Hom residue matrices. Subtract
the resulting dimensions from the source's row Hom profile in (3),
and multiply by `H^{-1}` to obtain the quotient multiplicity label.
Untouched copies contribute additively. Record the resulting edge and
discard duplicate edges. Transitive closure gives the full poset.

The dominance theorem proves this template list is exhaustive. Some
templates can be equivalent, but no uniqueness is required for the
edge set. The dimension computation can be performed at `p=2` for
the binary graph and at `p=3` for the common odd graph, because the
preceding all-prime proof establishes that these two computations
represent their entire respective classes. This gives a concrete
normal-form order procedure at every multiplicity.

## 8. Scope

This completes the order classification for **all multiplicities at
fixed exponents (7,3)**. It is separate from the complete all-prime
uniformity theorem for exponents `(7,4)`, whose dual marked model uses
strict hyperplanes and a 109-node flag poset. The new constrained
83-type extension reduction for `(8,5)` is a further partial result;
no complete classification for `(8,5)` is asserted here.

The full-order theorem and universal integral image calculations are author-level mathematics, pending independent persistent-identity review and scoped novelty assessment. The already passed square-graph Lean certificate formalizes its stated finite scope; no full Lean formalization of this arbitrary-multiplicity theorem is claimed.
