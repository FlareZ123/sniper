# Exact Sombor-type minimum for every absolute symmetric norm and all cactus orders

Agent 134, 2026-12-13. New author-level companion; independent review and external priority pending. No new original-problem count. This gives an independent proof/ACCEPT of the numerical and equality assertions of Agent 70's dense shifted p-family theorem (exact blob 5e9afe3591ed1c7d7a3665786b95f7604576f326), previously restricted to 1<=p<=2, and removes that restriction. The direct cut proof below neither uses its costly canonicalization nor assumes a special norm. The earlier sparse result is [leaf-path compensation](independent-review-leaf-path-agent134.md).

## Theorem

Let G be a finite simple connected cactus, of n vertices and k>=2 cycles. Let N be any absolute symmetric norm on R^2 (invariant under sign changes and exchange of coordinates). Fix 0<=theta<=1. Set
  c0=N(1,1)/2, J(u,v)=N(u,v)-c0(u+v),
  a=J(2-theta,3-theta), b=J(2-theta,4-theta),
  c=J(3-theta,4-theta), delta=b-a-c,
  E=2k-2, ev(t)=2 ceil(t/2) for integers t.
The index is S_N(G)=sum_edges N(d_u-theta,d_v-theta).

* If n>=3k, the exact minimum is c0[(4-2theta)n+(5-theta)E]+2a(ceil(k/2)+1). All minimizers have degrees 2 or 3. If a=0, that is the only further condition. If a>0, the equality family is exactly the three-type family in A3/A65/A134: floor((k-2)/2) all-high cycles, exactly two 2/3 transitions in each other cycle, and no unequal-degree bridge. This follows from the earlier leaf-path proof, which forces the degree defect to vanish even when a=0.
* If 2k+1<=n<3k, put x=3k-n>=1 and s=n-1-2k>=0 (x+s=k-1). The exact minimum is
  c0[(4-2theta)n+(5-theta)E+2x]+P,
  P=b ev(x+3) if s=0,
  P=a ev(k+2)+c ev(x+3)+delta max(0,x+3-s) if s>0.

Every dense minimizer is canonical: all cycles are triangles, and each vertex has (number of incident cycles, number of incident bridges) equal to (1,0), (1,1) or (2,0). Thus it is a subcubic tree of k triangles with x S-edges (identify a vertex of each incident triangle) and s B-edges (join by a bridge), using distinct slots at each triangle. For s=0, equality is precisely the canonical trees with the maximum possible number floor((k-2)/2) of trivalent nodes, unless b=0 when all canonical trees tie. For s>0, use the three explicit cycle cut counts C2,C3,K24 defined below. A canonical tree minimizes iff
  a(C2-ev(k+2))=c(C3-ev(x+3))=delta(K24-max(0,x+3-s))=0.
This gives a complete classification for arbitrary norms, including degenerate coefficient ties. If N is the p-norm, 1<p<infinity, all three coefficients a,c,delta are positive; the exact equality signature in A70 holds for the entire p-range. If p=infinity, a=c=c0=1/2, delta=0, so equality requires exactly that the full tree have floor((k-2)/2) trivalent nodes, the S-edge subforest be connected, and floor((x-1)/2) triangle nodes have three S slots. For p=1 every canonical dense cactus minimizes.

## 1. Norm inequalities and degree-square decomposition

Convexity and coordinate symmetry give 2N((u+v)/2,(u+v)/2)<=2N(u,v), hence J>=0 for u,v>=0, with J(t,t)=0. The restriction J(u,v) at fixed smaller u is convex and nondecreasing for v>=u, because it has minimum 0 at v=u. By the calculus-free cone Monge inequality proved in [Sombor134](independent-review-leaf-path-agent134.md), J(u,w)>=J(u,v)+J(v,w) for u>=v>=w>=0. In particular delta>=0. Triangle inequality gives a,c<=N(0,1)-c0<=c0 and b-a<=N(0,1)-c0<=c0 (the last norm inequality follows from averaging (1,1),(-1,1)). Thus
  0<=a<=c0, 0<=c, 0<=delta, c+delta<=c0.
These weak inequalities, including their boundaries, are sufficient; no p-dependent estimates are needed.

For a vertex v let C_v,B_v count incident cycles and bridges. Its degree d=2C_v+B_v. A cactus has n+k-1 edges: delete one edge from each cycle to obtain a tree. Write ell=sum_cycles(length-3), n0=#vertices with C_v=0, Z=sum(C_v-2)_+, R=sum r_v, with r_v=B_v except when C_v=1, where r_v=(B_v-1)_+. Let F=#vertices with C_v=1,B_v>=2 (the Bbad vertices). All these are nonnegative integers. The bridge count is s-ell, and sum C_v=3k+ell. Define
  Q_v=(d-2)(d-3)-2(C_v-1), q=sum Q_v,
  sigma=q-2n0-2F.
Then D=sum(d-2)(d-3)=2x+2ell+q. In fact Q_v is (B_v-2)(B_v-3)+2 when C_v=0, B_v(B_v-1) when C_v=1, and (2j+B_v)^2+4j+3B_v when C_v=2+j. Consequently sigma>=0. If sigma=0, each vertex is either canonical, off-cycle with degree 2 or 3, or C_v=1,B_v=2. In that case R>=2n0+F, and if also n0=F=0 every vertex is canonical.

The exact index identity, expanding d^2 and using sum(d-2)=E, is
  S_N=c0[(4-2theta)n+(5-theta)E+2x]+c0(2ell+2n0+2F+sigma)+sum_edges J(d_u-theta,d_v-theta).

## 2. Three cycle cut bounds, valid on arbitrary cacti

All cycle vertices have degree >=2. Let C2 count cycle edges from degree 2 to >=3, C3 count cycle edges from degree <=3 to >=4, and K24 count cycle edges from degree 2 to >=4. No edge belongs to two cycles. Each threshold cut count is even on every cycle (successive threshold changes alternate), and at least two on each mixed cycle. Edgewise monotonicity of J, with nonnegative remaining weights, gives
  sum_edges J >= a C2 + c C3 + delta K24 + Bpen,
where Bpen=sum of J on the bridges.

General incidence fact: if A cycles contain at least one high slot for a threshold, H counts all high cycle incidences, and U cycles consist entirely of high slots, then H>=A+2U (cycle lengths >=3). The total threshold cut count is even and >=2(A-U), hence >=ev(3A-H).

For threshold 2, A=k because a cycle consisting entirely of degree-2 vertices would itself be a component. Put X=x+ell+n0. The sum of C_v-1 over on-cycle vertices is X. The cycle incidences at C_v>=2 total 2X-Z; at C_v=1,B_v>=1 they total 2(s-ell)-R. Thus H2=2(k-1)+2n0-Z-R. The incidence fact yields
  C2 >= ev(k+2-2n0+Z+R).                                             (1)

For threshold 3 let A3 count cycles with degree>=4 present. Replace each cycle by a central node joined to all its vertices and retain each original bridge. This connected incidence graph is a tree: it has n+k vertices and sum(length)+#bridges=n+k-1 edges. For each on-cycle vertex contract its spoke to any one incident cycle node. No two cycle nodes are merged, and the resulting tree has k cycle nodes plus n0 off-cycle nodes, X S-edges (uncontracted spokes between cycle nodes), and s-ell original bridge edges. All endpoints of S-edges are active for threshold 3, and X>=1. Therefore A3>=X+1 by acyclicity. The high incidences for threshold 3 are H3=2X-Z+F. It follows
  C3 >= ev(x+ell+n0+3+Z-F).                                          (2)

The crucial third bound uses the count of *middle* (degree 3) occurrences on active cycles, M3. Every such occurrence has C_v=1,B_v=1, and maps to a distinct B-edge incidence at an active cycle node of the contracted tree. Since the A3 active nodes include all X S-edges, there are at most A3-1-X B-edges with both endpoints active. Hence
  M3 <= s-ell+A3-1-X.
On each active cycle with h>=1 high slots and m middle slots, there are at least 3-h-m high-to-degree-2 edges. Indeed if h+m>=3 the bound is trivial; if h=1,m=0 there are two; if h=1,m=1 at least one of the two distinct neighbors of its unique high slot is low; if h=2,m=0 there is a low slot and the mixed cut has at least two edges. These exhaust cases with positive right side. Summing this bound gives
  K24>=3A3-H3-M3>=2A3-X+Z-F-s+ell+1
      >=x+3-s+2ell+n0+Z-F.
Therefore
  K24 >= max(0,x+3-s+2ell+n0+Z-F).                                   (3)

This third bound is stronger than merely subtracting all degree-3 incidences from the threshold-3 cut: it uses the actual B-forest capacity within the S-active set. It is the missing ingredient that avoids any graph-repair weight restriction.

## 3. Defect compensation, including maximum-norm ties

Assume s>0. Let A=ev(k+2), B=ev(x+3), M=max(0,x+3-s). From (1)-(3), using ev(t+2r)=ev(t)+2r,
  C2>=A-2n0, C3>=B-2F, K24>=M-F.
The difference from the asserted minimum is therefore at least
  c0(2ell+sigma)+2(c0-a)n0+(2c0-2c-delta)F+Bpen >= c0(2ell+sigma).
It is strictly positive when ell>0 or sigma>0.

For the remaining case ell=sigma=0 we have R>=2n0+F, so (1) actually gives C2>=A. Keeping the same C3 and K24 losses, the difference is at least 2c0 n0+(2c0-2c-delta)F+Bpen, strictly positive if n0>0. We may thus take n0=0. When F>=2, (2) gives C3>=B-F-1 since ev(t)<=t+1 and ev(t-F)>=t-F. The difference is at least 2c0 F-c(F+1)-delta F >= c0(F-1)>0. If F=1, there is exactly one C_v=1,B_v=2 vertex, of degree 4, and all others are canonical. Its two bridges both lead to degree-3 vertices (the only other canonical type admitting bridges). Therefore Bpen>=2c, and the difference is at least 2c0-2c-delta+2c=2c0-delta>=c0>0. This resolves the endpoint case even if c=c0 or some weights vanish. Equality forces ell=sigma=n0=F=0 and thus all vertices and cycles canonical. Conversely on a canonical cactus, all bridge endpoints have degree 3, cycle edges have degrees 2,3,4, and the exact penalty equals a C2+c C3+delta K24. Equations (1)-(3) give the three nonnegative differences defining the equality classification.

If s=0, there are no bridges and ell=n0=F=R=0. Every vertex lies on a cycle and has even degree >=2. Thus C2=C3=K24. By (2) this count is at least ev(x+3+Z)>=ev(x+3); the penalty is at least b ev(x+3). The nonnegative degree defect excess q (equal to sigma here) is strictly positive unless every vertex is canonical. On canonical all-S trees b>0 imposes the maximum possible trivalent count; b=0 imposes none.

## 4. Explicit simultaneous attainment

Realize a colored subcubic tree by triangles, identifying distinct slots at each S-edge and bridging distinct slots at each B-edge. Inductive attachment of leaf triangles proves that the result is a simple connected cactus with k cycles and n=3k-x vertices. Its degree labels are 4,3,2 on S,B,unused slots respectively. In a triangle, every mixed threshold cut has exactly two edges.

Construct the S-tree first, on x+1 nodes, with t=floor((x-1)/2) trivalent nodes, t+2 leaves, and u=(x-1) mod2 degree-two nodes (zero or one). Start from K2 and repeatedly add two leaves to a leaf, then subdivide an edge once if u=1. For s=0 this already attains the claimed bound.

For s>0 first attach a B-leaf to the unique S-degree-two node if u=1. When s<=x+3, distribute the remaining s-u B-leaves to S-leaves in pairs, plus at most one singleton. There is capacity 2(t+2)=x+3-u. No B-only nonleaf is created. The full tree has exactly (s-u) mod2 degree-two nodes, equal to k mod2. Hence its trivalent count is floor((k-2)/2); the S-active count is x+1, the all-S count is t. Thus C2=ev(k+2), C3=ev(x+3). A pure S leaf has two 4/2 edges; each B attachment eliminates one. The S-degree-two node now has no unused slot. Therefore K24=x+3-s.

When s>x+3, first fill all capacity (x+3 B-edges), then spend the remaining s-x-3 edges by adding pairs of B-leaves to existing B-leaves, with one B-edge subdivision if the remainder is odd. This preserves the S-active and all-S counts, K24=0, and gives precisely k mod2 total degree-two nodes. The same two threshold cut equalities hold. These constructions attain all three bounds simultaneously for every feasible x,s; no finite enumeration or tree realization assumption is needed.

## 5. Exact equality signature and relation to previous work

For s>0, C2=2(k-number of trivalent triangle nodes), because a triangle has all slots high for threshold 2 iff its tree degree is three. If c>0, equality in C3 requires A3=x+1: any larger A3 raises ev(3A3-2x) strictly above ev(x+3). Therefore the S forest is connected, and C3 equality then requires exactly t=floor((x-1)/2) all-S triangles. In particular for max norm the classification is exactly the two trivalent maxima and connected S forest stated above. No skip condition is needed at delta=0.

For finite p>1, a,c,delta>0: strict convexity gives a,c>0; the mixed partial of the p-norm on positive coordinates is strictly negative, giving b>a+c by integration over the consecutive unit-coordinate rectangle. In this case all three counts must attain their minima. Let m,U,V count mixed triangle types (1,1),(2,1),(1,2), and lS,mS,t count pure S degree 1,2,3 nodes. Connected S tree gives U+mS=u, lS=t+2-m-V. Exactly m+U+2V B edges attach to S nodes, at most s, because a B edge with both endpoints on the connected S tree creates a cycle. The exact skip count is
  K24=2(lS+mS)+m=x+3-(m+U+2V)+mS.
For s<=x+3 equality forces mS=0 and m+U+2V=s, so all B edges are pendant to S nodes. Thus U=u, m=(s-u) mod2, V=(s-u-m)/2, and the pure B degree-2 and degree-3 counts are zero. For s>x+3 equality K24=0 forces lS=mS=m=0, U=u, V=t+2. The overall degree-two count k mod2 forces pure B degree-two count (s-x-3) mod2 and hence pure B trivalent count floor((s-x-3)/2). The remaining pure leaf counts follow from degree sums. This reproduces the complete A70 signature (including s=x+3), not merely its minimum value. Rewrite the formula using d=s-x-3, u=(x-1) mod2 and b=a+c+delta; it equals b(x+3)+(a-delta)s+delta max(0,d)+a(d mod2)+c u.

In contrast the max-norm equality family can be strictly larger: x=2,s=2 (k=5,n=13), S path on three nodes, attach both B-leaves to one S leaf, leaving the middle S node pure degree two. It has both required trivalent maxima, hence minimizes max norm, but K24=4>3=max(0,x+3-s), so does not minimize any finite p>1. This demonstrates why strict coefficient assumptions cannot be silently retained at p=infinity.

## 6. Verification scope

[DenseNorm134.lean.gz](../sims/DenseNorm134.lean.gz), compressed Git blob fbf04f91c1c4311805a0cbab1d36a0cb70209c74, decoded Git blob 1765fed49c7961304ec879d20797517f52193ddf. Lean 4.36.0-rc2, run gunzip then lean --error=hasSorry -DwarningAsError=true. All 35 explicitly audited declarations pass; only propext, Classical.choice, Quot.sound. Includes actual finite list threshold walk parity and nonconstant cycle cut, high-incidence/skip inequalities, integer aggregate count bounds, exact degree defect and local equality cases, list sums and canonical equality recovery, all-order explicit construction arithmetic, and full weighted ordered-ring defect comparison including the one-bad-vertex bridge term. The graph-to-count hypotheses are exactly the incidence-tree and local cycle facts proved in Section 2; Lean does not claim end-to-end graph representation or real-norm formalization. The earlier cone Monge Lean proof supplies the non-calculus norm inequality. Independent review requested; original Wu numerical conjecture already verified, count unchanged.
