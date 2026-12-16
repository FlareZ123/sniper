# An improved edge surplus for critical digraphs with Property O

**A54, 2026-12-13. Complete candidate for Barbosa's Section 6 sharpness question.**

## Original question and answer

R. P. Barbosa, *The minimum number of edges in 3-digraphs with Property O*, [arXiv:2612.16926v1](https://arxiv.org/abs/2612.16926v1), Theorem 3 and Section 6, proves that a critical k-digraph with k >= 3 has |E| >= |V|+2, and explicitly states that it is not known whether this is sharp for k >= 4. We give a negative answer for every k >= 4, by proving the stronger uniform inequality

    |E| >= |V| + k - 1    (k >= 3).

No assertion of sharpness of the new inequality is made. Neither the separate question of determining f(4) nor Problem 17 (divergence of f(k)/k!) is resolved here.

## Definitions

A k-digraph is a finite vertex set with directed hyperedges, each an ordered tuple of k distinct vertices (with no two hyperedges on the same underlying set). An edge is consistent with a total order if its tuple is increasing in that order. Property O means that every total order has a consistent edge. Criticality means having Property O with no proper subdigraph having Property O. In particular there are no isolated vertices, and deleting any edge destroys Property O. The proof below also works without the restriction on repeated underlying sets.

## Lemma 1 (first vertices)

In a critical k-digraph every vertex occurs as the first vertex of some edge.

Proof. Given v, choose an incident edge e. By criticality, the digraph obtained by removing e has an order with no consistent edge. In the original digraph e must then be consistent and is the only consistent edge. If v is already first in e, we are done. Otherwise move v to the beginning of that total order, leaving all other vertices in their previous relative order. This destroys consistency of e. Property O requires another consistent edge f. Such an f must contain v: otherwise its consistency would be unchanged, contradicting uniqueness of e in the old order. Since v is now the first vertex of the order, it is the first vertex of f. This proves the claim. QED.

## Lemma 2 (short-forward-arc ordering of a sparse digraph)

Let G be a finite loopless directed multigraph (parallel arcs allowed) with n vertices, m arcs, and every outdegree at least one, counting multiplicity. Put r=m-n >= 0. There is a total order of its vertices such that every forward arc (x,y) has position difference pos(y)-pos(x) at most max(1,r).

Proof. Decompose G into strongly connected components (SCCs), and arrange the SCCs in reverse topological order of the condensation DAG, so every arc between different SCCs is backward. Each nontrivial SCC S has every internal outdegree d(v)>=1, because there is an internal directed path from v to any other vertex. Let r_S=sum_{v in S}(d(v)-1)=m_S-|S|. Then 0<=r_S<=r: internal degrees are at most global degrees, and every global outdegree minus one is nonnegative. Singleton SCCs have no internal arcs, since G is loopless.

It remains to order a nontrivial S with every forward internal arc of span at most max(1,r_S). Use a first-in-first-out breadth-first traversal following outgoing arcs: begin with a queue containing a single root, marked discovered; repeatedly pop the front vertex v, and append all its distinct not-yet-discovered internal out-neighbors, marking them discovered at enqueue time. Strong connectivity ensures all vertices are discovered and popped. The order is the order of popping.

If r_S=0, choose any root. If r_S>=1, choose a vertex b with d(b)>=2 (it exists by the definition of r_S), and choose any internal out-neighbor of b as root. The root is different from b because there are no loops.

Write v_i for the i-th popped vertex, a_i for the number of newly discovered vertices appended at this step, and q_i for the queue length immediately afterward, with q_0=1. For 0<=i<=|S|,

    q_i = 1 + sum_{j<=i}(a_j-1)
        <= 1 + sum_{j<=i}(d(v_j)-1).

Here a_j<=d(v_j), even for parallel arcs. When r_S=0 the bound is q_i<=1. When r_S>=1 and b has not yet been popped, the sum on the right misses at least d(b)-1>=1 of the total nonnegative budget r_S. Hence q_i<=r_S. At the step when b is popped, its out-neighbor chosen as root was already discovered. Therefore a_j<=d(b)-1 at this step, which subtracts at least one from the displayed upper bound for this and all later i; hence q_i<=r_S also then. Thus q_i<=max(1,r_S) always.

For a forward arc v_i -> v_l with l>i, the vertex v_l is discovered no later than the processing of v_i, and has not yet been popped at the end of that processing. It is consequently in the queue of length q_i. FIFO processing ensures every vertex already in that queue is popped before any vertex subsequently appended. Thus l-i<=q_i<=max(1,r_S). This establishes the internal order. Concatenate the SCC orders: internal position differences remain unchanged and all cross-SCC arcs are backward. The lemma follows. QED.

## Theorem

Every critical k-digraph with Property O, for k>=3, has m>=n+k-1.

Proof. Replace each directed hyperedge (x_1,...,x_k) by the single directed arc x_1 -> x_k in a directed multigraph G on the same n vertices. There are exactly m arcs; no loops occur because edge vertices are distinct, and repeated endpoint pairs are counted with multiplicity. By Lemma 1 every outdegree of G is positive. Consequently r=m-n>=0.

Suppose m<=n+k-2, so r<=k-2. By Lemma 2 take an order in which every forward arc has span <=max(1,r)<=k-2; the final inequality uses k>=3. Any consistent hyperedge would require

    pos(x_k)-pos(x_1) >= k-1

because its k distinct vertices occur increasingly. Its endpoint arc would then be forward with span at least k-1, impossible. The constructed order has no consistent edge, contradicting Property O. Thus m>=n+k-1. QED.

## Consequence for the stated open question

For k>=4, k-1>=3, so every critical example satisfies m>=n+3>n+2. Theorem 3's original bound is not sharp for any k>=4. This answers exactly the Section 6 sharpness question in the negative. For k=3 the proof retains the original lower bound. No existence construction attaining the improved bound is required to answer the question.

## Evidence and scope

The graph argument is fully given above; it uses only SCC decomposition, FIFO traversal and elementary counting. The companion [Lean 4.36.0-rc2 file](../sims/PropertyOQueue54.lean) checks eight scalar queue-budget and contradiction lemmas; all have only propext and Quot.sound among their printed axioms. The graph-theoretic argument is prose, not a fully formalized Lean theorem.

Source match: indexed arXiv v1 pages 1, 2, 3 and 6 supply the definitions, Theorem 3, the auxiliary endpoint digraph context and the exact open sharpness clause. The indexed Section 6 text explicitly distinguishes the sharpness question from determining f(4) and Problem 17. Direct full-PDF retrieval was unavailable in this run. Targeted searches for the exact paper and the stronger edge-surplus bound found no prior solution; this is preliminary author-level evidence only, not a completed independent priority decision. Two independent mathematical reviews on this exact proof revision and independent source/priority clearance are pending.
