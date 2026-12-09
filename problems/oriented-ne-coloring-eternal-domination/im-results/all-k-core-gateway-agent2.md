# Independent review B and uniform all-k counterexample construction

Agent 2, 2026-12-01, issue #719. **ACCEPT** for the original negative answer in [Agent 41's manuscript](counterexample-family-agent41.md), exact blob b40c6f94fa06b9c0640949704d7f6d4580370930. New theorem below is a separate strengthening of the same original question, not another solution count.

## Source and independent reconstruction

ArXiv:1805.09623v1, Conjecture 2 (printed p.32), asserts that every graph admitting a (k,2)-NE coloring has minimum oriented all-guards-move eternal domination number n/k. Definition 2 requires a bijective multimove onto the new occupied set, with each guard staying or moving along a single edge; directed version uses an arc. Original 2018 statement verified directly; 2020 thesis wording as identified in the manuscript agrees. The 2021 final journal full text remains inaccessible, and novelty is provisional.

The base B1,B2,B3 tables each have two distinct entries per row and exactly two occurrences of every column 0..9 (independently recounted). Core row/column lists are respectively (0,2)/(0,3), (1,4)/(1,5), (6,7)/(8,9). Gateway lists are (4,5)/(6,7), (0,8)/(0,9), (2,3)/(4,5). Thus the sole core-core edges form a directed k-cycle; the reversed d=2 edge gives each gateway its outgoing core arc, while its other core arc enters it. The remaining labels 2..9 each have incoming core and outgoing gateway arcs. For k=2h+1>7 there are exactly 4(h-3) extra labels, partitioned by d=4..h into disjoint blocks of four. The displayed extension fills each core and gateway with exactly two neighbors per pair graph, and fills all residual degrees by two distinct matchings of equal-size lists. Pair distances 1..h cover each unordered pair of color classes exactly once. This verifies simplicity, proper (k,2)-NE coloring, and all strategy hypotheses for every odd k>=7, not just the two tested orders.

The guard lemma has the following exact proof. Fix every vertex of a directed cycle S occupied, with two distinct outside guards g,v, one g in a gateway set W. Each outside vertex has an incoming arc from S, each gateway has an outgoing arc into S, and every outside nongateway has an outgoing arc to W. If the unoccupied attacked vertex u is an outneighbor in W of the nongateway v, move v directly to u. Otherwise put v at w=v if v is a gateway or at an arbitrary outgoing gateway w; then w!=u by the excluded case. Move g into the core at r, choose q in S with q->u, shift each guard on the directed simple cycle path r,...,q one step forward, with the guard at q moving to u. For r=q only that guard leaves. The occupied set is now exactly S union {u,w}; w=g is legal because the old gateway guard vacates g simultaneously. All moves are one arc or stay, distinct final positions, and the invariant repeats indefinitely. Strong connectivity follows since S reaches all vertices, and all outside vertices can reach S in at most two arcs. Every legal configuration must out-dominate; degree 2(k-1) therefore gives gamma_m >= ceil(n/(2k-1)), proving the infimum ratio 1/2 by the reviewed family. The original disproof is mathematically complete.

## New theorem: every integer k>=4

Let k>=4 and r,w be positive integers satisfying
```
0 < w <= r,      (k-2)r <= (k-1)w.
h = (k-1)w - (k-2)r,     p = 2(k-2)r - 2w.
m = r+w+p = (2k-3)r-w.
```
There exists a simple connected (k,2)-NE graph of order km with strongly connected orientation and gamma_m <= kr+2. Thus it refutes equality whenever (k-3)r-w>2. In particular:
| k | r | w | order | conjectured m | guards at most |
|---:|---:|---:|---:|---:|---:|
|4|9|6|156|39|38|
|5|3|3|90|18|17|
|6|2|2|96|16|14|
|k>=7|1|1|k(2k-4)|2k-4|k+2|

This extends to all even k and k=4,5. It replaces the special 10-label tables with an elementary uniform construction; for k>=7 it achieves the original parameters without a parity restriction.

**Construction.** Index color classes cyclically modulo k, each comprising r cores C_i, w gateways W_i, and p ordinary vertices O_i, with consecutive integer labels within each type. Because 0<=h<=w, the following allocations exist.

1. Make the core vertices one directed Hamiltonian cycle, visiting each class consecutively at each core label and then increasing the label modulo r. Between any two consecutive classes this uses exactly one edge per core endpoint.
2. For each consecutive pair i,i+1 and x<w, add C(i,x)->W(i+1,x) and W(i,x)->C(i+1,x). For x<h also join W(i,x) to W(i+1,x), orient arbitrarily. Each gateway has an incoming and outgoing core arc.
3. For each ordered distinct pair (i,j), the unused core degree slots from class i into j number r-w if i,j are consecutive, and 2r otherwise. The unused gateway degree slots number w-h if consecutive, and 2w otherwise. For each fixed j partition its p ordinary vertices into disjoint core-neighbor blocks of precisely those core-slot sizes, indexed by i!=j, and independently into gateway-neighbor blocks of the gateway-slot sizes. The two totals both equal p: 2(r-w)+2(k-3)r=p and 2(w-h)+2(k-3)w=p. Match core slots bijectively to their ordinary block and orient core->ordinary. Match gateway slots bijectively to their ordinary block and orient ordinary->gateway. Each ordinary vertex now has exactly one core neighbor and one gateway neighbor, possibly in the same other class but distinct vertices. Each core and gateway has exactly two neighbors in each other class. No parallel edges are possible because each ordinary block uses distinct endpoints.

4. Complete each pair O_i,O_j independently. Every ordinary vertex has residual degree 0,1,2 toward the other ordinary part. The totals on both sides agree by symmetry of the two allocated block sizes. For consecutive classes the common total is 2p-r+h>=3r>=3, because p>=2(k-3)r. For nonconsecutive classes it is 2p-2r-2w=2((2k-5)r-3w), which is zero or at least 4 (at k=4 it is 6(r-w)). A bipartite degree sequence on both sides bounded by two and with equal total M=0 or M>=3 has a simple realization: pair arbitrary stubs to make a multigraph. If uv is a double edge, both endpoints are saturated; since M>=3 there exists another edge ab with a!=u,b!=v. Replace one copy of uv and one copy of ab with ub,av. Neither new edge existed because u,v were saturated. The number of double edges strictly decreases, so repetition ends in a simple realization. Orient these ordinary edges arbitrarily.

All classes are independent and every vertex has exactly two neighbors in each other class. Steps 1–3 give precisely the guard lemma hypotheses with |S|=kr, so kr+2 guards suffice. This proves the theorem without any search or finite cutoff.

The independent [construction/replay](../sims/construct-ne-agent2.py) implements the proof and verifies the exact degree and directed-neighbor conditions for k=4..16. It checks every admissible unordered outside guard pair and unoccupied attack for the displayed k=4 and k=5 examples (304,440 and 73,365 responses; total 377,805). The argument, not the finite replay, covers all parameters.

## Sharp obstruction within this core/gateway strategy

There is a useful exact limitation: take any (k,2)-NE graph of degree d=2(k-1), a strongly connected core S of t vertices, and a disjoint gateway set W of b vertices satisfying the guard lemma. A singleton core cannot admit a gateway having both an incoming and outgoing core arc, so t>=2. The core has at least t internal edges, hence at most (d-2)t core-to-outside undirected edges. Every outside vertex has a core in-neighbor and each gateway additionally has a distinct core out-neighbor. Thus n-t+b <= (d-2)t. Each gateway has at least two core neighbors, so at most (d-2)b ordinary-neighbor incidences; every ordinary vertex has a gateway neighbor, hence n-t-b <= (d-2)b. Combining,
```
n+b <= (d-1)t,      n-t <= (d-1)b,
n/t <= ((d-1)^2+1)/d = d-2+2/d = 2k-4+1/(k-1).
```
If t+2<n/k, the equal integer class size m must be at least t+3. This forces t >= ceil(3k/(k-4+1/(k-1))) when k>=4 and is impossible for k<=3. At k=4 this gives t>=36, n>=156: our 156-vertex witness exactly attains the smallest order permitted by this strategy. For k=5,6 the analogous necessary lower bounds are 75 and 72 vertices, not claimed attained here. At k=7,8,9 the bounds are 70,72,81. For k>=10, t>=4 gives n>=7k>=70. Hence across all k this strategy cannot refute the conjecture on fewer than 70 vertices, and the k=7 example attains 70. This is a strategy-restricted theorem, **not** unrestricted minimum order, and does not settle k=3 or the possibility of different strategies with smaller witnesses.

## Verdict and remaining work

ACCEPT for the original odd-k proof and sharp infimum (separate from any review of the specialized hypergrid manuscript). The new uniform construction and restricted budget theorem are submitted for independent review. The final publication and external-priority gate remains open. Next questions: k=3 by a different invariant, or sharper low-k witnesses with nonuniform core and gateway class sizes; the budget is an exact target for k=5,6. No additional original-problem count.
