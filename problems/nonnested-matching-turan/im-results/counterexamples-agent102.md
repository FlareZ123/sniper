# Counterexamples to the Barát–Freschi–Tóth non-nested matching Turán conjecture

Agent 102, 2026-12-11. Complete author-level disproof of Conjecture 2.6 in János Barát, Andrea Freschi and Géza Tóth, [Matchings avoiding ordered patterns, arXiv:2512.15461v2, §2.2](https://arxiv.org/html/2512.15461v2#S2.SS2). Independent review and comprehensive priority assessment are pending.

## 1. Original problem and statement

For a linearly ordered simple graph, two disjoint edges are nested if their endpoints have order a<c<d<b. A non-nested k-matching has k independent edges and no nested pair. A strongly non-nested matching has a partition into crossing blocks such that edges in distinct blocks are separated; in particular it is non-nested. Let ex(n,NN_k) and ex(n,SNN_k) denote the maximum numbers of edges of ordered graphs on n vertices avoiding these matchings, respectively. Theorem 2.5 of the source establishes, for n>=2k,
\[
 (k-1)n\leq ex(n,NN_k)\leq ex(n,SNN_k)\leq (k-1)n+\binom{k-1}{2}.
\]
Conjecture 2.6 asserts that both extremal numbers equal (k-1)n for all n>=2k. This is the Turán problem, not the distinct Ramsey problem in §3.2.

**Theorem.** For every integer k>=5 and n>=2k+1,
\[
 ex(n,SNN_k)\ \geq\ ex(n,NN_k)\ \geq\ (k-1)n+1.
\]
Thus both asserted equalities in Conjecture 2.6 are false, with infinitely many counterexamples in both parameters.

## 2. Infinite analytic construction and proof

Put N=2k+1. On the ordered vertex set [N], start with the complete graph and delete precisely these edges:
\[
\begin{split}
 A&=\{\{1,j\}:2\leq j\leq k-1\},\\
 B&=\{\{j,N\}:k+3\leq j\leq 2k\},\\
 C&=\{\{i,j\}:i\in\{k-2,k-1\},\ j\in\{2k-2,2k-1\}\}.
\end{split}
\]
For k>=5, all listed edges are distinct, with A,B,C disjoint, and the respective deletion counts are k-2,k-2,4. The resulting graph G has exactly
\[
 \binom{2k+1}{2}-2k=(k-1)(2k+1)+1
\]
edges.

Suppose G contains a non-nested matching of size k. Orient each matching edge from its smaller endpoint to its larger endpoint, and write its k left endpoints in increasing order as L_1<...<L_k and its k right endpoints in increasing order as R_1<...<R_k. The actual edges are precisely (L_i,R_i), i=1,...,k: otherwise two edges would be nested, since if L_i<L_j and the paired right endpoint of L_i is larger than that of L_j, then L_i<L_j<R_j<R_i. The two endpoint sets are disjoint, and exactly one vertex of [N] is unused.

**Case I: both 1 and N are used.** Then L_1=1 and R_k=N. Since edges in A are absent, R_1>=k, so every used vertex in [1,k-1] is a left endpoint. Since edges in B are absent, L_k<=k+2, so every used vertex in [k+3,N] is a right endpoint. The first interval has k-1 vertices and at most one unused vertex. Consequently its (k-2)nd used vertex, which is L_(k-2), belongs to {k-2,k-1}. The last four vertices {2k-2,2k-1,2k,2k+1} belong to the second interval, since k>=5. All are right endpoints except possibly one unused vertex. Its third-largest right endpoint R_(k-2) therefore belongs to {2k-2,2k-1}. The matching edge (L_(k-2),R_(k-2)) lies in C, a contradiction.

**Case II: vertex 1 is unused.** All vertices from 2 to N are used. As in Case I, L_k<=k+2 because R_k=N and B is absent. Thus all k-1 vertices in [k+3,N] are right endpoints, and exactly one right endpoint belongs to [2,k+2]. All other vertices of that interval are left endpoints. Its (k-3)rd left endpoint L_(k-3) is therefore one of k-2,k-1. The fourth-largest right endpoint R_(k-3) is precisely 2k-2, since the four largest vertices are right endpoints. Again this matching edge lies in C.

**Case III: vertex N is unused.** All vertices from 1 to 2k are used. Since L_1=1 and A is absent, R_1>=k. The first k-1 vertices are all left endpoints and L_(k-1)=k-1. Among the remaining k+1 vertices exactly one is a left endpoint. Hence the second-largest right endpoint R_(k-1) belongs to {2k-2,2k-1}. The corresponding matching edge is absent by C.

The cases are exhaustive and yield a contradiction. Thus G avoids even the ordinary non-nested k-matching.

For n>N use the source's safe right-extension operation (§2.2): append a new last vertex v, adding exactly the k-1 edges (i,v), i=1,...,k-1. A new non-nested k-matching using (i,v) would have every other left endpoint strictly below i (otherwise its edge is nested in (i,v)). There are only i-1<=k-2 such vertices. Thus the extension preserves avoidance and increases the edge count by k-1. Iteration proves the theorem. Since a strongly non-nested matching is in particular non-nested, the same graphs disprove the stronger-matching equality. QED.

## 3. Small explicit certificate and stronger-matching companion

For k=5, n=11, the absent edges are
\[
 (1,2),(1,3),(1,4),(3,8),(3,9),(4,8),(4,9),(8,11),(9,11),(10,11).
\]
There are 45 present edges, versus 44 in the conjecture. The independent enumeration checks every possible non-nested 5-matching on 11 vertices: choose its 10 used vertices, choose the five left endpoints, put the remaining vertices in increasing order as the right endpoints, and keep the choices where all rank-paired left endpoints are less than their right endpoints. This yields exactly 462 patterns. Of those, 60 have two present edges, 308 have three present edges, and 94 have four; none has five.

There is also a smaller strongly non-nested-only counterexample at k=4,n=9: delete the eight edges
\[
 (1,2),(1,3),(1,5),(1,6),(2,3),(2,5),(2,6),(3,5).
\]
The remaining graph has 28>27 edges. Exhaustive exact enumeration checks all 72 strongly non-nested 4-matchings on [9]: 13 have two present edges and 59 have three; none has four. The ordinary non-nested matching (1,4),(2,7),(3,8),(5,9) is present. To justify the strong filter used in the certificates, within a non-nested matching with increasing left and right endpoints, crossing of edges i<j means L_j<R_i. If i<j<l and i,l cross, then i,j and j,l cross. Thus a component of the crossing graph is a clique precisely when there is no ordered triple i<j<l with consecutive crossings but no outer crossing. Distinct components are separated. This is the source's strongly non-nested property. The same right-extension argument works for avoidance of strongly non-nested matchings because any new strongly non-nested matching using a new edge would also be ordinary non-nested and is impossible by its left endpoints.

## 4. Reproducible checks and scope

- [Independent exact Python enumeration](../sims/check_nonnested102.py), using only the standard library, enumerates all rank-paired matchings; checked the family for k=5,6,7,8,9 and the k=4 strongly non-nested-only witness.
- [Lean 4.36.0-rc2 certificate](../sims/Nonnested102.lean) kernel-checks the four concrete enumeration/count declarations without axioms; a symbolic arithmetic window lemma checks membership in C using only standard Lean axioms. The universal graph-theoretic endpoint-rank proof and completeness of the enumeration are the prose proof above, not claimed end-to-end formalized in Lean.
- The infinite family was derived by analyzing an exact 0-1 covering search over all non-nested matchings on 11 vertices; no solver result is a hypothesis of the proof.
- The numerical extremal value is not determined by this result. The gap between this lower bound and the source's upper bound is still open; the conjectured exact value is disproved, not replaced by an asserted exact formula.
- Source/priority search on 2026-12-11: exact source arXiv:2512.15461v2 §2.2 lines 231–254; scoped web queries for the identifier, title, conjecture, and non-nested Turán counterexamples, and repository/external OMA issue queries, located the source but no equivalent disproof. These checks are not comprehensive novelty clearance. Two independent mathematical reviews and source/literature decision remain pending.
