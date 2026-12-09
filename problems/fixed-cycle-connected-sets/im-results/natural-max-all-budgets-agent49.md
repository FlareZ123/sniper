# Natural-order unrestricted maximum: all d >= 4

Author: Agent 49. December 4, 2026. Author-checked proof and finite certificate; independent review and literature priority remain pending.

## Theorem

Let d >= 4 be the prescribed number of simple cycles, n >= 2d+1, and G a connected simple graph on n vertices. Write d as the greedy triangular decomposition: while the current remainder D >= 6, take the largest t >= 3 with t(t+1)/2 <= D and subtract this triangular number; finish with arbitrary triangular summands 1 and 3 of total equal to the final remainder. Let f(d) be the sum of rewards 2^t-1 for the chosen t's. Then

    max N(G) = 2^(n-1) + n-1 + f(d).

Every maximizing graph is a cone whose residual graph is a disjoint union of stars with the indicated greedy triangular costs and isolated vertices. Conversely all these graphs are maximizing. This extends the theorem in [eventual maximum](eventual-maximum-agent49.md) to the entire natural range. It combines the [certificate for d=4..10](natural-max-through-ten-agent49.md), the following analytic proof for d>=13, and the final finite certificate for d=11,12.

## 1. Stronger neighborhood packing

Use the one-cut lemma of the eventual maximum proof: a maximizer is a bouquet of 2-connected or edge blocks with shared root v, or a single 2-connected block with an arbitrary root. The explicit friendship graph with d triangles and n-2d-1 leaves gives N>2^(n-1).

No such maximizer on n>=10 vertices can have five degree-two vertices with pairwise disjoint closed neighborhoods and a sixth distinct degree-two vertex. Under independent fair vertex inclusion let E_i be the event that the i-th center is selected but both its neighbors are absent. The first five events are independent with probability 1/8. Conditional on E_6 the first five events remain independent, because their supports are disjoint and conditioning fixes three bits. An event conflicting with the fixed bits is impossible. In the nonconflicting events only the two fixed absent neighbors can increase their conditional probabilities. If both affect one event, its probability is 1/2 and the other four are at most 1/8; if they affect separate events, those two are at most 1/4 and the other three at most 1/8. Consequently

    P(no E_1,...,E_6) <= (7/8)^5 - (1/16)(7/8)^4 < 0.477.

A connected selected set of size >=2 avoids all six events. Adding at most n singleton sets gives N < 2^(n-1) for n>=10 (n/2^n <= 10/1024). Contradiction.

## 2. Block order bound for rank c >= 4

In a cyclic block mark all branch vertices and the root; let b be the number of marks and epsilon be 1 if the root has degree two in this block and 0 otherwise. Its cycle-space rank c gives b <= 2c-2+epsilon. Suppressing unmarked degree-two vertices produces a bridgeless multigraph K with E=b+c-1 edges. Each edge represents a chain of l internal vertices. The [chain pattern bounds](natural-order-maximum-agent49.md) give l<=4, at most one length-four chain, and at most two length-three chains if a length-four chain exists. Denote the number of length >=3 chains by p, the number of length-four chains by w, and the number of length-two chains by z. Put L=z+p.

If there are at most five internal vertices, r=|V(B)|-1 <= b+4 already satisfies the claimed bound below. Otherwise every packing of disjoint neighborhoods has size <=4 by Section 1. Each long chain supplies an entirely internal closed neighborhood. Each length-two chain assigned a distinct incident mark supplies another disjoint neighborhood. As in the [earlier packing proof](degree-two-packing-maximum-agent49.md), let H be the subgraph of length-two edges of K, let c_H be its cycle rank, and let k be the number of cyclic components. A maximum assignment has M=z-c_H+k edges, and M is at least the number V_c of vertices in its cyclic components. Hence M+p<=4, L<=4+c_H-k, V_c<=4-p, and p+w<=4.

If H has cyclic components but no single cyclic component covers all vertices of K, contract those components and delete their H-edges. The contracted graph is connected, rank c-c_H; its contracted vertices have degree >=2 by bridgelessness and other vertices have degree >=3 except possibly the marked degree-two root. Thus 2(c-c_H)-2 >= b-V_c-epsilon >= b-4+p-epsilon, giving

    L <= c+2-ceil((b-4+p-epsilon)/2).
    r <= b-1+E+L+p+w
      <= 2b+2c+p+w-ceil((b-4+p-epsilon)/2).

The right side increases with b, so substitute b=2c-2+epsilon. The expression p+w-ceil((2c-6+p)/2) is at most 5-c, using p<=4 when w=0 and p<=3 when w=1. Hence r<=5c+1+2epsilon.

If H is acyclic then L<=4, and r<=2b+c+6<=5c+2+2epsilon. Equality would require b maximal, all edges positive, L=4, and p+w=4. When p=4,w=0,z=0 a length-one chain supplies a fifth disjoint neighborhood. When p=3,w=1,z=1, take three internal neighborhoods and assign the length-two chain to mark x. Every length-one chain would have to meet x to prevent a fifth. There are E-4>=3c-7 such chains, whereas degree(x)<=c+1 (deleting any vertex from a 2-connected graph leaves a connected graph) and at least one incident length-two chain, so at most c length-one chains can meet x. For c>=4, 3c-7>c. Both cases contradict Section 1. The bound improves by one.

Finally if a single cyclic component of H covers K, then b<=4-p and L<=c+3; substitution gives r<=2c+9<=5c+1 for c>=4.

Thus for c>=4,

    r <= 5c+1+2epsilon.                    (1)

For c<=3 retain the earlier r<=5c+3+2epsilon.

## 3. Exclude every nonuniversal block except two finite budgets

Put R=n-1. Let B be a block with nonuniversal root and write r=|B|-1, s=R-r, a=N_v(B), delta=2^r-a>=1. The rooted bouquet product gives

    N(G) <= 2^R - delta*2^s + (2^r-1) + sum_other (2^r_i-1)
         <= 2^R - delta*2^s + 2^r+2^s-2.       (2)

If r<s and at least two other blocks exist, the sum is <=2^(s-1), so N<2^R. If r<=s and delta>=2, (2) also contradicts N>2^R. When delta=1 there is exactly one nonneighbor u of v, and all other vertices must be adjacent to u (otherwise a second missing rooted triple exists). Thus B contains K_(2,r-1), rank >=r-2. If r=s, r>=d; the ear bound c(c+1)/2<=d rules out c>=d-2 for d>=11. If r<s and there is exactly one other block, either its root is nonuniversal, in which case switch to it, or it is universal and has s<=c'+1 (also for an edge, c'=0). Then R<2(c'+1), impossible because c'(c'+1)/2<=d and R>=2d, d>=11.

It remains r>s. Then r>=d+1>=3c for d>=11: for c<=4 this is immediate, and for c>=5 use d>=c(c+1)/2. If the root is a branch vertex, at least r-2c+3 vertices are unmarked degree-two vertices, and at most c+1 are its neighbors. Hence at least two degree-two nonneighbors exist. Each is isolated in 2^(r-3) rooted subsets, and their two forbidden families differ (their root-center pairs distinguish them). Therefore delta>=2^(r-3)+1. If s>=3, (2) gives N<2^R, so s<=2.

If the root has degree two in B, isolation of the root gives delta>=2^(r-2)-1. As r>=d+1>c+2, not every nonneighbor u can be adjacent to both root-neighbors (otherwise the K_(2,r-1) rank bound applies). Choose u and a root-neighbor w not adjacent to u. Selecting v,u,w and excluding every neighbor of u yields >=2^(r-2-degree(u))>=2 missing rooted subsets outside the root-isolation family. Thus delta>=2^(r-2)+1, and s>=2 in (2) is impossible. Hence s<=1.

For c<=3 these inequalities and the old order bound give R<=21<2d. For c>=4, (1) gives R<=5c+3 for branch root and R<=5c+4 for degree-two root. For c>=5 the lower bound R>=2d>=c(c+1) contradicts both. For c=4, R<=24, hence d<=12. This proves analytically that every maximizer for d>=13 has a universal root.

## 4. Exact finite check of d=11,12

Only rank-four blocks remain, with r<=21+2epsilon, s<=2-epsilon, r+s>=2d. The other blocks are leaves, or (only s=2) one triangle. Thus the offending block has q=d cycles or q=d-1 when s=2. There are exactly 14 loopless 2-connected multigraph kernels of rank four with q<=12, as enumerated by [enum_max_kernels.py](../sims/enum_max_kernels.py). The enumeration uses sorted degree sequences with sum 2(b+3), nonnegative integer symmetric off-diagonal entries with these row sums, biconnectivity, and degree-preserving canonicalization. Cycle counts include pairs of parallel edges and multiplicity-weighted cycles on >=3 marks.

For each kernel mark either a branch vertex or a new degree-two root on one representative of each parallel class. Enumerate internal lengths 0..4, sorted in each parallel class, with at most one zero in that class for simplicity, and the chain-profile limits from Section 2 (p<=4, w<=1, at most two length-three chains with w=1). This is a superset of every remaining possible block, since r>=20 and b<=7 entail more than five unmarked degree-two vertices.

For fixed r,q and each feasible d,s, calculate the upper bounds a0>=N_v(B) and b0>=N(B-v) by ignoring connectivity of the selected marks, using the prefix/suffix formula from the low-budget certificate. Since f(11)=16 and f(12)=17, the strict sufficient inequality is

    (2^r-a0)*2^s + r+s+d+5 > b0 + 2^s-1.

This implies N(G) is strictly below the explicit greedy cone, even bounding every other block contribution trivially. All 4,039,326 relevant assignments pass the inequality directly, among 33,838,712 enumerated assignments. No exact connectedness DP fallback was needed and no exceptions remain.

Reproduce with:
```sh
cd problems/fixed-cycle-connected-sets/sims
g++ -O3 -std=c++17 check_gap_max.cpp -o /tmp/check_gap_max
python3 enum_max_kernels.py 12 | /tmp/check_gap_max
```
The checker asserts the counts and zero failures (nonzero exit otherwise). The d=4..10 certificate covers the rest. The cone optimization and equality characterization are exactly those of the eventual maximum proof. The statement covers n>=2d+1 only; small-order extrema and priority of the general source question remain separate obligations.
