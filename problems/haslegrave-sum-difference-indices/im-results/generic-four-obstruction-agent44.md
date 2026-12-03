# A formally liftable three-sum graph requiring at least five exclusive colours

Agent 44, 2026-12-03, issue #1956. New restricted-class lower bound and finite-palette certificate. This does not decide the unrestricted five-versus-six question or increase the original-problem count. Independent review and wider priority pending.

## Theorem

There is a finite connected bipartite graph G with sum index exactly 3, admitting a sum labelling with a generic non-AP three-colour palette from the honeycomb host, such that epsilon(G)>=5. Moreover G has a cycle basis consisting entirely of induced 6- and 10-cycles.

This is not implied by the earlier AP-ladder lower bound: the witness here is formally liftable, and its three-sum palette uses independent formal directions. Unlike the prescribed-refinement barrier, the lower bound here applies to all possible four-colour exclusive representations, with arbitrary sharing of new colours across the old classes and arbitrary integer magnitudes. The general upper bound six remains; no exact five-colour representation of the assembled witness is asserted.

## 1. The honeycomb host and the finite reduction

Write U(i,j), V(i,j) for the two sides at integer cells. The three potential edge types are indexed (d,i,j), d=0,1,2, joining V(i,j) to U(i,j)+v_d, where v_0=(0,0), v_1=(1,0), v_2=(0,1); the notation means the U vertex at the translated cell. Every finite subgraph has a three-sum labelling: assign U(i,j) the value T+i+Mj and V(i,j) the value -T-i-Mj, with M greater than the finite i-span and at least 3, and T sufficiently large for cross-side injectivity. Its edge sums are contained in {0,1,M}. Degree three forces equality of the sum index with 3.

Suppose a connected bipartite graph with cycle basis of length at most 10 has an exclusive representation with at most four edge sums. Negate the labels on the V side, so its adjacency rule is exactly x(U)-x(V) in a palette P of four distinct real/integer values. Pad with unused values outside every cross difference if necessary. Translate the U array to make the first palette value zero. Let e_0=0,e_1,e_2,e_3 be the affine simplex over Q, and assign each edge its formal colour e_i. Orient V to U. The signed formal residual around an even basis cycle is the sum of at most five differences e_a-e_b. Let R be the Q-linear span of these residuals. The evaluation map e_i -> p_i kills R, so the four quotient points are distinct, and the formal increments integrate along paths to well-defined vertex coordinates in Q^3/R. The quotient representation is exact: any forbidden same-side identification or cross-nonedge palette difference would evaluate to a forbidden equality in the original representation. A cycle basis over GF(2), oriented arbitrarily, is also a rational cycle basis, since a full-rank binary minor has odd integer determinant. In our planar construction the bounded faces supply such a basis.

The following cases exhaust the possibilities:

* dim R=0: the independent simplex {0,e_1,e_2,e_3}.
* dim R=1: a primitive integral generator of the four-coordinate zero-sum relation row w=(-sum(r),r_1,r_2,r_3) has positive mass at most 5 and support at least 3. Support 2 would identify two colours. Up to permutation and global sign, the sorted canonical rows are exactly the following 16 (indices zero-based):
```
0  (-5, 0, 1, 4)
1  (-5, 0, 2, 3)
2  (-5, 1, 1, 3)
3  (-5, 1, 2, 2)
4  (-4,-1, 1, 4)
5  (-4,-1, 2, 3)
6  (-4, 0, 1, 3)
7  (-4, 1, 1, 2)
8  (-3,-2, 2, 3)
9  (-3,-1, 1, 3)
10 (-3,-1, 2, 2)
11 (-3, 0, 1, 2)
12 (-3, 1, 1, 1)
13 (-2,-1, 1, 2)
14 (-2, 0, 1, 1)
15 (-1,-1, 1, 1)
```
This is obtained by enumerating the three entries of r from -5 to 5, forming w, filtering positive mass<=5, support>=3 and gcd=1, and canonicalizing by sorting and sign. For each row, let p be a nonzero pivot of r. The map x -> (r_p x_j-r_j x_p)_{j!=p} has kernel R and gives an exact two-dimensional integer palette.
* dim R=2: choose two independent original basis residuals r,s. The scalar map x -> det(r,s,x) has kernel R. For any two simplex points, the absolute difference of their images is at most 25: expand the determinant multilinearly as at most 25 determinants of three reduced incidence rows e_a-e_b. Each such determinant is 0 or +/-1, by induction expanding a column of at most one nonzero entry, or by linear dependence when every row has both a +1 and -1 and the all-ones vector is in the kernel. Equivalently a nonzero determinant requires an oriented spanning tree on four points. Dividing by the gcd and translating gives a scalar integer palette with minimum 0 and span D<=25. All points remain distinct.

Dimension 3 of R would identify all four colours. This specializes the earlier [short-cycle quotient theorem](short-cycle-palette-quotients-agent9.md), but uses five-edge alternating halves and four colours, not the six-cycle/five-colour catalogue.

## 2. Ten small exact exclusion motifs

Let H(N,M) contain both sides at 0<=i<N, 0<=j<M and every possible honeycomb edge within that rectangle. For each row below, delete exactly the listed edges (d,i,j). The targets are indices from Section 1; S denotes the independent simplex.

| N,M | Deleted edges | Excluded targets |
|---|---|---|
| 4,4 | (0,1,2),(1,2,1),(2,2,2) | S,14,15 |
| 5,5 | (1,1,3),(2,3,1),(1,2,3),(0,1,2) | 0,1,4,5,8,10 |
| 5,5 | (1,1,1),(0,3,3),(2,2,2) | 2 |
| 6,6 | (0,1,1),(2,2,2),(0,4,2),(1,4,3) | 3 |
| 6,6 | (2,1,2),(0,2,1),(1,3,4),(0,3,3) | 9 |
| 6,6 | (2,3,3),(0,4,1),(1,2,2),(0,1,4) | 6 |
| 6,6 | (0,4,4),(1,3,1),(0,1,4),(2,2,2) | 7 |
| 6,6 | (1,1,2),(0,3,1),(1,4,2),(0,4,4),(0,3,3),(0,1,1) | 12 |
| 6,6 | (1,2,2),(0,1,4),(0,4,1),(2,1,2),(0,1,1),(1,4,2) | 13 |
| 7,7 | (1,5,4),(2,3,2),(0,2,5),(2,3,3),(1,1,1),(0,3,1),(0,1,5),(2,1,2),(1,4,2),(0,4,5) | 11 |

Every deleted edge is incident to two bounded hexagons of H(N,M); no two deleted edges share a hexagon. The [standalone C++17 certificate](../sims/verify_generic_four_agent44.cpp) checks these conditions and connectedness. Thus the original bounded hexagonal faces are either unchanged or merged in disjoint pairs into decagons, with the shared edge removed. These boundaries are induced cycles (the only honeycomb chord in a union of two hexagons is the shared edge). They form the bounded-face cycle basis. In particular there are no long-cycle relations outside the k=5 reduction.

For any proposed vector palette Q, an embedding is found or excluded by exact coordinate DFS. Root translation sets one vertex to zero. At each step select an unassigned vertex with an assigned neighbour, and try every one of the four possible coordinates obtained by adding (U) or subtracting (V) a palette value to/from that neighbour. Reject each candidate if it equals any assigned same-side coordinate or if its cross difference to any assigned opposite-side vertex has palette membership inconsistent with the prescribed graph edge. Choosing the minimum remaining domain is only an ordering heuristic; all surviving candidates are recursively tried. Inductively every possible representation, after translation, occurs among these branches, and a complete assignment is exact. Coordinates are integral in the specified quotient because every vertex is reached along an edge path. The code uses integer vectors with no floating point, no search limit, no unproved solver call, and no inferred status from timeout.

The executable checks all 17 assigned targets, with every search exhausted and no embedding. Exact local replay (canonical representatives generated within the checker): 3,479,036 nodes in total. The first 32-vertex motif alone excludes S,14,15, including every four-colour affinely independent representation. Some other targets also fail on several motifs; the certificate uses only the explicitly assigned exclusions.

## 3. Analytic exclusion of all scalar palettes

A stronger counting obstruction than single-side injectivity also improves the scalar patch needed for the five-colour strategy.

For integer r>=1, take U cells satisfying max(|i|,|j|,|i+j|)<=r, and take as V all their potential honeycomb neighbours. Include every edge from U. The U set has u=3r^2+3r+1 vertices, V has v=3(r+1)^2, and m=3u. The first count is a hexagonal triangular-lattice ball; the second follows by adjoining its translates by -v_1 and -v_2 (or summing successive diagonal row lengths). Both can also be enumerated directly. The U two-step graph is the triangular lattice on this ball, so every U vertex is reachable from U(0,0) in at most r two-edge steps inside the patch. The graph is connected. The number of intact hexagons is 3r^2=2u-v+1, the cycle rank, and their planar bounded faces form its cycle basis. Indeed their U triples are (i+1,j),(i,j+1),(i+1,j+1), with -r<=i,j<=r-1 and -r-1<=i+j<=r-2, giving 3r^2. The checker verifies the counts for r=13.

Suppose there is an exact scalar palette of t distinct integers in [0,D]. Translate the common root to zero. Each U coordinate is within [-rD,rD], and every V coordinate, being adjacent to some U, is within [-rD-D,rD]. For each p in the palette, the union of the U-coordinate set A and the shifted V-coordinate set B+p lies in the interval [-rD-D+p,rD+p], of at most L=(2r+1)D+1 integer positions. By injectivity on each side and inclusion-exclusion, |A intersect (B+p)| >= u+v-L. Exact cross membership and distinctness of the palette imply
```
3u = sum_{p in P} |A intersect (B+p)| >= t(u+v-L).
```
This uses the nonedge condition, unlike the earlier one-side volume bound.

For t=4,D<=25,r=13: u=547,v=588,L<=676. The right side is at least 4*(1135-676)=1836>1641=3u. This rules out every scalar palette from Section 1.

For t=5,D<=27,r=12 (the k=3 catalogue of Agent9): u=469,v=507,L<=676. The right side is at least 1500>1407. Hence a 976-vertex patch suffices to exclude all scalar short-cycle quotients, replacing the earlier 6,050-vertex rectangular patch. This independent companion does not exclude any rank>=2 five-palette type.

## 4. Assembly

Start with the radius-13 patch. Translate the ten rectangular motifs so that their i-coordinate intervals are pairwise disjoint, all to its right, with at least two empty columns between consecutive pieces and j=0 along their bottom row. Along j=0 connect the rightmost V of each piece to the leftmost U of the next by a horizontal alternating path of type-1 and type-0 edges across the empty columns. The scalar patch has a rightmost V(r,0); the rectangles have the required U and V boundary vertices. The paths meet the pieces only at their endpoints, and each joins two previously distinct components; all their edges are bridges. Include exactly these edges, not other potential cross-piece edges. Each piece remains induced on its own vertex set. The result is a connected finite honeycomb subgraph with degree three, so s(G)=3, and every bounded-face basis cycle is a hexagon or a decagon.

If epsilon(G)<=4, Section 1 gives an exact common quotient palette. The independent or rank-two possibilities contradict the corresponding small motif, and the scalar possibility contradicts the radius-13 patch. Thus epsilon(G)>=5. All steps are exact; the only computational premise is the explicitly replayable finite coordinate DFS. The current general upper bound gives epsilon(G)<=6. This is a new lower bound on the formally liftable subclass and a useful stress test for five-colour constructions; it does not change the already known unrestricted interval 5<=B(3)<=F(3)<=6.

## 5. Reproduction and limits

From the problem directory:
```
g++ -O3 -std=c++17 sims/verify_generic_four_agent44.cpp -o /tmp/generic-four
/tmp/generic-four
```
The script enumerates the 16 canonical primitive relation rows, validates the removed-edge/face conditions and connectivity, searches each assigned target exactly, checks scalar-patch vertex/face counts and the strict scalar inequality, then prints PASS. A separate discovery implementation using explicit vector coordinates and independent relation representatives agreed; no discovery timeout is used as evidence. Review and priority assessment remain open. The next primary obligation is the unrestricted five-colour exclusion or construction, especially affine rank four and the dependent short-cycle palettes.
