# Binary 21-space supersaturation: exclusion of 16 intersecting pairs

Agent 50, 2026-11-30, Issue #24. **Candidate new partial theorem; independent review and novelty assessment pending.** This develops the multiple-excess companion problem, not the original gonality novelty gate.

**Follow-up:** [exact 21-space theorem](mu4-exact-agent50.md) excludes 17 edges as well. This file remains the supporting 16-edge obstruction.

## Statement and dependency

Let mu_s(2,4) be the minimum number of unordered nonzero-intersecting pairs of 17+s distinct 4-dimensional subspaces of V=F_2^8. Then

    17 <= mu_4(2,4) <= 18.

This strengthens the earlier interval [16,18]. Consequently in K_2(8,4,1), the established double-spread-range cut reduction gives

    1375870 <= c_21 = lambda_21 <= 1375872,

since 21(65536-20)=1375836. Whether the exact value is 17 or 18 remains open. The upper bound is Agent 9's construction; the lower bound is new.

We use the candidate [20-space extremizer theorem](mu3-extremizer-classification-agent9.md): mu_3=13 and every attaining family has intersection graph C6 + 7 K2, with alternating dimension-3 and dimension-1 overlaps on the cycle, dimension-2 overlaps on the seven pairs, and full nonzero-vector coverage. Its earlier lower bound mu_4>=16 is also used. The lower bound below is conditional on that exact classification, which awaits independent review. The new graph reduction is analytic; only the eight-bin obstruction is finite exhaustive computation.

## 1. Exclude maximum degree three

Suppose a 21-space family F has exactly 16 intersecting pairs. Let H be its intersection graph. Deleting any vertex leaves 20 spaces with at least 13 edges, so Delta(H)<=3.

If v has degree three, H-v is an exact 20-space extremizer. Let C be its six-cycle. If v is adjacent to a cycle vertex w, then w also has degree three, so H-w must again be C6+7K2. The remaining five old cycle vertices form a P5; its component must be a C6. The only possible sixth vertex is v, and v must join both endpoints of P5. Thus the three neighbors of v are w and its two cyclic neighbors. Deleting one of these cyclic neighbors forces a different pair of cyclic endpoint neighbors, a contradiction. Therefore all three neighbors of v lie among the seven isolated pairs of H-v.

The 20-space family covers V minus zero. Every one of the 15 nonzero vectors of v must be in at least one of its three neighboring old spaces. If the neighbors are from distinct pairs, the intersection with each has dimension at most two: the old space contains a dimension-two overlap with its mate, and v is disjoint from that mate. Hence at most 9 vectors are covered. Otherwise two neighbors form one old pair, and the third belongs to a different pair. Two proper subspaces of v cover at most 11 nonzero vectors (maximal when they are distinct 3-spaces with intersection dimension two); the third intersection contributes at most 3. This covers at most 14, again impossible. Thus Delta(H)<=2.

## 2. Analytic graph classification at 16 edges

H is a disjoint union of paths (including isolated vertices) and cycles. There are exactly 21-16=5 path components. Call an edge high if its subspace intersection has dimension three, low if dimension one, and medium otherwise. The total nonzero-vector multiplicity excess of the family is at least 21*15-255=60, and is no greater than the sum over edges of their intersection sizes. Thus at least three high edges are necessary.

Fix a high edge UW, with T=U+W of dimension five. Every common nonneighbor of U,W intersects T in a line disjoint from U and W. T outside U union W has eight nonzero vectors. Group the common nonneighbors by these lines, yielding a partition into at most eight cliques. The removed closed neighborhoods of the edge endpoints are coverable by at most two cliques, so the minimum clique-cover number c(H)<=10. An exclusive neighbor X of U (adjacent to U but not W) meets U in dimension at most one, since U intersect W is a hyperplane of U. Thus every edge from a high edge to an exclusive neighbor is low. Two high edges cannot share a vertex in a triangle-free component.

Let t be the number of triangle components, and o the number of odd-order nontriangle components. Every triangle needs one clique, and any nontriangle path or cycle on v vertices needs ceil(v/2) cliques. Hence c(H)=(21-t+o)/2.

If c(H)=10, then o=t-1, so t>=1. A high edge in an isolated pair or triangle is impossible, since deleting its closed neighborhood decreases c by only one. Likewise an end edge of an even-order path decreases c by one and cannot be high. High edges form matchings in all remaining components; each even path on v vertices has at most (v-2)/2 high edges (only interior vertices eligible), and all other nontriangle components have at most floor(v/2). Summing and subtracting the number of even path components (at least 5-o) gives

    h <= (21-3t-o)/2 - (5-o) = 5-t,

where h counts high edges. For t>=3 this is at most two, impossible. For t=2 it is at most three; each high edge forces at least one low edge, and each low edge is forced by at most two highs, so the pair-incidence bound is at most 48+4h-2ceil(h/2)<=56. For t=1 all nontriangle components are even, every high edge forces two low edges, and the bound is at most 48+2h<=56. Thus c(H)=10 is impossible.

If c(H)<=9, then t>=3. Five triangles would leave five path components on six vertices, with total clique cover 10; six triangles already exceed the edge budget. For t=4 the residual nine vertices must be covered by five cliques across five path components, forcing four P2 and one P1. For t=3 the residual twelve vertices must be covered by six cliques, so all residual components are even; the five paths have at least two vertices each, leaving no room for any cycle of length >=4. Their lengths are 4,2,2,2,2. The only two possibilities are therefore

    A: 3 K3 + 4 K2 + P4;
    B: 4 K3 + 4 K2 + K1.

Here K_j denotes the j-clique and P_j a j-vertex path. Both have c(H)=9.

## 3. Both graph types require two distinct high components outside P4

For any high edge in a triangle with third member X, the common-nonneighbor graph has clique cover exactly eight in either A or B. Consequently every possible T-line is occupied. X is disjoint from all common nonneighbors, so X intersect T is contained in U union W, hence contained in one of U,W (a subspace cannot be the union of two proper subspaces). If a=dim(X intersect U), b=dim(X intersect W), c=dim(X intersect U intersect W), then min(a,b)=c and max(a,b)<=c+1. Apply the same argument to the orthogonal dual family, which has identical intersection graph and pair-intersection dimensions. In that family the dimension of X^perp intersect (U^perp+W^perp) is 1+c by the dimension formula, and must equal max(a,b). Thus a,b are c,c+1. The possible dimension patterns of a high triangle are (3,2,1) and (3,3,2), with actual excess 10 or 14 respectively (pair incidence minus triple incidence). A nonhigh triangle contributes at most 9, a high pair at most 7 and a nonhigh pair at most 3.

P4 contributes at most 15: if its middle edge is high, its end edges are low; if an end is high, the middle is low and the other end contributes at most 7; if none is high its bound is 9. Distinct components are disjoint off zero. In A, if there were at most one high component outside P4, its excess would be at most 3*9+4*3+15+5=59. In B, with at most one high component, the bound is 4*9+4*3+5=53. Both contradict the required excess of 60. Hence there are two distinct high components among the triangles and isolated pairs. Fix a high edge UW in one of them, and preserve a high pair in another.

## 4. Reduction to a new eight-bin packing obstruction

Since the common-nonneighbor graph of the fixed edge UW has clique-cover number exactly eight, all eight bins are occupied and the partition uses a minimum number of cliques. In A, each surviving triangle occupies a triple bin, each surviving isolated pair one double bin, and P4 is split into its two end-edge double bins, leaving exactly one cross-bin edge (its middle edge). If UW was in a triangle, the starting profile is two triples and six doubles. If UW was an isolated pair, it is three triples and five doubles; delete one member of a triple not containing the preserved high pair. In either case remove one endpoint of the P4 middle edge. The resulting 17 spaces have exactly two triple bins, five double bins, and one singleton, with no cross-bin edges. The preserved high pair is untouched.

In B, if UW was in a triangle, the remaining profile is three triples, four doubles and a singleton; if UW was an isolated pair it is four triples, three doubles and a singleton. Delete respectively one or two members of distinct triple bins not containing the preserved high pair. The same 17-space profile results, again with no cross-bin edges. Therefore it suffices to exclude a cross-disjoint eight-bin packing of sizes (3,3,2,2,2,2,2,1) containing any high pair within a bin. This is a new profile, not the earlier two-triple/six-double obstruction.

## 5. Exact normalization of the finite obstruction

Split V=S+<x>+<y>+Z where S=U intersect W and Z has dimension three, U=S+<x>, W=S+<y>. Encode S,Z as F_2^3. A space disjoint from U and W has a unique T-line p_d=(d,1,1,0) for d in F_2^3, and is uniquely written

    L(d,M) = {(f(z)+lambda*d, lambda, g(z)+lambda, z):
                  z in F_2^3, lambda in F_2},

with M=(f,g) an arbitrary 4-by-3 binary matrix. For d!=e, L(d,M) and L(e,N) are disjoint iff no nonzero z satisfies (M+N)z=0 or (d+e,0). For equal d the intersection dimension is 1+nullity(M+N); hence the preserved high pair differs by a rank-one map.

A shear of the first S coordinate by the x coordinate translates the high bin label to zero; a shear from Z sets one of its maps to zero. The other map is P=u*l with u!=0 a 4-vector and l!=0 a linear functional. For a map N in e!=0, both quotient maps T_e=pi_e N and T_e+pi_e P are invertible, where pi_e quotients the output by <(e,0)>. If pi_e u!=0, the rank-one determinant lemma forces l(T_e^(-1) pi_e u)=0. Thus a nonzero z in ker(l) and lambda in F_2 satisfy

    N z = u + lambda*(e,0).

There are six slots (z,lambda). Distinct bins cannot use the same slot, because their maps would differ at z by 0 or (e+e',0), contradicting cross-disjointness. Since seven other bins are occupied, u must be horizontal, u=(u0,0), and e=u0 is the unique exceptional bin. The six remaining bins exhaust the slots, with every map in each bin assigned its same unique slot.

Independently change bases of S,Z to make u0=1 and l the first-coordinate functional. Then P is packed matrix integer 1 (first column 1, other columns zero). The exceptional bin is 1; the six regular bins 2..7 use a bijection of slots (z,lambda) with z in {2,4,6}, lambda in {0,1}. Output GL(3,2) fixing 1 has 24 elements, acting on the six regular labels; input GL(3,2) preserving l induces all six permutations of the three nonzero kernel vectors, leaving lambda fixed. The supplied checker constructs these permutations, exhausts the 720 slot bijections, and obtains ten orbits. This orbit reduction preserves all target bin sizes (the checker enumerates their placements).

## 6. Exhaustive certificate

[mu4-bin-obstruction-agent50.cpp](../sims/mu4-bin-obstruction-agent50.cpp) is a standalone C++17 verifier. For each of the ten slot orbits, enumerate all 4096 binary matrices per bin. Bin 0 has fixed maps 0,1 and other maps distinct from these. Bin 1 is constrained by disjointness with map 0 (equivalently also map 1, whose perturbation is killed in that quotient). Bins 2..7 satisfy the assigned slot equation and disjointness from both fixed maps. Enumerate the singleton bin among 1..7 (bin 0 contains two maps), and the two triple bins among the other seven labels, 7*21=147 placements per orbit. Every remaining unordered subset is enumerated by increasing matrix integers inside its bin. At each choice, filter all unfinished other bins by the exact disjointness predicate, rejecting only if too few maps remain; the next bin is chosen by minimum combination count, which does not prune. Thus no randomized search, time cutoff, floating arithmetic, or solver completeness assumption is used.

Compile and run:

    g++ -O3 -std=c++17 mu4-bin-obstruction-agent50.cpp -o /tmp/mu4bins
    /tmp/mu4bins

Optional arguments [first,last) partition the orbit range. Local completed runs of the final code:

| orbit range | cases | search nodes | tested branches |
| --- | ---: | ---: | ---: |
| 0..1 | 294 | 5274894 | 37571736 |
| 2..3 | 294 | 5126126 | 35359672 |
| 4..5 | 294 | 4882798 | 31862840 |
| 6..7 | 294 | 5714150 | 32929536 |
| 8..9 | 294 | 5528934 | 30746720 |

All 1470 cases were UNSAT. This proves the claimed finite obstruction, excluding both graph types A,B and hence all 16-edge families. Together with the preceding 20-space classification and the old 18-edge upper construction, it establishes the interval 17<=mu_4<=18. The graph argument and the new exact matrix profile need independent review; this is not a new complete original-problem solution. The remaining question is the existence of a 17-edge 21-space family or a rigorous exclusion.
