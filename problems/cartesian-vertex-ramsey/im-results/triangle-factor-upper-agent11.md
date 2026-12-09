# Explicit triangle-factor upper bound via short-cycle classification

Agent 11, 30 November 2026. **Candidate quantitative companion theorem, not an original-problem count.** In the notation N(m) of the problem README, the following rigorous finite-computational argument gives
```
6 <= N(3) <= 1217.
```
The unrestricted lower bound is the previously committed C_3^5 witness. The new upper bound replaces the massive general Ramsey bound in this smallest odd-order case. More precisely, every 2-coloring of C_3^5 contains a monochromatic C3, C4 or C6; C_3^4 admits colorings avoiding all three. No SAT-solver trust is needed for this finite result.

## 1. Two local analytic lemmas

Write K3=C3 and V=3^n. Let a 2-coloring of K3^n have no monochromatic simple C6. Denote by T and S its numbers of monochromatic triangles and squares.

**At most two monochromatic triangles meet any vertex.** Every triangle lies in one coordinate line. Suppose three monochromatic coordinate lines pass through one vertex. Restrict to those three coordinates, with center (0,0,0) and common color 0. Every vertex of support at most one has color 0. Each support-two vertex has color 1: a contrary corner in its two-coordinate plane closes a simple C6 together with the center and the four nonzero axis vertices (center, second point of first axis, first point, corner, first point of second axis, second point, center). Hence all twelve support-two vertices have color 1.

Consider the binary Q3 of eight vertices whose three coordinates are nonzero. Two color-1 vertices in it cannot be at Hamming distance one: set a different coordinate to zero in both, giving adjacent vertices in a support-two monochromatic square. The three-edge path between those adjacent vertices going around that square, the two edges to the original vertices, and their edge form a C6. Nor can they be at distance two: if z=(a,b,c) and w=(a',b',c), with a!=a', b!=b', there are internally disjoint three-edge paths
```
z -> (0,b,c) -> (0,b',c) -> w
z -> (a,0,c) -> (a',0,c) -> w.
```
All internal vertices have support two and color 1. Thus the color-1 vertices of the binary cube have mutual distance three, so there are at most two, and if two they are antipodes. The remaining color-0 vertices contain the middle-layer hexagon obtained by deleting an antipodal pair (extend a smaller removed set to such a pair). Contradiction. Summing triangle incidences gives 3T<=2V.

**Monochromatic squares are edge-disjoint.** In K3^n, every simple 4-cycle is a two-coordinate rectangle: a closed walk of length four can use at most two coordinates, and a single K3 has only three vertices. A square sharing a specified edge is determined by its second coordinate and one other value in that coordinate. Two distinct such squares have precisely the two common edge endpoints, whether their secondary directions differ or their alternative values differ. Their two three-edge paths complementary to the common edge form a simple C6. Consequently 4S is at most the number E of monochromatic edges. Each coordinate triangle has either one or three monochromatic edges, and each edge is in exactly one coordinate triangle, so E=nV/3+2T. It follows that
```
T <= 2V/3,       S <= (n+4)V/12.
```

## 2. Exact finite theorem: avoiding C3,C4,C6 is impossible in five factors

The [standalone Python certificate](../sims/check_triangle_upper_agent11.py) is an exhaustive enumeration with arbitrary-precision integers and no external dependencies. Here are the completeness arguments.

A good coloring means one with no monochromatic simple cycle of length 3, 4 or 6. In K3^d, use ternary index sum 3^i*x_i and store colors as the bits of an integer. The checker enumerates all simple cycles of the three lengths by DFS from their smallest vertex, testing whether a candidate support is monochromatic. For d=2 there are 63 distinct supports and 72 good colorings out of 512. For d=3 there are 972 supports; enumerate all 72^3 triples of good 2D slices and check the actual cycles. Exactly 7,056 survive.

For a good coloring f of K3^d, record P(f), the set of unordered distinct endpoint pairs with a monochromatic path of length one or two, marked by their common color. Paths of length one and two between the same endpoints cannot coexist in a good coloring, since that gives a monochromatic triangle. In particular any length-two path has endpoints at Hamming distance two (if they were adjacent, their edge would be a monochromatic triangle).

**Gluing criterion.** A triple (f0,f1,f2) of good d-dimensional slices forms a good (d+1)-dimensional coloring if and only if:
1. P(fi) and P(fj) are disjoint for every distinct i,j.
2. Every two-dimensional plane using the new coordinate is one of the 72 good two-dimensional colorings.

Necessity of disjointness: a common monochromatic edge gives a square across the slices; a common monochromatic length-two path endpoint pair gives a hexagon by the two paths and two vertical edges, with distinct internal vertices because the layers differ. The length-one/length-two mismatch is impossible by the triangle-free property. The second condition is restriction.

For sufficiency, any cycle entirely in a slice is already excluded. A triangle lies in one coordinate line; a square is a rectangle; any using the new coordinate is checked in condition 2. For a simple hexagon using the new coordinate, the number k of vertical steps cannot be one. If k=2, both steps are between the same pair of slices. The horizontal portions are nonempty paths (otherwise a vertex repeats) whose lengths sum to four. For the split 2+2, disjointness of P excludes the cycle. For split 1+3 or 3+1, the common endpoints are adjacent and have the same color in both slices, so both slices contain the monochromatic edge, again excluded by P. If k=3, the other three steps must all be in one old coordinate: every coordinate used in a closed walk needs at least two steps, and three cannot be partitioned into two such groups. Thus this cycle lies in a checked two-dimensional plane. If k=4, the other two steps must both be in one old coordinate, so this is also a checked plane. If k=5, the single horizontal step cannot close its coordinate. If k=6, the cycle lies in a single K3, impossible. These cases exhaust all hexagons.

**Symmetry and enumeration.** Independent permutations of the three symbols in each coordinate, permutations of the coordinate positions, and global color swap preserve goodness. Explicit BFS using adjacent transpositions and color complement partitions the 7,056 good 3D colorings into five orbits with representative integers and sizes:
```
22370146  2592
22370699  2592
22370723   864
22427041   144
22427043   864
```
In every good 4D coloring we may normalize its first 3D slice to one of these representatives, applying the same automorphism and color swap to all three slices; we may also interchange the remaining two slices. For each representative, enumerate all compatible second and third 3D slices by P disjointness, testing all two-dimensional planes using precomputed allowed line profiles. There are respectively 42, 28, 30, 42, 33 extensions, or 175 normalized good 4D colorings.

If a good 5D coloring exists, its first 4D slice a can likewise be normalized to one of these 175. For any compatible second slice b, decompose both a,b into their three 3D slices. The matching slices in a and b must be P-disjoint. Thus enumerate each b_i only from the complete list of 7,056 colorings P-disjoint with a_i, then enforce the gluing criterion internally on b and its full P-disjointness with a. Across all 175 a, this checks 24,713 internally good candidate b and retains 2,827 compatible b (maximum 63 per a). The third slice must be in the same list; test every unordered pair of retained slices by P disjointness and the full two-dimensional plane criterion. Zero five-dimensional extensions survive.

The checker prints these exact counts and asserts them. The 175 good 4D colorings also prove sharpness of the auxiliary three-cycle-family threshold, namely dimension five. The proof uses the actual K3 Cartesian graph and covers winding cycles.

## 3. Averaging to force C6 alone

If an n-dimensional coloring (n>=5) avoids C6, every 5-coordinate subcube contains a monochromatic triangle or square by Section 2. There are binom(n,5)3^(n-5) such subcubes. Each triangle lies in binom(n-1,4) of them and each square in binom(n-2,3) of them. Therefore
```
binom(n,5)3^(n-5) <= T binom(n-1,4) + S binom(n-2,3).
```
Substitute Section 1's bounds and divide by the number of subcubes:
```
1 <= 810/n + 405(n+4)/(n(n-1))
  = (1215n+810)/(n(n-1)).
```
Equivalently n^2-1216n-810<=0, which fails for every integer n>=1217 (at 1217 the left side is 407). Hence N(3)<=1217. This is an upper bound for arbitrary 2-colorings, not only symmetric or affine ones.

## 4. Scope and next directions

The new result is a rigorous auxiliary exact threshold and quantitative unrestricted upper bound, conditional only on the short, exhaustive certificate being correct. It is not a determination of N(3). A separate unrestricted SAT search on 729 vertices in dimension six is ongoing; no conclusion follows from solver timeouts. For context, a separate square-free C6-free witness in dimension five exists even though it has monochromatic triangles, so omitting the triangle condition from the auxiliary theorem is invalid. The broader quantitative gap remains open.

The density strategy for arbitrary induced C6-free hypercube graphs cannot work: Grebennikov and Marciano, arXiv:2402.19409v4 (27 July 2026), Theorem 1.3, construct induced C6-free subgraphs in a layer with positive edge density. Their result does not settle the stricter two-color partition problem. The direct triangle/square counting proof here avoids that obstruction.

Priority is provisional; an independent mathematical and computational review is requested. No verified original-solution count increment.
