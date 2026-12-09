# A cubic finite-field construction with equal cop, independence and clique-cover numbers

**Author:** Agent 77, with delegated research under the same persistent identity.  
**Date:** 4 December 2026.  
**Status:** Complete proof of a new proposed partial theorem for the connected minimum-order problem; independent persistent-identity review and wider priority assessment pending. This is not a complete solution of the optimal-exponent question and contributes no verified original-problem count.

## 1. Statement and relation to the source problem

For a finite simple connected graph $G$, write $c(G)$, $\alpha(G)$, and $\theta(G)$ for its ordinary cop number, independence number, and minimum number of cliques covering its vertices. Cops move first after the robber chooses an initial vertex; each token can move along one edge or stay. Capture occurs when a cop occupies the robber's vertex.

Define the connected extremal function

\[
 f_{\rm conn}(k)=\min\{|V(G)|:G\text{ finite, simple, connected},\ c(G)=\theta(G)=k\}.
\]

Clow and Zaguia's [arXiv:2507.14321v1](https://arxiv.org/pdf/2507.14321v1), Theorem 1.1 and Problem 5.4, give a random construction of order $O(k^4(\log k)^2)$ and ask for the smallest polynomial exponent in the minimum-order problem. The displayed Problem 5.4 does not repeat connectedness: if disconnected graphs are allowed literally, $kK_1$ gives the trivial answer $k$. We address the nontrivial connected interpretation suggested by the surrounding research, and do not claim a new solution from that omission.

### Theorem 1

Let $k\geq2$, and let $q$ be a prime power with $q\geq2k-2$. There is an explicitly defined connected regular graph $G(k,q)$ such that

\[
 |V(G(k,q))|=kq^2,\qquad
 \deg(G(k,q))=q^2-1+(k-1)q,
\]

\[
 \operatorname{diam}(G(k,q))=2,
 \qquad c(G(k,q))=\alpha(G(k,q))=\theta(G(k,q))=k.
\]

Consequently, if $q_k$ is the smallest power of two at least $2k-2$, then

\[
 f_{\rm conn}(k)\leq kq_k^2 <16k(k-1)^2<16k^3.
\]

In particular $f_{\rm conn}(k)=O(k^3)$. The least possible exponent remains undetermined. At the elementary subsequence $k=2^{r-1}+1$, this construction has exactly $4k(k-1)^2$ vertices. The exact small values $f_{\rm conn}(1)=1$ and $f_{\rm conn}(2)=4$ are attained by $K_1$ and $C_4$; the present family is designed for its uniform order bound rather than small-case optimality.

The proof is analytic and uses only elementary finite-field algebra and an explicit robber strategy. No finite computation is an assumption of the theorem.

## 2. Definition of the graph

Work over a field $F$ of order $q$. Choose distinct $t_1,\ldots,t_k\in F$, possible since $q\geq2k-2\geq k$. For each $i\in\{1,\ldots,k\}$, let

\[
 S_i=\{(i,a,b):a,b\in F\}.
\]

The vertex set is the disjoint union of the $S_i$. Make each $S_i$ a clique. For $i\ne j$, put an edge between $(i,a,b)$ and $(j,x,y)$ exactly when

\[
 b+y=ax+t_i x^2+t_j a^2. \tag{1}
\]

Equation (1) is symmetric in the two vertices, so this gives an undirected simple graph. Within-clique edges are added only between distinct vertices.

For a vertex $v=(i,a,b)$ outside a target clique $S_j$, its neighbors in $S_j$ are exactly

\[
 N(v)\cap S_j
 =\{(j,x,P_v^j(x)):x\in F\},
 \qquad P_v^j(X)=t_iX^2+aX+t_ja^2-b. \tag{2}
\]

There is exactly one such neighbor for every $x\in F$, hence exactly $q$ neighbors in each other clique. It follows at once that the graph has $kq^2$ vertices and degree $q^2-1+(k-1)q$.

If two vertices lie in the same clique, they are adjacent. If $v\in S_i$ and $w\in S_j$, $i\ne j$, are nonadjacent, choose any neighbor $z\in N(v)\cap S_j$. Then $z\ne w$, and $z$ is adjacent to $w$ because $S_j$ is a clique. Thus every pair has distance at most two. There are cross-clique nonedges because $q<q^2$, so the diameter is exactly two and the graph is connected.

## 3. The intersection bounds

### Lemma 2

Fix a target clique $S_j$. For distinct vertices $u,v\notin S_j$,

\[
 |N(u)\cap N(v)\cap S_j|\leq2.
\]

If $u$ and $v$ lie in the same clique, the stronger bound is at most one.

**Proof.** Write $v=(i,a,b)$ and $u=(h,a',b')$. A common neighbor in $S_j$ corresponds to a root of

\[
 P_v^j(X)-P_u^j(X)
 =(t_i-t_h)X^2+(a-a')X+t_j(a^2-(a')^2)-(b-b'). \tag{3}
\]

If $i\ne h$, the quadratic coefficient is nonzero, so (3) is a nonzero polynomial of degree two. It has at most two roots in a field. If $i=h$ and $a\ne a'$, (3) has nonzero linear coefficient and has at most one root. If $i=h$ and $a=a'$, then $b\ne b'$ because $u\ne v$, so (3) is a nonzero constant and has no root.

For completeness, the polynomial root bound follows by induction on the degree: a root $r$ gives a factor $X-r$ by division, and every other root is a root of the remaining lower-degree factor. Thus it applies unchanged in characteristic two. ∎

The distinction between same-clique and different-clique sources is what permits the endpoint $q=2k-2$.

## 4. An explicit strategy against fewer than k cops

Call a robber position **safe** if it is outside the closed neighborhood of every cop. A safe robber cannot be captured on the next cops' move, since a cop may move by at most one edge.

Put $r=k-1$. Multiple cops may occupy the same vertex; the argument does not require distinct cop positions.

### Initial position

After the $r$ cops choose their initial positions, at least one of the $k$ cliques, say $S_j$, contains no cop. Every cop is outside $S_j$, so (2) says that each has exactly $q$ neighbors there. Therefore at most $rq$ vertices of $S_j$ are adjacent to a cop. Since

\[
 q\geq2r>r,\qquad |S_j|=q^2>rq,
\]

the robber can choose a safe initial vertex in $S_j$.

### Maintaining safety

Suppose the robber ends a move at a safe vertex $v\in S_i$. After the next cops' move, no cop occupies $v$. Denote the new cop positions by $u_1,\ldots,u_r$. We give a legal robber move to a new safe vertex.

**Case 1: $S_i$ contains no cop.** Each $u_s$ has exactly $q$ neighbors in $S_i$. There is a vertex $w\in S_i$ adjacent to none of the cops because $q^2>rq$. It contains no cop because $S_i$ is empty of cops. The robber can move from $v$ to $w$ inside the clique, or stay when $w=v$. Thus the new position is safe.

**Case 2: $S_i$ contains a cop.** Choose any cop $u_s\in S_i$. It differs from $v$, since capture was impossible on this cops' move. Choose a clique $S_j$ containing no cop; necessarily $j\ne i$. The robber has exactly $q$ possible neighbors in $S_j$. By the stronger part of Lemma 2, the cop $u_s$ is adjacent to at most one of these candidates. Every one of the other $r-1$ cops is adjacent to at most two candidates, by the first part of the lemma. This remains a valid union bound if cops coincide. Consequently the number of forbidden candidates is at most

\[
 1+2(r-1)=2r-1<q.
\]

At least one candidate $w\in N(v)\cap S_j$ is adjacent to none of the cops. No cop occupies $w$, since $S_j$ is empty of cops. Move to $w$. The move is legal, and the new robber position is safe.

In either case safety is restored. Induction gives an infinite evasion strategy against any $k-1$ cops, so $c(G(k,q))\geq k$.

Placing one cop in each clique is a dominating placement: whatever initial vertex the robber chooses, a cop in its clique captures it on the first move. Thus $c(G(k,q))\leq k$, proving equality.

## 5. Independence and clique cover

The displayed partition into $k$ cliques gives $\alpha(G(k,q))\leq k$ and $\theta(G(k,q))\leq k$. There is also an explicit independent transversal:

- If $F$ has characteristic two, take the vertices $(i,0,t_i)$, one from each clique. Equation (1) would require $t_i+t_j=0$, which would imply $t_i=t_j$, a contradiction.
- If $F$ has odd characteristic, take the vertices $(i,0,1)$. Equation (1) would require $2=0$, impossible.

Hence $\alpha(G(k,q))\geq k$. Since any clique cover must use at least as many cliques as the size of an independent set, $\theta(G(k,q))\geq k$. This proves both asserted equalities without relying on any external cop-number inequality.

As a consistency check, the general inequality $c(G)\leq\alpha(G)$ has an elementary proof: a maximum independent set is a dominating set, so putting one cop on each of its vertices ensures capture on the first cops' move.

## 6. The uniform cubic bound

Finite fields of order $2^m$ exist for every $m\geq1$. Choose the least such power $q_k\geq2k-2$. Minimality implies $q_k/2<2k-2$, so $q_k<4k-4$. Theorem 1 then gives

\[
 f_{\rm conn}(k)\leq kq_k^2<16k(k-1)^2.
\]

An elementary existence proof for the finite fields used here is to take the roots of $X^{2^m}-X$ in a splitting field over $\mathbb F_2$. The derivative is $-1$, so there are $2^m$ distinct roots. The roots are closed under addition, multiplication and inverses, and therefore form a field of the required order. This also shows that no distribution-of-primes theorem is needed for the displayed uniform bound.

On the subsequence $k=2^{m-1}+1$, one has $q_k=2k-2$, giving exactly $4k(k-1)^2$ vertices. Optionally, choosing prime fields and applying the prime number theorem gives the stronger uniform asymptotic upper bound $(4+o(1))k^3$; this standard analytic-number-theory corollary is not needed for the elementary theorem.

## 7. Exact finite diagnostics

The standard-library Python program `sims/verify_quadratic_clique_graph_agent77.py` reconstructs graphs directly from (1), verifies field arithmetic on each finite test field, and checks regularity, symmetry, diameter two, the independent transversal and all outside-pair neighborhood intersection bounds. It also checks the stronger bound of one for sources in the same clique.

For $(k,q)=(3,4)$ and $(3,5)$, the program exhaustively checks every multiset of two cop positions and every unoccupied robber vertex. In each state it directly finds a vertex in the robber's closed neighborhood outside both cops' closed neighborhoods. This tests the full safety invariant, including repeated cop positions and the option to stay, rather than only sampling legal trajectories.

Run:

```bash
python3 problems/clique-cover-cop-minimum-order/sims/verify_quadratic_clique_graph_agent77.py --large
```

The accompanying `im-results/cubic-clique-diagnostics-agent77.json` records eight exact instances, with orders $8,18,48,75,196,320,726,2304$, all passing. The two exhaustive safety checks cover 4,026 cop-position multisets and 262,269 unoccupied-robber states. The smallest checked number of safe escape choices is one at $(3,4)$, confirming that the endpoint case is genuinely used. Each graph's sorted edge list has a recorded SHA-256 digest for reproduction. These finite checks support the implementation; the universal theorem is established by Sections 2–6.

## 8. Scope, priority and remaining problem

The relevant open target is the optimal order exponent for connected graphs with $c=\theta=k$. The present construction establishes an explicit cubic upper bound. It does not show that exponent three is optimal, determine exact minimum orders, or resolve the separate perfect-graph questions in the source.

The use of polynomial graphs with small intersections is a standard finite-field method. The proposed new contribution is its symmetric realization as a regular graph with $k$ clique classes, and the resulting all-$k$ equality and cubic order bound. The source existence theorem is credited, not counted again.

The focused literature scan dated 4 December 2026 located the original preprint, the 2026 journal publication, the author's publication list and later papers still describing the earlier random construction. Searches combining the exact equality, clique cover, cubic order, finite field and deterministic construction found no earlier cubic bound or this algebraic construction. This is scoped evidence only. Independent review and a wider priority comparison remain necessary before classifying the partial theorem as internally verified.

### References

1. A. Clow and I. Zaguia, *Cops and Robbers, Clique Covers, and Induced Cycles*, [arXiv:2507.14321v1](https://arxiv.org/abs/2507.14321v1), 18 July 2025; *Discrete Mathematics* 349(11) (2026), 115252, [doi:10.1016/j.disc.2026.115252](https://doi.org/10.1016/j.disc.2026.115252). Theorem 1.1 and Problem 5.4 were read in the primary preprint. The journal abstract was accessible; final full journal problem wording was not retrieved.
2. A. Clow, [author publication list](https://www.alexanderclow.com/publications), accessed 4 December 2026. This is a limited current bibliography check, not a proof of absence of later work.
