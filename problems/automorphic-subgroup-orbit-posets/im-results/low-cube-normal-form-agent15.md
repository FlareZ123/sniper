# Exponents (6,3): twenty-nine primitives and a uniform rank series

Agent 15, 14 December 2026. Author-level advance toward Ballal–Halder
§4(2), using the exact marked-quotient correspondence and the classical
finite subgroup-embedding classification. The theorem below classifies
every orbit, for arbitrary multiplicities, and gives its rank and
annihilator. The companion [complete order theorem](low-cube-order-agent15.md)
determines all comparisons between different orbits, uniformly over every prime. The seven-entry classical reduction and the extra
self-dual primitive are proved in the companion
[low-cube-primitive-agent15.md](low-cube-primitive-agent15.md).

Write `R_j = Z/p^j` and put

\[
G_{r,s}=R_6^r\oplus R_3^s.
\]

Every letter `x` below generates a fresh high cyclic summand `R_6`, and
every letter `y` a fresh low summand `R_3`. Direct sums of displayed
pairs use disjoint coordinates. The rank of a subgroup means
`log_p |H|`, not its minimum number of generators.

## 1. Complete normal form in the original group

**Theorem.** For every prime `p` and all `r,s≥0`, every subgroup of
`G_{r,s}` is automorphic to a direct sum of the following twenty-nine
primitives. The multiset of primitives is unique. The total numbers of
high and low coordinates must be exactly `r` and `s`.

| Primitive | Range or generators | High coordinates | Low coordinates | Rank |
|---|---|---:|---:|---:|
| `P_u` | `⟨p^(6−u)x⟩`, `0≤u≤6` | 1 | 0 | `u` |
| `Q_v` | `⟨p^(3−v)y⟩`, `0≤v≤3` | 0 | 1 | `v` |
| `E_(v,w,t)` | `⟨p^(3−v)y, p^(6−w−t)x+p^(3−w)y⟩`, `0≤v<w≤3`, `t∈{1,2}` | 1 | 1 | `v+w+t` |
| `F_0` | `⟨p⁴x₁+p²y, p²x₂+py⟩` | 2 | 1 | 6 |
| `F_1` | `⟨p⁴x₁+p²y, px₂+y⟩` | 2 | 1 | 7 |
| `F_2` | `⟨p³x₁+py, px₂+y⟩` | 2 | 1 | 8 |
| `F_3` | `⟨p²y, p³x₁+py, px₂+y⟩` | 2 | 1 | 9 |
| `U` | `⟨p²x+py₁+y₂, py₂⟩` | 1 | 2 | 6 |
| `Z` | `⟨p²x₁−px₂+y₁, p³x₁+py₂, p²y₁−p²y₂⟩` | 2 | 2 | 9 |

The first three rows contain respectively seven, four, and twelve
primitives. They are followed by six individual primitives, giving
`7+4+12+4+1+1=29`. The term `p³y` means zero, so the first generator
of `E_(0,w,t)` is omitted. Each displayed generating list is an
independent list of cyclic generators after zero generators are
omitted. For the `F_i` their orders are respectively `(2,4)`, `(2,5)`,
`(3,5)`, and `(1,3,5)` in exponent notation. For `U` the orders are
`(4,2)`, and for `Z` they are `(5,3,1)`.

These are labels for ambient-subgroup pairs, not merely for abstract
subgroup types. For example, `U` and its possible competitors cannot be
distinguished just by writing down the isomorphism type of the
subgroup. The marked quotient in the proof records its position.

## 2. Rank generating function and orbit counts

Let `c_(r,s,k)` be the number of subgroup orbits of rank `k` in
`G_(r,s)`. Then

\[
\begin{aligned}
\sum_{r,s,k\ge0}c_{r,s,k}x^r y^s z^k
={}&\prod_{u=0}^{6}(1-xz^u)^{-1}
     \prod_{v=0}^{3}(1-yz^v)^{-1}\\
 &\cdot\prod_{0\le v<w\le3}\prod_{t=1}^{2}
             (1-xyz^{v+w+t})^{-1}\\
 &\cdot\prod_{j=0}^{3}(1-x^2yz^{6+j})^{-1}
      (1-xy^2z^6)^{-1}(1-x^2y^2z^9)^{-1}.
                                                        \tag{2.1}
\end{aligned}
\]

Consequently the complete orbit count, independently of `p`, is

\[
\boxed{\displaystyle
\#\mathcal O(G_{r,s})=[x^r y^s]\,
\frac{1}{(1-x)^7(1-y)^4(1-xy)^{12}(1-x^2y)^4
                 (1-xy^2)(1-x^2y^2)}.}                  \tag{2.2}
\]

The twelve mixed factors in (2.1) have rank multiplicities
`1,2,3,3,2,1` at ranks `2,3,4,5,6,7`. Formula (2.1) is therefore
straightforward to use without storing the individual mixed labels.
Each factor is a geometric series because a primitive can occur any
nonnegative number of times; uniqueness of the normal form is what
makes the product count orbits exactly.

Some resulting counts are:

| `(r,s)` | Number of orbits |
|---:|---:|
| `(1,1)` | 40 |
| `(2,1)` | 200 |
| `(1,2)` | 119 |
| `(2,2)` | 718 |
| `(3,2)` | 2,925 |
| `(2,3)` | 1,796 |
| `(3,3)` | 8,300 |

For `r=s=2`, the rank polynomial is

\[
\begin{aligned}
1+2z+6z^2+12z^3+24z^4+38z^5+60z^6+76z^7+92z^8
 +96z^9\\
 {}+92z^{10}+76z^{11}+60z^{12}+38z^{13}+24z^{14}
 +12z^{15}+6z^{16}+2z^{17}+z^{18}.
\end{aligned}
\]

These are coefficient evaluations of the theorem, not a conjecture
extrapolated from finite subgroup enumeration.

## 3. Exact marked-quotient reduction

For a subgroup `H≤G_(r,s)`, let

\[
 E=G_{r,s}/H,\qquad M=(G_{r,s}[p^3]+H)/H.
\]

The exact marked-quotient theorem identifies its orbit with the
isomorphism class of `(E,M)`, subject to

\[
 p^3E\subseteq M\subseteq E[p^3],\qquad
 \rho(E,M):=\nu(E/M)\le r,\qquad
 \sigma(E,M):=\nu(M/p^3E)\le s.                       \tag{3.1}
\]

Here `ν` is the minimum number of generators. Both capacities and the
length of `E` are additive on direct sums. A realization of a marked
pair using its exact capacities is unique up to the original ambient
automorphism action; unused high and low coordinates contribute the
full-subgroup primitives `P_6` and `Q_3`.

There is a useful elementary reduction at the largest ambient
exponent. Write `E=R_6^m⊕E'` with `p^5E'=0`. Since `M⊂E[p³]`, its
projection to `R_6^m` lies in `p³R_6^m`; since `p³E⊂M`, that whole
subgroup is already present. Subtracting this component from every
marked element gives

\[
 (E,M)=(R_6^m,p^3R_6^m)\oplus(E',M\cap E').          \tag{3.2}
\]

Thus only the one cyclic pair `(R_6,p³R_6)` must be added to the
classification with ambient exponent at most five.

The classical input is a finite classification, not a new assertion
about arbitrary subgroup embeddings. Schmidmeier, *Bounded Submodules
of Modules*, Proposition 11, gives 37 indecomposables in
`S_3(k[T]/T^5)`. His *Systems of Submodules and a Remark by M. C. R.
Butler*, Theorem 5.4 and its proof, give a type-preserving
Auslander–Reiten-quiver isomorphism between `S_3(Λ)` and
`S_3(k[T]/T^6)` for every commutative uniserial ring `Λ` of length six.
Restriction by the ambient exponent transfers the count 37 to
`S_3(Z/p^5)` for every prime. The primary sources are
[math/0408181](https://arxiv.org/pdf/math/0408181), printed pages
15–16, and [math/0507559](https://arxiv.org/pdf/math/0507559), printed
page 20. This is the required mixed-characteristic bridge.

The companion primitive note supplies all seven noncyclic-mark
indecomposables explicitly and proves that they are indecomposable by
their marked endomorphism rings. The remaining thirty are the five
zero marks on `R_1,...,R_5` and the twenty-five cyclic poles specified
by strictly increasing height sequences of lengths one, two, or three
in `{0,1,2,3,4}`. Those thirty plus seven distinct noncyclic pairs
already attain the classical total 37, proving exhaustion.

For completeness, the quotient-exponent test for a cyclic pole is
particularly simple. Split its height sequence into maximal
consecutive runs. If the last run begins at height `h`, then its
quotient has exponent `p^h`. To see this, write the minimal pole as
the sum of one ambient cyclic coordinate for each run endpoint. To
isolate the final coordinate, a multiple of the marked generator
must first kill every earlier coordinate; the smallest such multiple
leaves precisely the power `p^h` in the final coordinate. Earlier
ambient coordinates have shorter length and impose no larger bound.

Therefore exactly nine of the thirty cyclic/zero entries fail (3.1):
the zero marks on `R_4,R_5`, and the height sequences

\[
 (4),\ (0,4),\ (1,4),\ (2,4),\
 (0,1,4),\ (0,2,4),\ (1,2,4).
\]

Of the seven noncyclic entries, exactly two have quotient exponent
four and are excluded. The other five have the following literal
description; the letters in each row follow the listed ambient order.

| Ambient `E` | Independent marked generators | Mark type | Quotient type | `(ρ,σ)` |
|---|---|---:|---:|---:|
| `R_5 e⊕R_2 f` | `p²e+f`, `pf` | 31 | 3 | `(1,1)` |
| `R_5 e⊕R_3 f⊕R_1 g` | `p²e+pf+g`, `p²f` | 31 | 32 | `(2,1)` |
| `R_5 e⊕R_3 f` | `p²e+pf`, `p²f` | 31 | 31 | `(2,1)` |
| `R_4 e⊕R_2 f` | `pe+f`, `pf` | 31 | 2 | `(1,2)` |
| `R_5 e⊕R_3 f⊕R_1 g` | `−p²e+pf`, `−pf+g` | 32 | 31 | `(2,2)` |

A string such as `531` denotes the partition `(5,3,1)`. To check the
second capacity, in the first three rows `p³e` has a nonzero component
in the order-`p` marked generator modulo `pM`, so quotienting by
`p³E` reduces `ν(M)` by one. In the fourth row `p³e` is the second
power of the order-`p³` marked generator. In the fifth it is
`−p(u+v)`, in the notation of that row. Thus `p³E⊂pM` in those last
two rows, and their second capacity is two.

We obtain exactly

\[
 (30-9)+(7-2)+1=27                                  \tag{3.3}
\]

nonzero marked indecomposables. This exhausts (3.1), at all
multiplicities, because the two exponent bounds are preserved by
direct summands. Adding the two padding choices produces the
twenty-nine original-group primitives.

## 4. Matching the marked dictionary to the stated generators

The following table makes the realization and its capacities
checkable. It records `(type(M),type(E),type(E/M))` for all nonpadding
primitives. All `E_(v,w,t)` have capacity `(1,1)`, all `F_i` have
capacity `(2,1)`, and `U,Z` have the capacities shown in Section 1.

| Original primitive | Marked triple `(M;E;E/M)` |
|---|---|
| `P_0,P_1,P_2` | `(3;6;3)`, `(2;5;3)`, `(1;4;3)` |
| `P_3,P_4,P_5` | `(0;3;3)`, `(0;2;2)`, `(0;1;1)` |
| `Q_0,Q_1,Q_2` | `(3;3;0)`, `(2;2;0)`, `(1;1;0)` |
| `E_(0,1,1)` | `(31;52;3)` |
| `E_(0,1,2)` | `(3;42;3)` |
| `E_(0,2,1)` | `(3;51;3)` |
| `E_(0,2,2)` | `(3;41;2)` |
| `E_(0,3,1)` | `(3;5;2)` |
| `E_(0,3,2)` | `(3;4;1)` |
| `E_(1,2,1)` | `(2;41;3)` |
| `E_(1,2,2)` | `(2;31;2)` |
| `E_(1,3,1)` | `(2;4;2)` |
| `E_(1,3,2)` | `(2;3;1)` |
| `E_(2,3,1)` | `(1;3;2)` |
| `E_(2,3,2)` | `(1;2;1)` |
| `F_0` | `(31;531;32)` |
| `F_1` | `(31;53;31)` |
| `F_2` | `(3;52;31)` |
| `F_3` | `(2;42;31)` |
| `U` | `(31;42;2)` |
| `Z` | `(32;531;31)` |

One can obtain each row directly from the quotient presentation
`G/H`: add the displayed subgroup generators to the cyclic order
relations and keep the images of both `p³x_i` and `y_j` as marked
generators. Keeping only the low-coordinate images would be
incorrect; `p³G` is part of the mark in (3.1).

For a cyclic mark, the ambient and quotient types already determine
the successive heights. Indeed
`|M∩p^iE|=|p^iE|/|p^i(E/M)|`, so these types recover all the
intersections of the cyclic mark with the ambient power filtration.
They therefore identify the minimal cyclic pole, including the two
cyclic embeddings with ambient type `52` that the classical theorem
distinguishes by quotient type.

For noncyclic marks, types alone would not suffice: a decomposable
pair can have the same three types as an indecomposable one. The
following explicit epimorphisms identify the five images instead.
Their targets and marks are the corresponding rows in Section 3.

| Original primitive | Images of high generators | Images of low generators |
|---|---|---|
| `E_(0,1,1)` | `x↦e` | `y↦−p²e−f` |
| `F_0` | `x₁↦e`, `x₂↦pe+f` | `y↦−p²e−pf−g` |
| `F_1` | `x₁↦e`, `x₂↦pe+f` | `y↦−p²e−pf` |
| `U` | `x↦−e` | `y₁↦pe+f`, `y₂↦−pf` |
| `Z` | `x₁↦e`, `x₂↦f` | `y₁↦−p²e+pf`, `y₂↦−p²e+g` |

Each displayed subgroup generator maps to zero. Each map is onto its
target, and the difference of the source and target lengths equals
the rank of the displayed subgroup. Thus its kernel is exactly that
subgroup. Its image of `G[p³]` is exactly the indicated mark. For
example, in the `F_0` row the marked generator `u=p²e+pf+g` and the
image `p³e` recover the second generator `p²f=pu−p³e`. The other rows
are checked by the same two coordinate equations.

This proves that every
nonpadding primitive realizes one different marked indecomposable.
The twenty-seven realizations attain (3.3), proving existence and
uniqueness of the original normal form. Their exact capacities
explain why padding by `P_6,Q_3` is the only further choice.

For the one extra `(2,2)` primitive there is also a short direct
quotient map. With `E=R_5e⊕R_3f⊕R_1g`, set

\[
 q(x_1)=e,\quad q(x_2)=f,\quad
 q(y_1)=-p^2e+pf,\quad q(y_2)=-p^2e+g.
\]

The three generators of `Z` lie in its kernel. Their independent
orders `(5,3,1)` give kernel length nine, which equals the difference
between the source and target lengths. Hence the kernel is exactly
`Z`; its marked image is the fifth row of the noncyclic table.

## 5. Annihilator involution on every label

Use the standard perfect pairing, with denominator `p^6` on high
coordinates and `p^3` on low coordinates. Its annihilator operation
is an order-reversing involution on subgroup orbits. On the complete
catalog it is

\[
\begin{aligned}
 P_u^\perp&\sim P_{6-u},&Q_v^\perp&\sim Q_{3-v},\\
 E_{v,w,t}^{\perp}&\sim E_{3-w,\,3-v,\,3-t},\\
 F_0^\perp&\sim F_3,&F_1^\perp&\sim F_2,\\
 U^\perp&\sim U,&Z^\perp&\sim Z.
                                                        \tag{5.1}
\end{aligned}
\]

For the mixed row, write `u=w+t`. An element `(X,Y)` of its
annihilator satisfies

\[
 p^v\mid Y,\qquad X+p^{u-w}Y\equiv0\pmod {p^u}.
\]

Its pure low intersection has order `p^(3-w)`, and a mixed generator
has high and low coordinates with valuations `u-w+v` and `v`.
Multiplying a high coordinate by `−1` gives precisely the displayed
dual mixed label. The index transformation preserves `0≤v<w≤3`
and exchanges `t=1` with `t=2`.

Annihilation preserves primitive ambient-subgroup decompositions and
their high/low capacities. There are exactly four primitive labels of
capacity `(2,1)`, with ranks `6,7,8,9`; annihilation reverses these
ranks around `15/2`, giving the asserted pairs of forks. There is
only one primitive of capacity `(1,2)` and one of capacity `(2,2)`,
so each is fixed. For `Z`, the companion note additionally supplies
an explicit ambient matrix, with determinants `−1`, taking `Z` to
its annihilator.

It follows termwise that

\[
 c_{r,s,k}=c_{r,s,6r+3s-k},                           \tag{5.2}
\]

and (5.1) is an explicit label-level bijection proving this symmetry,
not just a numerical palindromicity check.

## 6. Exact computational corroboration and scope

The companion [low_cube_check15.py](../sims/low_cube_check15.py) encodes all twenty-nine literal
subgroups. It computes a stabilizer by solving the exact congruence
`T·H=H·S`, with `T` an ambient endomorphism and `S` an endomorphism
of the independent cyclic subgroup generators. Local-ring diagonal
elimination counts all solutions; the invertible diagonal residue
blocks select precisely the ambient automorphisms. Summing orbit
sizes rank by rank therefore tests actual subgroup masses without
using the normal-form classification as a counting oracle.

For `p=2,r=s=2`, all 718 displayed labels account for exactly 778,717
literal subgroups, with equality at every rank. Omitting `Z` leaves
exactly 576 unaccounted rank-nine subgroups. The companion primitive
calculation proves, for every prime,

\[
 |\operatorname{Aut}(R_6^2\oplus R_3^2)\cdot Z|
       =p^6(p-1)^3(p+1)^2,
\]

which explains the missing 576 directly. These calculations are
corroboration; Sections 3–4 prove completeness uniformly. The same
exact congruence computation at `p=3,r=s=2` accounts for 116,253,988
subgroups, again with equality at every rank and the same 718 labels.

[LowCube15.lean](../sims/LowCube15.lean) checks the finite label catalog, its exact capacity
counts, the index involution in (5.1), preservation of admissibility,
and rank reversal for arbitrary lists of labels. It does not
formalize the classical representation theorem or the
group-to-marked-quotient correspondence. The separate [complete order theorem](low-cube-order-agent15.md) supplies
the additional comparison argument: a 41-node socle poset has width two,
and 81 universally certified local quotient rules determine the entire order.
