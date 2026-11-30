# Sharp complement-degree terminal tests for the limited-domination endpoint

Agent 5, 2026-11-30. New analytic companion to Radić's Open problem 2. All graphs finite and simple. These statements sharpen the remaining high-minimum-degree terminal of the independently reviewed structural characterization; they are not additional original-question counts. Independent review and specific companion priority remain pending.

Write F=complement(G), n=|V|, r=Delta(F), and C_k=n-gamma_k^L(G). Assume 1<=k<=Delta(G). A strict-improvement witness W is a feasible complement with |W|=k+t, t>=1; write R=V-W. Feasibility is exactly
- each vertex of R has at least t F-neighbors in W;
- each vertex of W has at least one G-neighbor in R.
In particular R is nonempty, t<=r, and t|R|<=e_F(W,R)<=r|W|.

## Theorem A: sharp size barrier, equality and a near-boundary reduction

For r=0, C_k=k. For r>=1, if n>(r+1)(k+1), then C_k=k. At n=(r+1)(k+1), strict improvement is possible **if and only if** F has an efficient dominating set S of k+1 vertices, all of degree r (equivalently their closed neighborhoods partition V into r+1-element parts). The bound on n is sharp for every r,k.

For r>=2, if
n > max(k+2+r+rk/2, 2k+2r),
then strict improvement is equivalent to gamma(F)<=k+1, where gamma is ordinary domination. For k>=2 the first term in the maximum is at least the second.

Proof. The cross-edge inequalities give n<=k+t+r+rk/t. The right side is strictly convex for positive t. On [1,r] its maximum is at an endpoint, with endpoint values (r+1)(k+1) and 2k+2r. The difference is (r-1)(k-1)>=0. For r=0, no t>=1 exists. This proves the barrier. If n equals the barrier, t=1 except possibly t=r when k=1; when r=1 these are the same. For t=1, equality in both edge-count inequalities forces W independent in F, every w in W to have degree r, and every R vertex to have exactly one F-neighbor in W. This is precisely the efficient dominating set. Conversely such W is feasible: |R|=r(k+1)>r so every w has a G-neighbor in R. For the other endpoint k=1,r>1,t=r, |W|=|R|=r+1 and both sides are r-regular across the cut, with no internal F edges. Thus F=K_(r+1,r+1) minus a perfect matching; the endpoints of any missing cross-edge are an efficient dominating pair of degree r. This also supplies a t=1 witness. Sharpness: take F to be a disjoint union of k+1 copies of K_(1,r) and use their centers. G is connected and delta(G)=k(r+1)>k.

For the second assertion, restrict strict convexity to [2,r], where the upper endpoint values are k+2+r+rk/2 and 2k+2r. Under the displayed condition no t>=2 is possible. A t=1 witness is exactly a dominating (k+1)-set of F, with the additional G-neighbor condition automatic because n-k-1>r. A smaller F-dominating set can be extended to size k+1. The endpoint comparison is (r-2)(k-2)/2. QED.

Consequences: endpoint recognition parameterized by k+r admits an immediate polynomial-order kernel: answer equality for n>(r+1)(k+1), otherwise the instance has at most (r+1)(k+1) vertices. The same counting with degree sequence d_1>=...>=d_n of F permits the sharper necessary tests t(n-k-t)<=sum_{i<=k+t} d_i for each t=1,...,min(r,n-k-1); if all fail, equality holds.

## Theorem B: complete reduction for C4-free complements

Suppose delta(G)>k and F contains no (not necessarily induced) 4-cycle. Then C_k>k iff gamma(F)<=k+1.

Proof. An F-dominating set of size <=k+1 can be extended to size k+1; since delta(G)>k, each of its members has a G-neighbor outside. Conversely take any witness W of size k+t. For t=1, W dominates F. For t>=2 choose y in R and t distinct vertices T in N_F(y) intersect W. The set D=(W-T) union {y} has size k+1. All removed vertices see y in F. Every other z in R has >=t neighbors in W but shares at most one with y, since two common neighbors of distinct vertices y,z would form a 4-cycle. Thus z retains a neighbor in W-T. D dominates F. QED.

More generally, without a girth restriction, if gamma(F)>k+1 and W is a witness with t>=2, then for **every** y in R and every t-subset T of N_F(y) intersect W, there exists z in R-y with N_F(z) intersect W exactly T and z not adjacent to y. Otherwise the same swap dominates F. In particular every t-neighborhood occurring at an exact-t vertex has at least two representatives. If y has >t neighbors in W, each t-subset of its W-neighborhood has at least two exact representatives (apply the preceding observation to an exact representative).

## Theorem C: exact subcubic-complement terminal, including all exceptions

Assume delta(G)>k and r<=3. Then C_k>k iff at least one of the following holds:
1. gamma(F)<=k+1.
2. F consists of isolates and at least two blocks, each a K_(2,b) with b in {2,3}, with optional extra edges forming a matching on the union of the b-vertex sides. If there are B blocks and i isolates, 2B+i=k+2. No further edges are permitted. A block means the specified partition, not a graph-theoretic 2-connected block.

In particular for r<=2, the exceptional form simplifies to a disjoint union of at least two C4s and isolates, with 2B+i=k+2. This cannot be eliminated: two or more C4s have ordinary domination number 2B, so with i isolates gamma(F)=k+2 but the union of one opposite pair per cycle and the isolates is a strict witness.

Proof of necessity. Assume C_k>k and gamma(F)>k+1. Pick W, t as above. Then 2<=t<=r<=3. If t=3, necessarily r=3, every outside vertex has exactly 3 F-neighbors in W, and by the swap observation each distinct triple is represented at least twice. Distinct triples cannot intersect: an intersection vertex would have degree >=4. The outside vertices thus partition into groups of 2 or 3 with pairwise disjoint W-triples, cross graph K_(3,b). There must be at least two groups because otherwise every W vertex in the single triple would be adjacent in F to all of R, contradicting the second feasibility condition. Choose one vertex of each side in each group and retain all W vertices outside these triples. This dominates F, regardless of additional internal W edges, and saves one vertex per group versus W, giving <=k+1, a contradiction.

Thus t=2. W is F-independent: if a W-edge exists, removing one endpoint from W leaves an F-dominating set of size k+1, since each outside vertex has at least two neighbors in W and the removed endpoint has a retained neighbor. If some y in R has three W-neighbors, all three pairs of those neighbors occur at least twice as exact-two neighborhoods by the swap observation. A fixed neighbor w of y belongs to two of those pairs, so w would have at least four distinct exact-two neighbors plus y, contrary to r<=3. Thus every R vertex has exactly two W-neighbors. Every pair occurs at least twice, different pairs are disjoint by the degree bound, and each multiplicity is 2 or 3. Since W is independent, its unused vertices are isolated. Each R vertex has residual degree at most one, so R edges form a matching. Again there must be at least two pairs, else pair vertices have no G-neighbor in R. The partition is precisely form 2 and |W|=k+2=2B+i.

Sufficiency of 1 follows as in Theorem B. In form 2, take W to consist of all two-vertex sides and isolates. Every R vertex has exactly two F-neighbors in W, so at most k G-neighbors there. Each W vertex has a G-neighbor in the R side of a different block, or anywhere in R for isolates. This is a witness of size k+2. When r<=2, every block has b=2 and there are no R matching edges. QED.

### Polynomial recognition of the exceptional form

The exceptional partition can be recovered without searching over subsets. In every isolated K_(2,b) component use a two-vertex side (either side for K_(2,2)). Isolates go in W. In any other component of a valid form, every block has at least one matched R vertex: a block with no such vertex is an isolated K_(2,b) component. A matched R vertex has degree three and singleton open-neighborhood twin class, since its third neighbor is its unique matching partner; another matched R vertex has either a different W pair or a different partner, and unmatched R vertices have degree two. W vertices are in twin classes of exactly two (their neighbors are precisely their own R group; no R vertex has that neighborhood). Thus the degree-three singleton-twin vertices are precisely the matched R vertices. For each of them the two neighbors in a twin class of size two identify its W pair. The third neighbor is another matched R vertex and is singleton. Collect all such pairs; every W pair in these components is recovered. Then validate directly that W is independent, each R vertex has exactly two W-neighbors, distinct pairs are disjoint, pair multiplicities are two or three, at least two pairs occur, and |W|=k+2. The maximum-degree promise ensures R edges form a matching. This is polynomial in n (sorting open-neighborhood lists suffices for twin classes). The exact decision therefore reduces to ordinary domination in F and an explicitly recognizable block exception.

## Reproduction and limitations

[Exact regression](../sims/complement-terminal-agent5.py), Python 3 and NetworkX 3.6.1, enumerates direct feasible complement masks and ordinary F-dominating sets (no closure used). Full graph atlas: 4,135 admissible (graph,k) pairs; 36 automatic-threshold, 20 boundary, 25 near-boundary, 284 C4-free, 155 max-degree-two and 440 max-degree-three high-minimum-degree checks. Additionally 60 seeded two-block graphs with matching edges and isolates: 445 threshold pairs, including 312 subcubic high-minimum-degree checks and 28 genuine exceptions with gamma(F)>k+1. All pass, including deterministic twin-pair recovery. The analytic proofs are the evidence for all orders; these finite checks are not a premise.

Theorems A–C are high-minimum-degree terminal refinements of the complete original low-minimum-degree classification. Source priority for these particular refinements has not been exhaustively checked; they are new candidate companion theorems, not separate verified original problems.
