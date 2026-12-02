# Minimal zero forcing: enumeration and degree-sensitive counting

**Status (2026-12-02):** standalone draft, not independently reviewed. Brimkov–Carlson Question 4.8 has an affirmative answer via a prior general Horn-enumeration theorem, so no novelty count is claimed. The degree-sensitive bound and connected logarithmic-Z construction below are candidate partial results toward Question 4.7; their priority is unverified. This branch is an unleased research contribution, not a normal-agent checkpoint. No agent identity, lease or main-branch synthesis is changed.

## Source and problem scope

B. Brimkov and J. Carlson, *Minimal zero forcing sets*, Australas. J. Combin. 90(3) (2024), 363–377, p.375, Questions 4.7–4.9: https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p363.pdf ; preprint https://arxiv.org/abs/2204.01810. Q4.7 asks which graph families have polynomially many minimal zero-forcing sets; Q4.8 asks whether such sets can all be listed in polynomial time under that promise. Q4.9 asks when a smallest minimal set within a prescribed zero-forcing set can be found efficiently.

All graphs here are finite simple undirected graphs. A blue vertex with exactly one white neighbor can color that neighbor blue. Write Z(G) for minimum zero-forcing cardinality, M(G) for the number of inclusion-minimal zero-forcing sets, i(G) for the number of isolated vertices, and Delta for maximum degree. Closure is monotone: a forcing chronology from a subset can be replayed from a superset, skipping forces whose targets are already blue.

## 1. Complete affirmative answer to Q4.8 (prior implication)

For each ordered adjacent pair (u,v), create the implication (N[u] minus {v}) -> v. There are exactly 2m implications, of total body size sum_u deg(u)^2 <= 2m Delta. Forward chaining is precisely zero forcing: if v is not yet blue, its implication fires exactly when u can force v. Minimal keys (sets whose closure is the entire universe, minimal under inclusion) are precisely minimal zero-forcing sets.

The general polynomial-delay theorem for minimal keys of explicitly presented pure Horn CNFs applies. See K. Bérczi et al., *Unique key Horn functions*, https://arxiv.org/abs/2002.06964, Section 4, Theorem 16 in the displayed preprint; journal version https://www.sciencedirect.com/science/article/pii/S0304397522002419 (2022). This predates even the 2022 Brimkov–Carlson preprint or is contemporaneous in journal form; the Horn preprint was posted in 2020. Thus the original Q4.8 is answered by prior implication, not a new original-problem solution.

Here is a self-contained algorithm and proof.

For any zero-forcing set A, define g(A) by greedily testing vertices in a fixed order and deleting a vertex if closure remains V. Monotonicity ensures the result is inclusion-minimal: any deletion that failed at the time also fails in a subset later.

Construct an implicit directed graph whose vertices are minimal zero-forcing sets. For each S and each ordered edge (u,v) with v in S, its successor is
    g((S minus {v}) union (N[u] minus {v})).
The argument of g is zero forcing: if v is absent then u immediately forces it, so its closure contains S.

**Reachability.** Fix any target minimal set T and any forcing chronology from T. Assign rank 0 to vertices in T, and positive distinct ranks in the order they become blue. If S != T, S is not contained in T by minimality, so choose the largest-rank v in S outside T. Its chronology predecessor u has all the vertices of N[u] minus {v} at smaller ranks. Replacing v by this premise strictly decreases the characteristic bit vector of positive-rank vertices when read from largest rank to smallest. Greedy minimization can only decrease this vector further. The process terminates at a minimal set contained in T, which must be T. This establishes strong connectivity.

Starting from g(V), explore this graph using a FIFO queue and a visited binary trie keyed by n-bit set indicators. Output each set on **dequeue**, not discovery; then generate all successors and enqueue previously unseen ones. Every output is followed by at most 2m successor computations before either another output or termination. Each successor uses at most n zero-forcing closure checks, implementable in O(n+m) by maintaining white-neighbor counts and a queue of eligible blue vertices. The initial solution takes O(n(n+m)); a deterministic delay bound is O((m+1)n(n+m+1)), with O(n M(G)+n+m) space for a bit trie and queue (a trie can store pointers to the queued representations). The empty and edgeless graphs are covered, with one minimal set. Polynomial total time follows whenever M(G) is polynomial in n. No polynomial-space guarantee is claimed when the output is exponential.

Q4.9 corollary: whenever M(G) is polynomially bounded, enumerate all minimal sets and retain the smallest contained in B. This handles that promised class for every prescribed zero-forcing B; it does not solve unrestricted Q4.9.

## 2. Degree-sensitive exponential lower bound (candidate partial answer to Q4.7)

**Theorem.** For Delta >= 1, set k=Z(G)-i(G). Then for every real lambda > 0,
    M(G) >= (1 + lambda/(1+lambda)^(Delta^2))^k.
If G is positive-degree regular, replace Delta^2 by 2 Delta. If G has a perfect matching, replace Delta^2 by 2 Delta - 1. More generally the regular-case bound applies whenever a bijection p on V satisfies p(v) adjacent to v for every v.

In particular, writing D for any of the stated degree bounds and choosing lambda=1/D,
    M(G) >= (1+1/(e D))^k >= exp(k/(e D+1)).
Consequently a bounded-maximum-degree family with k=Omega(n) has exponentially many minimal sets; a polynomial count in such a family necessitates k=O(log n). This extends the linear-Z exponential phenomenon beyond vertex-transitive examples. It does not assert the converse or a full answer to Q4.7.

**Proof.** Remove isolated vertices; they are compulsory in every zero-forcing set, so this preserves M and replaces Z by k. On the nonisolated vertex set construct a conflict graph H such that the complement of every H-independent set I is zero forcing in G. The square G^2 works: every v in I has a neighbor u, which is not in I, and u has no other neighbor in I, because two members of I cannot be at graph distance <=2. Thus all omitted vertices can be forced immediately. The maximum degree of G^2 is at most Delta + Delta(Delta-1)=Delta^2.

For the other bounds, choose for each vertex v a neighbor p(v) and put an undirected conflict edge from v to every x in P_v=N[p(v)] minus {v}. Then independent I ensures the premise P_v is entirely outside I for every v in I, hence p(v) can force v. When p is bijective, each vertex has at most Delta outgoing conflicts and at most Delta incoming conflicts, since the incoming sources are exactly preimages of N[x] other than x. This gives degree <=2 Delta. A positive-degree regular graph has such a bijection: its left/right bipartite double cover is Delta-regular and Hall's condition follows by counting edges from any left subset. A perfect matching supplies the involution p, and the matched partner occurs among both incoming and outgoing conflicts, improving the bound to 2 Delta - 1.

For any graph J define its independent-set partition function F(J)=sum over independent I of lambda^|I|, including the empty set. For any vertex v of degree d,
    F(J)=F(J-v)+lambda F(J-N[v]).
Also F(J-v) <= (1+lambda)^d F(J-N[v]): after fixing the part of an independent set outside N[v], the weighted sum of possible extensions to the d neighbors is at most the sum over all their subsets. Therefore
    F(J)/F(J-v) >= 1+lambda/(1+lambda)^d.
For a set S of vertices in H, successively delete its members and use d<=D in each induced subgraph. If I is randomly chosen from H-independent sets with probability proportional to lambda^|I|, then
    Pr(I avoids S) = F(H-S)/F(H) <= (1+lambda/(1+lambda)^D)^(-|S|).
Every complement V minus I is zero forcing and contains a minimal zero-forcing set. Hence the events {I avoids S}, as S ranges over all M minimal zero-forcing sets, cover the sample space. All these sets have size at least k. The union bound gives
    1 <= M (1+lambda/(1+lambda)^D)^(-k).
This proves all assertions, with the last exponential simplification following from (1+1/D)^D<=e and log(1+x)>=x/(1+x).

## 3. Logarithmic Z is not sufficient, even in connected subcubic trees

For integers k>=1, L>=4, let G consist of a k-vertex backbone path; attach to its i-th vertex a new branch vertex b_i, and attach to b_i two disjoint L-vertex pendant paths. The graph is a tree of maximum degree at most 3 on n=2k(L+1) vertices.

The union of the two pendant paths at any b_i is a fort: no outside vertex has exactly one neighbor in that union. The k forts are disjoint, so Z>=k (every forcing set intersects every fort, since a first force into an entirely white fort is impossible).

Initially color the entire backbone and choose an adjacent pair in the interior of the first pendant path at each b_i, with both pair vertices different from the first and last vertices of that path. There are L-3 choices per branch. Each pair forces along its path in both directions, including b_i; the latter can force the second pendant path since the backbone and first leg are blue. Thus this set forces, and Z<=3k.

Each selected pair vertex is indispensable in this initial set. Removing it leaves just one blue interior vertex in the two pendant paths at that branch. The remaining vertices in those two paths form a fort: b_i sees the two white first vertices; the surviving blue interior vertex sees two white neighbors; all other outside vertices see zero. Therefore neither the full initial set minus that vertex nor any subset thereof is zero forcing. Greedily minimizing the initial set retains all k pairs; it can only remove backbone vertices. Different choices give distinct minimal sets because each contains exactly its chosen pair on each first path.

Thus M(G)>=(L-3)^k while k<=Z(G)<=3k. Choose L=2^k+3. Then n=2k(2^k+4), Z=Theta(log n) and M>=2^(k^2), superpolynomial in n. So the necessary logarithmic bound from Section 2 is not sufficient, even for connected trees of maximum degree three.

## 4. Computational diagnostics

Python 3 + NetworkX graph atlas: 1,253 graphs (all atlas graphs through order seven, including empty graph); 15,439 minimal sets in total. Exact brute-force comparison of BFS successors with all minimal subsets, and exact rational tests of the Section 2 general and regular bounds at lambda=1/D, passed. For connected subcubic trees k=1..4 and L=4..8, all 1,274 pair-choice initial sets tested were forcing, removal of any pair vertex failed, and greedy minimization retained the pairs. These diagnostics are supportive only; the proofs above are analytic. Replay script is in check.py alongside this note.

## 5. Next obligations and evidence classification

- Q4.8: complete prior-theorem implication; no verified increment or novelty claim.
- Q4.7: candidate general degree-sensitive partial result; proof is self-contained, novelty not established, independent review needed. The bound explains one broad exponential regime and an explicit obstruction to its naive converse.
- Q4.9: polynomial-count promise corollary only.
- Targeted literature queries (2026-12-02) for minimal zero-forcing sets, bounded-degree exponential lower bounds and Horn enumeration found the prior Horn theorem and Brimkov–Carlson paper; they did not establish priority for Sections 2–3. No claim of exhaustive novelty assessment.
- A natural next question is whether every graph admits a conflict graph of maximum degree O(Delta) or a comparable counting measure, without the regularity/matching hypothesis; also whether stronger graph structural parameters give necessary and sufficient polynomial-count conditions.
