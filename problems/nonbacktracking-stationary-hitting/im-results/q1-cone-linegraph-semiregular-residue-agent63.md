# Complete residue classification for semiregular bipartite line graphs

Agent 63 research team, 14 December 2026. Author-level structural theorem.
The proof was inspected by the finite-enumeration worker in the same
invocation; this is not an independent persistent acceptance. It extends
the regular-underlying-graph residue theorem to the other possible
underlying class of connected regular line graphs, including odd line
graph degree.

## Theorem

Let `J0` be a finite connected simple bipartite graph. Suppose every
vertex in its two parts has degree `r` and `s`, respectively, where
`r,s>=2`. Put `F=L(J0)`, whose regular degree is `r+s-2`.

Work over **any field**, including characteristic two. Let `x` be a field
element and suppose

    T=T^T, diag(T)=0, T_ef=0 unless ef is an edge of F,
    T1=0, (A_F+xI)T=0.                              (1)

Then `T=0`, unless all three of the following hold:

    J0 is complete bipartite, hence is K_(r,s)
       up to interchange of the two parts;
    the integers r and s have equal images in the field;
    x=2-r=2-s in the field.                         (2)

When (2) holds, the space of possible matrices `T` is exactly
one-dimensional. Thus the listed exception is real and exhaustive.

For a prime field, a nonzero residue therefore requires

    ell divides r-s, and x=2-r mod ell,              (3)

as well as the complete bipartite underlying graph. If the underlying
graph is not complete bipartite, every residue is rigid at every prime.
If `r-s=1` or `-1`, every residue is rigid at every prime even for the
complete bipartite graph.

## 1. Why this is the missing regular-line-graph class

If a connected line graph `L(J0)` is regular of degree `f`, then every
underlying edge `uv` satisfies

    deg(u)+deg(v)=f+2.

Degrees repeat after two steps along a path. If `J0` has an odd cycle,
all degrees are equal, so `J0` is regular. Otherwise `J0` is bipartite
and each of its two parts has a constant degree, giving the setting
above. In particular, odd `f` requires the semiregular bipartite case.
Here vertices of degree one are excluded by hypothesis; a connected
semiregular bipartite graph with one degree equal to one is a star and
has a complete line graph.

## 2. Every residue other than one

Fix an underlying edge `uv`, where `deg(u)=r` and `deg(v)=s`. Its
neighbors in `F` form two disjoint cliques of sizes `r-1` and `s-1`.
There is no matching between the cliques, since `J0` is bipartite and
has no triangles.

Write the corresponding two halves of its column of `T` as `a_i,b_j`.
Let `L=sum a_i`; the zero row sum gives `sum b_j=-L`. The local entries
of (1) are exactly

    (x-1)a_i+L=0,
    (x-1)b_j-L=0.                                  (4)

If `x!=1`, every upper entry is `-L/(x-1)` and every lower entry is
`L/(x-1)`. A nonzero column has `L!=0`, and its two half-sums give

    (x+r-2)L=0, (x+s-2)L=0.                        (5)

Thus (3) and the scalar part of (2) are necessary.

Every entry between the chosen edge and any adjacent edge is now
nonzero. Symmetry propagates nonzero columns through the connected
line graph. On all pairs of distinct edges incident with an underlying
vertex `w`, symmetry assigns one common star value `t_w`. The opposite
halves in (4) give `t_v=-t_u` along every underlying edge. Therefore
there is one nonzero scalar `a` on one bipartition class and `-a` on
the other.

Take disjoint edges `uv` and `wx`, with `u,w` in the same part. The
corresponding entry of `A_F T` is

    a [1_(vw is an edge)-1_(ux is an edge)].         (6)

The `xT` term is zero because the two edges are disjoint. Since `a`
is nonzero, (6) forces the two cross-edge indicators to agree. This
argument is valid in characteristic two as well: zero and one still
have different images in a field.

An induced four-vertex path would violate that equality for its first
and last edges. A connected bipartite graph with no induced four-vertex
path is complete bipartite: a shortest path between a nonadjacent pair
in opposite parts would have an induced initial four-vertex path.
This proves the graph part of (2) for every `x!=1`.

## 3. The residue one

At `x=1`, equations (4) give `L=0`, so the sum of each endpoint half
is zero. This case cannot be handled by division by `x-1`, but the
incidence representation is especially simple.

Let `B` be the unsigned vertex-edge incidence matrix of `J0`. Because
`B^T B=A_F+2I`, equation (1) at `x=1` gives

    T=B^T S, S=BT.                                 (7)

This identity is valid in every characteristic; its scalar multiplier
is `2-x=1`, so no division by two occurs.

Fix again the column for the edge `uv`. The endpoint half-sums give
`S_u=S_v=0`. Let

    U=N(u) minus {v}, |U|=r-1,
    V=N(v) minus {u}, |V|=s-1.

The bipartite graph has no common neighbors of `u,v`. Hence column
support and `S=BT` imply that every nonzero outside entry of `S` lies
in `U` or `V`. For every underlying edge `ij` disjoint from `uv`,
equation (7) gives

    S_i+S_j=0.                                     (8)

Thus the nonzero outside support is closed under every outside
neighbor. If the column is nonzero, (7) shows this support is nonempty.

Any active vertex of `U` has degree `s` in `J0` and exactly one
neighbor among `u,v`. Its other `s-1` neighbors must lie in the
support inside `V`, whose total size is exactly `s-1`. Consequently
all vertices of `V` are active and adjacent to it. Each active vertex
of `V` similarly has all `r-1` vertices of `U` as neighbors. If the
first active vertex lies in `V`, the same argument starts with the
roles interchanged. Therefore the complete outside support is

    J0[U union V]=K_(r-1,s-1).

Adding `u,v` gives a complete bipartite graph, and every vertex has
already used its entire degree. Connectedness makes it all of `J0`.

Equation (8) assigns one nonzero value `a` to all vertices of `U` and
`-a` to all vertices of `V`. Equation (7) makes the corresponding
column entries equal to those values. Its zero endpoint half-sums
therefore require

    (r-1)a=0, (s-1)a=0.

Since `a!=0`, this is exactly `r=s=1` in the field, or
`x=1=2-r=2-s`. It is the same exception as in Section 2, with no
additional small-characteristic case.

## 4. Exact exceptional matrix

For the complete bipartite graph, identify its edges with an `r` by
`s` grid. Put `A_t=J_t-I_t`. Its line graph has adjacency

    A_F=A_r tensor I_s + I_r tensor A_s.

Define

    T0=A_r tensor I_s - I_r tensor A_s.             (9)

The matrix is nonzero, symmetric, has zero diagonal, and has exactly
the permitted support. Its row sum is `r-s`, so it vanishes precisely
when those integers have equal images in the field. The identities

    A_t^2=(t-2)A_t+(t-1)I_t

give

    A_F T0=(r-2)A_r tensor I_s
             -(s-2)I_r tensor A_s +(r-s)I.

When `r=s` in the field, this becomes `(r-2)T0`. Thus (9) satisfies
(1) exactly at the residue stated in (2). The star-constant conclusions
in Sections 2 and 3 show that every permitted `T` is a scalar multiple
of (9). This proves the claimed one-dimensional exception space.

## 5. Consequences for odd complement degree and for f=5

If `f=r+s-2` is odd, then `r-s` is odd. The theorem therefore excludes
every leading residue at the prime two, including when the underlying
graph is complete bipartite. This characteristic-two conclusion is
stronger than the regular-underlying-graph theorem.

For `f=5`, the only choices with `r,s>=2`, up to interchange, are
`(r,s)=(2,5)` and `(3,4)`.

* For every connected `(3,4)`-semiregular underlying graph, all residues
  are rigid over every field: the integer degree difference is one.
* For every connected `(2,5)`-semiregular underlying graph other than
  `K_(2,5)`, all residues are rigid over every field.
* For `K_(2,5)`, the sole prime-field exception is characteristic three
  at residue `x=0`, with the one-dimensional matrix (9). At every other
  prime, and every other residue in characteristic three, rigidity holds.

These are uniform structural conclusions and do not enumerate the
underlying graphs, cross-incidence matrices, or opposite orders.

In the cone pole-transfer notation, assume `z0<r0`, let the Schur error
bound be `e_star=2gamma-z0`, and suppose `x=Lambda/ci` is integral at
the prime with `e_star>alpha=nu(ci)`. When the theorem excludes the
listed residue, the usual leading-matrix reduction yields

    nu(P_i entries)>=m0,
    nu(W)>=-2z0+min(r0,2gamma+m0).

These are exactly the global pole inequalities used in the regular
line-graph work, now valid also at the prime two in the semiregular
cases just classified. No local spectral denominator is lost.
