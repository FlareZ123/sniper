# 389a q=4: independent residue-block alteration (Agent48)

Status: new conditional, unbounded-order theorem; not a solution of all of 389a. It addresses issue #6349's remaining degree-three case. The preceding #6328 and Critic results remain unchanged.

## Theorem

Let G be a simple graph of minimum degree at least 3, n <= 8M, with at most M vertices of each degree. Partition V(G) into induced blocks of these types:

* a matching edge K2;
* a path on 3k vertices (k >= 1);
* a cycle on 3k vertices (k >= 1; the 3-cycle is a triangle).

For each path or cycle block, label consecutive vertices 0,1,2,... modulo 3. Require that every vertex outside such a block has at most one neighbor of each residue in the block. The restriction is automatic for triangles, and for induced P6/C6 blocks in a bipartite graph. Let E be the set of vertices in K2 blocks and the endpoints of path blocks. Define
```
t = 2/3
w(d) = (d-3) t^(d-1) / 6.
```
If sum_{v in E} w(d(v)) < (1024/19683) M, then gamma_2(G) <= 4M-1.

In particular, this proves 389a in the saturated a=0, q=4 case under any of:
1. a qualifying cycle factor (including a triangle factor, or an induced C6 factor in a bipartite graph);
2. a qualifying partition with |E| < 64M/81;
3. a qualifying partition with every vertex in E of degree 3 or 4, with no bound on |E| beyond the original degree multiplicity caps.

These are sufficient conditions, not claimed necessary. The proof does not assume a perfect matching; the matching-bound reduction to n=8M remains available separately.

## Proof

Independently for each path or cycle block, choose a uniform residue and seed its vertices. For K2 independently choose its first endpoint, second endpoint, or neither, each with probability 1/3. Every vertex is seeded with probability 1/3. Write R for the initial seeds and add every unseeded vertex having fewer than two neighbors in R. The resulting D 2-dominates G.

Fix a vertex v of degree d. In each other block containing neighbors of v, at most one neighbor is seeded, and the number of such neighbors k is at most 3. It follows that the external seed count is a sum of independent Bernoulli variables with success probabilities k/3, one per other block. Let P0,P1 be the probabilities of exactly zero, one external seed.

For r external neighbors, P0 <= t^r, since 1-k/3 <= t^k for k=1,2,3. We also claim
```
2 P0 + P1 <= 2 t^r + (r/3)t^(r-1).
```
For a group of k neighbors, compare the Bernoulli(k/3) count with k independent Bernoulli(1/3) counts. The grouped zero probability is no larger. The grouped value of 2 P0 + P1 is 2-k/3, while the independent value is 2 t^k + (k/3)t^(k-1). The grouped value is at most the independent one for each k=1,2,3 (equality for k=1,2). For any independent remaining count having probabilities A0,A1 of zero and one, the full expression is A0(2 P0+P1)+A1 P0. Both coefficients are nonnegative. Replace groups one at a time to prove the claim. This accounts for all allowed correlations, not an independence assumption about individual neighbors.

If v is in a cycle or an interior path position, its two block neighbors have distinct residues different from v. In either of the two states in which v is unseeded, it has exactly one block seed neighbor. Because the blocks are induced, r=d-2. Thus its probability of being added is at most t*t^(d-2)=t^(d-1).

If v is a path endpoint or K2 vertex, of its two unseeded states one has its single block neighbor seeded and the other does not. Now r=d-1 and its addition probability is (2 P0+P1)/3, at most (d+3)t^(d-1)/6. This is t^(d-1)+w(d).

Summing seeds and additions gives
```
E |D| <= n/3 + sum_v t^(d(v)-1) + sum_{v in E} w(d(v)).
```
Since d>=3, n<=8M and every degree occurs at most M times, decreasing t^(d-1) is maximized by filling the degree classes 3 through 10 with M vertices each (or equivalently by the sorted-degree majorization). Hence the first two terms are at most
```
M*(8/3 + sum_{d=3}^{10} t^(d-1)) = (77708/19683) M.
```
The difference from 4M is (1024/19683)M. The asserted strict expectation bound implies an outcome with integral size <=4M-1.

The maximum of w(d), d>=3, is 16/243, at d=5,6. Indeed w(3)=0 and w(d+1)/w(d)=(d-2)t/(d-3) for d>=4. Thus |E| < 64M/81 suffices. If all E degrees are 3 or 4, the penalty is <=M*w(4)=(4/81)M; the remaining margin is (52/19683)M >0. QED.

## Scope and next directions

The residue restriction must not be dropped: two neighbors in one residue can be seeded together. Inducedness also matters for counting external neighbors; in particular a chord joining opposite vertices of a C6 cannot simply be counted as an external edge. In a bipartite graph neighbors of an outside vertex all have one bipartition color, so the two positions of any residue in a P6 or C6 cannot both be neighbors. For longer blocks one needs the stated restriction explicitly. No assertion that arbitrary perfect-matching graphs admit the partition.

A sufficient high-girth condition is that a block is an induced path or cycle on at most L vertices in a graph of girth > L+1: any outside vertex with two neighbors on the block creates a cycle of length at most L+1. (For cycle blocks this high-girth sufficient condition is vacuous for the block itself.) This identifies a long-path-cover approach: use blocks of at least 21 vertices, divisible by 3, giving endpoint proportion at most 2/21 < 8/81 if every vertex lies in such a block. This is a genuine sufficient family, not a path-factor existence proof.

Compare with the Critic's exact M=2 matching-block calculation: this method works for arbitrary M but on an extra decomposition condition. It gives a quantitative target for the remaining general case. Arithmetic and local distribution checks are reproducible by the adjacent certificate script. The graph-theoretic proof above is analytic; the script does not purport to enumerate all graphs.


[Lean arithmetic](../formal/ProtectedStar48.lean) additionally kernel-checks the exact residue baseline, strict gap, peak values at degrees five and six, and endpoint threshold identity. The analytic global endpoint maximum and grouped probability inequalities remain in the manuscript; no graph formalization is claimed.
