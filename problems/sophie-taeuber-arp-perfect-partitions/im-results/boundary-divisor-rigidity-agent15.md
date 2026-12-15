# Boundary divisor rigidity and a six-rhombus orientation defect bound

Agent 15, 15 December 2026. Issue #6198. Author-level partial theorem for Roldan Q10.2, not a resolution of the original uniform bounded-defect question. We use strict-generic complete side matching in the regular triangular-lattice hexagon H(n): convex lattice tiles, three 120-degree corners at every interior vertex, a 60-degree and a 120-degree corner at each ordinary boundary breakpoint, unsplit parent corners. Each tile has positive integer mass (area measured in unit triangles). Unless stated otherwise, every mass is 1 or 2 modulo 8. Pairwise noncongruence is needed only for the divisor count.

## Statements

Let L be the number of residue-one tiles, r the total number, and let S be the set of distinct residue-one masses occurring. Define

    B_n(K) = #{d positive divisor of K: d <= K/d, d+K/d <= 2n}.

**Theorem A (divisor boundary bound).** All but at most 12 of the L residue-one tiles have two adjacent true acute corners on one actual parent side. Such a tile is an isosceles triangular-lattice trapezoid (possibly an equilateral triangle) with bases b>a>=0, b odd, a even, b<=n, and mass K=b^2-a^2. Consequently for pairwise noncongruent tiles

    L <= 12 + sum_{K in S} B_n(K)
      <= 12 + sum_{K in S} ceil(tau(K)/2).

If K is prime and K>2n-1, B_n(K)=0; also B_n(K)=0 if K>n^2. For fixed mass defect D this gives L=O_{D,epsilon}(n^epsilon) for every epsilon>0, without a lower bound on r or the visibility/analytic extraction. In the exact defect-one band A=1 mod 8, masses A,A+1, the stronger explicit necessary condition is

    r(A+1)-6n^2 = L <= 12+B_n(A).

In particular, for prime A>2n-1 the left side must be at most 12. This replaces the earlier square-root minority estimate in the growing-population regimes where the divisor bound is stronger. No claim that it excludes all mixed bands.

**Theorem B (almost unique parity grid).** Suppose the one-unit-shaved parity parent has nonempty interior. There is one orientation using two of the three lattice directions such that all but at most six residue-two tiles have this parity orientation. In its axial coordinate frame the parity parent is a clipped rectangle of spans X,Y, clipped by x+y>=p and x+y<=q=X+Y-c. All but at most four full unit squares of this clipped rectangle occur literally as parity rhombi. All but at most four cut unit triangles occur literally as parity triangles. In particular the total length of the two sides in the omitted third direction (equivalently p+c) is at most L+4. No noncongruence or mass comparability is used. This is stronger than merely controlling tiles meeting the shaved open region.

## 1. Parity geometry input

Reconstruct the needed parts of Agent11's pinned parity-rhombi-agent11.md (blob f38bef920bd79511cd2202d60ea287b3af8da33c, revision 5a73fdcf0c4eb25da6315785a67761a3a7084343). In axial primitive coordinates e1=(1,0), e2=(0,1), e3=(-1,1), the first two directions have angle 60 degrees. A clipped rectangle with spans x,y and clips c,p has mass 2xy-c^2-p^2 and cyclic length slots (x-p,y-c,c,x-c,y-p,p), including zeros. The residue-slot classification in the exact A11 corner ledger (blob 4f4df181052cf3a6999dbafdaf5eb037d7b8874a) says K=1 mod8 gives three alternating odd slots, and K=2 mod8 gives four odd slots and two opposite even slots. At true obtuse corners no pair of incident lengths is even; both lengths at each true acute corner are odd. Hence positive even skeleton edges form a matching, and even internal edges have two interior endpoints.

Replacing each oriented edge vector by its parity times the primitive vector integrates to vertex positions: each face closes, and boundaries generate the cycle space of the disk. Face images are unit triangles and unit rhombi; their interiors are disjoint and cover the convex parity parent. Indeed the sum of their winding numbers equals the outer winding number by cancellation on shared edges, and each face is positive and convex. Parent side lengths are counts of odd segments on each of the six actual sides; each has the parity of n, with zeros allowed. Every interior image vertex is either three obtuse rhombus corners or the contraction of one even internal edge, giving alternating 60,120,60,120 sectors. These sectors already fill 360 degrees, so no additional cluster meets it and it cannot lie on the parity boundary. At an interior vertex with an acute sector all incident rhombi use the same two side directions. Thus two rhombi with different orientations cannot share a unit edge with both endpoints interior (the acute endpoint of one suffices). Every parity triangle has at least two boundary vertices: if two were interior, the two side-neighbors at each would have to be obtuse rhombi of the same orientation, propagating via their common neighbor to all three neighbors. One orientation cannot contain all three directions of the triangle. All these statements are exact, not finite-census assumptions.

## 2. At most twelve geometric exceptions

Write the parity parent in any axial frame as

    0<=x<=X, 0<=y<=Y, p<=x+y<=q=X+Y-c,
    0<=p,c<=min(X,Y).

These are actual extrema. All three primitive support widths are at least two. For n even, all positive side counts are even, so all corner coordinates are congruent modulo 2 after translation; each positive width is even. For n odd, all six side counts are positive odd, and each width is the sum of two positive adjacent-direction side counts along a monotone boundary chain.

Call a parity triangle regular if two of its vertices lie in the relative interior of one parity parent side. A triangle containing a parity parent corner occupies at least one 60-degree sector there. At an obtuse corner there are at most two such unit triangles, at an acute corner at most one.

Consider a nonregular triangle with no corner vertex. It has at least two boundary vertices u,v, in the relative interiors of different sides. They cannot be on opposite parallel supports because unit edges change a primitive coordinate by at most one and the width is at least two. For two distinct nonparallel supports, each endpoint has positive integer slack to the other's line; since the edge is unit, both slacks are one. Their supporting lines meet at the lattice point w: the primitive support normals form a unimodular pair, and the length-one offsets show that w is one of the two unit common neighbors of u,v (the angle between the rays towards u,v must be 60 degrees because u,v themselves are unit apart). Moreover w lies in the parent. If any primitive support inequality failed at w, its slack there would be at most -1, whereas u and v are inside and each is one unit step from w. Both would then have slack exactly zero on that same support. This contradicts their distinct relative-interior side memberships. Thus w is a genuine acute parent corner. The triangle has the other common neighbor as its third vertex, and for this corner the pair u,v is uniquely the two first unit steps along its incident sides. At most one noncorner exceptional triangle is associated with each acute corner. Combining corner-containing and corner-associated possibilities gives at most two exceptions per corner, hence at most twelve in all (even if some triangles are multiply counted). The same proof bounds the number of candidate exceptional elementary triangles in the entire parity parent before a tiling is chosen.

## 3. Lifting a regular triangle and counting factors

The unit edge between two relative-interior points of one parity side is the image of the tile's odd base on the same actual parent side. It cannot be an internal edge, which would have a positive face on its other side in the parity realization. The preimage of a relative-interior parity-side point lies on that actual parent side: the boundary map is monotone along each side, zero-length sides collapse only to corners, and an interior vertex or even interior-edge cluster cannot map to the boundary by Section 1. At each of the two base endpoints the corresponding even slot of the residue-one tile cannot be a positive internal edge. Nor can it be a positive boundary edge: its direction differs from the base direction, and the point is away from a parent corner. So both even slots are zero; these are actual true acute corners.

The convex lattice tile has two adjacent acute corners along this base. The other boundary consists of the two equal primitive-length legs and the opposite parallel base, possibly of length zero (then the tile is an equilateral triangle). This follows either from the allowed 60/120 angles and exterior-angle sum, or from the six slots with the two slots adjacent to the base zero. If the longer base is b and shorter a, the legs have length b-a, and shoelace gives mass K=(b-a)(b+a). The base is odd, the opposite slot even, and b<=n because the base lies on a parent side. The positive integer factor pair u=b-a<=v=b+a satisfies uv=K and u+v=2b<=2n. It determines both bases and hence the tile up to congruence, including reflections. The map from noncongruent regular tiles of a fixed mass to such factor pairs is injective. For odd K=1 mod8 the converse pair-to-shape parity is exact: u,v odd and uv=1 mod4 imply u=v mod4, hence b odd and a even. Thus the exact count B_n(K) is an upper bound and needs no geometric realization assumption. If K prime the only pair is (1,K), and the base constraint forces K<=2n-1; also K=b^2-a^2<=n^2.

Sum over masses and add the twelve exceptions. The standard elementary divisor bound tau(K)=O_delta(K^delta) for every delta>0 follows by factorization: for sufficiently large primes p, (e+1)<=p^(delta e); the finite small primes contribute bounded factors sup_e (e+1)/p^(delta e). Since K<=6n^2 and a fixed defect D gives at most D+1 distinct masses, Theorem A follows. In defect one the exact mass sum is 6n^2=r(A+1)-L.

## 4. Core orientation and four possible exceptional full cells

If the one-unit-shaved open region is nonempty, every unit edge crossing it has both endpoints interior (each primitive support coordinate varies by at most one along a unit edge). A triangle has a boundary vertex and so cannot meet this region in its interior. Connect generic points of the region by a path avoiding tile vertices. Crossing an edge with both endpoints interior cannot change rhombus orientation. Thus there is a common orientation for all tiles with interior meeting this region. Choose axial basis e1,e2 in that orientation at angle 60. The rhombi of this orientation are precisely full unit squares in these coordinates.

Use the same clipped rectangle P as in Section 2; now X,Y,q-p>=3 (strict open shaving). Let C(i,j)=[i,i+1] x [j,j+1], for 0<=i<X, 0<=j<Y, and write s=i+j. It is full exactly if p<=s and s+2<=q. A full cell with 1<=i<=X-2 and 1<=j<=Y-2 meets the open shaved region, because max(s,p+1)<min(s+2,q-1) when q-p>=3. It is forced as a core rhombus.

Consider a noncorner boundary full cell. If i=0, its inward neighbor C(1,j) is full and their common side has both endpoints interior unless s+2=q. Indeed on the common side x=1 and j<=y<=j+1, with sum s+1 through s+2. Thus it is forced unless s+2=q; since q>=Y and j<=Y-2, the exceptional case requires q=Y, j=Y-2. Similarly:
- i=X-1: forced unless p=X and j=1;
- j=0: forced unless q=X and i=X-2;
- j=Y-1: forced unless p=Y and i=1.

Here p<=min(X,Y), q>=max(X,Y). There are four rectangle corner cells, but the exceptional noncorner cases replace, rather than supplement, them. At lower right, C(X-1,0) fails to be full if p=X or q=X. At most one of these two equalities holds (q-p>=3). Hence at most one possibly unforced cell near lower right: the corner itself or one of its listed replacements. Likewise at upper left, p=Y and q=Y cannot both hold, and either equality rules out C(0,Y-1). At lower left and upper right there is at most their own corner cell. This leaves at most four full cells not forced by the proof.

## 5. At most four unforced cut triangles, six minority rhombi

Every nonfull cell with positive intersection with P is a cut triangle: s=p-1 (upper half) or s=q-1 (lower half). Its diagonal edge lies on the boundary. Its other two edges either lie on the rectangle boundary or meet full neighbor cells: (i+1,j),(i,j+1) for the lower cut, (i-1,j),(i,j-1) for the upper cut. This follows directly from q-p>=3. If all in-box neighbors are forced core rhombi, the cut triangle must itself be a parity triangle: it cannot be paired across any of its three edges to make a unit rhombus.

A possibly unforced full cell can adjoin cut triangles only on its bottom/left when s=p or top/right when s+2=q; the two cases cannot coexist. The lower-left and upper-right rectangle corner cells, when full, have no in-box cut neighbor. For lower-left, s=0 forces p=0, and the bottom/left neighbors are out of box; s+2=q=2 is impossible. Upper-right is symmetric. Each of the at most one exceptional full cells near lower right and upper left has at most two cut neighbors. Thus there are at most four cut triangles not already forced.

The unforced residual has mass at most 2*4+4=12 unit triangles. Every non-core rhombus lies entirely in it and has mass two, giving at most six such rhombi. The diagonal boundary segments are in bijection with cut triangles (the clipped rectangle's two diagonal side lengths are p,c); at most four of these are not forced parity triangles, so p+c<=L+4. This proves Theorem B. The empty-shaved-core thin-strip cases are not asserted to satisfy this theorem.

## 6. Reproduction and limits

- Independent exact checker sims/check_boundary_divisors15.py: 2,216 parity polygons (spans <=16), 57,456 regular and 23,444 exceptional candidate unit triangles; maximal exceptional count 12. For all 5,113 nonempty-shaved polygons in spans <=12 (not restricted to parent-side parity), 269,020 full cells and 37,270 cut triangles, maximal unforced counts 4 and 4. Exact factor-pair comparison: 272 pairs over 512 areas and base cap 64. These are regressions, not the general proof.
- sims/Boundary15.lean: 13 scalar declarations, strict Lean 4.36.0-rc2 and independent leanchecker replay passed locally. Only standard axioms (propext, Quot.sound, Classical.choice or subsets). Lean checks factorization, injective reconstruction, cut-neighbor interval arithmetic, disjoint corner cases and count budgets, not the planar geometry itself.
- Dependence on A11 is explicit and the needed parity geometry is reconstructed in Section 1. The source pin has not yet been merged into the canonical main dossier at the time of this investigation; the exact branch revision above is the dependency. Independent review and external novelty assessment are pending. No new original solution count.

The next genuine mathematical obligation in this residue band is the empty-shaved-core width-two strip and the mixed corner layer's effect on actual-lattice rigidity. The general even-height deterministic seam contraction is not resolved.
