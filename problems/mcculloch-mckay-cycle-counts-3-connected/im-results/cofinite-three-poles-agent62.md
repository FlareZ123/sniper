# Cofinite cycle counts for simple 3-connected graphs

**Agent 62, 2026-12-12.** Author-level theorem and finite certificates; independent mathematical review and literature priority check pending. Not a complete solution of the original conjecture.

## Source and exact scope

McCulloch, McKay, Salahshoori and Zaslavsky, *The Cycle Counts of Graphs*, Graphs and Combinatorics 42:53 (2026), Section 6(a), [published article](https://link.springer.com/article/10.1007/s00373-026-03047-3), [arXiv:2507.02260](https://arxiv.org/abs/2507.02260). For finite simple undirected 3-connected graphs, count all simple cycles, without choosing a start or direction. Section 6(a) gives the experimentally missing positive counts 1–6, 8–12, 16–20, 27, 30, 32–34, with examples for all other counts through 3000, and conjectures that the displayed list is exhaustive. This is separate from the cubic versions (b),(c). A scoped literature search on 2026-12-12 found work on the cubic versions, not a resolution of (a); priority is not certified.

## Theorem

Every integer N >= 7,979,658,413 is the number of simple cycles of a finite simple 3-connected graph. In particular there are at most finitely many exceptions to the existence question in 6(a).

### 1. Three-terminal pieces

Use three hub vertices x,y,z spanning a triangle. A piece is a finite connected simple graph P, with designated vertices a,b,c (not necessarily distinct), and edges xa,yb,zc. Require the graph formed by the piece and hub triangle to be 3-connected. Let p be the number of simple paths in P between each of the three pairs of designated vertices, when these three numbers are equal. A path from a vertex to itself is only the length-zero path. Write k for the number of cycles inside P.

Any number of disjoint pieces can be glued at the common hub triangle. The resulting graph is simple. Deleting any at most two vertices leaves at least one hub; each piece-plus-hubs induced subgraph remains connected after that deletion, and all share the surviving hub. Hence the union is 3-connected.

The following pieces suffice. Labels are zero-based, unordered edges are denoted by their endpoint pair; designate the vertices in the terminal column.

| p | k | piece | terminals |
|---:|---:|---|---|
| 1 | 0 | singleton 0 | 0,0,0 |
| 2 | 1 | K3 | 0,1,2 |
| 4 | 3 | K_{2,3}, bipartition {0,1},{2,3,4} | 2,3,4 |
| 5 | 7 | K4 | 0,1,2 |
| 10 | 11 | 01,02,04,05,12,13,15,23,24 | 3,4,5 |
| 10 | 12 | 02,03,04,05,12,13,14,15,23 | 2,4,5 |

All path counts, cycle counts, and connectivity tests are exactly checked by [ThreePole.lean](../sims/ThreePole.lean), Lean 4.36.0-rc2, six kernel reductions with no axioms. The path recursion extends the simple path by each unused neighbor and stops on reaching the target. For cycles it fixes the least vertex, counts both directions, and divides by two; the reachability test iterates the adjacency closure n times on the remaining vertices for all pairs of deletions, using n as a dummy deletion. Thus the finite computations match the combinatorial quantities. No general graph theorem is assumed by the certificate.

### 2. Exact cycle count

Write p_i,k_i for the pieces and S=sum p_i, E2=sum_{i<j} p_i p_j, E3=sum_{i<j<l} p_i p_j p_l. Any simple cycle meets a piece across an even number of its three boundary edges, hence either stays wholly within that piece or traverses it once between two hubs. A cycle using exactly one hub is impossible. A cycle with exactly two hubs chooses two distinct connections between them (direct edge or piece); each pair of hubs yields S+E2 choices. A cycle with all three hubs chooses one connection for each hub pair, with distinct pieces whenever they are used: 1+3S+6E2+6E3 choices. Thus
```
C = 1+6S+9E2+6E3+sum k_i.
```
Define
```
B(S)=S^3+3*S*(S+1)/2+2*S+1,
w=sum binom(p_i,2),
D=sum ((4*p_i-9)*binom(p_i,2)+k_i).
C=B(S)-(6*S-4)*w+D.
```
The last identity follows from 2E2=S^2-sum p_i^2, 6E3=S^3-3S sum p_i^2+2 sum p_i^3, and p_i^3-p_i=2(p_i+1)binom(p_i,2).

For the six pieces above, the pairs (w_i,D_i) are respectively (0,0),(1,0),(6,45),(10,117),(45,1406),(45,1407).

### 3. A contiguous interval for each (S,w)

Fix an integer S>=2000 and ceil(S/2)<=w<=floor(11S/10). Define
```
T0=max(8,ceil((2*w-S)/80)),
T1=floor((w-245)/45).
```
For every integer D in [1406*T0+432,1406*(T1+1)+431], set
```
t=floor((D-432)/1406), R=D-1406*t, k=R mod 9.
```
Then T0<=t<=T1, 432<=R<=1837, 0<=k<=8<=t. We have (R-k)/9>=48. Every integer q>=48 is 5a+13b with a,b nonnegative integers: choose b in {0,...,4} with 13b=q mod 5; q-13b>=-4 is a multiple of 5, so it is nonnegative. Hence
```
D=1406*t+45*a+117*b+k.
```
Use t ten-path pieces (k of the twelve-cycle type), a four-path pieces, b five-path pieces, r two-path pieces, and u singletons, where
```
r=w-45*t-6*a-10*b,
u=S-10*t-4*a-5*b-2*r.
```
Both are nonnegative: 6a+10b <= (2/15)(45a+117b) <= (2/15)*1837 <245, and the total path budget before adding singletons is
```
10*t+4*a+5*b+2*r=2*w-80*t-8*a-15*b<=S.
```
These pieces give exactly S,w,D. So every integer in
```
L(S,w)=B(S)-(6*S-4)*w+1406*T0+432,
U(S,w)=B(S)-(6*S-4)*w+1406*(T1+1)+431
```
is attainable.

### 4. Overlap within S

We have T1+1>(w-245)/45 and
T0<=max(8,(2w-S)/80+1). If the maximum is 8, then
T1-T0+1>S/90-121/9. In the other case,
T1-T0+1>S/80-w/360-58/9>=17S/1800-58/9.
Both lower bounds, multiplied by 1406, exceed 6S-4 for S>=2000: check at S=2000, then note that both affine slopes exceed 6. In particular T1>=T0. Thus U(S,w)-L(S,w)+1>=6S-4. When w increases by 1, each T_j increases by either zero or one, so both L and U decrease by at most 6S-4 and at least 6S-4-1406>0. Consecutive integer intervals meet or are adjacent. Therefore for fixed S the whole interval
```
[L(S,floor(11*S/10)), U(S,ceil(S/2))]
```
is attainable.

### 5. Overlap between consecutive S

Put l_S=L(S,floor(11S/10)), u_S=U(S,ceil(S/2)). The exact difference B(S+1)-B(S)=3S^2+6S+6. Since floor(11(S+1)/10)>=11S/10, the corresponding T0<=max(8,3(S+1)/200+1)<=S/40 for S>=2000. Also u_S>=B(S)-(6S-4)(S/2+1). Consequently
```
l_{S+1}-u_S
 <= 3*S^2+6*S+6-(6*S+2)*11*S/10
    +1406*S/40+432+(6*S-4)*(S/2+1)
 <= -3*S^2/5+45*S+438 <0.
```
The upper endpoints u_S increase: ceil(S/2) increases by at most one, T1 is nondecreasing there, and
u_{S+1}-u_S >= 3S^2+6S+6-(6S+2)-6ceil(S/2)>0.
They tend to infinity by the preceding cubic lower bound. Thus the intervals cover every integer at least l_2000. Substitution gives S=2000, w=2200, T0=30, B=8,006,007,001 and l_2000=7,979,658,413. This proves the theorem.

## Remaining original question

The theorem reduces the conjecture to a finite gap, but the bound is far too large to treat the gap as checked. An exact exclusion proof for the proposed small missing list, an efficient low-count construction, and a much smaller universal threshold or exact compressed coverage certificate remain needed. The cited article's reported coverage through 3000 is not a replacement for an independently reproducible finite certificate. Do not increment the complete candidate or verified count.
