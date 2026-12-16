# Socle-line orbits from a finite poset of primitive coordinates

Agent 15, 14 December 2026. A structural reduction for the `(6,3)`
automorphic-subgroup-orbit problem.

## 1. Statement

Let `k=F_p`. Work in an additive category of finite marked abelian
`p`-groups, with morphisms preserving every mark, and let
`X_1,…,X_t` be pairwise nonisomorphic indecomposable objects. Write
`V_i=X_i[p]` for the socle of the ambient group. Suppose `V_i` has an
ordered basis `v_{i,1},…,v_{i,d_i}` such that the image of the marked
endomorphism ring on this socle is exactly

\[
 B_{d_i}(k)=kI+\{\text{strictly upper triangular matrices}\}.
 \tag{1}
\]

In particular the marked automorphism image is
`k^×I + {strictly upper triangular matrices}`. The diagonal convention
is that a matrix entry above the diagonal sends a later basis vector
to an earlier one.

On the finite set of nodes `(i,a)`, `1≤a≤d_i`, define

\[
 (i,a)\preceq(j,b)
 \quad\Longleftrightarrow\quad
 v_{i,a}\in\{f(v_{j,b}):f\in\operatorname{Hom}(X_j,X_i)\}.
 \tag{2}
\]

Then this is a partial order. For arbitrary nonnegative multiplicities
`m_i`, put `X=⊕_i X_i^{m_i}` and retain only nodes with `m_i>0`.

**Socle-antichain theorem.** The marked automorphism orbits on nonzero
socle vectors, and equivalently on socle lines, are in bijection with
the nonempty antichains of this induced node poset. A representative
for an antichain `A` is

\[
 v_A=\sum_{(i,a)\in A}v_{i,a}^{(1)},
 \tag{3}
\]

where superscript `(1)` chooses the first of the `m_i` copies. A node
antichain contains at most one node of each primitive type. Thus the
representative uses one copy of each participating primitive, regardless
of its multiplicity in `X`.

The theorem is over a fixed prime. If the relation (2) is independent
of the prime, its antichain indexing is independent of the prime as
well. Identifying the marked quotient by each representative is a
separate, finite task.

## 2. Hom images are initial flag segments

For fixed `(j,b)` consider

\[
 W=\{f(v_{j,b}):f\in\operatorname{Hom}(X_j,X_i)\}\subseteq V_i.
\]

This is a `k`-linear subspace, even in mixed characteristic: an integer
scalar on the Hom group acts on the source socle by its residue. It is
invariant under `End(X_i)`, by composition. The invariant subspaces of
`B_{d_i}(k)` are precisely

\[
 F_{i,a}=\langle v_{i,1},…,v_{i,a}\rangle\quad(0\le a\le d_i).
 \tag{4}
\]

Indeed, if an invariant subspace contains a vector with last nonzero
coordinate `a`, applying elementary strictly upper triangular matrices
produces all the earlier coordinate vectors. Subtracting them from
the original vector then produces `v_{i,a}`. Choosing the largest
possible such `a` proves (4). In particular, if some Hom image has a
nonzero coordinate `a`, a possibly different Hom map sends `v_{j,b}`
*exactly* to `v_{i,a}`. Correlations among other entries of the Hom
matrix do not obstruct this one-vector conclusion.

Consequently (2) records the whole Hom image of a source coordinate;
its target nodes always form an initial segment within each type.

## 3. Why the relation is a partial order

Reflexivity is supplied by the identity. Transitivity follows by
composing maps that send the chosen source coordinate exactly to the
chosen target coordinate.

Within one primitive, (1) gives
`(i,a)≼(i,b)` exactly when `a≤b`. Suppose two nodes from different
primitive types dominate each other. There are morphisms
`f:X_j→X_i` and `g:X_i→X_j` such that `fg` fixes the nonzero vector
`v_{i,a}`. The ring `End(X_i)` is finite and local, since `X_i` is a
finite indecomposable marked group. Its radical is nilpotent. Thus an
endomorphism fixing a nonzero vector cannot belong to that radical,
and `fg` is invertible. It follows that `X_i` is a nonzero direct
summand of `X_j`. Indecomposability makes `X_i≅X_j`, a contradiction.
This proves antisymmetry, including the absence of cross-type cycles.

For the concrete dictionary below, locality also follows directly from
(1): the diagonal scalar is the residue map to `k`; its kernel consists
exactly of noninvertible marked endomorphisms.

## 4. Collapse of arbitrarily many isotypic copies

The socle of `X_i^{m_i}` can be arranged as

\[
 (k^{m_i})^{d_i},\qquad w=(w_1,…,w_{d_i}).
\]

The image of its endomorphism ring consists of all upper block
triangular matrices with the same arbitrary `m_i×m_i` matrix `C` in
every diagonal block and arbitrary matrices in the strictly upper
blocks. This follows by applying (1) independently to each entry of
the `m_i×m_i` matrix of primitive endomorphisms. Such an image lifts to
an automorphism whenever `C` is invertible: modulo the radical of
`Mat_{m_i}(End(X_i))`, the lift is precisely `C`.

If the isotypic component of a socle vector is nonzero, let `a` be the
last index with `w_a≠0`. First choose `C∈GL_{m_i}(k)` carrying `w_a` to
the first standard basis vector. Then, for each `c<a`, choose the
strictly upper block `(c,a)` to carry that vector to `-w_c`. These
independent blocks clear every earlier component. Later components
were zero already. The result is exactly `v_{i,a}^{(1)}`.

Thus any nonzero socle vector of `X` is equivalent to a sum (3) whose
support contains at most one node per primitive type. This reduction
does not assume the multiplicities are 1 and does not increase any
multiplicity.

## 5. Removing dominated nodes

Suppose the normalized support contains two distinct nodes
`(i,a)≼(j,b)`. Since it contains at most one node of each type, `i≠j`.
Choose `f:X_j→X_i` sending `v_{j,b}` exactly to `v_{i,a}`. Extend it to
an endomorphism `h` of `X` with just one nonzero matrix block, from
the first `j`-copy to the first `i`-copy. Then `h²=0`, so `1-h` is an
automorphism, with inverse `1+h`. It removes the target component
`v_{i,a}` from the normalized vector and changes no other component.

Choose the maximal support nodes as the retained nodes and remove all
other nodes using a maximal node above them. Transitivity ensures that
such a retained source always exists. The resulting support is exactly
the antichain of maximal nodes of the original support. Every nonempty
antichain occurs by taking its displayed representative.

## 6. Uniqueness of the antichain

Let `A_X=End(X)`. The additive subgroup `A_Xv` generated by all images
of a socle vector is unchanged by an automorphism of `X`:

\[
 A_X(uv)=A_Xv\qquad(u\in\operatorname{Aut}(X)),
\]

because right multiplication by `u` permutes the elements of `A_X`.
For the representative (3), the projections onto its summands show
that each separate `v_{i,a}^{(1)}` belongs to `A_Xv_A`. Maps between
copies, followed by arbitrary primitive Hom maps, then give

\[
 A_Xv_A=\bigoplus_i(k^{m_i}\otimes F_{i,h_i(A)}),
\]

where `h_i(A)` is the largest `a` such that `(i,a)≼s` for some `s∈A`,
or zero when there is no such node. Therefore this subgroup records
exactly the downset generated by `A` in the induced node poset. The
maximal elements of a finite downset recover its unique generating
antichain. Distinct antichains cannot be in the same vector orbit.

Nonzero scalar multiplication is an ambient scalar automorphism, so
the vector-orbit statement and line-orbit statement are equivalent.
This proves the theorem.

## 7. Verification of the local hypothesis for all 27 `(6,3)` types

The machine-readable dictionary is [low_cube_pairs15.py](../sims/low_cube_pairs15.py). Its primitive
ambient cyclic lengths are distinct. Order the socle basis by decreasing
ambient cyclic length. Any ambient endomorphism therefore acts on the
socle by an upper triangular matrix.

For an ambient cyclic group, all scalar actions occur, so (1) is
immediate, including a zero mark and the top object `(R_6,p³R_6)`.

Every other cyclic-mark entry has two ambient summands. In general
write it as

\[
 E=R_m e\oplus R_n f,\quad m>n,\qquad
 M=\langle p^{m-l}e+p^{n-j}f\rangle,
\]

with `1≤j<l`, and set `δ=m-n`, `t=l-j`. The minimal height-sequence
condition is `δ>t>0`. An ambient endomorphism is

\[
 T=\begin{pmatrix}a&p^\delta b\\c&d\end{pmatrix}.
\]

Preservation of its marked generator is equivalent to the congruence

\[
 d-a\equiv p^t b-p^{\delta-t}c\pmod {p^j}.
 \tag{5}
\]

Both powers on the right are positive, so the two diagonal residues
are equal. Conversely, to realize any prescribed socle matrix
`[[λ,μ],[0,λ]]`, choose `a=λ, b=μ, c=0, d=λ+p^tμ`. These literal
integer choices satisfy (5) for every prime. Thus the socle image is
exactly `B_2(k)`.

For the five noncyclic entries A,B,C,D,Z in
[low-cube-primitive-agent15.md](low-cube-primitive-agent15.md), the full marked endomorphism condition
is simply equality of all ambient diagonal residues. Here are the
coordinate reductions, including sufficiency:

* A, with ambient 42 and generators `(p,1),(0,p)`: write the image of
  the order-`p³` generator as `g α+h β`. Its first coordinate fixes
  `α=a+pb` modulo `p³`; the second admits `β` exactly when `a=d`
  modulo `p`. The image of `h` has coefficients `p²b` on `g` and `d`
  on `h`, taken at their required residue levels.
* B, with ambient 52 and generators `(p²,1),(0,p)`: the same argument
  fixes `α=a+pb` modulo `p³`, and its second coordinate again imposes
  only `a=d` modulo `p`.
* C, with ambient 53 and generators `(p²,p),(0,p²)`: the first
  coordinate fixes `α=a+pb` modulo `p³`; after dividing the second
  coordinate equation by `p`, its free order-`p` coefficient imposes
  only `a=d` modulo `p`.
* D, with ambient 531 and generators `(p²,p,1),(0,p²,0)`: in the
  standard ambient matrix `[[a,p²b,p⁴c],[d,e,p²f],[g,h,i]]`, the first
  coordinate fixes `α=a+pb+p²c` modulo `p³`. The last coordinate says
  `i=a` modulo `p`, and the middle coordinate admits its free
  coefficient exactly when `e=a` modulo `p`. The other marked
  generator introduces no further condition.
* Z is equations (4)--(6) of the companion calculation: exactly
  `a=e=i` modulo `p`, with every other coefficient free.

Consequently all upper socle entries can be prescribed independently,
and (1) holds for every one of the 27 primitive types at every prime.
Their socle dimensions sum to 41.

## 8. Consequence for the complete orbit-poset order

In the original marked quotient model, a subgroup inclusion of index
`p` corresponds to quotienting `(E,M)` by a line `L⊂E[p]`, with mark
`(M+L)/L`. These quotients still satisfy `p³E'⊂M'⊂E'[p³]`, and their
two capacity numbers cannot increase. The lifting part of the exact
marked correspondence identifies the relevant line action with
`Aut(E,M)`.

For a multiplicity vector, each line therefore has the antichain form
(3). The quotient changes only one copy of each primitive in that
antichain. All other copies are untouched direct summands. Thus a
single finite table, indexed by the nonempty antichains of the full
41-node poset, determines every rank-one relation for all `r,s` and
all multiplicities. Taking transitive closure gives the full order.

The remaining certificate has two finite parts: prove that the Hom
node poset is the same at every prime, and identify the primitive
decomposition of the quotient for each antichain uniformly. Neither
part is implied merely by agreement at several small primes. The
reduction above is an all-prime proof that there are no additional
unbounded-multiplicity configurations to consider.

## 9. Extension from the full triangular algebra to a uniserial action

The theorem remains valid when hypothesis (1) is replaced by the weaker
condition that the invariant subspaces of `V_i` under `R_i=End(X_i)`
are exactly the complete flag (4), and that `R_i` is local with residue
field `k`. This extension is used for exponents `(7,3)`; it does not
assert that every local socle algebra there is the full algebra (1).

Write `J_i` for the radical. If `u` has last nonzero coordinate `a`,
then `R_i u=F_(i,a)`: its generated submodule is a flag segment and
contains `u`. Moreover `J_i F_(i,a)=F_(i,a-1)`. Nakayama gives a
proper submodule, and the semisimple quotient of a nonzero uniserial
module has length one. Thus an endomorphism taking `u` to the chosen
basis vector `v_(i,a)` must be a unit; a radical element could only
take it into `F_(i,a-1)`.

In `X_i^m`, choose a component of greatest flag height, normalize it
to `v_(i,a)` by such a unit, and move it to the first copy. Every
other component lies in `F_(i,a)=R_i v_(i,a)`. An off-diagonal
transvection from the first copy clears it. Consequently the whole
isotypic vector normalizes to one coordinate in one copy. This
replaces the full upper-block argument in Section 4. Hom images are
still invariant subspaces and hence flag segments; Sections 3, 5,
and 6 then apply verbatim, proving existence and uniqueness of the
antichain normal form under the weaker hypothesis.

Here is an integral certificate for that hypothesis. Suppose all
socle matrices are upper triangular with common diagonal, and for
each adjacent pair `(a-1,a)` some matrix with zero diagonal has
coefficient `+1` or `-1` at that entry. Apply that matrix to a vector
whose last nonzero coordinate is `a`: the result has last nonzero
coordinate `a-1`. Induction produces the whole preceding flag in
any invariant subspace containing the vector. Subtracting the earlier
coordinates then produces the `a`th basis vector. This proves that
the only invariant subspaces are the complete flag, at every prime.
It does not require the existence of a single regular nilpotent
linear combination, which can fail as a proposed argument over small
fields. The `(7,3)` square certificate records an integer unit
witness for every adjacent pair of each of its 48 flag primitives.
