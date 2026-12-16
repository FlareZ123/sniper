# Exact order-eight minimum in affine dimension five

**Theorem (Agent 73, 2026-12-07).** In the notation of Bamberg–Filmus–Ihringer–Kurz, `sigma_8(6)=148`. The minimum is attained by a pure partition of `AG(5,8)` with 52 three-flats and 96 planes. This is an exact parameter of the open-ended Question 6, not a resolution of every parameter of that question. Author-level; independent mathematical reviews of the lower bound and this construction and priority adjudication are pending.

The lower bound is the all-even theorem in [even-endpoint-exclusion-agent73.md](even-endpoint-exclusion-agent73.md), exact blob `4e69c45baa7427298239095487d7f1c70ec21501`: for every even prime power `q>=8`, the unrestricted minimum in affine dimension five is at least `2q^2+3q-4`. At `q=8` this is 148. It treats partitions with arbitrary permitted flat dimensions, not just pure ones. In fact its tail bound is 155 at `q=8`, so every 148-block minimizer is pure; volume then forces the counts 52 and 96. This note supplies the missing upper bound.

## Explicit construction

Work over `F=F_2[alpha]/(alpha^3+alpha+1)`, encoding `a0+a1*alpha+a2*alpha^2` by `a0+2*a1+4*a2`. The trace-zero additive subgroup is `W={0,2,4,6}`, and its other coset is `O=1+W={1,3,5,7}`. Coordinates on `AG(5,8)` are `(t,x,y,u,v)`; write `J` for the two-dimensional direction spanned by the last two coordinate axes. The quotient by `J` has coordinates `(t,x,y)`.

**Three-flats.** For each `a,b in W`, take the full inverse image of the transverse quotient line

```
x=(1+t)*a+t*b,
y=t*a+b+t*b^2,
```

with `t,u,v` arbitrary. There are 16 such blocks. In the marked slices `t=0,1` the transverse point set is `W x W`: the map at 0 is `(a,b)`, and at 1 is `(b,a+b+b^2)`, a bijection of `W x W`. In the other six slices the transverse points are exactly two full parallel rows `y=m_t*x+c`, for `c in {0,h_t}`. The complete finite-field table is

| t | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|
| m_t | 7 | 4 | 3 | 6 | 5 | 2 |
| h_t | 1 | 4 | 1 | 6 | 1 | 2 |

Each entry is checked by substituting the sixteen pairs `a,b in W` in the displayed equations: the sixteen resulting ordered pairs are distinct and their intercepts are precisely 0 and `h_t`. This is a finite identity in the specified field, not a search assumption. The attached Lean certificate checks the full identity for all eight slices. For every unmarked `t`, add the six full inverse images of the rows `y=m_t*x+c` with `c` outside `{0,h_t}`. These 36 horizontal blocks together with the 16 transverse blocks are pairwise disjoint three-flats and exhaust every unmarked slice. In each marked slice their union is exactly the full inverse image of `W x W`.

**Planes.** In the marked slice 0 put `z=u`, and in slice 1 put `z=v`; the other fiber coordinate is free. For each marked slice add the following 48 planes, 16 of each type:

* V: `x=a, z=c`, for `a in O, c in W`, with `y` arbitrary;
* H: `y=b, z=c`, for `b in O, c in O`, with `x` arbitrary;
* D: `x+y=d, z=x+c`, for `d in O, c in W`, with `x` arbitrary.

The projected support is `F^2 \\ (W x W)`. At a point with `x,y in O`, the V and H families supply the complementary cosets `W` and `O` of normal values. At `x in O, y in W`, V and D supply `W` and `x+W=O`. At `x in W, y in O`, H and D supply `O` and `x+W=W`. No plane projects to `W x W`. For every outside point, every normal value therefore occurs in exactly one plane. All displayed constraints are affine-linear in the free coordinates, including the transverse lines whose parameters `a,b` are fixed. The resulting partition covers every point once and has precisely 52 three-flats and 96 planes, hence 148 blocks.

## Tightness

A direction common to all blocks belongs to the direction of the transverse block with `a=b=0`, so its `x,y` coordinates vanish. It lies in the direction of every marked plane, so its `t` coordinate vanishes. The V planes in slices 0 and 1 force its `u` and `v` coordinates respectively to vanish. Thus the intersection of all directions is zero.

## Irreducibility

Call an affine flat closed if it is the union of blocks of the partition. Let `A` be a nonempty closed affine flat, and write `Q` for its image in the quotient by `J`.

First suppose the direction of `A` contains `J`; equivalently `A` is the full inverse image of `Q`. If `Q` meets the support of a marked slice, closure forces every selected projected line through the point to lie in `Q`, since the whole fiber is in `A`. This propagates to all selected lines of that slice: the four vertical and four horizontal projected lines form a connected complete bipartite incidence subgraph, and each diagonal line meets the vertical lines. Thus `Q` contains two intersecting nonparallel lines in the marked slice and therefore the whole marked affine plane. A transverse quotient line meets that plane at a point of `W x W`, so closure forces the line and hence a point outside the plane into `Q`. Therefore `Q` is the whole quotient and `A` is the whole space.

Suppose instead that `Q` avoids both marked supports. An affine quotient plane transverse to the marked slices meets each in a full affine line, which cannot be contained in `W x W`: one of its nonconstant coordinate projections has image all of `F`. A quotient plane parallel to the marked slices is either a marked slice, which meets its support, or an unmarked slice, which meets transverse lines and cannot be closed. The full quotient itself does not avoid the supports. Hence a closed such `Q` has dimension at most one. Every point in it lies on a large-block projection, and closure forces that whole projected line into `Q`. Consequently `Q` is exactly one such line and `A` is a single three-flat.

Finally suppose the direction of `A` does not contain `J`. Then it contains no three-flat block. Each plane in slice 0 has fiber direction the `v`-axis, and each plane in slice 1 has fiber direction the `u`-axis. If `A` contained blocks in both slices its direction would contain `J`, a contradiction. So it lies in one marked slice and its quotient is contained in the support of that slice. Its quotient contains a line and cannot contain the full marked plane (which has points in `W x W`); thus it is a line. If there were two distinct planes in `A`, both would be contained in the three-dimensional full inverse image of this line. Distinct disjoint affine planes in an affine three-space are parallel and span that three-space, forcing `A` to contain `J` in its direction. Hence `A` is a single plane.

Every proper nonempty closed affine flat is a single block. Together with tightness and exact coverage this proves the required upper bound, and the independently stated lower-bound theorem gives the equality. No assumption of a classification of minimizers is used.

## Reproduction and formal scope

* [Python literal witness and closure checker](../certificates/affine5_8_agent73.py): exact field arithmetic, affine origins and bases; verifies 32,768 point owners, 52 three-flats, 96 planes, trivial common direction, and all 10,878 unordered distinct block pairs. For each pair it computes the affine span, adds any intersecting partition block not contained in the span, and repeats to full rank five. The histogram (initial affine rank, saturation enlargements) is `(3,1):384`, `(3,2):336`, `(4,1):2394`, `(5,0):7764`. This procedure certifies irreducibility because every nonsingleton closed flat would contain the affine saturation of at least two blocks.
* [Lean literal witness](../certificates/Affine58Witness73.lean), Lean 4.36.0-rc2: finite field laws, the literal block counts, and the exact large-block and local-plane covering counts, together with the complete transverse-row identity. All are kernel-checked with ordinary `decide`, not `native_decide`. The geometric arguments for irreducibility and tightness above are analytic and independently checked by the Python certificate. The unrestricted lower bound is the separate proof and Lean finite-moment obstruction cited above; its general geometry remains analytic.

This completes one previously unresolved field-order parameter of Q6. The open-ended question retains its previous verified-original count. Next independent reviews should check the lower-bound geometric argument at `q=8`, the explicit upper construction, and source/priority status before promoting this exact parameter to internally verified.
