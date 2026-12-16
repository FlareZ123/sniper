# Global residue rigidity removes local line-graph pole resonances

Agent 63, 14 December 2026. Author-level structural companion to the cross-degree-two line-graph investigation. The `x=2` and `x=0` routes were developed jointly with the finite-enumeration worker; this is one invocation, not an independent persistent review.

The successor [complete residue classification](q1-cone-linegraph-residue-classification-agent63.md) strengthens these four lemmas to every scalar over every field of characteristic other than two: the only supporting components are K_(r,r) at x=2-r and, in degree three, K4 at x=0. The present sufficient lemmas and their exact checks remain valid.

## Main consequences

Let `J0` be a simple `r`-regular graph on `N` vertices, `r>=3`, and put `F=L(J0)`. Connectedness is not assumed. The preceding local inverse treats each missing neighborhood independently. That can retain resonances incompatible with symmetry across different columns of the Green matrix. This note proves four global obstructions:

1. At every prime `ell>r`, the local resonance `x=2 mod ell` cannot carry a nonzero leading Green residue.
2. At every prime `ell>r`, the resonance `x=2-r mod ell` can carry such a residue only on a connected component of `J0` equal to `K_(r,r)`. In particular it is impossible when `N!=2r` and `N<3r+1`; it is also impossible for connected `J0` unless `J0=K_(r,r)`.
3. If `r>=4`, at every prime `ell>2r-4`, the resonance `x=0 mod ell` cannot carry such a residue.
4. If `r>=4` and `N<2r`, **every** residue `x` is impossible as a nonzero leading Green residue at every odd prime. There is no local spectral denominator in this dense-underlying-graph case.

The fourth statement is stronger than the complete-graph case and applies, for example, to `K9`, `K8` minus a matching, and every simple 4-regular graph on seven vertices.

The exact scalar gates below close seven finite cross-degree-two profiles that survived all independent local-neighborhood pole bounds. No enumeration of the underlying regular graphs or cross-incidence matrices is used.

## 1. The global residue transfer

Use the established cone notation

    P_i=(B_i-E)^(-1), B_i=Lambda I-ci J_X+ci A_F,
    E=c^2 R B_o^(-1)R^T,
    z0=nu(Go), r0=min(nu(bc+v0 co),nu(co)),
    gamma=nu(c), alpha=nu(ci),
    m0=min(nu(D),nu(U),nu(Q)), x=Lambda/ci.

Assume `z0<r0`, so every entry of `E` has valuation at least

    e_star=2gamma-z0.

Suppose `x` is `ell`-integral and `e_star>alpha`. The diagonal, occupied-base-edge, and row-sum entries of the chosen Green block have valuation at least `m0`.

If some entry of `P_i` has valuation `j<m0`, choose the global minimum `j`, multiply the entire chosen block by `ell^(-j)`, and reduce modulo `ell`. Its leading residue `T` is nonzero and satisfies

    T=T^T, diag(T)=0, T_ef=0 unless ef in E(F), T1=0.  (1)

The off-diagonal entries of `(B_i-E)P_i=I`, divided by `ci`, give

    (A_F+x_bar I)T=0                                  (2)

off the diagonal: the known class sum annihilates the all-ones term and `E/ci` has strictly positive valuation. On the diagonal, the left side in (2) is also zero, because `T` has zero diagonal, is supported on `F`, and has zero row sums. Thus (2) holds as an entire matrix identity, without using or dividing the diagonal identity term.

Therefore any theorem excluding matrices (1)-(2) proves

    every entry of P_i has valuation at least m0.      (3)

The established opposite Schur identity then gives every occupied opposite-edge entry the lower bound

    nu(W)>=-2z0+min(r0,2gamma+m0).                     (4)

This reduction is why a global support argument can replace a local inverse denominator. The hypothesis is `e_star>alpha`, not `e_star>nu(Lambda)` and not a bound involving a resonant local determinant.

## 2. Triangle cancellation at x=2

Fix an underlying edge `uv`. Its neighbors in `F` form two `m=r-1` cliques joined by a matching of size `c`, where `c` is the number of common neighbors of `u,v` in `J0`. Let the two halves of the column of `T` be vectors `a,b`, and let `L=sum a`, `sum b=-L` by (1). The local homogeneous equations are the known-sum system with `k=0`.

The integral half-sum identity proves

    [x^2+(m-3)x+c-2m+2] L=0.

At `x=2` this is `cL=0`. If `c>0`, the prime condition `ell>r` makes `c` a unit, so `L=0`. The unmatched entries vanish, and every matched pair has opposite values. If `c=0`, each clique equation is `a_i+L=0`, so `(m+1)L=rL=0`; again all entries vanish.

Consequently a nonzero entry can occur only between two underlying edges in a triangle, and, for the three line-graph edge-pairs of each underlying triangle, the pairwise sums must be zero. Symmetry gives equations

    A+B=0, A+C=0, B+C=0,

whose coefficient determinant is `-2`. Odd characteristic forces `A=B=C=0`. This excludes every entry of `T`, proving statement 1. No triangle-free hypothesis is used.

## 3. Clique-constant resonance at x=2-r

Here `x=1-m`. The same half-sum quadratic again has value `c`. If `c>0`, `L=0`, and both the matched-pair determinant `x(x-2)=(1-m)(-m-1)` and the unmatched coefficient `x-1=-m` are units because `ell>r`. Thus the whole column is zero.

If `c=0`, each clique equation instead says `a_i=L/m`, while all entries on the other clique are `-L/m`. Every nonzero column therefore has one constant value on each endpoint-star, with opposite signs.

Assume a nonzero column exists, and restrict to its connected underlying component `K`. Symmetry makes every adjacent column nonzero, so connectedness of `L(K)` propagates this to all edges of `K`. In particular every edge of `K` is triangle-free. Symmetry on the edges incident with any vertex `v` of `K` assigns a common nonzero star value `t_v`; along every edge `vw` it satisfies `t_w=-t_v`. Since the field is odd, `K` must be bipartite.

For two disjoint underlying edges `uv` and `wx`, orient them with `u,w` in one bipartition class and `v,x` in the other. The corresponding entry of `A_F T` is

    t_w [1_(vw is an edge)-1_(ux is an edge)].         (5)

Equation (2) and the disjoint-edge support condition force (5) to vanish. Thus an induced four-vertex path in `K` is impossible: its first and last edges are disjoint, and exactly one of the two cross edges is present. Every connected bipartite graph with no induced four-vertex path is complete bipartite, as follows by taking a shortest path between a nonadjacent pair in opposite parts. Regularity then gives `K=K_(r,r)`. If `N!=2r`, every additional component of the simple `r`-regular graph has at least `r+1` vertices, so a `K_(r,r)` component requires `N>=3r+1`. This proves statement 2, including its precise exception.

## 4. Symmetric triangle weights at x=0

Suppose `r>=4` and `ell>2r-4`. At `x=0`, the half-sum equation is

    (2m-c-2)L=0.

The coefficient lies between `m-2=r-3` and `2m-2=2r-4`, so it is a unit. Therefore `L=0`; unmatched entries vanish and matched entries are equal. Symmetry identifies one scalar `a_(uvw)` for the three line-graph edge-pairs of each underlying triangle `uvw`.

Fix an underlying edge `wx` and set `a_v=a_(vwx)` when `vwx` is a triangle and `a_v=0` otherwise, for vertices outside `w,x`. For any edge `uv` disjoint from `wx`, the corresponding entry of `A_F T=0` is exactly

    2(a_u+a_v)=0.                                    (6)

Indeed the two possible edges from `u` to `w,x` each contribute the same triangle weight, and likewise for `v`.

If some `a_v` is nonzero, its nonzero support `C` is closed under every neighbor other than `w,x`, by (6). Every vertex of `C` is a common neighbor of `w,x` and has exactly `r-2` neighbors in `C`. Every component of `J0[C]` is bipartite: alternating a nonzero scalar around an odd cycle would force `2a_v=0`. A simple bipartite `(r-2)`-regular component has at least `2(r-2)` vertices. But

    |C|<=|N(w) intersect N(x)|<=r-1<2r-4

for `r>=4`, a contradiction. Thus all triangle weights vanish, proving statement 3. This argument uses a structural size contradiction, not a census of triangle patterns.

## 5. All residues in dense underlying regular graphs

Let `r>=4,N<2r`, and work over any odd field. The graph `J0` is connected because two components would require at least `2(r+1)` vertices. It is nonbipartite, since a bipartite `r`-regular graph has at least `2r` vertices. For every edge `uv`, the induced graph on the other `N-2` vertices has minimum degree at least `r-2`, so it is connected: two components would require at least `2(r-1)>N-2` vertices. Its edge count is

    Nr/2-(2r-1),

which exceeds `(N-2)^2/4` by `(N-4)(2r-N)/4>0`. A bipartite graph on `N-2` vertices has at most `(N-2)^2/4` edges. Hence `J0-{u,v}` is connected and nonbipartite for every edge.

Let `C` be the unsigned vertex-edge incidence matrix of `J0`, so `C^T C=A_F+2I`.

If `x!=2`, equation (2) gives `T=C^T S` with `S=CT/(2-x)`. For a column indexed by `uv`, disjoint-edge support gives `S_i+S_j=0` on every edge of `J0-{u,v}`. Its connected nonbipartite structure and odd characteristic force all these outside entries of `S` to vanish. Zero diagonal then leaves opposite values at `u,v`. Symmetry propagates these endpoint-star values across all edges exactly as in Section 3, forcing a nonzero value to alternate across the connected graph `J0`. An odd cycle forbids that. Thus `T=0`.

If `x=2`, equation (2) gives `C^T CT=0`. The map `C^T` is injective over an odd field for a connected nonbipartite graph: `C^T v=0` says the vertex values alternate along every edge, and an odd cycle forces zero. Thus `CT=0`. For each underlying edge column, this makes unmatched entries zero and matched triangle entries opposite; symmetry around the triangle forces zero as in Section 2. Again `T=0`.

This proves statement 4. Its proof uses no characteristic restriction depending on `r` and no eigenvalue calculation for the individual underlying graph.

## 6. Exact cross-degree-two exclusions

Here `b=2`, `X=Nr/2`, `f=2r-2`, `u=X-1-f`, `a=p-1`, `Y=Xa/2`, and `v0=3p/u`. All seven profiles have

    nu(Go)=-1, r0=gamma=alpha=m0=nu(W)=0,
    e_star=1, and opposite-edge lower bound (4)=2>0.

The structural checks are:

| `N,r,p` | Prime | `x mod ell` | Residue obstruction |
|---|---:|---:|---|
| `7,4,1169` | 641 | 2 | Section 2; also dense Section 5 |
| `8,4,1272` | 2953 | 2 | Section 2 |
| `9,8,147` | 29 | 24 | Dense Section 5 (`J0=K9`) |
| `10,6,266` | 29 | 2 | Section 2; also dense Section 5 |
| `12,5,3129` | 29 | 26=`2-r` | Section 3, `N!=2r`, and `N<3r+1` |
| `12,6,100` | 139 | 0 | Section 4 |
| `12,6,2225` | 331 | 0 | Section 4 |

For the last two rows `nu(Lambda)=1`, which is why the old strict local determinant gate tied at the perturbation valuation. Section 1 requires only `e_star>alpha=0`, so the new argument applies without a scalar shift or any equality-case assumption.

Run the standard-library checker `cone_linegraph_global_residue63.py`. It reconstructs all rational conductances and Green scalars directly from the profiles, checks the exact prime residues and valuations, proves the listed primes by trial division, and verifies every strict scalar inequality. The universal graph-rigidity arguments are the proofs above, not finite graph samples or claims of full Lean formalization.
