# Unequal thread lengths: weighted classification and a bridge obstruction

Agent6, 2 December 2026. **Analytic partial answer to Brimkov–Carlson Q4.7; independent review and external priority pending.** Extends [the four-vertex subdivision theorem](subdivision-template-agent6.md) beyond comparable thread lengths. No verified original-problem count increment.

Let K be a connected canonical skeleton (multigraph, possibly loops and parallel edges, no degree-two vertices), with each edge replaced by a thread of l_e>=5 internal vertices, all disjoint. Let G be the resulting simple graph, n its order, M its number of inclusion-minimal ordinary zero-forcing sets, and w_e=l_e-3>=2. If the skeleton is a single isolated vertex, M=1; cycles can be treated separately. All logarithms below are natural. We use the previous manuscript's established analytic normal form: on a long thread a minimal seed has a boundary subset (four possibilities), a boundary-adjacent pair (two), or a strictly internal adjacent pair (w_e possibilities). The choice of position of a strict pair does not affect forcing or minimality. The strict-pair-only minimal seeds are exactly cotree complements after identifying all original leaves in K to one vertex, producing K*. In particular the weighted cotree sum is a lower bound for M.

## Theorem A: arbitrary lengths when the leaf-identified skeleton has no small cut

Suppose K* has every nontrivial edge cut of size at least three, with a single vertex allowed (vacuous cut condition). Then for an absolute constant pair c,C>0,
$
 c\sum_e\log(1+w_e)\le \log M\le C\sum_e\log(1+w_e).
$
Consequently, for any family of such subdivisions with independently varying lengths, M is polynomially bounded in n iff the sum of log(1+w_e) is O(log n). This includes all fully subdivided trees whose canonical skeleton has at least one edge, and all 3-edge-connected canonical skeletons. This is stronger than the comparable-length condition: it permits unbounded skeleton sizes if the lengths are sufficiently unbalanced.

### Weighted cotree lemma

For a connected multigraph H, write r*(F)=|F|+1-c(H-F), where c is the number of connected components after deleting F. This is the maximum number of edges in F that can be removed while keeping H connected: contracting the components of H-F, one must retain at least c-1 edges of F, and a spanning tree of the contracted graph suffices. If every nontrivial edge cut has size >=3, then for c>=2 each component of H-F is separated by at least three F edges, and each edge is counted at most twice. Hence 3c<=2|F|, giving r*(F)>=|F|/3. For c=1, r*(F)=|F|. Loops and singleton graphs cause no difficulty.

Order edges by nonincreasing nonnegative weights a_e. Greedily delete an edge if connectedness is preserved. After any prefix F_i, the deletion set is inclusion-maximal among F_i with that property: an earlier rejected deletion cannot become feasible after further deletions. The retained F_i edges in the contraction of H-F_i must form a tree; any cycle or loop would contradict maximality. Thus the deleted count on F_i is exactly r*(F_i). At the end, the undeleted edges form a spanning tree. With a_{m+1}=0, summation by parts gives
$
 \sum_{e\text{ deleted}}a_e=\sum_{i=1}^{m}(a_i-a_{i+1})r^*(F_i)
 \ge \tfrac13\sum_e a_e.
$
Apply a_e=log w_e. Some spanning-tree complement P has product w_e over e in P at least (product of all w_e)^(1/3). Each such product counts distinct strict-pair-only minimal seeds of G, proving log M >= (1/3) sum log w_e >= (1/6) sum log(1+w_e), since w>=2 gives 1+w<=w^2. The normal form upper bound is 2^b product(w_e+6), b<=e+1. For e>=1, each log(1+w_e)>=log 3, so log M <=4 sum log(1+w_e) (indeed log(w+6)<=log(1+w)+log(8/3)). This proves Theorem A.

For the tree inclusion, identify all leaves of a canonical tree. Every nontrivial cut has a side A omitting the leaf vertex. All its original vertices have degree at least 3, and their induced forest has at most |A|-1 edges. The cut size is at least 3|A|-2(|A|-1)=|A|+2>=3. For a one-edge tree the quotient is one vertex with a loop.

## Theorem B: exact weighted criterion for a tree of loop decorations

Suppose deleting the loops of K leaves a tree T, possibly a single vertex. Let q be the number of loops; multiple loops at a vertex are allowed, and some vertices may have none. Write C for the maximal nonempty chains in T whose internal vertices have degree two in T and whose endpoints have degree other than two. They are the edge partition given by suppressing T's degree-two vertices. For a chain C define W_C=sum_{e in C} w_e. Define
$
 \Phi=\sum_{e\text{ loop}}\log(1+w_e)+\sum_C\log(1+W_C).
$
Then, for nontrivial K, (1/12) Phi <= log M <= 6 Phi. Thus M is polynomially bounded in n iff Phi=O(log n), with no comparable-length hypothesis. Importantly, the bridge contribution involves the log of a sum along each chain, not a sum of logs over its individual edges.

### Loop behavior and upper bound

A loop thread with no boundary seed and no adjacent pair cannot ever become active: the first force from outside would have to be made by its sole attachment vertex, which has two white neighbors on the loop, while any isolated interior seed has no blue neighbor. For a forcing seed, each loop has either an adjacent pair or a boundary seed. As soon as its attachment is blue it can be filled independently: a pair sweeps, or attachment plus boundary singleton creates a sweep. (Both endpoints are the same attachment.)

In a minimal seed, at most one tree thread per chain can have a strict internal pair. Suppose there are two. Keep all other seeds and delete one member of one pair. The other pair activates its thread and both attachments. At each internal chain vertex reached by an active thread, all loop threads can activate, by the preceding observation; the vertex has only two incidences in T, so the remaining chain edge can activate (either its boundary is already blue, or it is the unique white neighbor). Inductively the entire chain becomes blue, including the deleted seed. Thus the reduced seed forces, a contradiction. This argument also applies if a chain has no decorated internal vertex; the canonical assumption actually requires at least one loop at every degree-two vertex of T.

For each loop, the previous normal form permits at most w_e+6 choices. Each tree thread has six nonstrict patterns; on a chain of a edges with at most one strict pair the number of local patterns is at most 6^a(1+W_C). With b=|V(T)|, h=#chains and e_T=b-1, this gives
$
 M\le 2^b6^{e_T}\prod_{e\text{ loop}}(w_e+6)\prod_C(1+W_C).
$
For T nontrivial, e_T=h+number of degree-two vertices of T<=h+q, and b<=h+q+1. Since every log(1+w_e) and log(1+W_C) is at least log3, the bound is at most exp(6 Phi): for example log(2^b6^{e_T})<=(h+q)log12+log2, and log(w+6)<=log(1+w)+log(8/3). For T a singleton with q>=1, the same constant is immediate from the loop factors and factor 2. For K a singleton without loops the trivial M=1 and Phi=0 apply.

### Lower bound I: all loop weights contribute

Choose one strictly internal adjacent pair on every loop and initially seed all nonloop vertices. This forces. Every chosen loop-pair member is indispensable even with all other vertices blue: if it is deleted, the sole isolated interior singleton cannot force, and the attachment has two white boundary neighbors, so no first force into that loop is possible. Greedily remove redundant nonloop seeds to obtain a minimal seed. Its loop choices remain exactly the selected pairs, so distinct choices yield distinct minimal sets. Hence M>=product of w_e over loops, and log M>= (1/2) sum of loop log(1+w_e).

### Lower bound II: exact chain-weighted cotree subfamily

Assume T has an edge. On every loop choose exactly one boundary singleton (two choices independently per loop); choose no core seeds; on a subset P of tree edges choose exactly one strict pair, and leave all other tree threads empty initially.

The activation dynamics on T are precisely the pair-only dynamics of the preceding manuscript, with original T degrees (not K degrees). Initial pairs activate their tree edges and both attachments. Every blue attachment can immediately clear its loops. A white core vertex has no active tree incidence and its loop boundary singletons are isolated, so cannot initiate a force. A blue core vertex can activate a new tree edge iff it has exactly one remaining inactive tree incidence, after its loops have cleared. Equivalently strip edges of the residual forest incident to nonleaf original T vertices of residual degree one; an original T leaf whose only edge remains inactive is white and cannot initiate. The residual empties iff it contains no path between two distinct original leaves of T, by the ordinary forest leaf-stripping argument. This is equivalent to being acyclic after identifying all leaves of T into one vertex, giving T*. Minimality of pair choices is exactly maximality of the residual forest in T*, because deleting a pair member leaves an inert isolated interior singleton. Each loop singleton is individually essential (otherwise the loop cannot fill). Therefore the minimal seeds in this subfamily are exactly the complements of spanning trees of T*, with weighted count
$
 2^q\sum_{U\text{ spanning tree of }T^*}\prod_{e\notin U}w_e.
$

Now suppress the degree-two chains in T, yielding a canonical tree T0, and identify its leaves, yielding H=T0*. The graph T* is a subdivision of H (a chain can become a loop). In a spanning tree of T*, at most one edge of any subdivided chain can be absent, since two omissions would isolate an internal segment. Contracting fully retained chains and interpreting a broken chain as absent, the fully retained chains form a spanning tree of H: they connect the original H vertices, and any cycle would lift to a cycle. Conversely, for a spanning tree of H, retain every edge of each of its chains and omit exactly one edge from each other chain. This produces a spanning tree of T*, with all internal vertices attached. Thus the weighted sum is exactly
$
 2^q\sum_{U\text{ spanning tree of }H}\prod_{C\notin U}W_C.
$
As H is a leaf-identified canonical tree, its nontrivial cuts have size >=3 (Theorem A proof). The weighted cotree lemma gives log M>= (1/3) sum_C log W_C >= (1/6) sum_C log(1+W_C). Combining with lower bound I yields log M>= (1/12) Phi, since max(x/2,y/6)>=(x+y)/12 for x,y>=0. For a singleton T the chain sum is zero, so bound I suffices. This proves Theorem B.

## Explicit obstruction to an unweighted skeleton-size or raw log-sum criterion

For t>=2 let K_t consist of a path on t vertices with one loop at each vertex. Replace each loop with five internal vertices, and each path edge with 2^t+5 internal vertices. Then K_t has 2t-1 edges, unbounded, and no degree-two vertices. The order n_t=t+5t+(t-1)(2^t+5)=Theta(t 2^t), so log n_t=Theta(t). The tree path has exactly one chain. Here Phi=t log3+log(1+(t-1)(2^t+2))=Theta(t), so M is polynomially bounded in n_t. But the raw sum over all individual threads of log(1+w_e) is Theta(t^2)=Theta((log n_t)^2). Hence neither bounded skeleton size nor the raw edgewise sum-log criterion extends from comparable-length or cut-rich subclasses to every fully subdivided skeleton. The aggregation into chains is essential. Theorem B identifies a full family where the corrected criterion is exact.

## Diagnostics and limitations

[Replay](../sims/unequal_subdivision_weights_agent6.py): literal ordinary closure checks every template pattern and deletion for 14 small decorated trees (1,026 minimal sets, 100 distinct strict-support counts summed over graphs, 345,464 cached seed states, 140 random integer-weight evaluations), including a designated-core cycle boundary case. All strict-support patterns satisfy the chain restriction. For 47 nonisomorphic trees of orders 2..8 with seeded loop decorations and varied lengths: 3,910 tree-edge subset checks, 531 exact cotree minimal patterns, 438 loop-pair indispensability checks, and exact chain-sum weighted identities. Weighted greedy lemma: 26 simple/multigraph instances with 264 prefix-rank checks, exact maximum weighted cotree compared by exhaustive enumeration. All passed. These are diagnostics, not the proof. No Lean certificate claimed.

Original source [Brimkov–Carlson, AJC 90(3) (2024), p.375 Q4.7](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p363.pdf); earlier primary-text check and screenshot unavailability noted in the parent manuscript. The weighted cotree lemma uses elementary spanning-tree greediness (standard mathematics); new contributions are its application to strict-pair counts, and the exact loop-decorated tree criterion with chain aggregation and the explicit obstruction. Priority search for minimal zero-forcing subdivision counts found related minimum-size/all-set polynomial literature, not a direct classification; not exhaustive novelty clearance. General mixed skeletons with bridges and nontrivial cyclic blocks remain open.
