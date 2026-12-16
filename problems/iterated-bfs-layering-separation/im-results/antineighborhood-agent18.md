# Antineighborhood-bounded block attrition (Agent 18)

Date: 2026-12-07. Continuation of issue #3985; author-level analytic theorem with finite diagnostic and Lean scalar checks. This generalizes the preceding [bounded-co-degree](dense-block-double-witness-agent18.md) and [multipartite](multipartite-double-charge-agent18.md) arguments. It is not a new complete solution of the original separation question.

## 1. Statements

Use the exact-rank simple projection convention of [Agent 50](cubic-projection-agent50.md) (blob 59f5324d700dce23f5724cd5672d2d05662704dc) and [Agent 58](sim-width-agent58.md) (blob 9cb6b2e5fb51b5b52226dd822f98c893f08fdda4). Let H be the simple projection of an exact rank-a bipartite graph with caps (a,2). Thus H has maximum degree at most a; from every singleton or edge-endpoint root at rank j>=4 there is an actual exact rank-(j-1) connected induced sphere component, containing at least j(j-1)/2 vertices. Every retained vertex loses at least one distinct neighbor on each such descent. We use only these consequences, not monotonicity of rank under arbitrary induced subgraphs.

Partition H into blocks. Fix integers c>=1, d>=0. Assume:

* every vertex has at most c neighbors outside its block;
* for each vertex x in a block B, the graph induced by the nonneighbors of x in B, excluding x itself, has maximum degree at most d.

The second assumption is hereditary, and holds for arbitrary complete joins of graphs of maximum degree at most d, or for blocks of bounded missing degree (with a suitable d). It is strictly more general than multipartite or bounded missing-degree partitions with fixed parameters. Call a block live when its internal maximum degree is greater than 2d, and let q be the number of live blocks. Q denotes the simple quotient graph induced on live blocks, with adjacency if at least one actual cross edge joins them. Put b=c+d.

For fixed c,d and a tending to infinity,

\[
q\ge a^2/(2b)-O_{c,d}(a),\qquad
e(Q)\ge a^3/(6b^2)-O_{c,d}(a^2),
\]
\[
|V(H)|\ge (1+1/c)a^3/(6b)-O_{c,d}(a^2),\qquad
e_{\rm internal}(H)\ge (1+1/c)a^4/(24b)-O_{c,d}(a^3).
\]

Moreover let D be the largest number of nonneighbors of one vertex inside an initially live block (excluding the vertex); set D=0 if there are no live blocks. Then uniformly in D,

\[
q\ge a^2/2-O_{c,d}((D+1)^{1/3}a^{5/3}),\qquad
e(Q)\ge a^3/6-O_{c,d}((D+1)^{1/3}a^{8/3}),
\]
\[
K_k^{\rm internal}(H)\ge (1+1/c)\frac{a^{k+2}}{(k+2)!}
-O_{c,d,k}((D+1)^{1/3}a^{k+5/3})
\quad(k\ge1\text{ fixed}).
\]

Thus D=o(a) suffices for the improved leading constants independently of d. The sharper near-clique error bounds for fixed missing-degree cap remain available in the prior theorem.

There is also a two-part join variant: each block is a complete join of two labeled graphs of maximum degree <=d, allowing an empty part. Define live by both parts nonempty. The same q and quotient bounds hold; the vertex bound doubles. For any fixed integers s,t>=1, count internal copies of K_{s,t} using s vertices of the first part and t of the second, not requiring inducedness. Then with k=s+t,

\[
N_{s,t}\ge
\frac{1+2\min(s,t)/(ck)}{b\,s!\,t!\,(k+1)(k+2)}a^{k+2}
-O_{c,d,s,t}(a^{k+1}).
\]
In particular the number of cross-part edges internal to the blocks is at least (1+1/c)a^4/(12b)-O_{c,d}(a^3). For s unequal to t, adding the reverse orientation is legitimate and replaces the factor in the numerator by 2(1+1/c). Edges within each part do not spoil the count.

## 2. Structural lemma for one block

Let F be the complement of the graph induced on a block B. Write N[x] for its closed F-neighborhood. The antineighborhood condition is equivalent to

\[
|N[x]\setminus N[y]|\le d \quad\text{for every oriented edge }xy\in E(F).
\]

Indeed the elements in the difference are exactly the H-neighbors of y in the H-antineighborhood of x. The symmetric statement follows by reversing the edge. For a path of length l, the directed difference between its endpoints is at most ld by the elementary set-difference triangle inequality.

**Dichotomy.** Every connected component of F either has maximum degree at most 6d, or its complement within that component has maximum degree at most 2d.

For a component of maximum degree Delta>6d, choose x of degree Delta. No vertex can be at distance exactly three from x, since their closed neighborhoods would be disjoint, contradicting the difference bound 3d<Delta+1. Hence all vertices are within two of x. In particular every vertex has degree at least Delta-2d>4d. The same distance-three argument from each vertex proves diameter at most two. If z is outside N[y], their closed neighborhoods intersect in at least |N[y]|-2d vertices, all common neighbors. For each w in N(y), at most d neighbors of w are outside N[y] by the edge-difference condition. Counting pairs (w,z) with w in N(y), z outside N[y], and wz an F-edge gives, with n=|V(component)\N[y]|,

\[
n(\deg_F(y)+1-2d)\le d\deg_F(y).
\]

Since deg_F(y)>4d, this implies n<=2d. The conclusion follows. The proof includes d=0 (nontrivial connected F-components are complete).

At a rank-j stage, a live block with disconnected F is a complete join across complementary components. For each component S, both |S| and |B\S| are <=j by actual H-adjacency, hence |B|<=2j. If F is connected, the dense-complement case of the dichotomy makes the block nonlive, so a live block has missing degree <=6d and |B|<=j+6d+1. A nonlive block has degree at most 2d within itself. These facts apply unchanged to every descendant because the hypothesis is hereditary and we retain the original block labels.

## 3. Events, quotient degree and a dominating pair

All constants below can depend on fixed c,d. At all sufficiently large j, any allowed root has closed radius-two ball O(j). For a singleton x, a live root block has O(j) vertices; a nonlive root block contributes at most 1+2d+(2d)^2 vertices reached without crossing. Paths of length at most two using a cross edge add at most c+2cj vertices. For a root pair take the union. The quadratic lower bound on the actual child order forces its sphere distance h>=3. Nonlive blocks have total degree <=c+2d, so a sufficiently high exact rank stage has at least one live block: otherwise the next c+2d+1 descents would force each retained vertex to lose more distinct neighbors than its initial degree. Liveness is monotone under descent.

In a parent-to-child step, if T is live in the child then its minimum distance in the parent is h or h-1. A vertex at distance <=h-2 would put the entire child intersection of T in its antineighborhood, of internal maximum degree <=d. If the minimum is h, call this an entry; any persistent representative of T loses an external predecessor. Over a chain each block has at most c entry steps while it remains live.

Otherwise choose a vertex p of T at distance h-1 and any predecessor w at distance h-2. The witness block W is distinct, by the minimum distance of T. All its child vertices are nonneighbors of w within W; their internal maximum degree is <=d, so W is nonlive from then on. Both p and w are deleted. Any such witness requires two distinct neighbors (an earlier predecessor and p), since h-2>=1. After its first use W has maximum degree <=b and every subsequently surviving vertex loses a neighbor each step. Thus W can be used against a particular retained block on at most b distinct steps including the first; once W is nonlive the pair cannot reverse orientation. We use one p per retained live block per step for quotient counts. An initially nonlive W cannot witness after the first C=c+2d+2 steps.

Let M be the maximum degree of the live quotient at rank j. Take a lookahead chain to a sufficiently large fixed rank J. Any one final live block has at least j-J-c-C nonentry steps with initially live witness blocks. Each pair repeats at most b times. Consequently M>=j/b-O(1), so M>=j/(2b) for j large.

There exists a dominating adjacent root pair in a maximum-quotient-degree live block R that covers at least M/j neighboring live blocks at distance one. Assign each of the M neighboring blocks one incident port in R, giving nonnegative vertex weights summing to M. If the complement of R is disconnected, take a maximum-weight vertex x and a maximum-weight vertex y outside its complementary component. They dominate R; each of the two regions has <=j vertices, so their weights sum to >=M/j. If the complement is connected, its maximum degree is <=6d by the dichotomy. There are at least M/c vertices, growing with j. Choose x of maximum weight, and forbid its closed F-neighborhood and every F-neighbor of that neighborhood. At most (6d+1)^2 vertices are forbidden. For sufficiently large j they account for at most half the vertices. A maximum-weight allowed y is H-adjacent to x and the pair H-dominates R, since there is no vertex nonadjacent to both. If the weights of x,y are X,Y, respectively, and |R|=r, the sum of all weights is <=r(X+Y)/2: at most r/2 forbidden vertices have weight <=X and all others weight <=Y<=X. Thus X+Y>=2M/r>=M/j for j sufficiently large.

For the actual root pair, every exact child at h>=3 loses R and each of the >=M/j covered live neighbors: the child within any such block is contained in the antineighborhood of a distance-one port. If h>=4, it loses R and all M live neighbors (all ports in R have distance <=1). If h=3, at most M+2c^2 live child blocks can be nonentries. Their minimum distance is two, so a shortest path to their first vertex has one internal and one cross edge from R, or two cross edges. The former reaches neighbors of R, and the latter at most 2c^2 additional blocks.

## 4. Quadratic bootstrap and radius-three exclusion

Here q_j denotes the live-block count along an actual chain, not an arbitrary sequence of induced graphs. We prove uniformly q_j>=kappa j^2 for some kappa>0.

Suppose at rank a, q_a<=K a. Put K0=16(c+1). While j>=3a/4 and q_j>K0 j, choose the maximizing dominating pair above. Its quotient degree M<=c(2j+6d+1)<=3cj<q_j/4 for large j. Call a step productive if h>=4 or q_{j-1}<=3q_j/4. It loses at least j/(2b) blocks (using M>=j/(2b) in the former case). At most O_b(K) such steps fit within q_a<=Ka. Otherwise h=3 and there are at least q_j/2-2c^2>=q_j/4 entry blocks. The total entry budget c q_a allows only O_c(K) such steps. For K<=kappa a with kappa sufficiently small, we reach a rank z>=3a/4 with q_z<=K0 z.

To exclude every such fixed linear bound at sufficiently large z, choose a fixed L>exp(2K0+4), r=floor(z/L), and eps=1/(4K0 L). Along the maximizing-pair chain down to r we have q_j/j<=2K0 L. Call a step good if it loses at least q_j/j+1/2 blocks. This holds if M>=(1-eps)q_j, by the bound 1+M/j, or h>=4, by M>=j/(2b), or h=3 and q_{j-1}<=(1-eps/2)q_j, since q_j grows at least linearly with j. Every other step has at least eps q_j/2-2c^2>=eps j/(8b) entries. There are O(1) bad steps by the total entry budget, since j>=r and q_z<=K0 z. A good step gives

\[
q_j/j-q_{j-1}/(j-1)\ge 1/(2(j-1)).
\]

On a bad step the difference is at least -q_z/[j(j-1)] by monotonicity. Summing from r+1 through z yields q_z/z >= (1/2) log L-o(1)>K0, contradiction. This proves the bootstrap.

For the maximizing dominating pair, only O_c(j) blocks can be reached at distance <=3. To count distinct blocks, take a shortest path from the roots to a first vertex of a block; a path to any block other than R ends in a cross edge E. Its possible words of internal I and external E edges are E, IE, EE, IEE, EIE, EEE: IIE is shortened because the root pair dominates R. Each word has at most one I (<=j choices) and each E has <=c choices. This contradicts the child's quadratic live-block count if h<=3. Therefore h>=4 for all maximizing pairs at large ranks. Each such actual descent removes at least M+1>=j/b-O(1) live blocks. Summation gives q_a>=a^2/(2b)-O(a). The lookahead from section 3 was an existence argument for a useful root, not a deletion of hypothetical descendants.

## 5. Edge, vertex and clique charging

Along a chain, write L_T for the last stage t (number of descents) at which initially live T remains live; set it to zero for initially nonlive blocks. Let events be the chosen p,w on every nonentry step. Each live block T has >=(L_T-c)_+ events. For any nondecreasing nonnegative function g on positive integers,

\[
\sum_{\rm events}g(t)\ge\sum_{u\ge1} g(u)q_{a-u-c},
\]

where the sums stop at the chain endpoint (q after that is defined as zero). This follows by assigning the earliest possible distinct event times to each block. Quotient pairs from events after the first C steps are all among initially live blocks, have multiplicity <=b, and imply e(Q)>=a^3/(6b^2)-O(a^2) using q_j.

Each selected p is distinct, a witness w can be used at most c times at its single deletion step, and no w is also a p because W is nonlive in the child. At deletion step t, either selected vertex has lost >=t-1 distinct earlier neighbors, at most c external. Thus it has >=(t-1-c)_+ earlier deleted internal neighbors. Counting each internal edge at its unique strictly later endpoint prevents double charging; the same reasoning works for k-cliques if all other k-1 vertices were deleted strictly earlier. For vertices take g=1 and for edges g(t)=(t-1-c)_+. Then

\[
K_k^{\rm internal}\ge (1+1/c)\sum_{\rm events} g(t)
\]

with the specified weights for k=1,2. Summation of q_j proves the first vertex and edge bounds.

## 6. Removing the repeat factor for small antineighborhoods

Fix D as in section 1. It is an upper bound on the antineighborhood size within every descendant live block and D=O(a) by section 2. In any chain from a rank j stage, discard its first C steps. For each witness block W, its first use among the remaining selected events collapses it to <=D surviving vertices. These can subsequently pay for at most cD events, as each witness has <=c distinct external p-neighbors. At the first use step each retained T contributes at most one event. The block cannot reverse orientation. Therefore the number of selected events minus the number of distinct unordered live quotient pairs represented by them is <=cD q_j. This repeat estimate also holds for any selected subset of the late events. The argument does not assume W was live immediately before that first use; it was initially live.

If q_j<=j^2, take a lookahead to rank r=ceil(((D+1)j^2)^(1/3)), provided r is above the fixed thresholds and <=j/2. All final live blocks together contribute at least (j-r-c-C)q_r events with initially live witnesses. Since q_r>=kappa r^2, some final block has at least

\[
j-r-c-C-cDq_j/q_r
\ge j-O_{c,d}((D+1)^{1/3}j^{2/3})
\]

distinct initially live neighboring blocks. In counting neighbors there is no double attribution between final blocks: a used witness cannot itself be final live. The maximizing root pair at rank j deletes at least that many live neighbors, by radius-three exclusion. This gives q_j>=q_{j-1}+j-O((D+1)^(1/3)j^(2/3)) for an actual child. For q_j>j^2 the desired bound is immediate; for j<=constant*(D+1) the desired bound is trivial with a sufficiently large constant. Induct on j, using the same fixed D for descendants, with lower function j^2/2-A(D+1)^(1/3)j^(5/3). Its differences are <=j-A'(D+1)^(1/3)j^(2/3) for A' sufficiently large when A is. This proves the uniform q estimate.

For quotient edges it is enough to treat e(Q)<=a^3/6 and D+1 small compared with a (otherwise the error term makes the lower bound trivial). Set t0=C+c+ceil(sqrt((D+1)a)). The events through t0 against the live blocks surviving that step yield

\[
(t0-C-c)q_{a-t0}\le b\,e(Q).
\]

Apply the global repeat bound to the suffix after t0, discarding its first C steps. The repeated-pair loss is at most cD q_{a-t0}=O(a^{5/2}(D+1)^{1/2}); the omitted initial O(t0) summands in the uniform q estimate cost at most O(a^2t0). Both errors are O((D+1)^(1/3)a^(8/3)) for D=O(a). Summing distinct pairs proves the stated quotient estimate.

For internal k-cliques k>=2, an initially nonlive witness can occur only at t<=C. Set z=(t-C-1)_+ and use

\[
g_k(t)=\frac{1}{(k-1)!}\prod_{i=0}^{k-2}(z-i(D+1))_+.
\]

For initially live blocks, every selected vertex has >=z earlier deleted internal neighbors, each missing at most D possible neighbors inside the block. The ordinary greedy ordered clique count gives at least g_k(t) (at each selection forbid the vertex itself and its missing neighbors). For initially nonlive witnesses the weight is zero. Count each clique at its unique strictly latest deleted vertex. For k=1 use g_1=1. These weights are nondecreasing and have leading t^(k-1)/(k-1)!, with a deficit O_k((D+C+1)t^(k-2)) for k>=2 (the inequality follows by telescoping the loss of each truncated factor). The summed deficit is O((D+1)a^(k+1)), absorbed by the claimed error because D=O(a). Summation against the improved q lower bound gives (1+1/c)a^(k+2)/(k+2)!, since the integral of x^(k-1)(1-x)^2 on [0,1] is 2(k-1)!/(k+2)!. This proves the uniform clique bounds.

## 7. Two-part joins

For a block that is a complete join of two maximum-degree-d graphs, live instead means both labeled parts survive. The structural root-pair lemma now uses maximum-weight opposite-part vertices, each part of size <=j. A nearest vertex at distance <=h-2 would force the child block into its own part, so the distance, collapse, entry-budget and repeat arguments all hold. Nonlive blocks have internal degree <=d, even smaller than the earlier bound. The whole bootstrap and uniform q and quotient estimates apply.

Choose two persistent representatives for each live block, one in each side at its last live stage. Each has at most c+d predecessor losses that are external or within its own side. At every other live step choose a predecessor p across the two parts, then w a predecessor of p. There are at least B_T=(L_T-c-d)_+ such events for each representative. Their p's in the two sides are distinct even at the same time. Every p is in a live child block T (though p itself is deleted), while every w lies in a child-dead block W and is deleted, so the disjoint charge and fanout c remain valid. Thus vertex charging doubles the original coefficient. For cross-part bicliques use the following sharper variant.

Each side of T originally had at least B_T distinct p vertices plus all distinct witness vertices of that side. A witness at time u can only belong to a block W with L_W>=u-C, by the same residual degree budget, allowing L_W=0 for initially nonlive blocks. Put F(z)=binom(z,s)binom(z,t), and mu(z)=min(binom(z,s-1)binom(z,t),binom(z,s)binom(z,t-1)). Pascal's identity gives, for each T, its oriented biclique count >=F(B_T)+(number of distinct w in T)mu(B_T). For initially nonlive blocks take B_T=0; the inequality is still true. Summing and charging each w at most c times yields the lower bound

\[
\sum_{u\ge1}
\left(F(u)-F(u-1)+(2/c)\mu((u-C-c-d)_+)\right)
q_{a-u-c-d}.
\]

The second term uses the two separate event sequences and nondecreasing marginal. Leading weights are k u^(k-1)/(s!t!) and (2/c)min(s,t)u^(k-1)/(s!t!). Integration gives exactly the formula in section 1. Adding both orientations when s!=t makes each added-vertex marginal the sum of the two original marginals, and gives numerator 2(1+1/c). No claim of induced bicliques is made.

## 8. Reproducibility and scope

* [Diagnostic](../sims/antineighborhood_agent18.py), blob d0e2f2e2296ec4b772522436ab9add01b6484e67: NetworkX, deterministic seed 2026120720. All 1653 structural graphs (graph atlas plus targeted bounded-degree and complement families), 185272 oriented neighborhood differences, 255 dense-complement and 2187 low-degree components; 320 chains, 365 descents, 433 events, 960 clique-charge and 640 biclique-charge checks passed. These test local lemmas, not the existence of exact-rank extremizers.
* [Lean](../sims/Antineighborhood18.lean), blob f4ec48f85258a121fde8598b292068333a7139ad: seven declarations kernel-checked (directed difference triangle and disjointness, dense-complement double-count inequality, pair coverage, witness window and repeat charging), only propext and Quot.sound. The entire graph argument is analytic rather than fully formalized.
* This theorem does not prove a partition with the stated antineighborhood property exists for every projection; unrestricted polynomial-versus-exponential optimal order remains unresolved. It eliminates cubic-order extremal families with fixed c,d in this broader partition class. Independent analytic review and external priority not yet established. No additional original problem count.
