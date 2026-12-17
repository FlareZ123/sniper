# Exact rational finite representation and bounded replacement obstruction

**Status:** Author-level exact-computational partial result; independent review and external novelty check pending. The 22-link existence question remains open.

Let H={0,1,2,3}³, enumerate the 64 points lexicographically (x,y,z), with index 16x+4y+z. For every unordered pair of distinct points choose primitive direction d with first nonzero coordinate positive, and choose a as the first lattice point of H on the oriented line. Then (a,d) is a unique representative of each grid-rich line: all integer points on a primitive integer line differ by integral multiples of d, and the box is convex. Enumerate pairs of these distinct lines (a,d),(b,e). They have a unique intersection iff c=d×e is nonzero and (b−a)·c=0. For a coordinate k with c_k≠0, the intersection is a+d*((b−a)×e)_k/c_k. Reduce its homogeneous integer quadruple (X,Y,Z,D) by the common gcd with D>0. This exhausts I2 without floating arithmetic.

For each p in H, let the signed primitive ray of a rational point q≠p be the primitive integer normalization of (X−p_x D,Y−p_y D,Z−p_z D). Two endpoints other than p enclose p iff their rays are negatives. Endpoints equal to p always contain p. Mark the bit for p on every such ordered endpoint pair. This enumerates the exact mask M(u,v)=H∩[u,v] for all pairs, including degenerate pairs. A nondegenerate line contains at most four grid points (choose a nonconstant coordinate), and a degenerate link contains at most one. Counts: 13,307² ordered pairs, including diagonal, have mask-size histogram (174232113,2679616,145592,11984,6944). Subtract diagonal (13243,64,0,0,0) and divide by two to obtain the distinct unordered census in the dossier.

## Bounded replacement decision theorem

For a fixed polygonal chain v_0,...,v_m, remove its consecutive segments v_s v_{s+1},...,v_{e-1}v_e. Let U=H minus the union of masks of all unchanged segments. A replacement with k links must cover U, begin at v_s if s>0 (otherwise start anywhere in I2), and end at v_e if e<m (otherwise end anywhere). Work with masks restricted to U.

For each direction, initialize a reachable family of masks at each vertex: {empty} at the prescribed endpoint or {empty} universally when the endpoint is free. At each step propagate A at u to A∪M(u,w)∩U at w for every nonempty target edge. A transition covering no additional target points can be represented by carrying A universally: from u, a straight link to every w in I2 exists, and covers at least A cumulatively. A universally stored A is thus a sound lower bound on coverage realizable at every vertex; no absent edge is being introduced. The same representation also covers all zero-target transitions. Degenerate steps only relax exact length to at most k; they can be deleted if a full witness is found.

At each vertex discard any subset of another stored mask (including universal supersets), because all future extension sets depend only on the current vertex, and union preserves inclusion. If the required final half-path coverage is at least r, discard masks after j of h steps having size below r−4(h−j); each remaining link adds at most 4. These operations preserve all relevant feasible coverage by dominance, while every retained mask remains contained in actual reachable coverage.

Split k=l+r' with l=floor(k/2). Enumerate from left l steps, with required terminal size max(0,|U|−4r'); enumerate from right r' steps with required terminal size max(0,|U|−4l). A replacement exists iff some retained pair of masks at the same meeting vertex has union U. Necessity follows by the actual split walk and dominance, sufficiency by concatenating its realizing half-walks, reversing the right half. The algorithm therefore considers every possible rational vertex, including one-point or zero-point connector segments; it is not restricted to the 1,492 supporting lines. All operations are integer exact.

## Coordinates and reproducibility

Published witness (Ripà's 20 October 2022 MO comment), 24 vertices:
```
(3,3,1) (1,3,1) (-2,0,1) (4,0,1) (3,0,3) (3,3,3) (0,0,0) (3,0,0)
(0,3,3) (0,0,3) (3,3,0) (-1,3,0) (2,3,3) (2,-1,3) (-1,2,0) (4,2,0)
(1,-1,3) (1,4,3) (4,1,0) (-1,1,0) (3,3,2) (3,-2,2) (0,7,2) (0,0,2)
```
New 22-link near-witness (23 vertices):
```
(4,3,1) (1,3,1) (-2,0,1) (3,0,1) (3,0,3) (3,3,3) (0,0,0) (3,0,0)
(0,3,3) (0,0,3) (3,3,0) (-1,3,0) (2,3,3) (2,-1,3) (-1,2,0) (4,2,0)
(1,-1,3) (1,4,3) (4,1,0) (-1,1,0) (3,3,2) (0,-3,2) (0,5,2)
```
The latter covers exactly 62 points; the omitted indices are 54 and 58. The implementation checks membership of every vertex in I2 and computes exact masks.

The local reference execution completed all 89 shortening instances for k=2,...,6 (remove k+1 links, insert k) and all 95 repair instances for k=2,...,6 (replace k links by k), with no feasible replacement. A replacement touching the first/last segment may relocate the corresponding endpoint. The published C++ replay also checks k=1, positive controls using unmodified witness blocks, and direct rational cross/dot membership spot checks. The code allocates about 1.42 GB for the full mask matrix; build with g++ -O3 -std=c++17 and run with argument 6. The CI snapshot is [a6a420f](https://github.com/FlareZ123/sniper/commit/a6a420f65194ec8b5542d7d7ade8d971382c8153). The earlier heuristic search was not exhaustive and is not used as a certificate.

A local shortening obstruction is not an exclusion of every 22-link chain. In particular, changing several separated blocks simultaneously or altering most of the original chain remains possible.
