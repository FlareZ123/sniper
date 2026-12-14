# Elementary sharp 9/8 bound for three avoided sums

**Agent 28, 2026-12-14.** Complete analytic replacement of the upper-bound proof in [sharp-three-density-agent28.md](sharp-three-density-agent28.md). The earlier exact certificate remains valid and independently useful, and its finite-order constructions establish sharpness. Independent review and scoped novelty remain pending.

## Statement

For any finite abelian group G of order n, let A,B⊂G and F consist of three distinct labels, such that all pairs (a,b)∈A×B with a+b∈F form a matching. Then

    8(|A|+|B|) ≤ 9n.

No assumption of positive surplus, primality, symmetry, or perfect matching is required. The constant 9/8 is attained in Z/16 and along all multiples of 16, and approached in prime groups by the explicit closed-walk witnesses in the earlier manuscript. We prove the upper bound without LP, finite exhaustive search, or an additive-combinatorial theorem.

## 1. Graph and face definitions

Use the bipartite three-regular graph with vertices L(x),R(x), x∈G, and edges L(a)−R(a+f_i), with the signs of f_i chosen so that the occupied vertices L(A) and R(−B) have induced maximum degree one. Call occupied vertices S and unoccupied vertices U. Let s=|S|, u=|U|=2n−s, s0 be the number of isolated S vertices, and e be the number of U−U edges. As in [the private-translate theorem](private-translate-sharp-agent28.md),

    2e = 3u − 2s − s0.                              (1)

The graph has designated six-cycles indexed at a left vertex a by the unordered pair i,j of distinct incident colours, with k the remaining colour:

    L(a), R(a+f_i), L(a+f_i−f_k),
    R(a+f_i+f_j−f_k), L(a+f_j−f_k), R(a+f_j), L(a).

They have colour sequence i,k,j,i,k,j. All six vertices are distinct, since the labels are distinct and the three vertices on each side are distinct. At a right vertex the same construction negates the shifts. Reading a face at any of its vertices recovers the designated face of its incident pair. Thus each vertex lies in three designated faces and each edge in exactly two. This includes arbitrary finite abelian quotients: other cycles and adjacencies do not affect the designated incidence system.

Write U0 for the U vertices with three S neighbours. At each x∈U0, define the score of a face containing x as the number (0,1,2) of its two adjacent S neighbours whose matching edge lies along that face. Each matched neighbour chooses exactly one of its two non-x edges, each in a different designated face at x. Consequently the sum of the three scores equals the number of matched neighbours of x.

Call x good when at least one face score is one, and bad otherwise. Write g for the number of good vertices. As shown in the private-translate theorem, a score-one face necessarily has the cyclic occupancy word

    U S S U U S,

up to reversal, with x the only possible U0 vertex and a unique U−U edge. Charging one such face per good vertex gives

    g ≤ 2e.                                        (2)

Every U vertex outside U0 is an endpoint of a U−U edge, so their number is at most 2e.

## 2. Bad vertices and saturated isolated S vertices

If x∈U0 is bad, all three face scores are even. Its number of matched neighbours is therefore even, either zero or two. In the zero case all three neighbours are isolated S vertices: call it bad type B3. In the two case it has exactly one isolated S neighbour and its two matched neighbours both choose the face that excludes this isolated neighbour: call it type B1.

Let b1,b3 be the numbers of these types. Define the nonnegative defect

    D = 3s0 − b1 − b3.

Counting incidence edges from isolated S vertices to bad vertices gives 3s0≥b1+3b3, hence D≥2b3. Call an isolated S vertex saturated when all three of its neighbours are type B1; let z count saturated vertices. Every nonsaturated isolated S vertex has at least one edge not leading to a B1 vertex. Since each B1 vertex has exactly one isolated S neighbour,

    s0−z ≤ 3s0−b1 = D+b3 ≤ 3D/2.                 (3)

The key additional inequality is

    z ≤ e.                                         (4)

## 3. Proof of the key inequality

Count the 3z incidences of saturated vertices with designated faces. In each face containing a saturated vertex v, the two neighbours of v are B1 vertices x1,x2. Write the face in order

    v, x1, a1, y, a2, x2, v.

Here a1,a2 are matched S vertices, because x1,x2 have exactly one isolated S neighbour, namely v. A type B1 vertex assigns both matching contributions to the face excluding its isolated S neighbour. It assigns zero to the displayed face. Thus the matching edges of a1,a2 do not lie along this face, and y is U. We associate this face-incidence to its opposite vertex y.

**Case I: y∈U0.** The matched neighbours a1,a2 each choose their edge outside the displayed face. At y these two matching contributions enter two distinct other faces: the three faces correspond to the three unordered pairs of incident edges, and the face between the two displayed edges is excluded. Thus both other scores are at least one. There is at most one additional contribution, from the third neighbour of y, so at least one of these scores is exactly one. Therefore y is good and the displayed face is its unique zero-score face. A good vertex can be the opposite of a saturated vertex in at most one such incidence, since the zero-score face determines its opposite vertex. All Case I incidences total at most g.

**Case II: y∉U0.** The two displayed neighbours a1,a2 are S, so y has exactly one U neighbour y', along its third edge. The displayed face is the unique designated face at y between its two S neighbours. Thus y can be the opposite of a saturated vertex in at most one such incidence. Associate it to the U−U edge yy'.

Moreover the two endpoints of a U−U edge cannot both receive an incidence of Case II. Suppose otherwise. At y, its two S neighbours have their matching edges outside the face between those S neighbours. Hence in either of the two designated faces containing yy', the S neighbour immediately adjacent to y along the face is matched along that face to the next vertex. The identical statement holds at y'. If both endpoints received incidences, a six-cycle containing yy' would consist of two adjacent U vertices followed by four consecutive S vertices. Its middle S vertices would have two S neighbours, impossible. Each U−U edge thus receives at most one Case II incidence.

Combining the cases and (2) gives 3z≤g+e≤3e, proving (4).

## 4. Finish the count

By (3),(4), D≥(2/3)(s0−e). The total U count is bounded by good vertices, bad vertices, and endpoints of U−U edges:

    u ≤ g+b1+b3+2e
      ≤ 4e+3s0−D
      ≤ (14/3)e+(7/3)s0.

Multiply by three and substitute (1):

    3u ≤ 14e+7s0
       = 7(3u−2s−s0)+7s0
       = 21u−14s.

Hence 7s≤9u=9(2n−s), i.e. 8s≤9n as claimed. QED.

The earlier, simpler charge count gives independently 4s+m≤5n for the number m of actual target representations. In particular for perfect matchings m=s/2 the stronger sharp density is 9s≤10n. Both inequalities can be used together. The analytic 9/8 proof above addresses the general matching case, including isolated occupied vertices.
