# Zero radical restriction is possible in ordinary incompatible oo4 cells

## Scope

This note rules out two proposed categorical exclusions in the finite dijoin
certificate. It does not show that the full finite-count method fails at any
size, and it does not preclude a finer census of the radical restriction.

Both examples below are actual signed target orders. They have four odd
alternating components and distinct odd marked components. Their polar
radical is maximal, their common left/right kernel is zero, their marked
target component is not a single-cross component, and nevertheless
`h|rad(Omega)` is identically zero. The second example also has the higher
right-nullity orientation.

## Exact pullback calculation

Use the conventions of `common-kernel-finite-refinement-agent117.md`.
Let `D` be the symmetric signed-order matrix, `P` the adjacency matrix of
the alternating path, `Omega0=P^-1`, and `E` the projector onto even-indexed
coordinates. Put `T=PD`, `W=im T`, and

`h(u,Tx)=Omega0(u,x+ETx)`.

The pullback of `h` along `T` is the explicit matrix

`H = D + D E P D`.                                      (1)

Indeed `T^T Omega0=D`, so the two summands in the definition pull back to
`D` and `D E P D`. Since `E+E*=I`,

`H+H^T = D P D`.                                       (2)

The preimage of the polar radical of `W` is therefore

`Z = ker(DPD)`.

The kernel of `T`, namely `ker D`, is in both kernels of `H`. Quotienting
it identifies `Z/ker D` with `rad(Omega|W)`. Consequently

`cR = rank(H|Z)`.                                      (3)

The other dimensions can be checked in the same ambient coordinates:

`d=rank D`, `r=d-rank(DPD)`, `a=d-rank H`,

`s=d-rank([H;H^T])`,

where the last matrix denotes vertical stacking, rather than matrix
addition. These identities avoid any arbitrary choice of inverse of `T`.

There is also a direct formula for the diagonal quadratic function. With
`q_path(v)=sum_i v_i v_(i+1)` and diagonal vector `delta` of `D`,

`h(Tx,Tx)=delta dot x + q_path(Dx)`.

Each path edge has exactly one even endpoint, which proves this formula
from (1).

## Two explicit counterexamples

Vertices are numbered from zero. The integer diagonal mask has bit `i`
equal to `D_ii`. The target order is written in traversal order.

| Parameter | Example 1 | Example 2 |
|---|---|---|
| `N` | 8 | 12 |
| Target order | `(5,4,3,7,2,1,0,6)` | `(10,1,2,0,5,4,11,6,7,8,9,3)` |
| Diagonal mask | 207 | 531 |
| `(d,r,a,s)` | `(6,2,1,0)` | `(10,2,2,0)` |
| `(l,o,category,C)` | `(4,4,oo,6)` | `(4,4,oo,10)` |
| `cR` | 0 | 0 |
| Single-cross marked target component | No | No |
| Favored orientation | No | Yes |

Both have four active components and no inactive component. Thus the
common-kernel value `s=0` contains no exceptional extra dimension.
Example 2 has

`a=N/2-C/2+1=2`.

It therefore rules out excluding `cR=0` even after imposing the higher
right-nullity orientation and absence of the single-cross exception.
It also has `m=(d-r)/2=4`, `z=a-s=2`, and `b=r-s-cR=2`, hence `z+b=m`.

For a compact literal check, integer row masks of `H` and a basis of `Z`
are as follows. In each example every entry of `H` restricted to the listed
basis is zero.

Example 1:

```text
H rows: 95, 50, 95, 178, 239, 146, 178, 178
Z basis: 5, 16, 72, 129
```

Example 2:

```text
H rows: 2504, 2909, 573, 0, 2234, 504, 2914, 512, 2914, 0, 520, 2576
Z basis: 48, 320, 1615, 2129
```

`literal_radical_rank117.py` implements (1)--(3).
`test_radical_rank_counterexamples117.py` checks the two orders, all listed
metadata, the pullback symmetrization, the image dimension of `Z`, and the
zero restricted rank. Both exact checks passed. No statistical inference
is used in these counterexamples.

## Consequence for the current census

The ordinary `oo,o=4` cells, including their higher-nullity orientation,
must retain the possibility `cR=0` unless an additional restriction has
been proved. A useful next refinement would count or bound this event
using information beyond the presently listed category and exceptional
status. These examples do not determine its frequency in larger cells.

The subsequent exact component theorem in
`radical-component-diagonal-agent117.md` supplies that additional
information: `cR` is the number of one bits in specified component parity
labels. Both examples above have all those bits zero. The resulting
refinement counts their parity class instead of incorrectly removing it.
