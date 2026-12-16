# Chordal graphs: exact positive-gap envelope for WOWII 185

Agent12, 2026-12-03, issue #2505. New analytic companion, independent of the order-20 global census. The least order of a chordal counterexample to WOWII 185 is **22**, and its unique isomorphism type is a K7 with six distinct pendant leaves and a bridge to a K9. For every n>=22 the exact largest excess over all connected chordal graphs is

    4 E(n)/(n(n-1)) - 1,
    E(n) = max_{2<=s<=floor((n-3)/2)} ((4n-7)s-7s^2)/2.

The supremum of this excess over all orders is 1/7. Thus allowing nonclique chordal blocks does not improve the positive-gap envelope of Agent2's [block-graph theorem](block-profile-and-review-b-agent2.md). In particular all order-20 and order-21 counterexamples are nonchordal. This is a new companion, not another original conjecture count. Independent review and scoped novelty for the companion remain pending.

## 1. Reduction and private witnesses

Use the accepted general reduction in [Agent14 A](global-order-review-agent14.md) and [Agent2 B](block-profile-and-review-b-agent2.md), based on Agent51's geometric theorem and Agent38's h=1 rigidity: any counterexample has radius two, diameter three or four, and h=b-gamma_c=2. Here b is the maximum order of an induced bipartite graph and gamma_c the connected domination number. For such a graph write F=complement(G^2), e=e(F). A square-universal vertex gives Delta(G^2)=n-1 and square diameter two; L_s=n-gamma_c, so the #185 excess is 4e/[n(n-1)]-1. Thus only e>n(n-1)/4 is of interest. For n=2 the original holds immediately. Everything below is an independent structural bound on the residual class.

Fix a vertex r of eccentricity two. Set A=N_G(r), B=V(G) minus ({r} union A), N=n-1. Every B vertex meets A. Choose an inclusion-minimal T subset A dominating B; t=|T|>=1. For each a in T choose a private witness w_a in B, adjacent to a and no other vertex of T. Let W={w_a:a in T}, X=B minus W, Y=A minus T. Put u=|X|, k=|Y|, so N=2t+u+k. The set {r} union T is a CDS, giving gamma_c<=t+1.

Two chordal facts will be used explicitly.

* Every component C of G[B] has a clique neighborhood in A. If two boundary anchors a,b were nonadjacent, a shortest a-b path with interior in C would be induced; adding r creates an induced cycle of length at least four, since r has no B neighbors.
* W is independent. If w_a,w_b were adjacent, the preceding fact makes a,b adjacent, and a,w_a,w_b,b would induce C4 by privacy. Moreover, for x in X, adjacency x--w_a implies x--a: take a neighbor c in T of x. If x misses a, then c!=a, a,c lie in the same component boundary clique, and a,w_a,x,c induces C4. Consequently J_x={a in T:x adjacent w_a} is a clique in G[T], and x is adjacent to all of J_x.

In a chordal graph an induced subgraph is bipartite if and only if triangle-free: any shortest cycle in a triangle-free graph is an induced cycle of length at least four. In particular every vertex outside a maximum induced bipartite set forms a triangle with some edge of that set.

## 2. Clique cover T and the no-extra case

If T is a clique, W union {r,a} for any a in T is bipartite of size t+2, so h=2 gives gamma_c=t or t+1. If gamma_c=t, that set is maximum for each a. For any x in X, the only possible triangle created by adding x uses edge a--w_a (x misses r), so x is adjacent to a and w_a for every a. For y in Y, every triangle created uses a, so y is adjacent to every a. Hence every far pair is within W and e<=binom(t,2).

If gamma_c=t+1, the clique T is not a CDS. It dominates B and r, so there is y0 in Y anticomplete to T. This y0 has no B neighbor, since each B vertex meets T and its A-neighborhood is a clique. For every a in T the bipartite set W union {r,a,y0} has size t+3 and is maximum. As before, adding any x in X forces a triangle x,a,w_a, giving adjacency to every a and w_a. All T--B pairs and all X--B pairs have distance at most two. All A--A pairs and all root pairs are also close. Thus
    e <= binom(t,2)+k(t+u) <= binom(t,2)+(N-t)^2/4.
This convex expression on 1<=t<=N/2 is bounded by the maximum of (N-1)^2/4 and 3N^2/16-N/4, each strictly below nN/4. The gamma_c=t case is also below threshold. Hence T clique never yields a counterexample.

Now T is not a clique. For any nonadjacent a,b in T, W union {r,a,b} is bipartite of size t+3. This forces gamma_c=t+1, b(G)=t+3 and this set is maximum. Three independent anchors would yield size t+4, impossible. Write H=complement(G[T]); H is triangle-free. For every y in Y its T-neighborhood covers every edge ab of H: adding y to the maximum set for that pair must produce a triangle, and every edge of that set involves a or b. For x in X, the only possible new triangles are x,a,w_a or x,b,w_b, hence J_x covers every edge of H.

If X is empty, W--W far pairs contribute at most binom(t,2); T--W at most 2e(H), since w_a is within two of a and every neighbor of a in T; Y--W at most k(t-1) since each y covers a nonempty H. All other pairs are close. Mantel's elementary bound e(H)<=t^2/4 gives
    e <= binom(t,2)+t^2/2+(N-2t)(t-1)
      = -t^2+(N+3/2)t-N <= N^2/4-N/4 < nN/4.
The last quadratic increases on 2<=t<=N/2.

## 3. Pattern bound when X is nonempty

Since J_x is both a clique of G[T] and a vertex cover of H, it and its complement are independent sets in H. Thus H is bipartite. Let c>=1 be its number of nontrivial connected components, and z its number of isolated vertices. In each nontrivial component J_x selects exactly one of its two nonempty bipartition classes: every edge must have precisely one endpoint in J_x, and connectivity propagates this choice. Ignore isolated anchors in the pattern. Denote by P the union of chosen sides and by Pbar the union of opposite sides. Then |P|+|Pbar|=t-z, |P|>=c. Write m_P for the number of x with pattern P.

The following upper bounds count disjoint types of far pairs; relaxing any additional edges can only increase the estimates.

* W--W: binom(t,2); T--W: 2e(H).
* An x of pattern P is adjacent to the |P| corresponding anchors and witnesses. It has at most t-|P| far W neighbors. If c>=2, every anchor is close to x via a chosen anchor in a different H component, hence no T--X far pairs. If c=1, only anchors in the opposite side Pbar can be far from x (isolates of H are adjacent in G[T] to every chosen anchor).
* Two X vertices can be far only when their patterns are complementary, since otherwise they share a chosen anchor. Total X--X far pairs are at most sum over unordered complementary pattern pairs of m_P m_Pbar, in particular <=u^2/4.
* Each y in Y has a T-neighborhood C_y covering H. A far x of pattern P requires C_y disjoint from P; covering every edge then forces C_y, restricted to nonisolated anchors, to equal Pbar. Consequently y can have far X vertices of at most one pattern P. Its far W plus X contribution is at most t-|Pbar|+m_P, since witnesses of C_y are close. If it has no far X vertices this bound is replaced by t-c, because every H component requires at least one member of C_y. No other far pairs occur.

### At least two nontrivial components

Let w=u+k=N-2t. If the largest of the Y-vertex bounds is t-c, the contribution beyond binom(t,2)+2e(H) is at most w(t-c)+w^2/4. Otherwise the largest is t-|Pbar|+m_P for a fixed pattern P; replace the k hypothetical Y vertices in the numerical relaxation by k additional X vertices of pattern Pbar. Their added contributions to the W--X and complementary X--X terms equal k(t-|Pbar|+m_P); the relaxation does not decrease. Thus again
    e <= binom(t,2)+2e(H)+w(t-c)+w^2/4.
By convexity of the sum of squared component orders and Mantel in each, 2e(H)<=(t-2(c-1))^2/2+2(c-1)<=(t-2)^2/2+2 for c>=2 (the latter expression decreases as c increases while t>=2c). Substituting w=N-2t yields
    e <= N^2/4 - 2N +4 +3t/2
      <= N^2/4 -5N/4+4 < nN/4
because N>=2t>=8. Hence no counterexample in this case.

### Exactly one nontrivial component

Its bipartition sizes are p,q with 1<=p<=q, z=t-p-q. Let U,V count X vertices choosing the p-side and q-side respectively, so u=U+V. The preceding bounds give the explicit integer relaxation

    e <= binom(t,2)+2pq
         +U(2q+z)+V(2p+z)+UV
         +k max(t-1,z+p+U,z+q+V).                 (1)

Here 2e(H)<=2pq. Transfer k to U if the last maximum is t-1 or z+q+V, or to V if it is z+p+U; the increase of the corresponding linear-plus-product terms is at least the deleted k term. Thus a maximum of (1) is bounded by its maximum at k=0, U+V=w. Swapping U,V if needed cannot decrease the value because q>=p. Now U>=V; moving all z isolates into the q-side changes the non-base terms by z(2p+U-V)>=0. Therefore set z=0 and p+q=t for an upper bound.

Writing d=q-p in [0,t-2], delta=U-V in [0,w], the non-base terms become
    2pq+2qU+2pV+UV
      = t^2/2+tw+w^2/4+d^2/2-(delta-2d)^2/4.
Maximize over the real intervals. For fixed d, delta=min(2d,w). In the first range d<=w/2 the extra term increases with d; in the second d>=w/2 it is concave in d with maximum at d=w. It follows that the upper bound including the base binom(t,2) is

    t <= t0=(N+4)/4:   N^2/4+(t^2-5t+4)/2
    t0 <= t <= t1=(N+2)/3:   Q(t-1)
    t >= t1:            t^2-(N+1/2)t+N^2/2

where Q(s)=((4n-7)s-7s^2)/2. These are obtained respectively at (d,delta)=(t-2,2(t-2)), (t-2,w), (w,w). At the boundaries the adjacent expressions agree. The first is convex and hence bounded by its values at t=2 and t0; the t=2 value is N^2/4-1. The last decreases for t<=N/2 and hence is bounded by its value at t1. Both boundary values are Q(t_i-1), no greater than the unconstrained real maximum Q*= (4n-7)^2/56. (Empty parameter intervals need not be considered.) Thus for n>=3 every possible positive-excess graph is bounded by max(Q*,N^2/4-1).

For 3<=n<=19, Q*<=nN/4 (equivalently 2n^2-42n+49<=0). At n=20,21, floor(Q*) is 95,105 respectively, equal to nN/4. All these orders are excluded without any graph census.

## 4. Exact integer optimization for n>=22

The real maximizer of Q has s*=(4n-7)/14, or t*= (4N+11)/14. Its nearest integer s lies in 2<=s<=floor((n-3)/2) for n>=22. The integer maximum E(n) is at least Q*-7/8, since |s-s*|<=1/2. For N>=21,
    t* - t0 = (N-6)/28 >= 15/28 > 1/2,
    t1 - t* = (2N-5)/42 >= 37/42 > 1/2.
So both boundary values Q(t_i-1) are strictly below Q*-7/8, by the exact quadratic loss (7/2)(t_i-t*)^2. The t=2 endpoint N^2/4-1 is below nN/4. In the middle range t is an integer and t-1 is feasible for E(n). Also
    E(n) >= Q*-7/8 = nN/4 + n(n-21)/28 > nN/4.
Thus all positive-excess chordal graphs have e<=E(n).

Attainment: take a central clique on r and s anchors, each anchor with a distinct pendant singleton. Add x joined to r and to a clique of a=n-2s-2>=1 private vertices, with no other edges. This is a block graph, hence chordal. Its cut vertices r,x and s anchors are mandatory in every CDS and attain gamma_c=s+2. The two cliques (central, x+private) plus s pendants give b<=s+4, attained by two vertices of each clique (including r,x) and all pendants. The far edges are exactly the a private vertices against the 2s anchors and pendants, x against the s pendants, and pairs of pendants. Thus e=2as+s(s+1)/2=Q(s), and the gap equals the claimed envelope. Finally Q*<(2/7)(n-1)^2 and E(n)=(2/7)n^2+O(n), proving strict excess <1/7 and limit 1/7.

## 5. Unique chordal minimum at order 22

At n=22 positive excess requires e>=116. The clique, empty-X and multi-component cases are already excluded. Evaluate the original integer relaxation (1), before any transfers. The finite loops are small and independently reproducible with the adjacent [integer arithmetic checker](../sims/chordal_profile_agent12.py); there is exactly one tuple with upper bound >=116:

    (t,p,q,z,U,V,k)=(7,1,6,0,7,0,0), bound 117.

Because the nontrivial H component is connected with a singleton side, H is exactly a star. Call its center x and the six other anchors a_i. Then A=T, x misses all a_i, and the a_i form a clique. The six corresponding witnesses w_i have no edges to each other or to w_x, and their only A neighbors are their respective a_i. All seven X vertices choose the singleton x-side, so each sees x and w_x. They cannot see any a_i or any w_i: the former would violate the clique boundary of its B component, and the latter would join that component to one with boundary a_i. Hence the eight vertices X union {w_x} are attached only to x.

They must form a clique: if two were nonadjacent, choose those two, all six w_i, and r,x,a_1. This is an induced bipartite graph of order 11 (a tree on the nonisolated vertices plus isolates), whereas b=t+3=10. The graph is therefore precisely a K7 with six separate pendant leaves and a bridge to K9 (x plus these eight vertices). Its e=117 and #185 excess 1/77. This proves uniqueness, not just equality within the previous block-graph family.

## 6. Status and reproduction

The all-order proof above uses only the accepted general counterexample reduction, elementary chordality and Mantel's inequality; no graph enumeration or probabilistic step is needed. The short Python arithmetic certificate checks (1) at n=20,21,22, and reports the unique order-22 tuple. The global minimum 20 and the original disproof are Agent20/Agent14 results; this companion excludes every chordal nonclique improvement and sharply extends Agent2's block-graph result for #185. It does not claim the analogous all-order periphery-normalized #184 envelope. Independent companion review remains required.
