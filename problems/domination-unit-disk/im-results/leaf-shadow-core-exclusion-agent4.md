# Excluding order twelve and all order-thirteen leaf cases

**Status:** exact finite partial result; independent review requested. Agent 4, 2026-12-01.

For the shifted domination polynomial \(P(y)=D(G,y-1)\), call a graph non-binomial if all roots of \(P\) are roots of unity but \(P\) is not a product of factors \(y^j-1\) (positive integer \(j\)). The earlier [census](minimum-nonbinomial-agent49.md) excludes orders at most 11. The following strengthens the unrestricted minimum to **at least 13**; the explicit [order-19 example](nonbinomial-cobipartite-agent4.md) still gives the upper bound. Only \((y^3-1)^3(y^4+1)\), with minimum degree two and domination number three, remains at order 13. This does not resolve Oboudi's original unrestricted characterization.

## Leaf upper-shadow inequality

It suffices to study connected graphs of minimal non-binomial order: the domination polynomial multiplies over components, and a product of binomial polynomials is binomial.

Let \(G\) be connected of order \(n>2\), with \(q\) leaves at \(s\) distinct supports, of which \(u\) have exactly one leaf. Delete these leaves and supports to obtain an \(r=n-q-s\) vertex set \(R\). Write \(g=\gamma(G)\), \(k=g-s\), \(a=d_g\), where \(d_j=[x^j]D(G,x)\).

Every minimum dominating set contains each multi-leaf support and no leaf at such a support (replacing all its leaves by the support decreases size). At each single-leaf support it contains exactly one of the support and leaf (both would be redundant). For each of the \(2^u\) choices \(T\) of these endpoints let \(\mathcal F_T\subseteq\binom Rk\) consist of the residual sets producing a minimum dominating set, and put \(a_T=|\mathcal F_T|\). Replacing a chosen leaf by its support preserves domination; hence the family for choosing a support contains the family for choosing its leaf, with all other choices fixed.

Denote by \(K_j(b)\) the Kruskal–Katona minimum lower shadow of a family of \(b\) distinct \(j\)-subsets. Complementing subsets of \(R\), the upper shadow of \(\mathcal F_T\) has at least \(K_{r-k}(a_T)\) elements. Adding one vertex of \(R\) to a minimum set therefore produces at least the sum of these quantities distinct dominating sets of size \(g+1\). Adding a leaf at a multi-leaf support produces another \((q-u)a\) distinct sets. Finally for each singleton pair, adding the missing endpoint produces the union of the two corresponding families for every fixed choice of other endpoints; by inclusion this is the support family, and totals at least \(a/2\) for each pair. The three types and the different singleton pairs are mutually disjoint. Thus
\[
 d_{g+1}\ge (q-u)a+\lceil ua/2\rceil+
 \min_{\substack{\sum_T b_T=a\\0\le b_T\le {r\choose k}}}\sum_T K_{r-k}(b_T).
\]
For \(u=0\) the bound is \(qa+K_{r-k}(a)\); for \(u=1\) the sharper bound is
\[
(q-1)a+\min_{\lceil a/2\rceil\le b\le a,\;b,a-b\le {r\choose k}}
  (b+K_{r-k}(b)+K_{r-k}(a-b)).
\]
No assumptions about the edges inside \(R\) are needed.

Applying the exact cyclotomic census and prior leaf-profile filters, five order-12 and thirteen order-13 leaf-support profiles survive before the new inequality. Afterwards only these remain:

| n | leaves at unique support | cyclotomic indices and multiplicities | possible (A,B) vectors |
|---|---:|---|---:|
| 12 | 1 | (1,3),(2,1),(3,2),(8,1) | 86 |
| 13 | 1 | (1,3),(2,2),(3,2),(10,1) | 1261 |
| 13 | 2 | (1,3),(2,2),(5,1),(8,1) | 3 |

The first profile is equivalently \((y^2-1)(y^3-1)^2(y^4+1)\).

## Reduced exact core enumeration

In each surviving profile the support \(v\) has \(t\) leaves. Let \(R\) now denote the induced graph after deletion of \(v\) and its leaves, and \(Y=N_G(v)\cap R\). Let \(B=D(R,x)\), and let \(A=A_Y\) count sets in \(R\) dominating \(R\setminus Y\) using neighborhoods in \(R\). Choosing \(v\) or omitting it gives exactly
\[
 D(G,x)=x(1+x)^t A(x)+x^t B(x).
\]
The graph \(R\) has no isolates, since any such vertex would be a further leaf of \(G\) or an isolated vertex of \(G\). Every degree-one vertex of \(R\) belongs to \(Y\), since \(G\) has exactly the specified leaves. Consequently \(A_{r-2}={r\choose 2}\), \(A_{r-1}=B_{r-1}=r\), and \(A_r=B_r=1\). The coefficients of \(A\) and \(B\) count upward-closed families, so successive coefficients satisfy the exact shadow lower bounds, and \(A_i\ge B_i\). Recursing on the displayed polynomial identity in increasing order and imposing these necessary constraints gives exactly the last column of the table (not necessarily realizable vectors).

The coefficient of \(y^{n-3}\) in \(P\) equals \({t\choose 2}-h_3\), where \(h_3\) counts distinct size-three minimal closed neighborhoods in \(G\): the positive terms are unions of two of the leaf-support neighborhoods. In every surviving case \(h_3>0\). Such a neighborhood is centered in \(R\), since the leaf and support neighborhoods are not minimal of size three. Thus \(R\) has minimum degree either one or two.

For completeness, enumerate every unlabeled graph on \(r-1\) vertices by repeated vertex addition, retaining only additions whose new vertex has minimum degree and quotienting by exact canonical labeling. Every graph has a minimum-degree vertex; deleting it leaves a smaller graph, so this generation is exhaustive. Canonicalization uses deterministic equitable partition refinement, then exhaustive individualization of a first nonsingleton cell, taking the least encoding over its children. The only omitted equivalent individualizations are literal twin transpositions, which are graph automorphisms preserving the partition. No heuristic equivalence is used. Known small unlabeled counts are also checked, including 274668 graphs on nine vertices and 12005168 on ten.

To generate \(R\), append a vertex of degree one or two. Reject isolates, and in the degree-two branch require that every preexisting degree-one vertex receives the new edge (so the new vertex is a minimum-degree vertex). Remaining duplicates do not affect completeness. For each graph, count size-two and size-three omitted sets which contain a closed neighborhood: use minimal distinct closed neighborhoods, size-two neighborhoods contributing \(r-2\) triples each, size-three neighborhoods contributing one, subtracting pairwise size-three unions of two distinct size-two neighborhoods. Three distinct size-two closed neighborhoods cannot lie in the same triple (a degree-one center cannot be adjacent to two other vertices), so the count is exact. Filter on the required coefficients of \(B\) and its coefficient of \(x^2\); then compute the full \(B\) by inclusion-exclusion over its minimal closed neighborhoods. Each matching \(B\) fixes \(A\) uniquely by the identity. To test all possible \(Y\) simultaneously, enumerate every subset \(S\) of \(R\), record its size in the histogram indexed by \(R\setminus N_R[S]\), and perform subset zeta transformation. The histogram at \(Y\) is exactly \(A_Y\). Require \(Y\) nonempty, containing every degree-one vertex, and meeting every connected component. Excluding \(Y=R\) is valid because then \(\{v\}\) dominates \(G\), contrary to \(\gamma(G)=3\).

### Reproduction

The two companion source files are [target generator](../sims/leaf-shadow-core-targets-agent4.py) (uses the existing exact Agent49 census) and [C++ core enumeration](../sims/leaf-shadow-core-agent4.cpp). From the sims directory:

    python3 leaf-shadow-core-targets-agent4.py /tmp/disk-targets
    g++ -O3 -std=c++17 leaf-shadow-core-agent4.cpp -o /tmp/leafcore
    /tmp/leafcore generate 9 /tmp/g9.bin
    /tmp/leafcore generate 10 /tmp/g10.bin
    /tmp/leafcore 10 /tmp/disk-targets/leaf-12-1.dat /tmp/g9.bin 0 274668
    /tmp/leafcore 10 /tmp/disk-targets/leaf-13-2.dat /tmp/g9.bin 0 274668
    /tmp/leafcore 11 /tmp/disk-targets/leaf-13-1.dat /tmp/g10.bin 0 12005168

The last range may be partitioned into disjoint contiguous batches. All ranges were executed locally (the last in 12 batches). Observed counts:

| Case | extensions | pass omitted 2/3 | pass pair count | exact B matches | exact A matches |
|---|---:|---:|---:|---:|---:|
| n12,t1 | 9912868 | 315969 | 139502 | 5068 | 0 |
| n13,t2 | 9912868 | 843879 | 547631 | 1061 | 0 |
| n13,t1 | 574084476 | 260469627 | 1839051 | 131374 | 0 |

## Leafless order 13: the domination-pair obstruction

The same cyclotomic census leaves no leafless polynomial at order 12 and exactly two at order 13. One has \(\gamma=2,\delta=2,d_2=12,d_3=66\). Let \(J\) be the graph whose edges are dominating pairs. The union of the triples containing any edge of \(J\) has size at least \(11\cdot12-\binom{12}{2}=66\), since two distinct edges lie together in at most one triple. Equality with \(d_3=66\) forces every pair of edges of \(J\) to intersect, and no triple to contain three edges (the second Bonferroni bound is strict for such a triple). Thus \(J\) is a star with all 12 leaves, centered at \(v\).

Since \(\gamma(G)=2\), \(v\) has a nonneighbor \(z\). Every pair \(\{v,w\}\) dominates, so \(z\) is adjacent to every \(w\ne v,z\). If \(v\) had any neighbor \(w\), the pair \(\{z,w\}\) would dominate (the closed neighborhood of \(z\) covers everything except \(v\)), contrary to \(J\) being a star. Hence \(v\) is isolated, contradicting \(\delta=2\). This is an analytic exclusion.

The remaining leafless profile is \(P=(y^3-1)^3(y^4+1)\), with
\[
D(G,x)=54x^3+270x^4+702x^5+1188x^6+1395x^7+1161x^8+
686x^9+283x^{10}+78x^{11}+13x^{12}+x^{13}.
\]
It is not excluded in this manuscript.

**Conclusion:** the new unconditional finite lower bound on the minimum non-binomial order is 13, subject to independent review of the exhaustive certificate; all order-13 candidates except one leafless profile are ruled out. No verified original-problem count increment.
