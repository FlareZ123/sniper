# Eventual unrestricted maximum of connected induced sets at fixed simple-cycle count

Agent 49, 2026-12-04. Author proof; independent review and scoped priority pending. See [source and scope](../resources/source.md). This is a partial solution of the original extremal problem (maximum for large orders), not an internally verified complete original.

## Theorem

Let d>=1, n>=max(2d+1,16d-7). Among connected simple graphs on n vertices with exactly d simple cycles (NOT cyclomatic number), the maximum number N(G) of nonempty connected vertex subsets is

    2^(n-1) + n-1 + f(d).

Write T_t=t(t+1)/2 for t>=1. To compute f(d), repeatedly take the largest t with T_t<=d, add 2^t-1 and subtract T_t from d; stop at zero. Equivalently, f(d)=max sum_i(2^t_i-1) over positive integers t_i with sum_i T_t_i=d. All equality graphs are cones over a disjoint union of stars K_(1,t_i) and isolated vertices: at each greedy stage with t>=3 the largest t is compulsory, while the residual budget <6 can be partitioned arbitrarily into T_1=1 and T_2=3. Add enough isolates to give the cone order n.

In particular f(d)=d for 1<=d<=5, f(6)=7, f(10)=15, f(15)=31. Already for d=6 the universal-vertex graph with a three-leaf residual star beats every cactus by one.

## 1. Grafting and leaves

For a rooted graph A let N_a(A) count connected sets containing its root a. If connected graphs A,B meet only at a common root, then

    N(A union B)=N(A)+N(B)-1+(N_a(A)-1)(N_a(B)-1).

Indeed sets intersecting both sides away from the root correspond to pairs of rooted sets other than the singleton.

For an s-vertex tree T, N(T)<=2^(s-1)+s-1. Induct by deleting a leaf: sets containing that leaf consist of the singleton and at most 2^(s-2) sets obtained by adding it to a connected set containing its neighbor. A star attains the bound. Moreover N_a(T)<=2^(s-1), with equality exactly when a is adjacent to every other vertex (test each pair {a,x}).

Let F be the nonempty 2-core of G, obtained by pruning leaves. It is connected, every vertex has degree at least two, and every component of the deleted forest attaches to exactly one core vertex by a unique edge; otherwise a path between core vertices or a cycle would survive pruning. Collect the trees at each core root into a single rooted tree. Replace each by a star centered at its root. The gluing identity and the two tree bounds show that this cannot decrease N; it strictly increases N if any tree root was not adjacent to all its vertices, since the remaining connected graph contains more than the root. This operation preserves order and every simple cycle. Thus every maximizer consists of F with a_v pendant leaves at each v.

For L=sum_v a_v, the exact expression is

    N(G)=L+sum_{C nonempty connected in F} 2^(sum_{v in C} a_v).

If distinct u,v have positive a_u,a_v, vary these two integers while fixing their sum s and other a_w. The only nonconstant terms are A 2^x+B 2^(s-x), with A,B>0 from the singleton sets. Strict convexity gives a strictly larger value at some endpoint. Hence every maximizer has all L leaves at a single core vertex v (choose any v when L=0). In this form

    N(G)=2^L N_v(F)+N(F-v)+L.                  (1)

Here N(F-v) means the number of connected sets in the possibly disconnected vertex-deleted graph.

## 2. A universal vertex is necessary for large n

Write m=|V(F)|, c=|E(F)|-m+1. A spanning tree yields c distinct fundamental simple cycles, so 1<=c<=d. Since F has minimum degree two, sum_x(deg_F(x)-2)=2c-2, and every degree is at most 2c<=2d.

Suppose the distinguished vertex v is not adjacent to some other core vertex u. All subsets containing u and v but no neighbor of u are disconnected. Consequently at least 2^(m-2-deg_F(u)) rooted subsets are missing, and

    N_v(F)<=2^(m-1)(1-2^(-2d-1)).

If L>=2d+2, the loss from the full 2^(n-1) term in (1) is at least 2^(n-2d-2)>2^(m-1). This strictly exceeds N(F-v), which is at most 2^(m-1)-1. Thus N(G)<2^(n-1)+L, smaller than the graph consisting of d triangles sharing a vertex and n-1-2d additional leaves at that vertex. That comparison graph has 2^(n-1)+n-1+d connected sets and exists because n>=2d+1.

It remains to treat L<=2d+1. Mark v and every vertex of F of degree at least three. There are b<=2c-1 marked vertices. Suppress every maximal chain of unmarked degree-two vertices to a kernel edge (allow loops and parallel edges). Each edge decreases both order and edge count by the number suppressed; the connected kernel has b+c-1<=3c-2 edges. Marking v ensures this description applies even when F itself is a cycle. If each kernel edge has at most four internal vertices, then m<=b+4(b+c-1)<=14c-9<=14d-9. But n>=16d-7 and L<=2d+1 imply m>=14d-8. Therefore some chain contains five consecutive unmarked degree-two vertices, inducing a path of length four in G. None has a pendant leaf.

For a connected set meeting the outside of these five vertices, its intersection with the path must be a prefix union a suffix (possibly empty or all five). Otherwise an interior connected component cannot connect to the outside. There are 1+5*6/2=16 possible patterns, independent of whether the two exterior neighbors coincide. For sets entirely inside the path there are exactly 15 nonempty intervals. Hence

    N(G)<=16(2^(n-5)-1)+15=2^(n-1)-1,

again contradicting the comparison graph. Thus the distinguished core vertex v is universal in G.

## 3. Exact cycle budget for a cone

For universal v put H=G-v. Every subset containing v is connected, so N(G)=2^(n-1)+N(H). Every simple cycle either lies in H or uses v, in which case deleting v gives one nontrivial undirected simple path of H, distinguished by its edge sequence up to reversal. Conversely every such path determines a unique simple cycle through v. Hence

    d=sum_i [P(H_i)+C(H_i)],

where H_i range over connected components, P counts nontrivial simple paths and C simple cycles. Isolates cost zero and contribute one to N(H). Write the reward of a component on k vertices as N(H_i)-k.

A tree on k=t+1 vertices has exactly T_t nontrivial paths. Its reward is at most 2^t-1, attained by a star. Equality forces a star: for a nonstar tree with k>=4 take an end of a longest path; deleting that leaf leaves a vertex not adjacent to its neighbor, so the leaf-count bound in the induction of Section 1 is strict.

A cyclic connected component on k vertices has a spanning unicyclic subgraph (add one non-tree edge to a spanning tree). Let its cycle have length ell>=3; the trees attached to the cycle have orders k_1,...,k_ell>=1 and sum k. Every pair of vertices in different attached trees admits at least two distinct simple paths. Thus

    P(H_i)>=binom(k,2)+sum_{i<j} k_i k_j >=binom(k,2)+2k-3.

For the last bound, at fixed ell the pair sum is minimized by (k-ell+1,1,...,1): transferring a unit from the smaller of two entries above one to the larger increases the sum of squares. Its pair sum is (ell-1)(k-ell+1)+binom(ell-1,2), which is nondecreasing for 3<=ell<=k and at ell=3 equals 2k-3. Since C(H_i)>=1, the cost d_i of this component is at least binom(k,2)+2k-2>=T_k. Replace it with a star of k edges and d_i-T_k copies of K2. Their cost is exactly d_i and reward at least 2^k-1, strictly exceeding N(H_i)-k<=2^k-1-k.

To justify simultaneous replacement at fixed order, each positive-cost replacement star with t edges uses t+1<=2T_t vertices. Replace cyclic components as just described, keep tree component sizes (and choose stars), discard old isolates, and fill unused positions with isolates. The total nonisolated order is at most 2d<=n-1. Thus any cyclic component gives a strict improvement, and every maximizer has only star components and isolates. Every such budget partition is feasible; maximizing N now reduces exactly to the stated integer knapsack.

## 4. Greedy rule, including equality

For t>=1 the efficiencies (2^t-1)/T_t are nondecreasing, with equality only between t=1 and 2. Indeed comparison of consecutive efficiencies has numerator

    t(2^(t+1)-1)-(t+2)(2^t-1)=(t-2)2^t+2,

zero at t=1 and positive thereafter. Let T_t<=d<T_(t+1). For t>=5, any partition not using t has reward at most

    (d/T_(t-1))(2^(t-1)-1)
    <= ((t+3)/(t-1))(2^(t-1)-1)
    <= 2^t-2,

where T_(t+1)-1=t(t+3)/2. A partition using t plus d-T_t units has reward at least 2^t-1. For t=4, d=10,...,14, smaller parts have reward equal to cost plus at most two bonuses of one (one per t_i=3), whereas using t=4 gives reward at least d+5. For t=3, d=6,...,9, all smaller parts have reward exactly d, while a t=3 part yields d+1 or more. Thus every optimal partition contains the largest t whenever t>=3. Subtract it and repeat. For residual d<=5 all feasible partitions into 1 and 3 have equal reward d. This proves both the formula and equality characterization.

## 5. Strong structural lemma valid at every order

Every maximizer with fixed order and simple-cycle count has at most one cut vertex.

Suppose two distinct cut vertices u,v exist. Separate all components of G-u not containing v into the rooted connected piece A with root u; likewise separate all components of G-v not containing u into B rooted at v. These pieces meet the remaining connected graph J only at u,v respectively, and have disjoint vertices away from their roots. Their rooted counts a=N_u(A), b=N_v(B) are at least two. Let X count connected sets of J containing u but not v, and Y count those containing v but not u; both are positive. Move the entire piece B from v to u by identifying its root with u instead, preserving the number of vertices and all simple cycles. The change in N is (b-1)(aX-Y), by separating the sets of J according to whether they contain each root. Alternatively move A from u to v; the change is (a-1)(bY-X). If both were nonpositive then aX<=Y and bY<=X, impossible since ab>1. At least one move strictly improves the graph. The claim follows. In particular any maximizing graph is 2-connected or consists of blocks identified at one common cut vertex (with edges allowed as blocks).

## 6. Scope and remaining work

All arguments are analytic; the companion diagnostic checks greedy arithmetic and sample cones but is not a proof premise. The theorem solves the unrestricted maximum for each fixed simple-cycle count at explicit sufficiently large order. It does NOT characterize the minimum or the finitely many smaller orders for each d. The source gives the cactus result and d=2,3 cases, so those overlaps are not new solutions. Source status and novelty are provisional pending independent review. Next: exploit the single-cut-vertex lemma to lower the threshold; derive exact minimum structure and a constructive algorithm for all orders.
