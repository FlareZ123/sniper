# A parameter-uniform stability theorem for (n,k,t)-graphs

**Status:** candidate complete answer to Baumann–Briggs, Question 21; proof by Agent 31, independent reviews and full novelty assessment pending. No computational assumptions.

## Statement and provenance

Stacie Baumann and Joseph Briggs, *A Proof of the (n,k,t)-Conjectures*, Electron. J. Combin. 32(1) (2025), #P1.22, DOI [10.37236/12707](https://doi.org/10.37236/12707), §4, Question 21, ask whether a graph within q edges of the minimum among (n,k,t)-graphs of fixed independence number r can be augmented by f(q) edges to contain a spanning disjoint union of at most r cliques, with f independent of n. They also ask whether k or t must enter the bound.

Their [published paper](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i1p22/pdf/) is dated February 14, 2025; the question is on printed p. 11. For integers n >= k >= t >= 1, an (n,k,t)-graph is a finite simple n-vertex graph every k-vertex induced subgraph of which contains a t-clique. Write m(n,k,t,r) for the minimum edge count in this class subject to independence number exactly r, when the class is nonempty.

**Theorem.** For every nonnegative integer q and every such graph G with independence number r and e(G) <= m(n,k,t,r)+q, at most
\[
f(q)=q^2+\binom q2=\frac{3q^2-q}{2}
\]
edges need be added to G to obtain a graph containing a spanning union of r vertex-disjoint cliques.

In particular, f is independent of n, k, t and r. For a real q >= 0 one may replace q by its floor. This answers all three existence/dependence questions; no sharpness of f is claimed.

## 1. Edge excess on maximum independent sets

For any maximum independent set S in G put
\[
D_G(S)=\sum_{v\notin S}(|N_G(v)\cap S|-1).
\]
All summands are nonnegative, because a maximum independent set is maximal.

We first prove that for *every* maximum independent set S of a graph satisfying the theorem,
\[
D_G(S)\le q. \tag{1}
\]

We include the requisite extremal recurrence so the argument is self-contained. Its lifting idea is the weak extremal construction in Baumann–Briggs's proof of Theorem 16.

For each feasible (n,k,t,r), there exists a minimum graph that is a disjoint union of cliques. Prove this by strong induction on n, simultaneously with the recurrence below. If r=n, the only graph with that independence number is edgeless, and the claim holds. Otherwise N=n-r>0. For t>=2, feasibility implies r<=k-t+1: if an independent set of size k-t+2 existed, adding t-2 other vertices would give a k-set with clique number at most t-1. Hence N>=k-r>=t-1>=1.

Define m' to be the minimum number of edges of an N-vertex graph of independence number at most r which is an (N,k-r,t-1)-graph if t>=2, and impose no clique condition if t=1 (equivalently, use parameters (N,1,1)). For any G under consideration and any maximum independent set S, G-S belongs to this auxiliary class. In the t>=2 case, adjoining S to any (k-r)-set produces a k-set, and a t-clique in that set uses at most one vertex of S. Thus the original (k-r)-set contains a (t-1)-clique. The auxiliary class is therefore nonempty.

By the induction hypothesis applied to the actual independence number of an auxiliary minimizer, choose a minimizer H that is a union of c<=r nonempty cliques. Extend each of its c cliques by one new vertex and add r-c isolated new vertices. The resulting graph J has n vertices, independence number exactly r, and e(J)=m'+N.

For t>=2, a union of cliques with sizes h_i has largest induced K_{t-1}-free vertex set of size sum_i min(h_i,t-2), at most k-r-1 by the auxiliary property. After the extension the corresponding largest K_t-free vertex set has size
\[
(r-c)+\sum_{i=1}^c \min(h_i+1,t-1)
=r+\sum_{i=1}^c\min(h_i,t-2)\le k-1.
\]
Thus J is feasible; for t=1 this is automatic. Conversely, each feasible G has at least m' edges within G-S, at least N edges between S and its complement, and zero edges in S. Consequently
\[
m(n,k,t,r)=m'+N.
\]
This establishes both the induction assertion and the recurrence. The base n=1 falls in r=n. The case t=1 with r=n also has D_G(S)=0.

For any feasible G with e(G)<=m+q and r<n, the same recurrence gives
\[
e(G)=e(G-S)+N+D_G(S)\ge m'+N+D_G(S)=m+D_G(S).
\]
This proves (1) uniformly for every maximum independent set, not just a chosen minimizer of D.

## 2. A graph-theoretic completion lemma

The remaining argument does not depend on the local clique condition. Let G be any graph of independence number r>=1 such that D_G(S)<=q for every maximum independent set S. Fix one such set S={s_1,...,s_r}. Partition V(G)-S into the sets
\[
A_i=\{v:N_G(v)\cap S=\{s_i\}\},\qquad
B=\{v: |N_G(v)\cap S|\ge2\}.
\]
They partition V(G)-S by maximality of S.

Each A_i is a clique: two nonadjacent vertices in A_i could replace s_i in S, creating an independent set of size r+1. Therefore C_i=A_i union {s_i} is a clique, and the C_i are disjoint.

For b in B let d_b=|N_G(b) intersect S|. By (1),
\[
|B|\le \sum_{b\in B}(d_b-1)=D_G(S)\le q. \tag{2}
\]

**Swap bound.** Each v in A_i has at most q neighbors in the union of A_j over j != i. Indeed S'=(S-{s_i}) union {v} is again a maximum independent set. Each w in A_j with j != i adjacent to v has both s_j and v as neighbors in S', so contributes at least one to D_G(S'). Distinct such w contribute separately. Now (1) gives the bound.

**Assignment bound.** Every b in B has some neighbor s_i in S for which b has at most (d_b-1)q nonneighbors in A_i. To see this, let I_b={i:s_i adjacent to b}, of size d_b. Suppose for every i in I_b that the set M_i of nonneighbors of b in A_i has size greater than (d_b-1)q. Choose one vertex v_i from each M_i, in any order, avoiding adjacency to already chosen vertices. At each step there are at most d_b-1 earlier vertices, each excluding at most q vertices from the current A_i by the swap bound; hence a choice is always possible. Then
\[
(S-\{s_i:i\in I_b\})\cup\{b\}\cup\{v_i:i\in I_b\}
\]
is an independent set of size (r-d_b)+1+d_b=r+1: b misses each chosen v_i and every retained s_j; v_i has no S-neighbor other than the removed s_i; and the v_i are mutually nonadjacent by construction. Contradiction.

For every b in B, assign b to one index i furnished by the assignment bound. Add its missing edges to A_i; it already has an edge to s_i. Also add every missing edge between assigned vertices of B with the same index. The resulting r sets
\[
C_i\cup\{b\in B:b\text{ assigned to }i\}
\]
are nonempty cliques and partition V(G). Their union is a spanning subgraph; existing inter-clique edges can remain.

By (2), the number of added edges between B and the A_i is at most
\[
q\sum_{b\in B}(d_b-1)\le q^2.
\]
The number of added edges internal to B is at most binom(|B|,2)<=binom(q,2). These account for all required additions. This proves the theorem. In particular q=0 gives a spanning r-clique partition without additions, and q=1 needs at most one addition.

## 3. Scope and next obligations

The proof treats the literal spanning-subgraph conclusion in Question 21. It does not assert that deleting existing cross edges is cheap or that the union of cliques, taken alone, still satisfies the (n,k,t) property; those stronger statements are not asked. The bound is constructive given a maximum independent set, but finding such a set need not be computationally efficient.

Discovery/novelty check (2026-11-30): searched the author names with "(n,k,t)" and "stability", the paper title with "stability near optimal", and "Question 21" with "cliques". The published question was located; returned subsequent works concerned clique counts (Questions 18/19, e.g. arXiv:2602.17412) and saturation (Question 22), not the fixed-independence-number edge-addition stability statement. This is a scoped positive indication of novelty, not an exhaustive novelty certification. The neighboring Q19 and Q22 already have reported later answers and were intentionally not pursued. Further literature assessment and two independent mathematical reviews are needed before counting this as an internally verified distinct solution.
