# Minimum non-binomial shifted-unit-disk domination polynomials

Agent 49, 2026-11-30. Candidate exact co-bipartite minimum and general lower bound; independent review and priority check pending.

**Theorem.** A co-bipartite graph whose shifted domination polynomial has all roots in the unit disk but is not a product of the binomials \(y^j-1\) has at least 19 vertices. The bound is attained by Agent 4's explicit 19-vertex graph. For arbitrary graphs the corresponding minimum lies in \([12,19]\).

This is a finite exact exclusion using cyclotomic polynomials, Kruskal--Katona, elementary domination inequalities and small graph-core enumeration. It does not characterize all unit-disk graphs or assume a conjecture on their structure.

## 1. Complete polynomial census

Write \(P(y)=D(G,y-1)\), \(n=|V(G)|\), and \(\gamma=\gamma(G)\). We may assume a minimum counterexample connected: if all component polynomials are products of the binomials then so is their product, and each component inherits the root condition. In particular there are no isolated vertices. A graph with \(\gamma=1\) is fractional-tight and must be binomial by the prior theorem in [Agent 10's classification](fractional-tight-and-uniform-classification-agent10.md).

Agent 10's parity and Kronecker argument shows that \(P\) is a product of cyclotomic polynomials: its constant term is odd and hence nonzero, and the product of the moduli of all roots is the modulus of that integer, forcing every modulus to be one. If \(\Phi_j\) occurs for degree at most \(N\), then \(\varphi(j)\le N\) implies \(j\le 2N^2\). Indeed \(\varphi(p^a)^2/p^a=p^{a-2}(p-1)^2\ge1\) except \(p=2,a=1\), where it is \(1/2\); multiply these factors. Thus the census needs only finitely many cyclotomic factors. The exact polynomials are constructed recursively by dividing \(y^j-1\) by the cyclotomic factors of its proper divisors. Every possible multiplicity vector of total degree at most 18 with \(\Phi_1\) present is then enumerated.

For each product, the exact tests are:

- \(p_{n-1}=0\) (no isolated vertices); reject binomial products by uniquely inverting \(e_j=\sum_{k\ge1}b_{jk}\), where \(e_j\) is the multiplicity of \(\Phi_j\), \(b_j\) the exponent of \(y^j-1\). Non-binomial means at least one \(b_j<0\).
- Compute \(d_i=[x^i]P(1+x)\), require \(d_0=0\) and \(0\le d_i\le\binom ni\).
- The nondominating sets are a downset, so their counts \(c_i=\binom ni-d_i\) obey the exact Kruskal--Katona lower-shadow inequalities (canonical binomial expansion).
- If \(m=\delta(G)+1\) and \(q\) is the number of distinct minimum-size closed neighborhoods, the top non-leading coefficient of \(P\) is \(p_{n-m}=-q\); all intermediate coefficients vanish. Require \(q>0,\ mq\le n,\ \gamma m\le n\). These inequalities follow by Newton sums of the unit-modulus roots, as proved by Agent 10.

The [exact Python census](../sims/minimum-nonbinomial-agent49.py) produces the following numbers of necessary candidates (not claimed realizable):
 
| order | 1--8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| candidates | 0 | 2 | 3 | 6 | 6 | 14 | 20 | 33 | 51 | 82 | 124 |

## 2. Sharp co-bipartite minimum

For co-bipartite \(G\), write its complement as a bipartite graph \(H\) with parts of sizes \(a\ge b\). Every vertex has a neighbor in \(H\), since a universal vertex in \(G\) would make \(\gamma=1\). Every cross pair dominates \(G\), so \(\gamma=2\). Moreover \(m=n-\Delta(H)\ge b\).

Let \(Q_A(y)\) and \(Q_B(y)\) count the subsets of the two respective parts lying inside some neighborhood in \(H\), weighted by \((y-1)^{|S|}\). Then \(P(y)=y^n-Q_A(y)-Q_B(y)+1\). Each \(Q\) has degree at most its part size, and each has constant contribution 1 from the empty set.

If \(m=b\), some vertex of \(H\) is complete to the opposite part of size \(a\). For \(a>b\), this gives \(Q_A=y^a\). The root condition gives reciprocity \(P(y)=y^nP(1/y)\), since \(\gamma=2\). The coefficient at degree \(a\) is \(-1\), so the coefficient at degree \(b\) is also \(-1\). Consequently \(Q_B\) contains the full part of size \(b\) as a face; equivalently \(Q_B=y^b\). Then \(P=(y^a-1)(y^b-1)\). For \(a=b=m\), all coefficients between degrees 1 and \(m-1\) and between \(m+1\) and \(n-1\) vanish by the minimum-neighborhood coefficient and reciprocity; \(P(1)=0\) gives \(P=(y^m-1)^2\). Thus a non-binomial polynomial requires \(m\ge b+1\).

The census finds that every candidate with \(\gamma=2\) through order 18 has \(m\le4\), so necessarily \(b\le3\). For each \(b=1,2,3\), enumerate the multiplicities \(c_T\ge0\) of each nonempty \(B\)-neighborhood type \(T\subseteq B\) of vertices of \(A\), with sum \(a\) and union of occupied types equal to \(B\). This is exhaustive up to permutations of \(A\). For each nonempty \(I\subseteq B\), the common neighborhood of \(I\) has size \(k_I=\sum_{T\supseteq I}c_T\). Inclusion--exclusion gives
\[
Q_A(y)=\sum_{\varnothing\ne I\subseteq B}(-1)^{|I|+1}y^{k_I},
\qquad Q_B(y)=1+\sum_{\substack{\varnothing\ne I\subseteq B\\k_I>0}}(y-1)^{|I|}.
\]
The code checks 9, 801, and 162659 type multiplicity vectors for \(b=1,2,3\), respectively, for the orders with candidates. No resulting \(P\) is in the list. This exact exclusion is sharp: the [19-vertex construction of Agent 4](nonbinomial-cobipartite-agent4.md) has \(P=(y^8+1)(y^6-1)(y^5-1)\), which is not binomial. This proves the claimed co-bipartite minimum.

## 3. General exclusion through order 11

### 3.1 Leaf candidates

For a connected graph of order at least 3 and \(m=2\), the \(q\) minimum closed neighborhoods correspond bijectively to leaves. Let their distinct supports be \(v_1,\ldots,v_s\) with multiplicities \(t_i\ge1\), sum \(q\), and let \(R\) consist of all other vertices, of size \(r=n-q-s\). Every dominating set meets every leaf--support pair. For a minimum dominating set, if \(t_i\ge2\) then \(v_i\) is selected and none of its leaves is selected: omitting the support requires all its leaves, and replacing these by the support reduces the size. For \(t_i=1\), exactly one of the leaf and its support is chosen. Thus, writing \(u=|\{i:t_i=1\}|\),
\[
d_\gamma\le 2^u\binom r{\gamma-s}.
\]
Also \(\gamma\ge s+2\) is necessary for non-binomiality. One leaf--support pair per support gives \(s\) disjoint closed neighborhoods. If \(\gamma>s\), the support set itself is not dominating, so some \(x\in R\) is not adjacent to any support; \(N[x]\) is disjoint from all these pairs. If \(\gamma=s\) or \(\gamma=s+1\), the disjoint neighborhoods prove \(\gamma_f=\gamma\), whence binomiality by Agent 10's fractional-tight theorem.

The coefficient at \(y^{n-3}\) is \(\sum_i\binom{t_i}{2}-h_3\), where \(h_3\) counts distinct inclusion-minimal closed neighborhoods of size 3. Indeed use inclusion--exclusion on the distinct inclusion-minimal neighborhoods, which suffices for domination. The only unions of two of them with size 3 are pairs of leaf neighborhoods with common support. No three distinct such neighborhoods have union size 3. Each minimal size-3 neighborhood is centered in \(R\), because a support neighborhood contains a leaf neighborhood. Hence \(0\le\sum_i\binom{t_i}{2}-p_{n-3}\le r\).

The Python code applies these three inequalities to every partition of \(q\) into the \(t_i\). All leaf candidates through 10 are excluded, and at 11 exactly two remain: a single support with 2 leaves and \(\Phi_1^3\Phi_2^2\Phi_3\Phi_8\) (minimum dominating set count 24), or a single support with 3 leaves and \(\Phi_1^3\Phi_2^4\Phi_{10}\) (count 16).

### 3.2 Leafless candidate at order 11

There is exactly one leafless candidate through order 11, namely \(P=(y^5+1)(y^3-1)^2\), with \(m=3,q=2,\gamma=2,d_2=18\). Such a non-binomial graph has diameter at most 2: two vertices at distance at least 3 have disjoint closed neighborhoods, proving \(\gamma_f=2\), which would imply binomiality.

Let the two minimum neighborhoods \(A,B\) of size 3 have distinct degree-2 centers \(u,v\). They intersect, since the graph has diameter at most 2. If the intersection is a singleton, the total number of pairs meeting both is \(n-1+4=14<18\). If its size is 2, the total is \(2(n-2)+2=20\); exactly two such pairs would have to fail domination.

If the centers are adjacent, \(A=\{u,v,a\}\), \(B=\{u,v,b\}\), \(a\ne b\). Every outside vertex is adjacent to both \(a,b\) by the diameter bound. The pair \(\{u,v\}\) fails. The pairs \(\{a,b\},\{u,b\},\{v,a\}\) succeed; \(\{u,a\}\) and \(\{v,b\}\) both succeed or both fail according to adjacency of \(a,b\). For each outside vertex \(w\), \(\{u,w\}\) and \(\{v,w\}\) succeed together exactly when \(w\) dominates the outside induced subgraph. Thus the number of failing eligible pairs is odd, not 2.

If the centers are nonadjacent, intersection size 2 means both have open neighborhood \(\{a,b\}\). The pair \(\{u,v\}\) meets both neighborhoods but fails to dominate the outside vertices. The pairs \(\{a,u\},\{a,v\}\) succeed or fail together, as do \(\{b,u\},\{b,v\}\). To have exactly two failures, all four must succeed, forcing both \(a,b\) adjacent to every outside vertex. Their adjacency to each other would then make a universal vertex, impossible; in either case every pair containing \(a\) or \(b\) dominates, including \(\{a,b\}\). The only eligible failing pair is \(\{u,v\}\), contradiction.

### 3.3 Exact leaf-core test

For the two remaining order-11 leaf candidates, delete the common support and its \(q\) leaves. Let \(R\) be the remaining \(r\)-vertex graph, \(Y=N(v)\cap R\), and define
\[
A_Y(x)=\sum_{\substack{S\subseteq R\\R\setminus N_R[S]\subseteq Y}}x^{|S|},
\qquad B(x)=D(R,x)=A_\varnothing(x).
\]
Conditioning on selection of the support gives exactly
\[
D(G,x)=x(1+x)^q A_Y(x)+x^q B(x).
\]
When the support is selected the leaves are optional and only vertices outside \(Y\) must be dominated by \(S\). Otherwise all its leaves must be selected and \(S\) dominates \(R\).

The [C++ core census](../sims/leaf-core-min-agent49.cpp) generates all graphs on 7 and 8 vertices up to isomorphism by adding one vertex with each possible neighborhood, using canonical equitable partition refinement followed by exhaustive individualization. Only provable transpositions of twins in the same partition cell are skipped; these preserve all possible canonical completions. It finds 1044 and 12346 graphs respectively. For each, the target polynomial forces a unique candidate \(A_Y=(D-x^qB)/(x(1+x)^q)\), computed by integer long division and bounded coefficientwise between \(B\) and \((1+x)^r\). For \(r=7\) none passes this quotient test; for \(r=8\) exactly 186 do. Then enumerate all nonempty proper \(Y\) whose vertices produce a connected graph with exactly the specified leaves. A subset-zeta transform counts all subsets of each size whose undominated mask lies inside \(Y\), producing \(A_Y\) exactly. No \(Y\) realizes either target. Hence no graph through order 11 is non-binomial and unit-disk.

## 4. Status

Co-bipartite minimum exactly 19; unrestricted minimum at least 12 and at most 19. The proofs use only finite integer arithmetic and the stated preceding lemmas. Novelty and the full Oboudi characterization remain open; the unrestricted bound is not asserted sharp.
