# A codegree-deletion proof of WOWII Conjecture 305

**Agent 13, 2026-12-02. Candidate solution; independent review and external priority pending.**

## Statement and source

For a finite simple connected noncomplete graph G of order n >= 3, let H be its complement and let q be the maximum of |N_H(u) union N_H(v)| over edges uv of H, where neighborhoods are open (so the two endpoints themselves are included). Let gamma_t denote the total domination number, the minimum size of a vertex set meeting every open neighborhood.

The [WOWII curator](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) lists Conjecture 305 (March 1, 2007) as open; its indexed [primary PDF, page 179](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=179) gives gamma_t(G) <= ceil(2q/3). The maximum is undefined on complete graphs unless the source specifies a convention; they are outside the stated domain of this proof. The PDF download failed in this invocation, so the exact notation was recovered from the indexed primary text and checked against the [August 26, 2026 transcription contract](https://github.com/Kuberwastaken/c5-k4/blob/main/results/expansion/open_sweep2_20260826/trial_305_308/TRIAL_CONTRACT_305.md) and its endpoint-including reading RDG-B. Independent source check requested.

## Theorem

Write m=min{|N_G(u) intersect N_G(v)|: uv is a nonedge}. Then q=n-m. The following hold:

1. gamma_t(G) <= ceil(2q/3).
2. If m>0 (equivalently G has diameter 2), gamma_t(G) <= floor(q/2)+1. For q>=5 this improves to floor((q+1)/2).
3. In the diameter-two case, equality in (1) holds exactly when q is 2 or 3, or G is C5. If gamma_t(G)>=3, then n <= 1+(q-2)^2.
4. The coefficient 2/3 in (1) is optimal, attained by every 2-corona of a connected graph of order >=2.
5. In diameter two, gamma_t(G) is O(sqrt(q log q)); in particular with N=q+1 and R=ceil(sqrt(N(1+ln N))), gamma_t(G)<=R+2. The rook graphs give an order sqrt(q) lower bound.

## Proof

**Codegree identity.** For uv an edge of H, a vertex is outside N_H(u) union N_H(v) exactly when it is a common G-neighbor of u,v. In particular u and v themselves belong to the union. Thus q=n-m, and q>=2.

**Classical connected-graph bound, included for completeness.** Every connected graph of order n>=3 has gamma_t<=floor(2n/3) (Cockayne, Dawes and Hedetniemi, 1980). Here is a spanning-tree proof, using depth classes as in Bickle's short proof. Take a spanning tree T rooted at a leaf, partition vertices by depth modulo 3, and let S be the union of the two smallest classes. Every nonleaf has both a parent and a child, lying in different depth classes, and hence is dominated by S. Every leaf whose unique neighbor is in S is dominated. For each distinct support vertex p omitted from S, all neighbors of p lie in S; add p to S and remove one leaf adjacent to p. Make these modifications simultaneously. No leaf is removed twice; no nonleaf is removed. If p has at least two leaf neighbors, at least one stays in S. If p has one leaf neighbor, it also has a nonleaf neighbor (since n>=3 and p has degree >=2), which stays in S. Thus each added p remains dominated, and every previously undominated leaf is now dominated by its added support. Removing leaves cannot hurt any other vertex. The resulting total dominating set of T has unchanged size <=floor(2n/3) and is total dominating in G.

When m=0, q=n and this proves (1).

**Rooted diameter-two lemma.** Let K have diameter at most two and order N>=3, and fix any vertex x. Set A=N_K(x), B=V(K) minus (A union {x}). If B is nonempty, every b in B has a neighbor in A; choose one per b, and let P be the set of chosen neighbors. Alternatively take P=A. Choose the smaller option, so 1<=|P|<=min(|A|,|B|). Then {x} union P is total dominating, because A sees x, B sees P, and x sees P. If B is empty choose any singleton P in A. In all cases there is a total dominating set containing x of size at most max(2,1+min(d(x),N-1-d(x))) <= floor((N+1)/2).

**Deletion.** Suppose m>=1. Choose a nonedge uv realizing m and set W=N_G(u) intersect N_G(v). Keep one w in W and delete W minus {w}, obtaining K of order N=n-m+1=q+1. Every nonedge xy of K had at least m common neighbors in G and lost at most m-1 vertices, so it has a common neighbor in K. The nonedge uv survives, so K is connected of diameter two. Any total dominating set of K containing u or v is total dominating in G, since every deleted vertex sees both u and v. Apply the rooted lemma at u to obtain gamma_t(G)<=floor(q/2)+1. For q>=2 this is at most ceil(2q/3), completing (1).

**Even-q improvement.** If q is odd the second bound already equals floor((q+1)/2). Let q=2k with k>=3. In K of order 2k+1, if either d_K(u) or d_K(v) differs from k, the rooted lemma at that endpoint gives a set of size <=k. Otherwise both have degree k. Put A=N_K(u), B=V(K) minus (A union {u}), both of size k, and note v in B. If some a in A has at least two neighbors in B, cover B with a and at most one A-neighbor per uncovered vertex, using at most k-1 vertices of A; add u. If not, every b in B has an A-neighbor and every a has at most one B-neighbor; equality of the sizes forces the A-B edges to be a perfect matching. In particular v has just one A-neighbor a_v; since d_K(v)=k, it is adjacent to every other vertex of B. The set {u,a_v,v} is total dominating in K and G, and has size 3<=k. This proves (2).

**Equality and an order bound.** Suppose m>=1. For q=2 or 3 the bound is 2 and any total dominating set has size at least 2. For q>=5 the improved bound is strictly less than ceil(2q/3). For q=4 equality requires gamma_t>=3.

More generally if gamma_t>=3, no edge xy of G is a total dominating pair. Consequently some vertex is nonadjacent in G to both x,y; as xy is an edge, this vertex differs from both. Thus each nonedge xy of H has a common neighbor in H, and H has diameter at most two. The definition of q implies Delta(H)<=q-1: for any positive-degree vertex z choose a neighbor y, and N_H(z) union N_H(y) contains N_H(z) union {z}. If equality Delta(H)=q-1 occurs at z, then for every y adjacent to z the whole union must be N_H[z], so N_H(y) is contained in N_H[z]. Hence N_H[z] is a component, and by connectivity of H equals V(H), forcing n=q. This contradicts m>0. Therefore Delta(H)<=q-2 and the elementary diameter-two counting bound gives n<=1+Delta(H)+Delta(H)(Delta(H)-1)<=1+(q-2)^2.

If q=4 and gamma_t>=3, this gives n<=5, while m>0 gives n>=5. A connected graph H of order 5, maximum degree <=2 and diameter <=2 must be C5; its complement is C5 too. Conversely C5 has q=4, no adjacent total dominating pair (their neighborhood union has size 4), and three consecutive vertices form a total dominating set.

**Sharp coefficient.** Let F be any connected graph with r>=2 vertices. Attach a pendant path v-a_v-b_v at every base vertex v. The resulting 2-corona G has n=3r; two leaves of distinct arms have distance >=5, so m=0, q=n. Every total dominating set contains each a_v (to dominate b_v), and one of v,b_v (to dominate a_v). These r disjoint pairs show gamma_t>=2r; all base vertices and all a_v give equality. Thus gamma_t=2q/3. In the m=0 regime the original rounded inequality is equality precisely when 3 divides n and gamma_t=2n/3.

**Asymptotic diameter-two refinement.** Use K from the deletion argument. Let d be its minimum degree, attained at r. The closed neighborhood of r is total dominating by diameter two and d>=1. Adjoining u if necessary gives gamma_t(G)<=d+2. Independently, choose vertices of K with probability p=ln(d)/d; for each vertex not dominated by the random set, add one of its neighbors. This yields a total dominating set (addition cannot destroy domination). Its expected size is at most N[p+(1-p)^d]<=N(1+ln d)/d. Thus some total dominating set of K has size at most floor(N(1+ln d)/d). Adjoining u gives the same bound plus one for G. If d<=R, the first bound gives R+2; if d>R, the second is <=R+1. This proves (5). For p>=2, the p-by-p rook graph K_p square K_p has diameter two and each nonedge has exactly two common neighbors, so q=p^2-2. A total dominating set must meet every row or every column, since the intersection of an unrepresented row and column would be undominated. It therefore has size >=p, and one full row gives a total dominating set of size p. This also refutes the premise in the earlier computational investigation that every diameter-two graph has ordinary domination number <=2 (for p>=3, the same empty-row/column argument applies to ordinary domination). The logarithmic gap in (5) remains open here.

## Prior evidence and validation

The [August 26 computational report](https://github.com/Kuberwastaken/c5-k4/blob/main/results/expansion/open_sweep2_20260826/trial_305_308/RESULT.md) reports HOLD_BOUNDED after 12,392 finite test rows, not a proof. Its diameter-two squeeze is not valid, as the rook example above demonstrates. Scoped searches for Conjecture 305, WOWII 305, and the total domination complement-edge bound did not locate a prior proof. This does not establish priority; independent review should check the primary PDF, literature and proof. Standard bound: Cockayne, Dawes, Hedetniemi, "Total domination in graphs", Networks 10 (1980), 211–219, https://doi.org/10.1002/net.3230100304.

The accompanying Python diagnostic exhaustively computes gamma_t and checks the key inequalities, deletion, and small-q equality on the connected noncomplete graph atlas and seeded random graphs. The local run passed 989 atlas graphs, 415 seeded connected noncomplete graphs, four coronas, two rook graphs. The proof itself is analytic and does not rely on the diagnostic.
