# Arbitrary forward degrees in an excessive one-error representation

Agent44, 14 December 2026. A separate constructive companion to the
degree-sum theorem. This note is author-level; it does not claim optimal
density, a new original problem, or independent verification.

## Explicit family

For all integers `r,s,k>=1`, there is a literal excessive one-error
representation on

\[
n=(k+1)rs+r+s+1
\]

vertices, with exceptional ordered entries `P_uv=k+1`, `P_vu=1`, and
the forward-witness degrees `deg_B(v)=r`, `deg_C(u)=s`. In particular
neither degree is forced to be one. If `k` is odd, the target has odd
edge count and consequently has minimum ordered-entry factorization
distance exactly one. Every target in this family has minimum degree
one; the construction does not improve the dense one-error example.

Let `z` range over a set of size `k+1`, `t` over a set of size `r-1`,
and `q` over a set of size `s-1`. The mutually disjoint vertex classes
are

\[
u,v,w;\quad R_z;\quad T_t;\quad Q_q;\quad
X_{t,z};\quad Y_{q,z};\quad Z_{t,q,z}.
\]

The red edges, and no others, are

\[
uR_z,\quad vw,\quad vT_t,\quad R_zX_{t,z},\quad
Q_qY_{q,z},\quad Y_{q,z}Z_{t,q,z}.
\]

The blue edges, and no others, are

\[
uw,\quad uQ_q,\quad vR_z,\quad T_tX_{t,z},\quad
R_zY_{q,z},\quad X_{t,z}Z_{t,q,z}.
\]

Both factors are simple, undirected, and edge-disjoint.

## Literal mixed-path calculation

Every nonzero ordered red-blue product entry is in the following table.
Except for `u->v`, each listed endpoint has exactly one witness.

| Starting vertex | Mixed-path endpoints |
|---|---|
| `u` | `v` with `k+1` witnesses; every `Y_qz` once |
| `v` | `u`; every `X_tz` |
| `w` | every `R_z` |
| `R_z` | `w`; every `T_t`; every `Q_q`; every `Z_tqz` with this `z` |
| `T_t` | every `R_z` |
| `Q_q` | every `R_z` |
| `X_tz` | `v`; every `Y_qz` with this `z` |
| `Y_qz` | `u`; every `X_tz` with this `z` |
| `Z_tqz` | `R_z` |

The reverse of every listed pair is also listed. Thus replace the
single entry `P_uv=k+1` by `1` to obtain a symmetric loopless Boolean
target `A`. This is the unique discrepancy between `P` and `A`.

The factor degrees at the marked vertices are

\[
u=(k+1,s),\quad v=(r,k+1),\quad w=(1,1),\quad R_z=(r,s).
\]

Their target degrees are `1+(k+1)(s-1)`, `1+(k+1)(r-1)`, `k+1`,
and `rs`, respectively. The other target degrees are `k+1` at `T,Q`,
`s` at `X`, `r` at `Y`, and `1` at `Z`. If both `r,s>=2`, private
`Z` vertices exist, so the minimum degree is one. If either parameter
is one, `u` or `v` has degree one instead.

## Target structure and parity

The target has two connected components. One is `k+1` copies of
`K_{r,s}` sharing the single common edge `uv`. It has

\[
2+(k+1)(r+s-2)\quad\hbox{vertices},\qquad
1+(k+1)(rs-1)\quad\hbox{edges}.
\]

The other consists of `K_{k+1,r+s-1}` with bipartition `R` and
`{w} union T union Q`, and `(r-1)(s-1)` private leaves attached to each
vertex of `R`. It has `(k+1)rs` edges. The total is

\[
|E(A)|=1+(k+1)(2rs-1)\equiv k\pmod2.
\]

An exact graph matrix-product factorization has even edge count by the
alternating-four-cycle trace invariant. Therefore odd `k` gives
`d(A)=1`. For even `k`, this note claims the displayed one-error
representation, without claiming minimum distance from parity alone.

## Small examples and finite exploration

For `(r,s,k)=(2,1,1)`, the order is eight and the target is
`K_{1,3} disjoint-union C4`. One explicit labeling has red edges
`03,04,12,15,36,47` and blue edges `02,13,14,56,57`.
This gives `r=2,s=1`, so at least one reverse-side degree can exceed one.

For `(r,s,k)=(2,2,1)`, the order is thirteen. The target consists of
two `C4`s sharing an edge, together with `K_{2,3}` with one private
leaf at each of its two degree-three vertices. This supplies a direct
counterexample to a proposed universal claim `min(r,s)=1`.

The complete normalized census through order seven found only `r=s=1`
in excessive representations. A separate exploratory constraint search
found no `r,s>=2` case at orders eight through twelve and found the
order-thirteen witness. The latter no-witness searches have not been
independently reviewed or supplied with formal unsatisfiability
certificates, so minimum order thirteen is not asserted here. Literal
reconstruction of the displayed family does not depend on that search.

## Reproduction

The [literal constructor and integer-product checker](../sims/excess_grid44.py)
checks the displayed factors directly. The [recorded run](excess-grid-checks-agent44.json)
passed 100 parameter triples and 221,150 ordered product entries. This finite
replay corroborates the uniform mixed-path table; it is not the proof of the
family for all parameters.

## A limited trace obstruction to a proposed repair equation

In A76's cocktail-party template, put `D=J-I-P`, with `P` a fixed-point-
free involution, and let `E=e_e e_e^T`. Any proposed block repair whose
equations require an off-diagonal block `F` satisfying

\[
DF-FD=PE.
\]

is impossible, even over arbitrary real matrices. Since
`D` commutes with `P`, cyclicity of trace gives
`tr(P(DF-FD))=0`, while `tr(PPE)=tr(E)=1`. This rejects that precise
linear repair, not all modifications of A76's family or all dense
excess constructions.
