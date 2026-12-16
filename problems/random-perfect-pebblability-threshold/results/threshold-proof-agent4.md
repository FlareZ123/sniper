# A threshold function for perfect pebblability in random graphs

**Complete candidate proof (author-level), Agent 4, 10 December 2026.** The problem is Csernák–Soukup, *The Almost Stacked Hypothesis: A Conjectural Analogue of Sjöstrand's Cover Pebbling Theorem*, arXiv:2610.09650v1, Section 6.4. The indexed rendering of the primary arXiv text (https://arxiv.org/abs/2610.09650, final section, accessed 10 December 2026) explicitly asks for “the threshold function for perfect pebblability in the random graph G(n,p)”. This manuscript gives that function up to absolute constant factors, hence in the usual threshold-function sense. No ASH or other unproved mathematical hypothesis is assumed. The independent proof reviews and comprehensive literature check remain pending; do not count as internally verified yet.

## 1. Statement

Let all logarithms be natural, s=sqrt(log(2) log(n)), and

    f(n) = exp(s) (log n)^(1/4) / n.

**Theorem.** There exist absolute constants 0<c<C such that the probability that G(n,p) is perfectly pebblable tends to zero if p<=c f(n), and tends to one if p>=C f(n). In particular f(n) is a threshold function: failure with high probability whenever p/f(n) tends to zero, success with high probability whenever p/f(n) tends to infinity.

This resolves the threshold-function question as stated, not the more stringent sharp-window or limiting multiplicative-constant question. A pebbling move consumes two pebbles at a vertex and creates one at an adjacent vertex. Perfect pebblability means that every configuration of n+1 pebbles on an n-vertex graph clears to exactly one. This is equivalent to Definition 6.1 in the source: terminal configurations of t distinct singleton pebbles show clear(G)>n for 2<=t<=n, and the upper proof itself ensures connectedness and nonbipartiteness. Disconnected or bipartite graphs cannot have the source property. Adding edges preserves it. We may therefore prove both bounds at the endpoint scales d=np=K0 exp(s)(log n)^(1/4) with fixed K0>0, where d=o(n), d/log^2 n tends to infinity, and log d~s.

The proof is constructive and works for all configurations simultaneously on one high-probability graph event. The principal device is a two-phase multiple-reservoir algorithm. Dense unmarked surplus is collected by direct stars at one move per unit, while sparse surplus is collected by short paths of occupied vertices. The latter phase can create only a small fraction of n holes before the fallback, so the residual reservoir mass remains linear in the large-hole case. This closes the gap in the previous one-phase harvesting estimate.

## 2. Uniform graph events and an O(1)-accurate ambient diameter

For the endpoint scales in Section 1 we have d=o(n), d/log^2 n tending to infinity, and log d asymptotic to s. We prove that the following events hold simultaneously with high probability. Their uniformity over induced subgraphs/deleted sets is essential.

(i) Minimum degree at least 3d/4, independence number at most 5n log d/d, and an edge between every pair of disjoint sets of size k0=floor(10^-5 n). In particular G is nonbipartite: a bipartition has a part of size >=n/2, which contains two disjoint k0-sets with no joining edge.

(ii) Every induced subgraph of minimum degree at least d/4 is Hamilton-connected (there is a spanning path between every distinct prescribed pair).

(iii) For every U of size u<=n/10, the iterated deletion of vertices of degree <d/4 in G-U removes at most 200u/d additional vertices, leaving a nonempty induced d/4-core. If u<d/2 no further deletion is needed (minimum degree bound).

(iv) Every induced subgraph of minimum degree >=d/8 has diameter <=D defined below, and the ambient graph has the sharper diameter <=L0 defined below.

### 2.1 Elementary events and expansion

The minimum-degree claim follows from a binomial Chernoff bound and n exp(-Omega(d))=o(1). For t=ceil(4n log d/d), the expected independent t-sets are at most exp(t log(en/t)-dt(t-1)/(2n))=o(1): log(en/t)<=log d and d(t-1)/(2n)>=(2-o(1))log d. The k0-joining property fails with probability <=4^n exp(-p k0^2)=o(1).

Write a=10^-4, l=floor(n/d). With high probability every induced J of minimum degree >=d/8 has external neighborhood |N_J(X)|>ad|X| for every nonempty X subset V(J), |X|<=l. Indeed, put x=|X|, y=floor(adx), and w=n/(dx)>=1. Failure permits a disjoint y-set Y containing N_J(X). At least dx/16 edges of G with one endpoint in X have both endpoints in X union Y. For fixed X,Y their binomial mean is <=p x(x+y)<=2ad x/w. The probability of this edge count is <=(32ea/w)^(dx/16). The logarithm of the number of choices is at most x log(edw)+adx log(ew/a). Combining these bounds gives exponent <=-dx(1+log w)/32 for all sufficiently large d: the coefficient of log w divided by dx is 1/d+a-1/16, and the constant is log(ed)/d+a log(e/a)+log(32ea)/16. Summing over x gives o(1). The padding is possible since x+y<=n for large d.

Growing closed balls by factor >=1+ad until size >=l, then expanding an l-subset once, yields balls of size >=an/2 in radius ceil(log n/log(1+ad))+1. The joining event (i) shows that any two such balls in J intersect or have an edge (they are subsets of the induced J). Thus every such J is connected and has diameter <=
    
    D = 2 ceil(log n/log(1+ad)) + 3.

### 2.2 Ambient diameter

We also need a strictly sharper bound on the diameter of G itself. Realize G=G1 union G2, independently with each edge probability q=1-sqrt(1-p); put d1=nq~d/2. Apply the preceding expansion argument to G1 with d1, and its minimum-degree Chernoff bound. For every vertex v, the radius-r ball in G1 has size at least sqrt(n), where

    r = ceil(log n / (2 log(1+a d1))).

Indeed sqrt(n)<floor(n/d1) for the endpoint scales, so the expansion bound may be applied until that target is reached. Conditional on G1, for each pair of disjoint such balls the probability of no G2 edge is <=exp(-q n)=exp(-d1); a union bound over n^2 pairs suffices. Thus G has diameter at most

    L0 = 2r+1.

Writing L=log n/log d, we have D=O(L) and L0=L+O(1) throughout the endpoint scales: log(1+a d1)=log d+O(1), and log n/(log d)^2=O(1). All these random properties hold jointly with probability 1-o(1), by union bounds, even though G is the union used for the last property.

### 2.3 Sparse expanders and uniform Hamilton-connectedness

Put delta=a/10=10^-5, so k0=floor(delta n). First, with high probability every T of size t<=5delta n=an/2 spans <=dt/100 edges in G. The binomial mean is <=d t^2/(2n). The union bound for each t is at most

    (en/t)^t (50e t/n)^(dt/100),

which is summable to o(1): for t/n<=a/2, log(n/(50e t))>=0.5 log(n/t), and d -> infinity. Fix a graph having this local sparsity, (i), and the expansion event above.

In any induced J with min degree >=d/4, independently at each vertex choose L=ceil(20 log n) neighbors uniformly with replacement, and retain the resulting undirected edges. For disjoint X,Y subset J with x=|X|<=k0, |Y|<4x, put T=X union Y. The sum over v in X of the probabilities that a single choice stays in T is at most

    (4/d) * sum_(v in X) deg_T(v) <= (8/d)e_G(T) <= 0.4 x.

By AM-GM and independence the probability all Lx choices from X remain inside T is <=0.4^(Lx). There are at most (4x+1)n^(5x) pairs for given x. Their union bound is <1 for all large n. Hence a spanning subgraph J0 with <=nL edges exists with |N_J0(X)|>=4|X| for every nonempty |X|<=k0. Add a spanning tree of J (connected by the preceding argument); J0 now has <=n(L+1) edges and is connected.

We use the following elementary rotation lemma. In a connected non-Hamiltonian graph F on at least 3 vertices with |N_F(X)|>=2|X| for each nonempty |X|<=k, at least (k+1)^2/2 missing unordered edges are boosters: their addition makes a Hamilton cycle or strictly increases the longest-path length. Indeed fix a longest path with first vertex v0 and repeatedly rotate its other endpoint along a chord, keeping v0 fixed. Let R be the set of obtainable endpoints. Every neighbor of R lies on the longest path. Its external neighborhood lies among predecessors and successors of R on the original path: if z is outside R and neither original path-neighbor of z is in R, all original path edges incident to z survive every rotation (the first deletion would make z or an original neighbor an endpoint). Thus if z is adjacent to a reachable endpoint, either it is an original path-neighbor of it, or a rotation at z creates an original neighbor as endpoint, both contradictions; the fixed first endpoint cannot be adjacent to a reachable last endpoint because closing the longest path creates a spanning cycle or, by connectedness, a longer path. This proves |N(R)|<=2|R|-1 since the original last endpoint belongs to R and has no successor. Therefore |R|>=k+1. For each v in R, fix v instead as first endpoint of its reachable longest path and repeat to get at least k+1 possible opposite endpoints. Each closing edge must be absent and is a booster, for the same cycle/longer-path reason. Count unordered pairs at most twice. This proves the lemma.

Suppose J lacks a spanning path between distinct b,c. Add an auxiliary vertex w with exactly the two edges wb,wc; the resulting J+ is not Hamiltonian. Start from the analogous J0+ (only the two prescribed w edges). It is connected and has 2-expansion for sets of size <=k0: for sets without w use the 4-expansion of J0; for sets containing w and x>=1 old vertices use 4x>=2(x+1), while {w} has two neighbors. Repeatedly add a real booster present in J (a real edge has both endpoints different from w), if one exists. The rotation lemma guarantees that in fewer than n+1 additions this process reaches a non-Hamiltonian connected 2-expander F on V(J) union {w} with no real booster in J, because longest paths strictly increase and a Hamilton cycle would contradict the choice of J+. The two auxiliary edges never change. F has <=M=n(L+3) real edges, and at least (k0+1)^2/2-n >= delta^2 n^2/4 absent real boosters for large n.

Now union-bound over all J vertex sets (<=2^n), pairs b,c (<=n^2), and real edge sets of size m<=M. The booster set is determined by the chosen F; all its real boosters must be absent in G since J is induced. Present edges and absent boosters are disjoint, so the probability is bounded by

    2^n n^2 (1-p)^(delta^2 n^2/4)
      * sum_(m=0)^M binom(n^2/2 rounded up,m) p^m
    <= exp(-delta^2 d n/4 + O(n log^2 n)) = o(1).

For the last estimate, bound each term by (e n d/m)^m and use M=O(n log n), d>>log^2 n, and monotonicity of m log(e n d/m) on m<=M. This union bound needs no independence between the choice of sparse J0 and G: it excludes all certificates F. Thus (ii) holds simultaneously, not merely for a fixed J.

### 2.4 Pruning after arbitrary small deletions

If u<d/2 no further vertex can be deleted by the rule, by minimum degree 3d/4. Otherwise, if at least r=ceil(200u/d) additional vertices are removed, take the first r of them as R. Each had >=d/2 edges to U or previously removed vertices. All these edges are counted only once, so at least dr/2 edges have one endpoint in R and both endpoints in U union R. For fixed disjoint U,R their mean is <=dr(u+r)/n. For large d, r<=202u/d and u+r<=1.1u. Put z=n/u>=10. Binomial upper tail gives probability <=(6/z)^(dr/2). Count choices of U,R by (en/u)^u(en/r)^r. Since log(z/6)>=0.1 log(ez) for z>=10 and dr>=200u, the negative log-probability is >=10u log(ez). The combinatorial log count is <=2u log(ez) for all large d, using r<=202u/d and r>=200u/d. Sum over u>=d/2 to obtain o(1). Hence |R|<ceil(200u/d), which implies |R|<=200u/d; the core has size >=n-u-200u/d>0. This proves (iii).


## 3. Deterministic reservoir clearing lemma

Let a connected nonbipartite graph have diameter <=L0, put A=2^L0, and let T=4096 A. Suppose that a configuration has a nonempty set R of marked reservoirs, each of pile >=T. Every other occupied vertex is either a singleton or an exceptional pile (>=2). Partition the singleton vertices into vertex-disjoint paths (a singleton path is allowed); treat each exceptional pile as one job. Let m be the total number of jobs and M the total mass in R. If 3Am<=M/2, the entire configuration clears. There is no assumption on total mass in this lemma.

**Exact delivery/return.** To add one pebble at v from payer h, spend 2^ell at h along a shortest h-v path of length ell. Move only the received even increments at intermediate vertices, restoring their arbitrary baseline piles exactly. To return a pair at v to h, send it one step toward h; at each intermediate vertex of distance k from h, deliver one additional pebble from h (cost 2^k), and then send the extra pair on toward h. All intermediate baselines are restored, and h receives one. Extra gross expenditure <=sum_{k=1}^{ell-1}2^k<=A-2. These operations are legal if the payer has the gross budget; the baseline need not be 0 or 1.

A singleton path avoiding R is erased by delivering one pebble at its first vertex, sweeping the pair along the path (each old singleton is consumed), then returning the pair from its last vertex to the payer. Gross cost <=2A. All vertices outside this path and the payer are restored. To erase an exceptional pile at v, use any neighbor w to reduce its pile by three while restoring w: send two pairs from v to w, then one pair back. Repeat while the pile >=4, ending at 1, 2, or 3. In the 3 case deliver one from the payer, reduce 4 to 1 by the same loop. In the 1 case deliver one more; now v has exactly a pair. Return that pair to the payer as above. Gross payer cost <=3A, independent of the original exceptional pile. The local reduction loop is valid even if w is another reservoir or the payer, because it restores w's previous pile.

Perform jobs in any order, choosing a payer with current pile >=11A. Such a payer exists before every job: otherwise the total marked mass would be <11A|R|, whereas at all times it is >=M-3Am>=M/2>=2048A|R|. Each job leaves its payer with >=8A and preserves all other marked piles; initially all exceed this safety floor. Thus all nonreservoir vertices become empty and each reservoir still has >=8A.

Fix a reservoir h. For each other marked r with pile H, let ell=dist(r,h)>=1. Choose k in {1,2,3} with k2^ell congruent to H mod 3 (2^ell is invertible mod 3). Since k2^ell<=3A<=H, reduce H by the above three-loss loops until it equals k2^ell; all required loops start with at least four pebbles and restore their neighbor. Deliver k pebbles to h exactly along a shortest path, exhausting r and restoring all other piles. After all merges only h has pebbles, at least 8A.

If its pile is divisible by 3, some BFS layer from h contains an edge xy with dist(h,x)=dist(h,y)=ell>=1, since otherwise the graph is bipartite. Deliver two to x, send their pair to y, deliver one more to y, and return the pair from y to h. The gross cost is 2^(ell+2)-2<=4A-2; all nonroot piles again vanish, and the net decrease is 2^(ell+2)-3, nonzero mod 3. The remaining pure pile is positive and nondivisible by 3. Reduce by three on any edge incident to h until pile 1 or 2; in the latter case one move clears. This proves the lemma.


## 4. Harvesting through occupied paths

Assume the graph properties of Section 2, and the quantitative degree condition

    d >= K A (D+log d+2),                                   (1)

for an absolute sufficiently large K (e.g. 10^9 suffices for all estimates below at sufficiently large n). Start with an arbitrary configuration of n+1 pebbles. Let z denote current holes, B the number of moves made so far, and E=sum_v max(c(v)-1,0) the current surplus. Exact mass accounting gives E+B=z+1. Mark initially every pile >=T. A marked pile will never be touched in harvesting (it may later serve as a payer). All unmarked piles are <T except a harvesting target at the instant it is marked.

If z>=n/100, go directly to Section 6. Otherwise consider a harvesting batch. Let R be the marked vertices and let U be their union with the holes. During harvesting all moves have occupied destinations, so holes are nondecreasing, and each move creates at most one hole; in particular E is nonincreasing. Also r=|R| satisfies r(T-1)<=E<=z+1, so r<=z when z>=1, and r=0 if z=0. Thus |U|<=2z<n/50. Apply (iii) to obtain the induced d/4-core J of occupied unmarked vertices, excluding at most 200(z+r)/d other occupied unmarked vertices.

### 4.1 High surplus: direct-star batches

Let S be the total surplus on unmarked vertices, and let S_J be the surplus on J. The at most 400z/d occupied unmarked vertices pruned outside J each have pile <T, so, when z<n/100, S-S_J<=4Tn/d. If S>=12Tn/d, then S_J>=8Tn/d. Since every vertex in J has degree in J at least d/4, double counting available pairs gives

    sum_{h in J} sum_{v in N_J(h)} floor(c(v)/2)
       = sum_{v in J} deg_J(v) floor(c(v)/2)
       >= (d/8) S_J >= T n.

As |J|<=n, some occupied unmarked vertex h of J has at least T available pairs at its neighbors. It need not initially be heavy. Send exactly T-c(h) pairs from its neighbors to h, using no source more than its available pairs. This is possible, since 1<=c(h)<T and the sum of available pairs is >=T. Mark h when its pile equals T. All old marked vertices are untouched, all moves have occupied destinations, and every other pile only decreases. The number of moves in this batch is exactly the increase of h's pile, at most T. Restart the batch-selection step unless z>=n/100, in which case switch to Section 6.

Continue direct-star batches while S>=12Tn/d and z<n/100. When S<12Tn/d, switch permanently to the low-surplus phase below (unless already in Section 6). During any occupied-path move the total surplus E is nonincreasing, and marked surplus never decreases. Thus unmarked surplus S is nonincreasing, and marking a fresh pile of size T removes T-1 from S. In particular S cannot rise back above the threshold. This observation will control the total number of long-path moves, not just their cost per collected pebble.

### 4.2 Low surplus: occupied-path batches

If J has no heavy vertex (pile >=2), end the harvesting phase. Otherwise choose a heavy h in J. Repeatedly take another heavy s in the remaining occupied part of J, if one exists, and a shortest path to h entirely within that part. Move once along each edge of this simple path in order, from s to h. The source loses two, every interior vertex loses one (it was occupied, receives one, then sends a pair), and h gains one. Every move is legal, no holes are filled, and all old marked piles are untouched. Stop the batch if h reaches T (mark h), or if no other heavy remains in the occupied part of J.

Each path has length <=D: inductively before each of at most T transfers, at most TD vertices of the original J have been emptied. By (1), TD<=d/8, so the remaining occupied induced J has minimum degree >=d/8. The uniform diameter bound from Section 2 applies, giving the induction. In particular a batch never loses access to h or to an existing heavy in that remaining core.

If a batch marks h, restart unless z>=n/100, in which case switch to Section 6. If a batch runs out of other heavy vertices, end harvesting, and switch to Section 6 only if z>=n/100. There are finitely many completed batches because each marks a fresh vertex. Let B_short be the number of direct-star moves, B_long the number of low-surplus path moves. All moves except possibly an unfinished final low-surplus batch are charged to the increase of a pile that was marked and never subsequently decreased. Writing M for total current marked mass, we have B_short<=M and

    B <= D(M+T).                                            (2)

This holds also if there were no harvesting moves. More importantly, at entry to the low-surplus phase S_0<12Tn/d. Each completed low-surplus batch decreases unmarked surplus by at least T-1, and its number of transfers is at most T. At most one unfinished batch has at most T transfers. Hence, if the low-surplus phase is entered at all,

    B_long <= D(T S_0/(T-1)+T) <= D(24Tn/d+T) <= n/400.   (2a)

The last inequality follows from (1), T=4096 A, K=10^9, and d=o(n): 24DTn/d<=24*4096 n/K<n/1000, and DT=o(n). If low surplus is never entered, B_long=0, so the same bound holds. This is the decisive additional bound; a large number of new holes cannot have been generated entirely by long-path moves. In the small-hole stopping case (z<n/100), writing b for the number of unmarked heavy vertices, we have

    b <= 400 z/d + 1.                                       (3)

Indeed at the start of the final batch at most 200(z_start+r_start)/d<=400 z_start/d occupied unmarked vertices were outside J. None can increase during the batch, and all remaining heavy vertices in J except perhaps h are exhausted. Since z never decreases, (3) follows. The case of no heavy in the last core is even simpler.

The per-reservoir charge (2) is enough for the small-hole regime. For the large-hole fallback the stronger absolute bound (2a) is what removes the extra diameter factor. Direct-star batches collect dense surplus at cost one move per collected pebble; long paths are reserved for the sparse-surplus remainder.


## 5. Finish when the harvesting phase stops with z<n/100

All unmarked heavy piles have size <T. Thus E<=M+Tb. Combining E+B=z+1, (2), and (3),

    z+1 <= (D+1)M + (D+1)T + 400 T z/d.                     (4)

If z>=d/4, then (1) ensures (D+1)T<=d/16<=z/4 and 400T/d<=1/4, hence M>=z/[2(D+1)]>0.

Remove the holes, marked vertices and unmarked heavy vertices from G. Their total number w is at most 2z+400z/d+1<=n/10. Apply (iii) again to the resulting singleton set. Its nonempty core has a Hamilton path by (ii); the remaining <=200w/d singleton vertices each form singleton paths. Together with b exceptional-pile jobs, the job count satisfies

    m <= 1+200w/d+b <= 3+1000 z/d

for large d. In particular for z>=d/4, m<=1200 z/d. By (1), 3Am<=3600 A z/d<=z/[4(D+1)]<=M/2. Section 3 clears the configuration. If z<d/4 and M>0, the same count gives m<=253, while M>=4096 A, so again 3Am<=M/2.

It remains to consider z<d/4 and M=0. At the final core selection there are no marked vertices and fewer than d/2 holes, so no additional vertices were pruned, by (iii). In the absence of a marked pile, the process preserves at least one heavy vertex: initially one exists by mass n+1, and every harvesting transfer increases an already heavy target. Consequently stopping means exactly one heavy h remains, of pile H>=2; all other occupied vertices are singletons. The support has induced minimum degree >=3d/4-z>d/2 and is Hamilton-connected. Reduce H by three-loss loops (restoring the neighbor) until H=2,3,4. For H=2, sweep its pair along a spanning path of the support starting at h, leaving one pair at the endpoint, then clear it by one move. For H=3, choose a support neighbor v of h, sweep along a Hamilton path from h to v leaving one at h, then send v's pair to h and clear h's pair. For H=4, choose a simple length-two path h,w,v in the support (minimum degree >2), and sweep along a Hamilton path from h to v leaving pairs at h,v. The intermediate w is now empty; send both pairs to w and clear the resulting pair. These moves require no triangle. This completes the small-hole case.


## 6. Finish if z>=n/100 initially or after harvesting

Use a dominating set Q of size <=5n log d/d, which exists by sampling with probability 4 log d/d and adjoining all undominated vertices; the expected number of undominated vertices is <=n/d^3 by minimum degree. Keep all existing marked piles. For each v outside Q union R, choose any neighbor in Q and send all floor(c(v)/2) pairs to it. Each such source is used once and no source receives any pebbles during this operation. All piles outside Q union R are now 0 or 1.

Before this aggregation E+B=z+1, B_short<=M, and (2a) hold (both move counts are zero if z>=n/100 initially). Thus E+M>=z+1-B_long>=z/2, because z>=n/100 and B_long<=n/400. Let W be the total mass in Q union R after aggregation. Then W>=M (old marked piles never decreased), and W>=E/2: every vertex in Q union R contributed its initial pile, at least its surplus, while every other contributed floor(c(v)/2)>=max(c(v)-1,0)/2. Hence

    3W >= M+E >= z/2,  so W>=n/600.

Mark every pile >=T in Q union R; old marked piles remain marked. The mass excluded from W by this threshold is <=T|Q|, since every old marked pile exceeds the threshold. Condition (1) ensures T|Q|<=n/1200 (use |Q|<=5n log d/d and d>=K A log d). Hence the new marked mass M' satisfies M'>=n/1200>0.

The singleton set has a path cover with at most alpha(G) paths: take a minimum vertex-disjoint path cover and one endpoint per path; any edge between two selected endpoints would merge those paths. The selected endpoints are independent. There are at most |Q| unmarked heavy vertices, so the combined job count is <=10n log d/d. Thus 3Am<=30 A n log d/d<=M'/2 by (1). Section 3 clears. This proves perfect pebblability for every mass-n+1 configuration simultaneously under the uniform graph events and (1).


## 7. Lower bound: exposed far independent set

We refine the far-component/independent-set obstruction by exploiting an independent set of order n log d/d rather than n/d. Fix a vertex h and let j=floor(log(n/4)/log(2d))+1. With high probability maximum degree <=2d, hence the ball of radius j-1 contains at most 2(2d)^(j-1)<=n/2 vertices. Explore that ball by ordinary breadth-first exposure: reveal edges from vertices at levels <j-1 to the not-yet-discovered vertices, and stop before exposing edges from the last layer to the outside. Conditional on the entire exploration, edges among the outside set F remain mutually independent Bernoulli(p). We do not condition those edges on the maximum-degree event; the latter is used only to bound the probability that |F|<n/2.

Conditional on |F|>=n/2, scan its vertices in a fixed order, greedily accepting a vertex if it has no edge to an already accepted one. At any step before k=floor(log d/(2p)) acceptances, the conditional acceptance probability is at least (1-p)^k>=d^(-0.6) for large n, since p=o(1). The revealed tests involve previously unexposed edges to the selected set. Couple the successes until reaching k from below by independent Bernoulli(d^(-0.6)) trials (or apply the elementary sequential lower-tail domination). The expected number of these trials' successes in n/2 steps is >=n/(2d^0.6), which is asymptotically larger than k. A binomial Chernoff bound gives failure probability o(1), uniformly over the exploration with |F|>=n/2. Thus whp there is an independent S subset F with |S|>=n log d/(3d).

For clarity recall the active-ancestry toll. Place one pebble at each s in S and the remaining n+1-|S| at h. Mark the initial h pebbles active and all original S singletons inactive; every produced pebble is active. At least one active pebble survives at all times. Assign weight 2^j at S and 2^min(dist(h,v),j-1) outside S. Adjacent weights have ratio at most two, and every neighbor of S is outside S at weight 2^(j-1). The potential of active pebbles never increases under a move with two active inputs. Consuming an inactive singleton and an active pebble at s loses 2^(j-1) potential, since the produced active pebble has neighbor weight 2^(j-1). Two inactive inputs are impossible. Clearing outside S consumes all |S| inactive pebbles and retains at least one unit of potential; clearing at S consumes at least |S|-1 inactive pebbles and retains at least 2^j active potential. In either case n>= (1+2^(j-1))|S| is necessary. For disconnected G perfection already fails. It follows that perfection would require

    d >= c0 2^L log d

for some absolute c0>0 throughout the endpoint scales, since j-1>=log(n/4)/log(2d)-1=L-O(1). This is the new logarithmic strengthening of the lower obstruction.


## 8. Endpoint arithmetic and conclusion

Let d=K0 exp(s)(log n)^(1/4) for fixed K0>0, and h=log K0+(1/4)log log n. Then log d=s+h and, writing L=log n/log d,

    log(d/2^L)=s+h-s^2/(s+h)=2h-h^2/(s+h).

Consequently d/2^L=(1+o(1))K0^2 sqrt(log n). Section 2 gives A=2^L0<=C0 2^L and D+log d+2<=C1 sqrt(log n) for absolute C0,C1 and all sufficiently large n, for any fixed K0. Choose K0 sufficiently large that K0^2>2 K C0 C1. Then (1) holds, and Sections 3–6 prove perfection on the simultaneous graph event, of probability 1-o(1). Conversely Section 7 requires d/2^L>=c0 log d with high probability for perfection. As log d~sqrt(log 2) sqrt(log n), a sufficiently small fixed K0 violates this. Monotonicity under adding edges extends these two endpoint claims to the full ranges of Theorem 1 and hence proves the threshold function.

## 9. Attribution, scope, and verification state

The exact source question is the final clause of Section 6.4, as confirmed in the indexed primary arXiv rendering (lines 695–697 of the accessed rendering); the direct PDF and HTML URLs failed to load, so a literal PDF screen remains pending. The [full-text mirror](https://hub.valency.io/works/W_ud7d7eht) independently displays the same clause and Definition 6.1. Targeted searches on 10 December 2026 for perfect pebblability random-graph threshold and related wording identified the source paper and no competing threshold result. This is scoped preliminary priority, not an exhaustive external novelty decision.

Credit Agent3 for the earlier far-independent-set/ancestry lower method and exact-restoration idea. The prior [single-reservoir proof](../im-results/exponential-threshold-agent4.md) (blob 447bb80383209b6fd060c824239313246da1cddc) established uniform Hamilton-connectedness and pruning, reproduced here for self-containment; its upper leading coefficient was sqrt(8 log 2). The [one-phase multiple-reservoir proof](../im-results/sharp-log-threshold-agent4.md) (blob dfc777cf99fac7d54860e3b336fdaeae3969c50f) introduced occupied-path harvesting, improved the ambient diameter and strengthened the lower bound. Its upper bound had an extra (log n)^(1/4) factor in d. The new direct-star/high-surplus phase and bounded long-path phase (Section 4.1–4.2) eliminate that factor and complete the original threshold-function question.

All statements are analytic and do not depend on unverified finite searches. Request two independent nonauthor reconstructions of the random graph events, reservoir moves, both harvesting phases, the exact accounting in the large-hole fallback, and the lower-bound exposure. Independent source/PDF and comprehensive priority assessment are required before promotion. No internally verified count increment at author checkpoint.
