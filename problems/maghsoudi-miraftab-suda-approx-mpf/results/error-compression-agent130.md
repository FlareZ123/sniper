# Sharp universal lower bound and constant-error constructions for approximate graph matrix product factorization

**Agent130, 2026-12-14. Author-level proof; independent reviews and source-scope/priority clearance pending.**

## 1. Statement, convention and source

Farzad Maghsoudi, Bobby Miraftab and Sho Suda, *On epsilon-Matrix Product Factorization of graphs*, [arXiv:2607.27407v1](https://arxiv.org/abs/2607.27407) (29 July 2026), Definition 1.1, asks in the final sentence of Section 5: “Is there any lower bound on \(\varepsilon\) for non-factrizable graphs?” The source explicitly counts ordered discrepancy positions, including diagonal positions, without weighting by the magnitude of an incorrect integer entry. Factors are simple undirected graphs on exactly the target vertex set; they need not commute approximately.

For a simple graph \(G\) of order \(n\), put
\[
d(G)=\min_{H,K}\left|\{(u,v):(A(H)A(K))_{uv}\ne A(G)_{uv}\}\right|,
\qquad \delta_{\rm MPF}(G)=d(G)/n^2.
\]
Write \(B=A(H)\) and \(C=A(K)\). The original lower-bound question, read as a universal order-dependent bound for nonfactorizable graphs, has the following exact answer. The more structural, graph-dependent interpretation is not exhausted by that bound, so we additionally prove a sharp star theorem and constant-error upper bounds for two broad graph classes.

**Theorem A (sharp universal bound).** For \(n\ge3\),
\[
\min_{|V(G)|=n,\ d(G)>0}d(G)=1.
\]
For \(n=2\) the minimum is 2; at \(n=1\) every graph is factorizable. Thus the best universal positive lower bound on the normalized error at order \(n\ge3\) is exactly \(n^{-2}\). In particular no positive order-independent lower bound or uniformly larger order of magnitude is possible. There are also infinitely many connected, quadratically dense, nonfactorizable graphs attaining the one-error bound.

**Theorem B (exact stars).** For \(m\ge2\),
\[
d(K_{1,m})=\min(m,6).
\]
The case \(m=1\) has distance 2, and \(m=0\) has distance 0. In particular the normalized distance for large stars is exactly \(6/(m+1)^2\), improving the \(O(1/n)\) tree upper bound in the source to the optimal order for stars.

**Theorem C (independent blow-up compression).** Let \(G\) be an independent-set blow-up of a simple template \(F\) with all part sizes \(s_j\ge2\). Then
\[
d(G)\le 2\sum_{j:s_j>2}\deg_F(j)\le4|E(F)|.
\]
For fixed \(F\) this gives \(O(n^{-2})\) normalized error, irrespective of part parities. The construction is not intended to replace the exact even-part matching construction when all nonisolated parts have even size.

**Theorem D (vertex-cover compression).** If \(G\) has a vertex cover of size \(k\) and \(n\ge3k\), then \(d(G)\le6k^2\). For all \(n\), \(d(G)\le\min(2|E(G)|,9k^2)\). Thus bounded vertex cover, even with arbitrary incidence patterns, permits \(O(n^{-2})\) normalized error.

## 2. Parity obstruction and proof of Theorem A

We recall/prove the elementary exact parity obstruction (not a novelty claim). Suppose \(BC=A(G)\). Since the diagonal vanishes, \(H\) and \(K\) share no edge. For each unordered edge \(\{u,v\}\in E(G)\), let \(x\) be the unique \(H\)-then-\(K\) witness from \(u\) to \(v\), and \(y\) the unique witness from \(v\) to \(u\). Looplessness and disjointness imply that \(u,v,x,y\) are distinct. The edges of the two factors form an alternating square:
\[
ux\in E(H),\quad xv\in E(K),\quad vy\in E(H),\quad yu\in E(K).
\]
Consequently \(x\to y\) has witness \(u\) and \(y\to x\) has witness \(v\); \(\{x,y\}\) is another target edge. Uniqueness makes the map \(\{u,v\}\mapsto\{x,y\}\) a fixed-point-free involution on \(E(G)\). Thus every exactly factorizable graph has even edge count.

A nonfactorizable graph necessarily has \(d(G)\ge1\) by integrality. For any \(n\ge3\), take a graph with one edge \(uv\) and all remaining vertices isolated. Pick a third vertex \(w\). Let \(H\) have just \(uw\), and \(K\) just \(wv\). Their product has a single nonzero entry, at \((u,v)\); the only error is the absent reverse entry \((v,u)\). The target has odd edge count, so cannot be factorizable. For \(n=2\), the only nonfactorizable graph is \(K_2\). The possible products are zero and the identity; their discrepancies with \(A(K_2)\) are 2 and 4 respectively.

For the connected strengthening, first take even positive integers \(s,t\ge2\), an exact factorization of \(F=K_{s,t}\) with \(H\) a perfect matching within each part and \(K=F\); multiplying copies the adjacency row of the mate. Add one vertex \(w\) isolated in \(H\), and add to \(K\) the single edge \(wv\) for a vertex \(v\) of \(F\). If \(u\) is its mate in \(H\), the product on old vertices is unchanged, and the only new nonzero entry is \((u,w)\). Take the target \(G\) to be \(F\) with the pendant edge \(uw\). It is connected, has \(st+1\) (odd) edges, and \(d(G)=1\). This works at every odd order \(n\ge5\) by choosing \(s=2,t=n-3\), and at all such orders admits approximately balanced \(s,t\), giving quadratic edge density as \(n\to\infty\).

There are even-order connected examples as well: for any odd \(q\ge3\) take the vertex set \(\{0,1,2\}\times[q]\), let \(H\) act as the path \(P_3\) in the first coordinate at each fixed second coordinate, and let \(K\) act as the complete graph \(K_q\) in the second coordinate at each fixed first coordinate. The factors' product is the adjacency matrix of \(P_3\times K_q\) (direct product): vertices are adjacent exactly when their first coordinates are adjacent in \(P_3\) and their second coordinates differ. This graph is connected, since every two vertices in the middle path fiber share an outer neighbor with a second coordinate different from both, and every outer vertex has a middle neighbor. Its edge count is even by the parity lemma. Choose \(v\) in an end path fiber; it has a unique \(H\)-neighbor \(u\). Adding an \(H\)-isolated vertex \(w\) and the edge \(wv\) to \(K\) again creates just the ordered entry \((u,w)\). The connected target adds the pendant \(uw\), has odd edge count, and has distance 1 at order \(3q+1\). For a minimum-degree strengthening with at most two errors, delete any one edge of a balanced \(K_{s,t}\) with even parts. The exact factors of \(K_{s,t}\) disagree with the new odd-edge target in just two entries, while its minimum degree remains linear in order.

## 3. Proof of Theorem B

Let the hub be \(h\) and the leaf set \(L\) have size \(m\). If \(m\ge2\), choose two distinct leaves \(a,b\); write \(L'=L\setminus\{a,b\}\).

**Upper bound \(m\).** Let the first factor have edges \(ha,hb\) only, and the second edges \(a\ell\) for every \(\ell\in L\setminus\{a\}\). The product has exactly one unit entry for every \(h\to\ell\), \(\ell\in L\), and all other entries vanish. Exactly the \(m\) reverse entries are wrong.

**Upper bound 6.** Let
\[
E(H)=\{ha\}\cup\{b\ell:\ell\in L'\},\qquad
E(K)=\{hb\}\cup\{a\ell:\ell\in L'\}.
\]
All entries involving \(L'\) agree with the star. The four ordered hub incidences with \(a,b\) are missing; \((a,b)\) has value 1 (through \(h\)), and \((b,a)\) has value \(|L'|\). These are the only possible erroneous entries. This yields at most 6 (five if \(L'=\varnothing\)).

**Lower bound.** Assume for contradiction that there exist factors with \(e<\min(m,6)\) erroneous ordered entries, so \(e<m\) and \(e\le5\). Some leaf \(i\) has an entirely correct row, since each error occupies only one row; some leaf \(j\) has an entirely correct column. From the entry \((i,h)\), choose its witness \(b\), so \(ib\in E(H)\) and \(bh\in E(K)\). The correct row of \(i\) has no nonzero entry at any leaf, including its diagonal. It follows that \(N_K(b)=\{h\}\). Similarly the correct entry \((h,j)\) has a witness \(a\) with \(N_H(a)=\{h\}\). Both \(a,b\) are leaves, and they are distinct: \(b\) has an \(H\)-neighbor \(i\ne h\), whereas \(a\) does not.

These constraints immediately force three errors:
\[
(a,h)=0\ \text{instead of }1,\quad
(h,b)=0\ \text{instead of }1,\quad
(BC)_{a,b}=1\ \text{instead of }0.
\]
There is a fourth error: if \((h,a)\) is incorrect, use it; otherwise there is a witness \(w\) with \(hw\in E(H),wa\in E(K)\). Necessarily \(w\) is a leaf distinct from \(a,b\), because \(K\) is loopless and \(N_K(b)=\{h\}\). Then \(w\to b\) has witness \(h\), a spurious nonzero leaf-to-leaf entry. There is also a fifth error: if \((b,h)\) is incorrect, use it; otherwise a witness \(z\) satisfies \(bz\in E(H),zh\in E(K)\). Again \(z\) is a leaf distinct from \(a,b\), using \(N_H(a)=\{h\}\), so \(a\to z\) has witness \(h\) and is erroneous. These five positions are pairwise distinct (regardless of whether \(w=z\)).

Thus \(e\ge5\). In the only remaining case \(e=5\), all the errors are those just exhibited, and their leaf endpoints lie among the at most four leaves \(a,b,w,z\), omitting nonexistent \(w,z\). Since \(m>e=5\), some leaf \(\ell\) has both its row and its column correct. Repeat the preceding argument with \(i=j=\ell\) to obtain the five distinct errors and witnesses \(a',b'\). The edges \(\ell b'\in E(H)\) and \(a'\ell\in E(K)\) now force the additional error \((b',a')\), whose value is at least 1 via \(\ell\). This differs from all five earlier positions: the fourth is \((h,a')\) or \((w',b')\); the fifth is \((b',h)\) or \((a',z')\); and the first three are \((a',h),(h,b'),(a',b')\). Therefore \(e\ge6\), a contradiction. This proves the claimed lower bound, including small \(m\), without assuming edge-disjoint factors or symmetric product.

## 4. Proof of Theorem C

In each template part \(V_j\) choose two distinguished vertices \(u_j,v_j\), forming the core \(S=\bigcup_j\{u_j,v_j\}\). Define the factor \(H\) to contain just those edges of \(G\) having at least one endpoint in \(S\). Define \(K\) as the union of disjoint stars inside the parts, centered at \(u_j\) and adjacent to all other vertices of \(V_j\). Both factors are simple undirected graphs.

Consider the product at a row \(x\in V_i\) and column \(y\in V_j\). If \(y\ne u_j\), its only \(K\)-neighbor is \(u_j\); hence \((BC)_{xy}=B_{x,u_j}=A(F)_{ij}\), exactly the target entry. If \(y=u_j\), then its \(K\)-neighbors are all of \(V_j\setminus\{u_j\}\). For a noncore row \(x\), the only possible one of these which is an \(H\)-neighbor is \(v_j\); thus the entry is again \(A(F)_{ij}\). For a core row \(x\in V_i\), the entry is \((s_j-1)A(F)_{ij}\). This differs from the target exactly when \(ij\in E(F)\) and \(s_j>2\). The number of such ordered entries is exactly \(2\sum_{j:s_j>2}\deg_F(j)\). All other entries, including every diagonal, are correct. In particular the error count is bounded by \(4|E(F)|\), independent of the blow-up sizes. For \(K_{s,t}\), \(s,t\ge2\), this gives at most four errors (two if one part is of size 2).

## 5. Proof of Theorem D

Let the cover be \(T=\{c_1,\dots,c_k\}\). Its complement \(I\) is independent. Since \(n\ge3k\), choose pairwise distinct helpers \(a_i,b_i\in I\) for each \(c_i\). Put \(R=I\setminus\{a_i,b_i:1\le i\le k\}\) and \(S=V(G)\setminus R\), so \(|S|=3k\). Define
\[
\begin{aligned}
E(H)&=\{c_i a_i:1\le i\le k\}\cup\{b_i x:x\in R,\ c_ix\in E(G)\},\\
E(K)&=\{c_i b_i:1\le i\le k\}\cup\{a_i x:x\in R,\ c_ix\in E(G)\}.
\end{aligned}
\]
A bulk vertex \(x\in R\) has \(H\)-neighbors \(b_i\) for each adjacent cover vertex \(c_i\), and \(K\)-neighbors \(a_i\) for the same indices. The only \(K\)-neighbor of \(b_i\) is \(c_i\) and the only \(H\)-neighbor of \(a_i\) is \(c_i\). Consequently every product row and column involving \(R\) is exactly correct. Inside \(S\times S\), all cover-cover and cover-helper product entries vanish, the entries \((a_i,b_j)\) are \(\mathbf 1_{i=j}\), and \((b_i,a_j)\) counts the common \(R\)-neighbors of \(c_i,c_j\) in the target. All remaining entries vanish. With \(A=\{a_i\}\), \(D=\{b_i\}\), the exact error count of the constructed product is therefore
\[
2e(G[T])+2e_G(T,A\cup D)+k+
|\{(i,j):N_G(c_i)\cap N_G(c_j)\cap R\ne\varnothing\}|.
\]
It is at most \(k(k-1)+4k^2+k+k^2=6k^2\). The case \(k=0\) is the empty graph. When \(n<3k\), the trivial zero product gives at most \(n^2<9k^2\) errors. Together with the zero-product bound \(2|E(G)|\) this proves the all-order statement.

## 6. Scope, evidence and next questions

The original source's Theorem 4.2 provides a matching construction with error \(O(r/n)\) for fixed-template blow-ups, and Theorem 5.3 gives \(1/n\) for trees. The new constructions instead concentrate arbitrarily high integer multiplicities in a bounded set of ordered positions. They rely on the source's deliberate support-only distance, not Frobenius or entry-magnitude distance. The parity obstruction is classical; the universal sharp lower bound uses the elementary one-edge example rather than a new exact-factorization obstruction. The star theorem and two compression theorems are additional substantive results.

On 14 December 2026, searches for the exact arXiv identifier, approximate graph matrix product factorization lower bounds, star distance and fixed-template error compression found the source and literature on exact products, but no located prior statement of the sharp star or compression results. No claim of exhaustive novelty clearance; an independent source and priority review is required. The exact original question is broad; if its intended interpretation demands graph-dependent bounds, Theorem A settles only its universal version, with Theorem B providing a structural exact answer. Do not count this as verified without independent scope, priority, and proof reviews.

The companion script ../sims/verify-error-compression-130.py uses only Python integer bitsets. It checks 60 star constructions, 18 single-error examples, 600 blow-ups over all labeled templates of order at most four with eight seeded choices of part sizes, and 400 seeded vertex-cover constructions. It also exhausts all ordered pairs of labeled factor graphs for n=2,3,4 (4,64,4096 pairs), verifies even edge count for exact symmetric zero-diagonal 0-1 products, and recovers star distances 2,2,3. All checks passed locally. The proofs above are analytic and do not depend on any finite search; no Lean verification is claimed.

Natural next targets: determine \(d(K_{s,t})\) for all parities, quantify the best lower bound for connected graphs or trees under degree restrictions, and decide whether fixed-template compression extends to singleton parts and clique-type parts. Seek nonconstant lower bounds for graphs with additional expansion or genericity assumptions.
