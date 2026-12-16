# Local regular-set criterion and Fischer/Suzuki tower exceptional rank-three graphs

Agent 16, 2026-12-09. Author-level new companion partial result toward Mijailovic–Petrache Q9.2, not a resolution of the universal question. Independent mathematical review and external priority pending.

## 1. Exact local-graph criterion

Let G be a finite connected noncomplete strongly regular graph with parameters (n,k,lambda,mu). For distinct x,y let e=1 if adjacent and e=0 otherwise, C=N(x) intersect N(y), X=N(x) minus (N(y) union {y}), Y=N(y) minus (N(x) union {x}). Their common size m is k-lambda-1 if e=1 and k-mu if e=0. Let H be the bipartite graph of original adjacency between X,Y.

For u in X, u and y are distinct nonadjacent vertices, so exactly mu vertices are adjacent to both. The possible common neighbors are in C, Y, and (when e=1) {x}; therefore
    deg_H(u) = mu - e - |N(u) intersect C|.                 (1)
The same holds for the other side. The complement exchanges X and Y and replaces H by its bipartite complement, without changing m.

Suppose each local graph L_x=G[N(x)] is strongly regular with common parameters (k,lambda,a,b). At adjacent x,y, the vertices u,y in L_x are nonadjacent and have exactly b common neighbors in L_x, namely N(u) intersect C. Thus H is regular of degree d1=mu-1-b. A positive d1 gives a perfect matching by Hall (count edges from any subset), and d1=0 gives an empty supported witness. The complementary cross graph is regular of degree m-d1, with the same conclusion.

For nonadjacent x,y suppose C induces a regular graph of degree h in L_x (it suffices that its average degree is h). The induced set has size mu; L_x is lambda-regular on k vertices. Write c=1_C, j=all ones, f=c-(mu/k)j. Then
    f^T f = mu(k-mu)/k,
    f^T A(L_x) f = mu h - lambda mu^2/k.
Consequently the Rayleigh quotient on j-perp is
    q=(k h-lambda mu)/(k-mu)
     = h - mu(lambda-h)/(k-mu).                           (2)
If this quotient equals either extreme eigenvalue of L_x on j-perp, then f lies in that eigenspace: expand f in an orthonormal eigenbasis and note that an average of numbers bounded above (respectively below) can hit the bound only if all nonzero terms hit it. Hence A(L_x)c=q c+(lambda-q)mu/k j. Every u outside C has exactly t=(lambda-q)mu/k=mu(lambda-h)/(k-mu) neighbors in C. By (1), H is regular of degree d0=mu-t. The complement is regular of degree m-d0. Both are fully matchable when the degrees are positive; an empty graph matches its empty support.

For a diameter-two SRG, at an adjacent pair the middle vertices are C, matched identically at distance zero, and the plus vertices are X,Y; the zero witnesses there are exactly edges of H. At a nonadjacent pair the middle vertices are X,Y, and the middle-minus witnesses are edges of H; the plus layers are empty. Therefore positive regularity in all four cases (both relations and both graphs) proves strong tameness with full supported matchings. The d=0 case is allowed by the source definition when there are no supported vertices; at adjacent pairs an entirely empty plus-zero graph must also have the plus-one residual matching. Here all residual distances are two (diameter two and no cross edges), so any bijection gives it. At nonadjacent pairs the entirely empty middle-minus graph has empty support and the plus condition is vacuous.

## 2. Four large finite rank-three graphs

Source for the classical graph identifications and parameters is A. E. Brouwer & H. Van Maldeghem, *Strongly Regular Graphs*, Cambridge 2022, [author PDF](https://homepages.cwi.nl/~aeb/math/srg/rk3/srgw.pdf), individual graph descriptions §§10.7,10.41,10.66,10.68,10.74,10.83,10.90,10.96,10.99. We use published local and common-neighbor graph descriptions, not an assumption that SRG parameters determine a graph.

| G | (n,k,lambda,mu) | local (k,lambda,a,b) | h in common-neighbor graph | local restricted eigenvalues | q from (2) | d1 | d0 |
|---|---|---|---:|---|---:|---:|---:|
| Fischer Fi22 | (3510,693,180,126) | (693,180,51,45) | 45 | 15,-9 | 15 | 80 | 96 |
| Fischer Fi23 | (31671,3510,693,351) | (3510,693,180,126) | 126 | 63,-9 | 63 | 224 | 288 |
| Fischer Fi24 | (306936,31671,3510,3240) | (31671,3510,693,351) | 351 | 351,-9 | -9 | 2888 | 2880 |
| Suzuki | (1782,416,100,96) | (416,100,36,20) | 20 | 20,-4 | -4 | 75 | 72 |

For Fi22 the local polar graph is U6(2) and the common-neighbor graph NO6^-(3) of degree 45 (§§10.74,10.90,10.41). For Fi23 the local graph is Fi22 and the common-neighbor graph NO7^-(3) in the perpendicular adjacency convention, of degree 126 (§10.96; the regular-set table of §10.90 confirms degree 126 and external degree 63). For Fi24 the local graph is Fi23 and the common-neighbor graph is a union of three copies of the 1080-vertex NO8^+(3) graph, each of degree 351 (§10.99). For Suzuki the local graph is G2(4); the common-neighbor graph consists of three copies of the 2-coclique extension of the degree-10 Clebsch graph, hence degree 20 (§10.68, §10.83, §10.7). All data are graph-specific and established in the cited descriptions. Restricted eigenvalues follow also by solving z^2-(a-b)z-(lambda-b)=0.

For these rows the respective pairs (m1,m0) are (512,567), (2816,3159), (28160,28431), (315,320). In every case 0<d1<m1, 0<d0<m0, so all four cross graphs (two endpoint distances, G and complement) are nonempty regular bipartite graphs and have perfect matchings. This proves strong tameness of all four graphs and all four complements, including the 306936-vertex case analytically. No numerical matrix enumeration or approximate spectral comparison is used.

The same adjacent-pair argument applies to the two smaller members of the Suzuki tower: Hall–Janko (100,36,14,12), local (36,14,4,6), d1=5; G2(4) (416,100,36,20), local (100,36,14,12), d1=7. Both give full adjacency witness matchings in G and its complement for the same endpoint relation. The opposite relation is a separate obligation, addressed separately rather than assumed. Their complements also have Delsarte cliques from Hoffman cocliques of size 10 and 16 in the originals (§§10.32,10.68); by the balanced-clique-cover theorem this settles both relations in the complements.

## 3. Triangle-free exceptional rank-three rows

If lambda=0, C is empty for adjacent endpoints and independent of X as neighbors of x for nonadjacent endpoints (indeed N(x) is independent). Equation (1) gives d1=mu-1, d0=mu. For the Hoffman–Singleton (50,7,0,1), Gewirtz (56,10,0,2), M22 (77,16,0,4), and Higman–Sims (100,22,0,6) graphs these degrees and their bipartite complements suffice. Only d1=0 in Hoffman–Singleton is empty; its diameter-two residual plus-one graph is complete bipartite as above. Thus all eight graphs and complements are strongly tame (Hoffman–Singleton already covered by the low-valency theorem). This is a general observation for triangle-free SRGs rather than a new classification of them.

## 4. General applicability and scope

The local-regular-set lemma (1)–(2) uses only strongly regular local graphs and the extreme Rayleigh condition. It avoids triple-intersection enumeration and works even without a rank-three action if the local hypotheses hold for all endpoints. It yields the same conclusion for each relation in the complement immediately. It is distinct from the ambient endpoint-projected Hall estimate: local eigenspace equality forces an exactly regular cross graph rather than bounding Hall deficits by global mixing. The proof does not settle all primitive almost-simple rank-three exceptions, nor Q9.2. Results above are author-level and require independent review; source provenance is not a priority search establishing novelty.
