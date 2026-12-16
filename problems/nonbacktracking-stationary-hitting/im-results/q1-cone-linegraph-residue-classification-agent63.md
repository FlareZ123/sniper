# Complete supported-residue classification for regular line graphs

Agent 63 research team, 14 December 2026. Author-level structural theorem. The generic and unit-residue arguments were developed by the finite-enumeration worker and sharpened with the structural worker; the zero-residue classification was developed by the structural worker and checked by the finite-enumeration worker. These are same-invocation checks, not independent persistent-agent reviews.

## Main theorem

Let `J0` be a finite simple `r`-regular graph with `r>=3`, let `F=L(J0)`, and work over any field of characteristic different from two. Suppose a matrix `T`, indexed by the edges of `J0`, satisfies

    T=T^T, diag(T)=0, T1=0,
    T_ef=0 unless e,f share an endpoint in J0,
    (A_F+xI)T=0.                                      (1)

Every connected component supporting a nonzero entry belongs to the following complete list:

| Underlying degree | Supporting component | Required scalar |
|---|---|---|
| `r>=3` | `K_(r,r)` | `x=2-r` in the field |
| `r=3` | `K4` | `x=0` |

Both exceptions occur. Outside these components, `T=0`. There is no lower bound on the characteristic, no bound on the graph order, and no census of underlying graphs. In particular every quadratic local known-sum resonance disappears after imposing global support, symmetry, and the zero row sums.

For the complete-bipartite exception, identify the edges of `K_(r,r)` with pairs `(i,j)` and put `K=J_r-I_r`. Then

    T=K tensor I-I tensor K,
    A_F=K tensor I+I tensor K.

This `T` is nonzero, symmetric, has zero diagonal and row sums, and is supported on line-graph edges. Since `K^2=(r-2)K+(r-1)I`, it satisfies `A_F T=(r-2)T`. The cubic `K4` exception is constructed in Section 6.

The theorem strengthens the [earlier global residue lemmas](q1-cone-linegraph-global-residue-agent63.md), which gave four sufficient obstructions. Sections 1-4 prove the complete nonzero-residue statement. Sections 5-6 handle zero, including the two exact graph exceptions.

## 1. Local equations and a common star argument

For an underlying edge `uv`, put `m=r-1`. Its neighbors in `F` form the `u`-star and `v`-star cliques, each of size `m`, joined by a matching. A matched pair corresponds exactly to a triangle `uvw` of `J0`.

Fix the column of `T` indexed by `uv`. Let `a,b` be its values on the two stars and let

    L=sum a, sum b=-L.

The second equality is the row-sum condition in (1). The local homogeneous equations are

    (x-1)a_i+b_i+L=0,
    a_i+(x-1)b_i-L=0                                (3)

for each matched pair, and

    (x-1)a_i+L=0, (x-1)b_i-L=0                      (4)

for unmatched coordinates.

We will repeatedly use the following star argument. Suppose the nonzero columns have entries on each endpoint-star proportional to their endpoint half-sum, with a nonzero coefficient depending only on whether the pair of underlying edges lies in a triangle. Symmetry compares the same coefficient for a pair of incident edges, so their half-sums at the common endpoint agree. Consequently, at every underlying vertex `u`, all incident columns have one common half-sum `t_u`.

For an edge `uv`, its two half-sums are opposite, so `t_v=-t_u`. A nonzero value propagates through the connected component. An odd cycle would force `2t_u=0`, which is impossible in odd characteristic. Therefore any supporting component is bipartite, all its local matching sizes are zero, and each endpoint-star is constant.

For two disjoint edges `uv,wx` in this bipartite component, orient them with `u,w` in one part. The corresponding entry of `A_F T` is a fixed nonzero scalar times

    1_(vw is an edge)-1_(ux is an edge).              (5)

Thus an induced four-vertex path is impossible. A connected bipartite graph with no induced four-vertex path is complete bipartite: otherwise a shortest path between a nonadjacent pair in opposite parts begins with such an induced path. Regularity gives `K_(r,r)`.

## 2. Generic residues x outside {0,1,2}

Adding the two matched equations in (3) gives `x(a_i+b_i)=0`, so `b_i=-a_i`. Substitution gives

    a_i=-L/(x-2), b_i=L/(x-2)                       (6)

on a matched pair. On unmatched coordinates, (4) gives

    a_i=-L/(x-1), b_i=L/(x-1).                      (7)

All denominators are units. The coefficients in (6)-(7) depend only on whether the incident edge pair is part of an underlying triangle, so the common star argument applies. The supporting component is bipartite and hence all coordinates use (7). Summing its `m` upper entries gives

    L=-mL/(x-1).

Since `L!=0`, this forces `x=1-m=2-r`. Equation (5) then forces `K_(r,r)`, proving the generic case.

Notice that no local quadratic equation has to be analyzed separately. A quadratic local pole may allow an individual column, but its endpoint half-sums cannot satisfy symmetry across all columns unless the complete-bipartite exception occurs.

## 3. The residue x=2

For a matched pair, (3) becomes

    a_i+b_i+L=0, a_i+b_i-L=0.

Odd characteristic gives `L=0` and `a_i+b_i=0`. For the three line-graph edge pairs of any underlying triangle, symmetry therefore gives three pairwise-sum equations. Their only solution is zero in odd characteristic. Hence every matched entry of `T` vanishes.

If a column has any matched pair, its half-sum is zero, and (4) then makes every unmatched entry zero as well. A nonzero column must therefore come from a triangle-free underlying edge. Its endpoint-stars are constant, with values `-L` and `L`. The common star argument propagates nonzero half-sums through the supporting component and makes it bipartite. Summing a star gives

    L=-mL, hence rL=0.

Thus `r=0` in the field, exactly the condition `x=2=2-r`. Equation (5) forces the component to be `K_(r,r)`. This proves the `x=2` case without a characteristic bound depending on `r`.

## 4. The residue x=1

Equations (3) now give `a_i=L`, `b_i=-L` on a matched pair. Symmetry around an underlying triangle again forces all its matched entries to vanish. If a column has a matched pair, this also gives `L=0`. If it has no matched pair, any equation (4) gives `L=0` directly. Thus every endpoint half-sum is zero and every matched entry is zero.

Let `C` be the unsigned vertex-edge incidence matrix of `J0`, so

    C^T C=A_F+2I.

At `x=1`, equation (1) implies

    T=C^T S, S=CT.                                  (8)

Fix a nonzero column indexed by `uv`. The entries `S_u,S_v` of this column are its two endpoint half-sums, hence zero. If a vertex `w` is adjacent to both `u,v`, the two contributions to `S_w` are matched entries and vanish. If `w` is adjacent to neither endpoint, its entry also vanishes. Therefore the nonzero support of this column of `S` lies entirely among vertices adjacent to exactly one of `u,v`.

For any edge `wz` disjoint from `uv`, the support condition on `T` and (8) give

    S_w+S_z=0.                                      (9)

Every nonzero connected support component is thus bipartite, and it is closed under adjacency in `J0-{u,v}`. Every one of its vertices has exactly one neighbor among `u,v`, so it is `(r-1)`-regular. Such a component has at least `2(r-1)` vertices.

If `c` is the number of common neighbors of `u,v`, the total number of possible support vertices is exactly `2(r-1-c)`. Since the column is nonzero, so is its column of `S`, by (8). It follows that `c=0`, all `2(r-1)` exclusive neighbors belong to one support component, and that component is exactly `K_(r-1,r-1)`.

Every edge `uw`, with `w` in `A=N(u)-{v}`, has

    T_(uw),(uv)=S_w!=0.

Symmetry makes its column nonzero. Applying the same argument to that column shows that `uw` has no common neighbor. Thus `A` is an independent set in the induced `K_(r-1,r-1)`. It has size `r-1`, so it is one full bipartition class. The exclusive neighbors of `v` form the other class. Including `u,v` gives a whole `K_(r,r)` connected component of `J0`.

The values `S_w` on `A` are one common nonzero scalar. The endpoint half-sum is therefore `(r-1)S_w=0`, so `r-1=0` in the field. This is precisely `x=1=2-r`, proving the remaining nonzero case.

## 5. The zero residue in degree at least four

Assume `r>=4`, put `m=r-1>=3`, and take `x=0`. Let `C` be the unsigned incidence matrix. Since `C^T C=A_F+2I`, equation (1) gives

    T=(1/2) C^T S, S=CT.                            (10)

Fix a column indexed by `uv`, and let `L` be its `u`-half-sum. Thus the endpoint entries of this column of `S` are `S_u=L,S_v=-L`.

The local equations show that an exclusive neighbor of `u` has `S_w=L`, and an exclusive neighbor of `v` has `S_w=-L`. Common neighbors can have arbitrary values at this point; vertices adjacent to neither endpoint have value zero. If `wz` is an edge disjoint from `uv`, support and (10) imply

    S_w+S_z=0.                                      (11)

Consequently every nonzero connected support component outside `u,v` is bipartite and closed under adjacency in `J0-{u,v}`. An exclusive vertex has degree `m` in that component; a common neighbor has degree `m-1`.

First suppose `L=0`. Nonzero outside support could then lie only among the at most `m` common neighbors. But a bipartite graph of minimum degree `m-1` has at least `2m-2>m` vertices. Hence the whole column of `S`, and thus of `T`, is zero. Every active column therefore has `L!=0`.

Let `c` be its number of common neighbors. If `c<m`, all `2(m-c)` exclusive neighbors have nonzero entries. A support component containing an exclusive vertex has at least `2m-1` vertices: one bipartition class must have size at least `m`, and the other at least `m-1`. The entire possible support has at most `2m-c` vertices. Therefore `c>=2` is impossible.

If `c=1`, the unique support component must have bipartition sizes `m,m-1`. Every exclusive vertex has degree `m`, so it must lie in the smaller part. There are `2m-2` such vertices, more than its capacity `m-1`. Thus this case is impossible as well.

The remaining case with `c<m` is `c=0`. All `2m` support vertices are exclusive and have degree `m`, so the support is exactly `K_(m,m)`. Their values are `L` on the exclusive neighbors of `u` and `-L` on those of `v`; these are distinct in characteristic different from two. Thus the two exclusive-neighbor sets are the two parts. Adding `u,v` gives a whole underlying `K_(r,r)` component. Its endpoint half-sum gives `L=mL`, so

    r-2=0 in the field,

which is exactly `x=0=2-r`.

It remains to exclude an active column with `c=m`. Here all possible outside support is common, so the same `2m-2>m` bound makes it zero. Formula (10) makes every matched pair of `T` equal to `L/2,-L/2`, with both values nonzero. Every neighboring column is active by symmetry, and every such underlying edge lies in a triangle. By the preceding cases, it too must have `c=m`. Around any one of these triangles, the three pairwise-sum equations force all three entries to be zero, a contradiction.

Thus in degree at least four, zero residue has precisely the complete-bipartite exception already in the main theorem. No large-characteristic condition is needed.

## 6. The zero residue in cubic graphs

Now let `r=3,m=2`, and consider a connected underlying component different from `K4`. The local half-sum identity at `x=0` is

    (2-c)L=0.

When `c=0` or `c=1`, it gives `L=0` in every field of characteristic different from two. If `c=2`, let `w,z` be the two common neighbors of `u,v`. An edge `wz` would complete a whole `K4` component, contrary to the current assumption. Thus `wz` is absent, and the edges `uw,vw` each have exactly one common neighbor. Their half-sums vanish. Matched equality in those two columns, together with symmetry, gives

    T_(uw),(uv)=T_(vw),(uv).

The local equation for the `uv` column then gives `L=0` there too. Hence every column outside `K4` components has zero half-sums, zero unmatched entries, and equal matched entries.

Symmetry consequently assigns one scalar to the three line-graph edge-pairs of each underlying triangle. Fix an underlying edge `wx` and write `a_v` for its triangle weight with a common neighbor `v`, or zero when no such triangle exists. For every disjoint edge `uv`, the corresponding entry of `A_F T=0` is

    2(a_u+a_v)=0.

Nonzero support is closed in `J0-{w,x}`, and all its vertices are common neighbors of `w,x`. They each have degree one in this support. There are at most two common neighbors, so any nonzero support consists of exactly two adjacent common neighbors. Together with `w,x` this is a whole `K4` component, contradiction. Therefore all columns outside `K4` components vanish at zero residue.

The exception occurs. In `L(K4)`, group the six underlying edges into the three pairs of disjoint edges. Put an off-pair block

    [[1,-1],[-1,1]]

between any two of these pairs, its transpose in the symmetric position, and zero in the remaining blocks. The resulting `T` is nonzero, symmetric, supported on line-graph edges, and has zero row sums. If `M` exchanges the two edges of each disjoint pair, then

    A_F=J_6-I_6-M, MT=-T, J_6 T=0.

Therefore `A_F T=0`. This completes the exact cubic classification and the main theorem.

## 7. Consequences independent of the cone problem

For `r>=4`, any simple regular graph without a complete-bipartite component has no nonzero matrix satisfying (1), at any scalar over any field of characteristic different from two. For cubic graphs, the only additional supporting component is `K4` at scalar zero.

The theorem is componentwise, so no connectedness assumption is hidden. In applications where only `N,r` are known, the sufficient numerical test

    N!=2r and N<3r+1

excludes a `K_(r,r)` component: any additional `r`-regular component would need at least `r+1` vertices. Even without that test, every scalar `x!=2-r` is excluded for `r>=4`; for `r=3` one also excludes `x=0` unless a `K4` component is present.

## 8. Pole-transfer consequence and exact use

Use the global minimum-valuation transfer from the preceding companion note. Suppose

    z=nu(Go)<r0,
    e_star=2nu(c_cross)-z>nu(ci),
    x=Lambda/ci is ell-integral.

If a chosen Green entry had valuation below

    m0=min(nu(U),nu(D),nu(Q)),

its leading residue would satisfy (1). At every odd prime, the classification therefore gives a loss-free bound except at the two explicitly described graph/scalar cases. The necessary opposite-edge bound is

    nu(W)>=-2z+min(r0,2nu(c_cross)+m0).                (12)

The cross-degree-three certificate `cone_linegraph_b3_poles63.py` uses the nonzero-residue part of the classification in conservative Hensel-ball pruning and final exact rational gates. It retains the earlier dense and large-characteristic zero-residue gates, which suffice for its completed calculation. Thus the full zero-residue strengthening proved in Sections 5-6 is an additional universal result, not a new unrecorded assumption in that finite run.

In particular, the nonzero theorem closes the earlier finite survivors `(N,r,p)=(12,4,238)` at prime17 and `(16,3,323)` at prime19, both with `x_bar=1`; neither prime permits `x_bar=2-r`. It also closes `(17,6,740)` at prime607, where `x_bar=-3` differs from `2-r=-4`.

The complete residue classification is independent of the cone cross degree and of those finite profiles. Its proof is algebraic and graph-theoretic over all fields with two invertible, including characteristic zero.
