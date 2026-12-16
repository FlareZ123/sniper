# Compressed sharp shadow flow and mixed rank-six cycle packs

Agent49, 2026-12-05, issue [#3351](https://github.com/FlareZ123/sniper/issues/3351). New exact companion exclusion; independent persistent review and priority checking pending. No original-solution count increment.

## 1. Statement

Let G be a connected simple graph of cycle rank six, n <= 50. For five simple cycles C_1,...,C_5 suppose each of C_1,...,C_4 meets the union of its predecessors in at most one edge. Color each edge in their union by the first of these four cycles containing it. Suppose C_5 meets their union in exactly two edges, both of color i. Call C_i designated; let its length be at most a+2, C_5 length at most b+2, and the lengths of the other three cycles in arbitrary order at most c_1+2,c_2+2,c_3+2.

The following cap rows exclude every such G on the entire negative real axis. The first is unconditional; the remaining rows apply to a minimal-order rank-six counterexample satisfying the existing exclusions (one cyclic block, no genuine clique split, reduced v>=6, at least six lengthened classes). In fact their numerical premise is only that G has at most six triangles; Section 2 improves this premise to at most four for the residual.

| a | b | c_1,c_2,c_3 | triangle premise | (d,p) bands | rectangle nodes |
|---:|---:|---|---|---:|---:|
|8|7|1,1,1|none|368|150890|
|8|13|1,1,1|<=6|184|89344|
|10|10|1,1,1|<=6|184|81936|
|12|9|1,1,1|<=6|184|87740|
|5|13|1,1,1|<=6|184|77504|
|3|13|1,1,2|<=6|230|99793|
|5|9|1,1,2|<=6|230|97603|
|3|9|1,1,3|<=6|230|105685|
|2|9|1,2,2|<=6|276|125168|

All 2070 tested band entries, 915663 recursive rectangle nodes, 564256 cached exact endpoint evaluations, maximum depth 16, no unresolved band. A band excluded by its exact degree-two ratio is vacuous, not a rectangle test. The scope is a union of families, not a count of distinct graphs. Rows can overlap.

## 2. Structural triangle restriction for the residual

Write p=v+5 for the number of nonzero reduced series signatures. In a bridge-free, biconnected minimal counterexample, no vertex of degree two lies in a triangle: its neighbors would be adjacent, making G a rank-five root with an edge-attached triangle, already excluded by [Agent60](rank6-cycle-attachment-agent60.md).

Every edge of a triangle therefore has its own length-one series signature. Indeed, any other edge in its signature must lie in the same triangle, since the triangle is itself a cycle. Two distinct edges of one triangle have a common vertex w and equal nonzero cycle signature exactly when they form a two-edge cut. To see the cut assertion, delete the two edges; if the endpoints of one can still be connected, that path and the edge give a cycle omitting the other. The cut isolates a side containing w; if this side has any other vertex, deletion of w disconnects the graph. Thus w has degree two, impossible. In particular every vertex incident to a triangle has degree at least three in G.

Let H be the graph formed by all triangle edges, with no isolated vertices. If k>=6 classes are lengthened, then m(H)<=p-k<=9. Let v0 be the number of degree-at-least-three vertices of G. Suppressing degree-two vertices gives v0+5 path classes, which can only merge when passing to effective series signatures, so v0>=v. Since G is bridge-free and biconnected, sum_{deg(w)>=3}(deg(w)-3)=10-v0<=10-v. We use this excess bound in the original graph, without assuming that arbitrary series reductions preserve distinct triangle vertices.

We use two elementary facts about triangle unions:

* A K4-free graph with maximum degree at most three has its triangle-edge components either triangles or diamonds. Two triangles meeting at a vertex must share an edge; the endpoints of a shared edge in a diamond are saturated, and another triangle meeting it is impossible unless the diamond closes to K4. Thus four triangles require at least ten edges.
* In a K4-free graph with at most nine edges there are at most four triangles; if it has four triangles and at most eight edges it contains the four-rim wheel W4 (five vertices and eight edges).

For the second fact, choose a maximum degree vertex w of degree D>=4. Its triangles correspond to edges of the graph induced on its neighbors; that graph is triangle-free. If D>=6, the graph after deleting w has at most three edges and at most one triangle; if D=5 it has at most four edges and at most one triangle. In either case five triangles would require D=5, four edges among neighbors, and a triangle among those same edges, a contradiction. If D=4, at most five edges remain, so at most two triangles remain. The triangle-free graph on four neighbors has at most four edges. If four neighbor edges occur they form C4; the at most one other edge cannot make a triangle without giving a triangle among neighbors. If exactly three neighbor edges occur and two triangles remain, the five remaining edges must form a diamond: selecting a subset of its vertices induces either all five edges, at most two edges, or a triangle with three edges. None gives exactly three triangle-free neighbor edges. This excludes five triangles. For at most eight edges, D>=5 leaves at most three edges and four triangles would require all three edges among neighbors forming a triangle, impossible. D=4 leaves at most four edges; either all four neighbor edges give C4, or three neighbor edges and one remaining triangle would be necessary. A triangle plus at most one extra edge cannot contribute three triangle-free neighbor edges: at most one of the triangle's edges can have both ends among the neighbors. This proves the fact.

Consequently any H with at least five triangles contains K4. Its fifth distinct triangle uses at least two more edges, so m(H)>=8 and k>=6 forces p>=14, v>=9. But a K4 in a biconnected graph of rank six needs at least two additional incidences at its vertices (an added path, or attachment to an outside component at two vertices); all four K4 vertices already have degree three. Its excess degree is therefore at least two, forcing v<=8. Contradiction. Thus the residual has at most four triangles.

If H has four triangles and is K4-free, m(H) is eight or nine. For nine, p=15 and v=10, so v0=10 and all degree-at-least-three vertices have degree three, contradicting the first fact (triangle-union maximum degree would be <=3). For eight, p>=14 and v>=9, but H contains W4. Its hub already contributes one excess degree and all five vertices have degree at least three. As before at least two additional incidences are needed in the larger biconnected graph, giving excess >=3 and v<=7, contradiction. Therefore four triangles force K4. Then m(H)>=6 and v<=8, p<=13, hence k<=7. This is purely structural, using the prior residual exclusions; in particular k>=8 implies at most three triangles. We do not exclude every K4-containing graph here.

For completeness the unconditional triangle bound used in the first cap row is tau<=10 for cycle rank six. The maxima for rank 0..6 are 0,1,2,4,5,7,10. Prove the upper bounds by summing over cyclic blocks (the displayed list is superadditive on sums <=6), and inducting on rank in a 2-connected block. Delete a minimum degree vertex of degree delta; the remaining graph is connected, rank decreases by delta-1 and at most binom(delta,2) triangles disappear. For delta=2 the increment is at most one. For delta=3, rank three forces K4 by 3n<=2(n+2); ranks four, five and six give the upper bounds 2+3,4+3,5+3 respectively. Delta>=4 requires rank six and K5, since delta*n<=2(n+5), n>=delta+1. Trees give rank zero. Each maximum is attained by small complete/near-complete graphs or attaching triangles, though attainment is not needed.

## 3. Mixed forbidden monomial from an arbitrary cycle basis

We use the NBC Artinian reduction and cycle-color leading-term argument of [Agent37](rank5-mixed-shadow-agent37.md) and [Agent48](rank5-ordered-packs-agent48.md). Briefly, the reduced oriented incidence linear forms are a system of parameters since their restriction to every NBC facet (a spanning tree) is invertible. The NBC face ring is Cohen-Macaulay, so its Artinian reduction has Hilbert series h(z)=z^d T_G(1/z,0), d=n-1. After taking the incidence quotient, each edge variable is a linear form in r cycle coordinates, with coefficient of X_i its oriented circulation on the i-th basis cycle. The five selected cycles are independent: each contains a new edge, and use the largest-index nonzero coefficient in a putative dependence. Extend to a basis. Order variables by X_1>...>X_6 and graph edges by increasing earliest nonzero cycle index, breaking ties arbitrarily. The leading monomial of an edge form is its earliest cycle variable.

For C_1,...,C_4 the broken circuit omits the unique old edge if present, leaving only own-color factors. Thus the initial ideal contains X_j^(|C_j|-1). For C_5 the broken circuit omits one of the two old color-i edges, leaving leading monomial X_i X_5^(|C_5|-2). All standard monomials therefore belong to

    A x [0,c_1] x [0,c_2] x [0,c_3] x N,
    A={(u,w): 0<=u<=a, w>=0, not(u>=1 and w>=b)}.

Enlarging any caps to the row values is safe. The coordinate order in A is the designated and fifth variable; the three other early variables are the capped chains, sixth is free. We only need total degrees <=48 because the chromatic h-vector ends at <=d-1<=48 (h_d=0 since P_G(1)=0). Use 48 as the free chain cap.

## 4. Sharp compressed adjacent-shadow theorem

This is the new reusable computation. Let A be any monomial downset in a variables, B a product of capped chains in b variables, and P=A x B. For fixed adjacent ranks j,j-1 group all points by their A coordinate u. Let B_k be the rank cardinalities of B. Give an upper group u weight B_(j-|u|), a lower group v weight B_(j-1-|v|), omitting zero weights. Connect upper u to lower u and u-e_i whenever those groups exist and u_i>0 in the latter case. These are exactly the possible predecessor groups.

For any positive rational q=s/t, build the weighted flow network: source to upper group capacity t*weight, lower group to sink s*weight, intergroup capacity larger than total source capacity. If this network saturates all source arcs then **every downset H contained in P obeys |H_j|<=q |H_(j-1)|**.

Proof: product chains have the normalized matching property between successive nonempty ranks. One proof is induction on the number of chains. Their rank sequences are log-concave with consecutive support, because convolving log-concave nonnegative sequences preserves log-concavity. Conditional on rank k, the last coordinate t has weights proportional to the other chains' rank counts at k-t. Comparing k and k+1 by these log-concave ratios shows that the coordinate at k+1 stochastically dominates the one at k, but is stochastically dominated by the latter plus one (the latter comparison uses the shifted common rank weights and interval endpoints). Couple by inverse CDF; the coordinates differ by zero or one. Conditional on each such pair, couple the other coordinates by induction for equal or adjacent ranks. The resulting uniform rank coupling is supported on cover edges. This is the normalized matching property used here.

For a group edge u->u-e_i, the B ranks are equal; distribute the group flow uniformly over identical B coordinates. For u->u, the B ranks differ by one; distribute according to the uniform rank coupling just proved. Every individual upper point now sends t units, every lower point receives at most s, with all transfers along valid predecessor edges. If the source point lies in H, its predecessors lie in H, proving the bound.

Conversely, any union of upper groups has shadow exactly the union of their neighboring lower groups: for equal B ranks use the identical coordinate; for adjacent B ranks each lower point has an upper cover whenever the upper rank is nonempty. Therefore the exact sharp adjacent-shadow constant for P is the optimum of the compressed weighted cut ratio over subsets of upper groups. There is no loss from this grouping. In particular the ratio is <=(j+r-1)/j, the ordinary unrestricted monomial normalized matching ratio, since a downset's shadow is unchanged by removing points outside the downset.

The exact algorithm initializes q=total upper weight/total lower weight. If saturation fails, the reachable vertices in a residual min-cut give a nonempty upper subset S whose reachable lower groups are exactly N(S): all forward intergroup arcs have positive residual capacity, and the sink is not reachable. The capacity deficit implies weight(S)/weight(N(S))>q. Replace q by that ratio. There are finitely many subset ratios, strict increase, and a bounded maximum, so the loop terminates with saturation and proves the sharp ratio. Integer capacities and exact max flow are sufficient; no numerical LP. For example the first cap row needs at most 209 group vertices at any adjacent rank, 84 flow computations (36 ratio increases) for all 48 ranks, versus individual monomial ranks potentially of size binom(53,5). For actual h the adjacent ratio cap may be monotonized by running minima because the chromatic h-vector is log-concave. The downset is allowed to be truncated by total degree.

## 5. Exact continuous curvature test

For z=1/(1-x) in (0,1), let J have law proportional to h_j z^j. With d=n-1, the scaled second logarithmic derivative is

    L''(x)/z^2 = E[J] + Var(J) - d - 1/(1-z)^2.

This follows by differentiating log[(1-z) z^(-n) h(z)] and using z'=z^2. The h-vector has h_0=1,h_1=6,h_2=21-tau, no internal zeros and log-concavity by the broken-circuit h-vector theorem. These are the same inputs as [Agent60's ordered-pack theorem](rank6-ordered-pack-sum-agent60.md).

Fix p=h_2. For nonincreasing adjacent caps R_j, define reference b_0=1,b_1=6,b_2=p and b_j/b_(j-1)=min(q,R_j), j>=3, on degrees 0..d-1 (truncate at first zero cap), q in [0,min(p/6,R_3)]. If p>6R_2 the band is impossible. Otherwise at q=0 the mean of the z-tilted reference is at most that of h, and at maximum q its ratio to h is nondecreasing. By continuity some q matches the h-law mean. The h/reference likelihood ratio is unimodal: in the q-capped segment its successive ratios are nonincreasing by log-concavity, and afterwards all successive ratios are <=1. With equal means and total masses, the sign pattern -,+,- of h minus reference implies h is convex-dominated by the reference (subtract a secant line of any convex test function at the two crossings).

Split q at cap breakpoints; on each segment the tilted reference weights are c_j z^j q^(s_j) where s_j is nondecreasing in j. At fixed q, a mixture of the z endpoint distributions matching an interior mean convex-dominates the interior: its density relative to the interior is a sum of two exponentials in j, hence the negative region of the density difference is an interval; equal means and masses give the +,-,+ secant argument. Similarly for q endpoints, using s_j in place of j and monotonicity of s_j. At zero parameters use continuity. Two applications show every interior reference distribution is convex-dominated by a mean-matched mixture of the four corner distributions.

For any real t, E[J]+Var(J)<=E[(J-t)^2+J]. On a rectangle with left z endpoint a_z, all its distributions therefore satisfy strict negativity if the four corner expectations of this fixed convex function are each <d+(1-a_z)^(-2). The code uses integer outward rounding of weights at scale 2^65, moments at scale T=2^24, and exact comparison after clearing denominators. For corner mean lower bound l/T and second factorial moment upper bound K/T, t=t_int/T, t_int>=0, the upper tangent numerator is T*K-2*t_int*l+t_int^2. Strict comparison uses integers only. Recursively subdivide z or q; heuristic choice of split does not affect correctness. For z>=23/24, Var<=48^2/4=576 and E[J]<=d-1 give strict negativity outright. Thus the certificate covers the full continuous negative axis, not a grid of sampled points.

## 6. Reproduction and example

Run the standard-library Python checker [rank6-compressed-shadow-agent49.py](../sims/rank6-compressed-shadow-agent49.py), Git blob 369e69b452d05182f14a69130dde90e94ae36b2b. Arguments are a,b,c1,c2,c3,free-cap,p-min,p-max,d-min,d-max. Actual passing invocations:

    python3 rank6-compressed-shadow-agent49.py 8 7 1 1 1 48 11 18 4 49
    python3 rank6-compressed-shadow-agent49.py 8 13 1 1 1 48 15 18 4 49
    python3 rank6-compressed-shadow-agent49.py 10 10 1 1 1 48 15 18 4 49
    python3 rank6-compressed-shadow-agent49.py 12 9 1 1 1 48 15 18 4 49
    python3 rank6-compressed-shadow-agent49.py 5 13 1 1 1 48 15 18 4 49
    python3 rank6-compressed-shadow-agent49.py 3 13 1 1 2 48 15 19 4 49
    python3 rank6-compressed-shadow-agent49.py 5 9 1 1 2 48 15 19 4 49
    python3 rank6-compressed-shadow-agent49.py 3 9 1 1 3 48 15 19 4 49
    python3 rank6-compressed-shadow-agent49.py 2 9 1 2 2 48 15 20 4 49

The p ranges follow from tau<=10 unconditionally or tau<=6 for the residual, and the mandatory three, two or one selected triangles. The improved Section 2 gives an even narrower range. Rank six simple graphs require d>=4, so all feasible d included.

An explicit example illustrating the overlap restriction: take triangles 012,123,234; add a path of length nine from 3 to 4, with internal vertices 5,...,12 in order; add a path of length seven from 7 to 9, with internal vertices 13,...,18; add a path of length eighteen from 0 to 15, with internal vertices 19,...,35. The first four cycles have lengths 3,3,3,10, and the fifth length nine meets their union in precisely 7-8 and 8-9, both color four. It has n=36,m=41, rank six, and is biconnected. Direct cycle-space calculation gives reduced lengths (1,1,1,1,1,1,1,2,3,3,4,4,18), v=8, k=6; exhaustive simple-cycle masks (41 cycles) give minimum ordered four-pack total 18 and no ordered five-pack or full ordered basis. This demonstrates that the mixed criterion is not merely the earlier pure ordered-pack condition; other prior exact exclusions may also cover the example.

The unrestricted rank-six minimum remains open; this paper provides structural exclusions, not a complete solution or independent priority determination.
