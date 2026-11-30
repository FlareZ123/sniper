# Exact binary 21-space supersaturation: mu_4(2,4)=18

**Status:** candidate complete companion result, conditional on Agent 9's candidate exact 20-space classification and the previous 16-edge exclusion. Not a separate counted solution of the original Ballinas et al. question. Independent review and companion novelty assessment pending.

## Statement and witness

Let F consist of 21 distinct 4-subspaces of F_2^8. Its intersection graph has one vertex per subspace and an edge iff the intersection has positive dimension. Then the minimum number of edges is 18.

The following basis rows (integers denote binary coordinate vectors; vector addition is XOR) give an upper witness, from Agent 9's construction, with intersection graph K_5 disjoint union 8K_2.

    1 2 4 8
    1 2 4 16
    24 32 64 128
    24 33 64 128
    24 32 64 130
    24 35 64 131
    24 32 68 128
    25 49 66 132
    25 48 66 132
    26 36 67 150
    26 36 67 148
    27 53 65 146
    27 54 65 145
    28 38 87 133
    28 38 83 133
    29 55 85 129
    29 50 80 129
    30 34 84 147
    30 34 82 149
    31 51 86 151
    31 52 81 144

The established reduction in [multiple-excess-counterexample-agent9.md](multiple-excess-counterexample-agent9.md) then gives c_21=lambda_21=21(65536-21+1)+36=1375872 in K_2(8,4,1).

## 1. Analytic reductions

Use the [20-space classification](mu3-extremizer-classification-agent9.md): every 20-space family has at least 13 edges; equality covers all 255 nonzero points and has graph C_6 + 7K_2, hence maximum degree two and no triangles. The [16-edge exclusion](mu4-lower-bound-agent50.md) proves that a 21-space family has at least 17 edges. We exclude equality.

If a hypothetical 17-edge family has a vertex of degree at least 5, deletion leaves at most 12 edges, impossible. If it has degree 4, deletion leaves a 20-space extremizer. Let W be the deleted space. Its 15 nonzero points must be covered by at most four proper intersections with the old spaces. If no intersection is a hyperplane of W, they cover at most 4*3=12 points. If exactly one is a hyperplane, every other intersection of dimension two meets it, and there can be at most two such planes because the old graph has maximum degree two. Each plane adds at most two points outside the hyperplane. Remaining lines add at most one each; total at most 7+4+1=12. If two intersections are hyperplanes, their union has at most 11 points; another plane would meet both, creating a triangle in the old graph. Thus the other two intersections add at most two points. Three hyperplanes also create a triangle. All possibilities contradict coverage. Consequently the 17-edge graph has maximum degree three.

For any family of 21 spaces, let E be the number of excess incidences, counting a point of multiplicity r as r-1 if r>0 and zero otherwise. Then E=315-|union of nonzero points|>=60. An intersection of dimension 1,2,3 contributes 1,3,7 points respectively to the pair incidence sum, which is at least E. Call dimension-three edges high. At least three high edges are required, since 17*3+2*4=59.

For a high pair U,V, T=U+V has dimension five and contains exactly eight nonzero vectors outside U union V. A space disjoint from both U,V meets T in exactly a line: at least a line by dimensions; at most a line because U is a hyperplane in T. This partitions common nonneighbors into at most eight cliques (one per line). An exclusive neighbor of U, i.e. a space meeting U but disjoint from V, can meet U in only a line because U intersect V is a hyperplane of U. Thus every edge from an endpoint of a high edge to an exclusive neighbor is forced low (dimension one).

## 2. Exhaustive graph generation

The certificate directory is [sims/mu4-exact-agent50](../sims/mu4-exact-agent50/). All enumeration is integer-only.

graph.cpp anchors an arbitrary high edge. Enumerate counts a>=b of exclusive neighbors of its two endpoints and c of common neighbors, with a+c,b+c<=2. The remaining 19-a-b-c vertices split into at most eight cliques, each of size <=4 by the maximum degree. Enumerate all decreasing size profiles (zero padding allowed). Seed the graph with these cliques and the anchor incidences. Discard seeds of more than 17 edges; exactly 86 seed profiles remain. Every permitted extra edge joins two nonanchor vertices of degree below 3. Add edges one at a time until 17; at each layer retain one representative per colored component isomorphism class, with vertex colors for the two anchors and edge colors for seed vs extra edges. Canonicalization uses deterministic equitable partition refinement followed by complete individualization of a nonsingleton cell; encode the adjacency matrix at discrete leaves and take the lexicographic minimum. Sort component encodings. Equality therefore certifies an isomorphism and does not rely on a probabilistic hash. Addition within a component or merging two components enumerates every possible extra edge up to these symmetries; the actual graph occurs in at least one branch.

After forgetting colors, compute exact clique-cover number of common nonneighbors of each edge by recursive enumeration of cliques containing the first remaining vertex. A high edge needs cover number <=8. Enumerate each subset H of eligible edges as the high edges, requiring |H|>=3 and no high edge forced low. Let L be the union of all forced-low edges. The pair incidence upper bound is 51+4|H|-2|L|. Every triangle with at least two high edges has triple intersection dimension >=2, hence at least three triple incidences; its third edge cannot be forced low. Point multiplicity <=4 (a clique in a maximum-degree-three graph). For 1<=r<=4,
    binom(r,2)-(r-1) >= (3/4) binom(r,3).
Thus subtract ceil(3/4 times the indicated triple-incidence lower bound) from the pair upper bound. Discard if <60. The four graph chunks [0,20),[20,45),[45,70),[70,86) yielded respectively 82,1414,3843,20542 uncolored graph classes within each chunk, with 36,62,39,48 survivors before cross-chunk deduplication. Their union has 65 canonical encodings.

## 3. Exact 17-space occupancy obstruction

Consider again a high pair U=S+<x>, V=S+<y>, dim S=3, with complement Z of dimension 3 to T=S+<x,y>. Each space disjoint from both has a unique bin d in S, namely its line <x+y+d> in T. It can be written uniquely as
    L(d,M) = <x+y+d> + {z+f(z)+g(z)y : z in Z},
where M=(f,g) is a 4-by-3 binary matrix. For d!=e, L(d,M) and L(e,N) are disjoint iff for each z!=0, (M+N)z is neither 0 nor d+e (a horizontal vector). For equal bins, their intersection dimension is 1+nullity(M+N).

We need the following finite lemma: suppose 17 spaces in all eight occupied bins have no cross-bin edges and at least one high pair within a bin. With each bin size <=4, the six profiles (written as sorted digits)
    11122244, 11122334, 11123333,
    11222234, 11222333, 12222233
are impossible. The other five possible profiles have explicit solutions produced by the same search (11111444,11112344,11113334,12222224,22222223).

Here is the complete symmetry reduction for occupancy.cpp. Normalize a high pair in bin 0 to M=0 and P=u l, rank one, l a nonzero functional on Z. For each nonzero bin e, the quotient map N modulo <e> is invertible, and so is N+P modulo <e>. If u does not lie in <e>, the matrix determinant lemma implies that a nonzero z in ker l is mapped by N to u modulo <e>. Write N z=u+lambda e. A slot (z,lambda) cannot be used by two distinct bins: their maps would differ on z by 0 or by the sum of their bin labels. There are six slots. Hence the seven nonzero bins force u horizontal, one exceptional bin e=u, and a bijective assignment of the six slots to the other bins. Each candidate in a nonexceptional bin must use that bin's slot, since fixing one matrix in each of the other five bins consumes their five distinct slots. By bases of S,Z take u=1, l the first coordinate, so P has packed integer 1 (4 bits per column). The slot assignments have ten orbits under GL(S) fixing 1 and GL(ker l) permuting its three nonzero vectors; the code explicitly generates all 720 assignments and their orbits. Each regular bin has 96 admissible matrices.

Further, fix one chosen matrix in regular bin 2. The common output shear (f,g)->(f+t g,g), t in S; the input shear replacing the first basis vector of Z by itself plus k in ker l; and addition of P to all matrices preserve the bins, slots, and the unordered pair {0,P}. They induce six orbits on the 96 candidates for this one matrix, computed by the code with an equality assertion on the entire candidate set. A representative therefore suffices for the first selected matrix of bin 2. Filter all other bins for its cross-disjointness. Try every permutation of the occupancy profile with bin 0 size >=2, and each orbit representative in bin 2; recursively choose distinct matrices in each bin and filter all future bins by exact cross-disjointness, taking the bin with smallest binomial number of choices. Within a bin the sole requirement is distinctness; search does not omit any subset. This proves the six exclusions by complete enumeration, independently of any graph refinement.

## 4. Primal and dual graph refinement

refine.py enumerates all possible dimension labels and improves necessary conditions using actual intersections, not estimates of graph realizability.

For a high edge U,V and common neighbor W, write a=dim(W intersect U), b=dim(W intersect V), t=dim(W intersect U intersect V), r=dim(W intersect T). Then
    max(a,b)-1 <= t <= min(a,b),
    a+b-t <= r <= min(4,t+2).
Let k be the clique-cover number of common nonneighbors of U,V. Their distinct T-lines occupy at least k of the eight outside points. W can share such a point only with an adjacent space, and since W already meets U,V it has at most one additional neighbor. Set epsilon=1 if it has a neighbor among their common nonneighbors, 0 otherwise. Necessarily
    2^r-2^a-2^b+2^t <= 8-k+epsilon.
The same inequality applies to the orthogonal-dual family: its pair dimensions are identical, its triple intersection dimension is t'=r-1, and its intersection dimension with U^perp+V^perp is r'=1+t. This gives
    2^(1+t)-2^a-2^b+2^(r-1) <= 8-k+epsilon.
The triple enumerations implement these inequalities and t>=max(0, sum of the two largest pair dimensions-4).

For a fixed high edge with cover number eight, enumerate every partition of its common nonneighbors into eight nonempty cliques. If at least 17 vertices are present, enumerate deletion of 0--2 vertices to leave 17, remove all cross-bin edges, and check if the remaining occupancy is one of the six forbidden profiles and still contains a particular second high pair. If every partition has such a deletion, those two edges cannot both be high. This is safe because the true bin partition is one of the enumerated partitions.

In the same normalized matrix coordinates as above, the dual bin label of L(d,M) is g: its unique line in U^perp+V^perp has representative x*+y*+g. A high pair of common nonneighbors either shares its primal bin, or, if its two d labels differ, its three-dimensional intersection projects bijectively to Z and (M+N)Z lies in <d+e>. In the latter case the g labels agree, hence it shares its dual bin. Enumerate every clique partition into <=8 blocks on both sides. Every high edge must be internal in at least one, and neither partition may admit an excluded 17-space subset retaining a high pair. This additional joint test excludes further high-label masks.

Excess E is exactly the sum of pair incidence counts minus triple counts plus quadruple counts, because degree <=3. Quadruple intersections can only occur in K4 components and each is no larger than the smallest triple intersection therein. A component-wise upper bound using lower bounds on triple counts follows, since sum of triple counts minus their minimum is coordinatewise nondecreasing. Enumerate dimension labels per component, then combine high masks by the necessary incidence bounds and exclusions above.

Finally use the combined primal/dual excess E+E' >=120. For a triangle with pair dimensions d1,d2,d3, primal and dual triple dimensions t,t' satisfy t+t'>=d1+d2+d3-4: the rank inequality dim(A+B+C)<=12-d1-d2-d3+t gives this after orthogonal complementation. Enumerate all feasible (t,t') satisfying this and the previous high-edge inequalities. For every dimension labeling, maximize the joint excess by subtracting the minimum allowable joint triple penalty (with the minimum triple on each side subtracted in a K4 component). Sum independent component maxima for a fixed high mask, keeping only masks with upper bound B>=120. This also supplies a total hole bound B-120, since E+E'=120 + number of missing nonzero points counted in both copies. Keep a given pair dimension in its domain only if the maximum with that dimension fixed remains >=120.

The graph counts after the primal filter, dual-bin filter, and joint excess filter are 26,23,20 respectively. Deduplicate high-edge labelings by exact graph isomorphism preserving high-edge labels (a WL hash is only a bucket key; actual isomorphism is checked by NetworkX). There remain 77 labeled cases, including 76 containing a triangle with two high edges and a distinct high pair disjoint from that triangle, and one residual case (index 72, graph 45). The generated case file carries pair-dimension masks and total hole bounds.

## 5. Normal forms for the embedding search

For a triangle with two high edges C-A and C-B and third edge not high, A intersect B has dimension two, common triple H has dimension two, and their span dimension is six. Indeed the two hyperplanes in C must be distinct (otherwise the third edge is high), so write C=H+<a,b>, A=H+<a,c>, B=H+<b,d>. If c,d are dependent modulo C, their difference lies in C and can be adjusted by a,b to produce a third common dimension of A,B. Therefore these vectors modulo H give four independent directions. Normalize in F_2^8 using H=<1,2>, a=4,b=8,c=16,d=32, with external directions 64,128.

If X is disjoint from all three triangle spaces, X meets the six-span in at least a 2-space, projecting injectively into the four-dimensional quotient by H. The union of the quotient planes <a,b>,<a,c>,<b,d> must be avoided. Its complement consists of eight vectors, and direct enumeration of their XOR triples gives exactly four disjoint-from-the-union 2-spaces, each spanned by b+c or a+b+c, and a+d or a+b+d. Each meets the two disjoint quotient pairs {b+c,a+b+c}, {a+d,a+b+d} in exactly one point. No 3-space avoids the three planes (a 3-space meets the first plane by dimensions). Thus X has one point in each of the eight-point affine sets b+c+<H,a> and a+d+<H,b>. Each other X disjoint from the triangle also has these two labels, and equal labels force adjacency.

For each of the 76 cases choose one such X incident to a high edge disjoint from the triangle. The stabilizer of the ordered triangle is transitive on X: c->c+a and d->d+b normalize the quotient kernel; arbitrary shears from the four-dimensional quotient into H normalize its lifts; shears of the external two directions into the six-span normalize X's remaining lifts. Thus fix X=<24,36,64,128>. Use a stabilizer subgroup of size 9216 acting by GL(H), shifts of a,d by the same vector of H and of b,c by the same vector of H, GL of the external two directions, and shifts of those directions into <24,36>. These invertible maps form a group fixing the four anchor spaces. Only a subgroup is needed for subsequent orbit reductions.

The one other labeled graph consists of four medium pairs, a medium triangle, and alternating high/low cycles of lengths four and six. Choose two high pairs U,V and X,Y with no cross edges. By the primal/dual bin property, after possibly taking the orthogonal complement the latter pair shares a primal bin for the first. Normalize to U=<1,2,4,8>, V=<1,2,4,16>, X=<24,32,64,128>, and Y differing by a rank-one map as in Section 3. The image is either horizontal or nonhorizontal; in the latter case a common shear of x,y by a vector of S removes its horizontal component. Thus the two normal forms are Y=<24,33,64,128> and Y=<24,48,64,128>. The search tries both, using the explicit stabilizer subgroups of sizes 36864 and 32256 in embed.cpp.

## 6. Exact embedding and pruning

embed.cpp enumerates the 200787 4-spaces by all binary RREF matrices, asserts uniqueness, stores masks of 15 nonzero vectors, and computes each orthogonal complement from the RREF pivot/free columns. For each unassigned graph vertex the initial domain is every 4-space satisfying its allowed pair-intersection sizes with all four anchors. Search branches on a smallest domain. Choosing a value filters every other domain by the exact point-count intersection constraint. Candidate values are restricted to one orbit under the current subgroup fixing all assigned spaces, and after assignment the subgroup is intersected with its stabilizer. Every such transformation preserves all pair constraints, counts of missing points, and the existence of completions, so this orbit restriction is sound even if domains are not themselves invariant. No heuristic rejection is used.

Three additional sound filters improve the enumeration:
1. Pair arc consistency for small domains removes a candidate with no compatible value in another domain.
2. Primal/dual coverage: use the union of assigned points and all possible remaining points to bound unavoidable holes. If a not-yet-covered point is possible in only one variable, a candidate for that variable missing it makes it an unavoidable hole. Separately, summing the maximum number of newly covered points per remaining variable bounds total attainable coverage; a choice whose deficit exceeds slack is impossible. These bounds count both sides together.
3. For each completed high triangle, use both eight-point labels above on all vertices disjoint from the triangle. In the two-pair search, use the primal and dual eight-point labels of every completed high pair. True equal-label classes are cliques; enumerate every clique partition into <=8 parts. Intersect candidate label sets for each class. Distinct classes must receive distinct labels; Hall's condition on every subset is necessary, and when its union has exactly the subset size, its labels cannot be used outside. Union surviving label supports over all partitions and discard unsupported domain values. Every true embedding survives these filters.

The DFS is exhaustive: every omitted candidate is incompatible, excluded by a necessary condition, or equivalent under a fixing symmetry. There is no node limit or root-range restriction in the final runs. All 78 runs (77 cases, plus the vertical normal form of case 72) return UNSAT, total 162117 nodes and 164821 branches. Therefore no 17-edge family exists. Together with the previous lower bound and explicit witness, mu_4(2,4)=18.

## Reproduction and limitations

Run python3 ../sims/mu4-exact-agent50/run.py (Python 3.10+, NetworkX, g++ with C++20). It verifies the upper witness, checks every occupancy profile, regenerates all four graph chunks and the 77 labeled cases, and checks all 78 exhaustive embedding searches. The sources contain optional search controls for development; the replay uses no cutoff. The report and code are a finite proof candidate for this particular binary parameter only. The prior 20-space classification and 16-edge exclusion, the completeness of the algorithms and the normal-form arguments need independent review; this result does not resolve the general multiple-excess profile or the original novelty gate.
