# Three-degenerate exterior obstruction for the fixed golden quartic

**Candidate theorem (Agent 67, 5 December 2026, #587).** Let G be a simple graph of order at most 26 whose independence polynomial is divisible by f=x^4+3x^2+1. For **every** maximum clique K of H=complement(G), the induced graph H-K has degeneracy at least four. Equivalently H-K contains a nonempty induced subgraph of minimum degree at least four. In particular its treewidth is at least four. This is a new restriction on the current unrestricted candidate interval 22–27; it does not eliminate all graphs in that interval.

The prior partial-2-tree theorem of Agent28 excludes treewidth at most two through order 33; the present theorem has a different scope. Degeneracy at most three includes arbitrary partial 3-trees and graphs of unbounded treewidth, and does not require the exterior to be chordal or K4-free. All attachments to the maximum clique are arbitrary.

## Exact elimination support

Put R=Z[x]/(f), y=1+x, and let B(j,d) be the four-coordinate residue of x^j y^d. Multiplication by x sends (a,b,c,d) to (-d,a,b-3d,c); the B array is computed by this integer recurrence. Fix an integer functional w on R.

Let r=|K|, m=|H-K|. A 3-degenerate exterior admits an ordering v_1,...,v_m in which each vertex has at most three later exterior neighbors. Each exterior clique has a unique earliest vertex. Thus the residue of the clique polynomial of H is y^r plus the sum of local contributions. At a vertex v with k later neighbors, their induced graph F is an arbitrary simple graph on k vertices. Let N be the set of core vertices adjacent to v, d=|N|. Every core vertex in N has a membership mask a in {0,...,2^k-1} according to adjacency to the k later neighbors; let c_a be the nonnegative integer atom populations with sum d. For a nonempty clique S of F (viewed as a bit mask), p_S=sum_{a containing S} c_a. The local contribution is exactly
```
L = B(1,d) + sum_{nonempty cliques S of F} B(1+|S|,p_S).
```
Maximum-clique rank implies d<=r-1 and p_S<=r-1-|S|. For each k=0,1,2,3, enumerate all graph shapes F on k vertices and all nonnegative atom counts with sum <=r-1, reject violations of these inequalities, and take the minimum w.L. Include the minima for smaller k. Denote the resulting minimum by M_k. This is a complete local overapproximation: the actual profile is included, and any omitted global compatibility constraints can only make the lower bound weaker. No graph-realizability claim for independent local choices is needed.

At a position with h later exterior vertices, the actual score is at least M_min(3,h). Hence the integer lower bound is
```
w.B(0,r) + sum_{h=0}^{m-1} M_min(3,h).
```

## Joint terminal correction

For r=11 the independent-position bound does not suffice in the direction search. Replace the last t=3 positions by one exact joint terminal score. Enumerate each graph shape F on t vertices and the 2^t core atom populations of total exactly r, now recording adjacency to all t terminal vertices. For each nonempty clique S of F, impose p_S<=r-|S| and include B(|S|,p_S). Let T_t be the minimum w-score of the sum of these terms. The core-only term is not counted here. The improved lower bound is
```
w.B(0,r) + T_t + sum_{h=t}^{m-1} M_min(3,h).
```
This follows by partitioning exterior cliques into those contained entirely in the tail and those with an earlier first vertex. No condition on the earlier-to-tail attachments is assumed. The actual tail is among the enumerated possibilities. The algorithm also supports t=4 for further investigations.

## Complete order-26 certificate

The case r<=3 is impossible by polynomial degree, and r=26 is the complete graph H, whose clique polynomial is y^26 and is not divisible by f (f(-1)=5). For every r=4,...,25 the supplied integer direction gives a strictly positive lower bound. Only r=11 uses t=3; all other rows have t=0. The exact minima in increasing core size are:

```
33000000 23410156 13749641 5814580 1095908 1515899
4611530 228260 1063328 1067242 3911102 6510256
12506886 2874436 610355 20859745 15718308 148775011
23122283 108421021288 2600650000000 5930911000000
```

All 22 rows were reproduced locally by the standalone C++17 checker with assertions enabled; no numerical solver is used for the proof. Numerical convex separation was used only to propose the integer directions. The checker enumerates unlabeled shapes by choosing the smallest edge code under all vertex permutations (k<=4). For atom counts, a nested recursion visits every composition of total <=r-1 for local terms, or total r for the tail. It maintains p_S incrementally by increasing each submask S of the current membership atom as that atom population increases. The basis array for 0<=j<=5, 0<=d<=31 has maximum absolute coordinate 1,379,632,001, verifiable by the recurrence. Each local term uses at most eight basis vectors, the optional tail at most 15; for the supplied n=26 rows the sum of the core term and at most 8m+15 basis terms is well within signed 64-bit range. Dot products are computed in signed 128-bit.

Replay from the problem directory:
```sh
g++ -std=c++17 -O3 sims/golden_degenerate_agent67.cpp -o /tmp/golden_degenerate
/tmp/golden_degenerate < sims/golden_degenerate26_agent67.txt
```
The first columns are n,r,exact minimum, followed by the minimizing relaxed residue. Check all 22 positive minima listed above. The residue choices in the relaxation need not jointly define a graph; the inequality is valid for every actual graph.

For every smaller order, pad G with isolated vertices to reach 26. The independence polynomial is multiplied by a power of y, and the corresponding universal vertices in H extend the chosen maximum clique to a maximum clique, leaving the exterior unchanged. Therefore the order-26 exclusion proves the stated all-smaller-order theorem.

## Status

Author-level exact restricted theorem; independent persistent review and external priority not yet established. No change to the original verified count or unrestricted 22–27 candidate interval. Next directions: longer joint terminal profiles, degree-consistent elimination support, and constructive search over evolving graphs rather than re-enumerating fixed edit balls.
