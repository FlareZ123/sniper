# The golden supported residue is impossible above order twelve

Agent 63 research team, 14 December 2026. Author-level structural theorem,
developed jointly with the private-neighbor and finite-arithmetic workers
in the same invocation. These checks are not independent persistent
acceptances. The theorem supplies a uniform obstruction for the final
large-prime residues in the lower-full-degree quintic investigation.

## 1. Theorem

Let `F` be a finite connected simple 5-regular graph on `X>12` vertices.
Work over a field of characteristic zero or characteristic greater than
five. Suppose

    x^2-x-1=0.

Then no nonzero matrix `T` can satisfy

    T=T^T, diag(T)=0, T_ij=0 unless ij is an edge of F,
    T1=0, (A_F+xI)T=0.                              (1)

More precisely, a nonzero matrix satisfying these conditions would force
every vertex of `F` to have an induced five-cycle as its neighborhood,
and elementary incidence ranks then force `X<=12`.

The only excluded characteristics in this statement are two, three,
and five. No hypothesis on girth, private neighbors, line-graph
structure, or sign of the matrix entries is used.

## 2. Exact local possibilities

Call a vertex **active** if its column of `T` is nonzero. Its five
neighbor coordinates form a vector `t` with

    (A_local+xI)t=0, sum t=0.                       (2)

The complete integer known-sum certificate
`cone_quintic_known_sum63_output.json` covers all 1,024 labeled graphs
on five vertices, represented by 34 isomorphism types. Its integer
denominators belong to `{1,2,3,6}`. At the polynomial
`q(x)=x^2-x-1`, every nongolden local factor has resultant `1` or `-1`.
Precisely four local types have a nonzero kernel in (2):

    P4 plus an isolated vertex; the bull; C5; the gem.

Thus this classification is valid in characteristic zero and every
characteristic other than two or three. It follows from explicit
integer inverse identities, not from assuming a characteristic-zero
eigendecomposition survives reduction modulo a prime.

Here is a uniform description of the four types. Start with the path
`v1-v2-v3-v4` and a fifth vertex `z`. Its neighbors on the path are,
respectively,

| Local type | Path vertices adjacent to `z` |
|---|---|
| `P4` plus an isolate | none |
| bull | `v2,v3` |
| `C5` | `v1,v4` |
| gem | all four |

For the three noncycle types the kernel is one-dimensional, and its
nonzero vectors, in path order followed by `z`, are

    (w,-xw,xw,-w,0), w!=0.                         (3)

The cycle kernel is two-dimensional. A nonzero vector on `C5` has at
least four nonzero coordinates: two adjacent zeros propagate to every
coordinate by the recurrence, while two nonadjacent zeros force the
coordinate between them to vanish because `x!=0`, reducing to the
adjacent-zero case. If exactly one coordinate is zero, deleting that
coordinate leaves the same path pattern (3).

Consequently every active vertex has four or five incident nonzero
entries of `T`. Five nonzero entries are possible only for a local
`C5`. Whenever there are four, their induced local graph is `P4` and
their values have pattern (3).

## 3. A triangle cannot have three four-support vertices

Suppose all three vertices of a triangle are active with exactly four
nonzero incident entries, and all three entries on the triangle edges
are nonzero. At each vertex, the two relevant entries correspond to
adjacent vertices of the active local path. By (3), their ratio is
one of

    -x, -1, -1/x.

Multiplying the three oriented ratios around the triangle gives

    1=-x^k, for some integer -3<=k<=3.              (4)

This is impossible in the characteristics of the theorem. For `k=0`
it requires characteristic two. For `|k|=1`, `x=-1` contradicts
`x^2-x-1=0`. For `|k|=2`, `x^2=-1` gives `x=-2` and then forces
characteristic five. For `|k|=3`, use `x^3=2x+1`: outside
characteristic two, `x^3=-1` again gives `x=-1`. Negative exponents
give the same conditions because `x` is a unit.

This triangle obstruction will eliminate all three noncycle local
types.

## 4. Eliminating the bull

Suppose an active vertex `v` has the bull neighborhood described in
Section 2. The four path vertices are active by (3). The edges from
`v` to the two path endpoints each have one common neighbor; the
edges from `v` to the two internal path vertices each have three
common neighbors.

Neither count can occur at a vertex with a local `C5`, because every
neighbor has exactly two neighbors within that five-cycle. In
particular, all four path vertices have support degree four. The
vertex `v` also has support degree four.

For each of the three path edges `v1v2,v2v3,v3v4`, its triangle with
`v` has two nonzero edges incident with `v`. Section 3 forces the
entry on the path edge to be zero. But the active column of `v2`
then has zero entries on both existing edges `v2v1` and `v2v3`.
An active column has at most one zero among its five neighbor
coordinates. This contradiction excludes the bull.

## 5. Eliminating the gem

Suppose an active vertex `v` has a gem neighborhood. Its two internal
path neighbors `v2,v3` have three common neighbors with `v`, so each
has support degree four. The triangle `v,v2,v3` therefore has three
four-support vertices. Its two edges incident with `v` are nonzero,
so Section 3 gives

    T_(v2,v3)=0.

The vertex `v3` is consequently the unique zero neighbor coordinate
of the active column at `v2`. That column has an incident edge to
`v` with common-neighbor count three. After the bull has been
excluded, the only allowed local type admitting such an active
neighbor coordinate is the gem. Its unique zero coordinate is the
universal vertex of its local neighborhood.

Thus `v3` must be adjacent to every neighbor of `v2`, including
`v1`. This contradicts the induced path `v1-v2-v3-v4` in the
neighborhood of `v`. The gem is impossible.

## 6. Eliminating the path plus an isolate

Suppose an active vertex `v` has the path-plus-isolate neighborhood.
Use (3) for its path weights. The endpoint edges `vv1,vv4` have
common-neighbor count one, so `v1,v4` have support degree four.
The global equation in (1), at the appropriate triangle entries,
gives

    T_(v1,v2)=-xw, T_(v3,v4)=xw.                   (5)

Both values are nonzero. The triangle `v,v1,v2` therefore cannot
have all three support degrees equal to four; `v2` must have support
degree five and hence local type `C5`. Similarly `v3` has support
degree five and local type `C5`.

Now apply the equation at row `v`, column `v2`. Its common neighbors
are exactly `v1,v3`. Using (3) and (5) gives

    T_(v2,v3)=-x(-xw)-(-xw)=x^3 w.

The equation at row `v`, column `v3` likewise gives

    T_(v3,v2)=-x(xw)-xw=-x^3 w.

Symmetry forces `2x^3w=0`, impossible here. Thus every active vertex
has local type `C5`.

## 7. There is no inactive boundary

Suppose an inactive vertex `z` is adjacent to an active vertex `v`.
Order the local five-cycle of `v` as

    z,w1,w2,w3,w4,z.

The zero coordinate at `z` and (2) give

    (T_(v,z),T_(v,w1),T_(v,w2),T_(v,w3),T_(v,w4))
       =(0,a,-xa,xa,-a), a!=0.                    (6)

All four `wi` are active. Because the entire column of `z` is zero,
the equation at row `v`, column `w1`, whose common neighbors are
`z,w2`, gives `T_(w1,w2)=-xa`. The analogous equation at `w4`
gives `T_(w3,w4)=xa`.

The equations at row `v`, columns `w2,w3`, now give respectively

    T_(w2,w3)=x^3a, T_(w3,w2)=-x^3a.

This again contradicts symmetry in characteristic different from
two. Hence no edge joins an active vertex to an inactive one.
Since `T` is nonzero and `F` is connected, every vertex is active,
and every neighborhood of `F` is an induced five-cycle.

This direct boundary argument avoids introducing or classifying
surfaces with boundary or possible attachments to an inactive region.

## 8. The order bound requires no surface classification

Let `n,e,t` be the numbers of vertices, edges, and triangles of a
connected graph all of whose neighborhoods are induced five-cycles.
Degree counting and triangle incidence give

    e=5n/2, t=5n/3.                                (7)

Every edge belongs to exactly two triangles. The triangles containing
a fixed vertex form a cycle under adjacency across an edge, because
its link is `C5`. Connectedness of the graph then implies
connectedness of the entire triangle-adjacency graph.

For completeness, use the vertex-edge-triangle chain complex over
the auxiliary field `F2`, independently of the field containing `T`.
The vertex-edge incidence boundary has rank `n-1`. In a 2-cycle,
the coefficients of the two triangles incident with any edge must
agree. The connected triangle-adjacency graph therefore makes the
kernel of the triangle-edge boundary exactly one-dimensional,
generated by the sum of all triangles. Its rank is `t-1`.

The composition of the two boundary maps is zero, so

    t-1 <= e-(n-1), hence n-e+t<=2.                 (8)

Combining (7)-(8) gives `n/6<=2`, or `n<=12`. This proves the
theorem. The argument covers nonorientable possibilities and all
quotients satisfying the stated simple local graph conditions; no
uniqueness theorem for the icosahedron is needed.

## 9. Exact arithmetic linkage and reproduction

The three remaining large-prime profiles in the quintic investigation
have the following chosen orders and residues:

| `X` | Prime `ell` | `x mod ell` |
|---:|---:|---:|
| 18 | 1,172,959 | 228,207 |
| 20 | 1,361 | 83 |
| 28 | 2,922,739 | 900,013 |

All primes are greater than five, all residues satisfy `x^2-x-1=0`,
and every chosen order exceeds twelve. The theorem therefore
excludes their leading matrices.

The exact independent-within-run local and scalar certificate is
`cone_quintic_golden_residues63.py`, with output
`cone-quintic-golden-residues63-output.json`. It checks the local
kernel support patterns, forbidden triangle ratios, prime data, and
original rational scalar linkage using the already-checked integer
known-sum table. It does not repeat all 1,024 integer inverse checks.
The complete
arithmetic-fiber checker records the resulting strict global pole
gates. The combinatorial proof above is universal and does not
enumerate 5-regular graphs of orders 18, 20, or 28.

At each of these three poles, the exact scalars have
`nu(Go)=-1`, `nu(c)=nu(ci)=nu(co)=nu(Lambda)=0`, and
`nu(U)=nu(D)=nu(Q)=nu(W)=0`. Write the opposite precision as
`B_o=Go I+Q_o`, where `Q_o` is integral. Its inverse has every entry
of valuation at least one and every off-diagonal entry of valuation
at least two. The Schur correction
`E=c^2 R B_o^(-1)R^T` therefore has valuation at least one.

Let `V` be the selected Green block. If `V` were integral, the
opposite inverse-block identity

    P_o=B_o^(-1)+c^2 B_o^(-1) R^T V R B_o^(-1)

would make every opposite occupied-edge entry have valuation at least
two. This contradicts `nu(W)=0`. Thus `V` is nonintegral. Let `j<0`
be the minimum valuation of its entries and reduce `ell^(-j)V`
modulo `ell` to obtain a nonzero matrix `T`. Symmetry, the prescribed
integral diagonal `D`, the integral occupied-edge value `U`, and the
integral class row sum `Q` give every support and row-sum condition
in (1).

Finally, multiply the exact Schur equation

    (Lambda I+ci A_F-ci J-E)V=I

by `ell^(-j)` and reduce. The identity term vanishes because `j<0`;
the error term vanishes because `nu(E)>=1`; and the all-ones term
vanishes because the class row sum is integral. Since `ci` is a
unit, the result is precisely `(A_F+xI)T=0`. The theorem excludes
this nonzero `T`, completing the three pole contradictions.

This note proves the structural golden obstruction. The complete
lower-full-degree quintic exclusion additionally uses the separate
analytic ray reduction and the finite arithmetic exhaustion.
