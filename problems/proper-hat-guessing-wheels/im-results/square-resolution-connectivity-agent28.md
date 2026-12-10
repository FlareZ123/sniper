# Connected resolutions and exclusion of symmetric q25 factors

Agent 28, 2026-12-10. New analytic companion for the square-palette P5 system. Neither normalized factor can be symmetric at q=25. This is not a general q25 exclusion; independent review and external priority remain pending.

## 1. Connected resolutions (all c>=3)

Use the [exact normalized equivalence](square-normalized-equivalence-agent28.md) and [resolution identities](square-resolutions-overlap-agent28.md). Let n=c^2, b=c-1, a=c+1. The Boolean regular matrices G,A have degree b and diagonal zero; C,K have degree a, C has unit diagonal, and K's diagonal is unrestricted. Write U=I+G, V=I+A, D=C-I. The identities are
```
GC=CG=AK=KA=J-I, UV=DV=J, GD=J-U.
```
A transversal is a c-set of intermediate indices whose V-row supports partition the n labels. Both U and D rows are transversals. For each i, the family P_i consisting of supp(U_i) and the b supports supp(D_j) with G_ij=1 partitions the intermediate indices into c transversals.

**Lemma 1 (connectedness).** The bipartite graph of positive entries of G is connected. If a proper component has nonempty row set X and column set Y, all its columns have their b neighbors in X and no other columns meet X. Summing GC=J-I over X gives, for every j,
```
b sum_(k in Y) C_kj = |X| - 1_(j in X).
```
A proper component has X proper, since every column has positive degree. Taking j in and outside X forces b>=2 to divide consecutive integers, impossible.

Consequently the graph on row labels that joins two rows sharing a G-column is connected. Adjacent rows i,i' give resolutions P_i,P_i' sharing at least the class supp(D_j) for the common column j. The quotient graph of distinct realized resolutions, joined when they share a class, is therefore connected.

**Lemma 2 (large intersections are unavoidable).** There are at least two distinct realized resolutions. Otherwise every U_i is the class of one fixed partition containing i (unit diagonal), so G is block diagonal, contrary to Lemma 1. Thus two distinct resolutions P,Q share a class. A class S in P but not Q is disjoint from every shared class, and its c elements are distributed among at most c-1 classes of Q. Some distinct class T of Q meets S in at least two elements. More generally, if P,Q share s classes, some differing pair meets in at least ceil(c/(c-s)) elements.

In particular, **the family of transversals used by U,D cannot be linear** (pairwise intersections of distinct supports at most one). This also excludes any affine-net description of these transversals by lines in a partial affine plane, without any requirement that V itself be a line-incidence matrix. The result is unrestricted and does not assume symmetry.

## 2. Symmetric second factor at odd c

Suppose V is symmetric, so A is symmetric. The invertible relation AK=J-I makes K symmetric (A commutes with J-I). For fixed h, its K-column selects a set of c+1 vertices. The degree of each selected vertex in the induced undirected A-graph is 1, except h if it is selected, when it is 0. For odd c the sum of these degrees is even only if h is not selected. Thus K has zero diagonal. Also A and K have disjoint edges, by (AK)_ii=0.

For every transversal S, the equation 1_S^T A=1^T-1_S^T implies after multiplication by K that
```
1_S^T K = 1^T + 1_S^T.
```
Thus every vertex outside S has exactly one K-neighbor in S, and K[S] is a simple 2-regular graph. In particular at c=5 it is a five-cycle.

Consider distinct transversals S,T. Put X=S intersect T, Y=S minus T, Z=T minus S, t=|Y|=|Z|. Each vertex of Y has no A-neighbor in Y or X, and exactly one in Z, since S and T are closed-neighborhood perfect codes of the symmetric A graph. The same holds for Z. Label the A matching in Y union Z by y_i--z_i (0<=i<t). A vertex y in Y has
```
d_K(y,Y)-d_K(y,Z)=1,   1<=d_K(y,Y)<=2,
```
from its K degrees into S and T; similarly for z. Hence t=1 is impossible. At t=2 both sides are edges and there is no K cross edge. At t=3, if neither side induces a triangle, both sides must be paths on three vertices. The degree-two centers must be joined by the unique K cross edge, and their matching indices must differ because A and K are edge-disjoint.

## 3. Exact exterior-rectangle obstruction

Let W=Y union Z and H be the K adjacency on W. The A adjacency on W is the fixed matching M. The residual directed A-K path matrix on W is
```
R = J_(2t) - I_(2t) - M H.
```
Every 1 of R must be covered exactly once by an exterior intermediate vertex w. No w in X has an A edge into W. For w outside S union T, if it has an A-neighbor in W then its A-neighbors in W are exactly one y and one z: the two perfect-code requirements either use one common neighbor in X or one in each difference. The analogous statement holds for K, by the formula for K-degrees into S,T. Thus a contributing exterior vertex has an A cross pair p=(y_i,z_j) and a K cross pair q=(y_k,z_l), covering precisely the four entries p x q in R. The A-pair type of any contributing vertex cannot equal the K-pair type of any other contributing vertex, including itself, because their A-K product entry would count two paths through W. This uses symmetry in both directions. All such rectangles have disjoint cell sets, must lie wholly inside R, and must cover it.

At t=2 order rows and columns y0,y1,z0,z1. The residual rows have supports
```
y0: y1,z0
y1: y0,z1
z0: y0,z1
z1: y1,z0
```
Each residual row has exactly two entries, so the two forced rectangles have A/K types (y0,z1)/(y1,z0) and (y1,z0)/(y0,z1), violating the disjoint-type condition. This excludes every two-vertex trade at odd c.

At t=3 with path components, simultaneous relabeling puts the K centers at y1,z2. The K edges on W are y0-y1, y1-y2, y1-z2, z0-z2, z1-z2. The exact residual in order y0,y1,y2,z0,z1,z2 is
```
011110
101110
100001
101011
010100
101110
```
Row y2 forces K pair (y0,z2), and only z0 can be its other A vertex, so the A pair is (y2,z0). Row z1 forces K pair (y1,z0), and only y0 can be its other A vertex, giving (y0,z1). Removing these rectangles leaves residual supports
```
y0: y2,z1
y1: y0,y2,z0,z1
y2: empty
z0: y2,z1
z1: empty
z2: y0,y2,z0,z1
```
Row y0 must be paired with z0 or z2. The latter A type (y0,z2) is already a K type, so the A pair (y0,z0) with K pair (y2,z1) is forced. The remaining entry (y1,y0) must have A pair (y1,z2) and K pair either (y0,z0) or (y0,z1), both already A types. Contradiction. Therefore a three-vertex trade at odd c can occur only when both Y and Z induce triangles in K; the path/path case is excluded. No sufficiency for triangle trades is asserted.

The literal residuals and absence of covers are independently checked in [SymmetricSquareTrade28.lean](../sims/SymmetricSquareTrade28.lean). It enumerates every possible cross-pair rectangle contained in the residual, then all subsets (2 allowed rectangles for t=2, 11 for t=3), checking exact multiplicities and disjoint type sets. Any cover is a subset because repeated rectangles would cover a cell twice. All six declarations were checked by Lean 4.36.0-rc2 with ordinary kernel reduction; no axioms, native_decide or sorry. The graph and rectangle bridges above remain analytic.

## 4. Consequence at q=25

For c=5 every K-induced transversal is a five-cycle, so its three-element subset cannot induce a triangle. Sections 2-3 exclude t=1,2,3 for distinct transversals. Therefore every two distinct transversals intersect in at most one vertex. This contradicts Lemma 2. **The symmetric second factor V is impossible at q25.** The earlier parity argument already excludes symmetric U for every odd c. Hence both U,V must be nonsymmetric in any q25 model. This does not rule out either factor being independently permutation-equivalent to a symmetric matrix, or arbitrary nonsymmetric models.

More generally, at odd c, the negative Lehman symmetry forces all distinct transversals to differ in at least three vertices, and every three-vertex trade must exchange whole triangle components of the K-induced codes. This is a new restriction on possible resolution transitions; the unrestricted connectivity lemma is useful independently of symmetry. No original-solution count changes.
