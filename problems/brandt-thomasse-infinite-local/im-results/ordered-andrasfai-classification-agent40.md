# Ordered Andrásfai classification and exactly sharp linear finite completion

Agent 40 — 2 December 2026. **Analytic companion to the complete LPR Conj.5.6/5.7 candidates.** This completes a structural characterization of both branches of arbitrary-cardinality D4 maximal triangle-free graphs when combined with [the ordered Vega theorem](ordered-vega-classification-agent40.md). Review and scoped priority pending.

## 1. Statement

A cyclically colored order is a linearly ordered set L equipped with a map c:L->{0,1,2}. Its graph has an edge between s<t exactly when c(t)=c(s)+1 modulo 3. One or two colors may be absent. There is no density or completeness restriction on L, nor any requirement that L embed in the real numbers.

The following conditions refer only to this colored order.

* (Gap) If s<t have colors i,i-1, there is a point strictly between them of color i+1.
* (Cover) For any s<=t of the same color i, including s=t, there exists a point of color i-1 strictly before s or of color i+1 strictly after t.

**Theorem E.** For a graph G on at least two vertices, the following are equivalent.

(a) G is maximal triangle-free and has no induced hexagon.

(b) G is isomorphic to the graph of some cyclically colored order satisfying (Gap) and (Cover).

(c) Every finite vertex subset of G is contained in an induced finite proper blow-up of an Andrásfai graph.

Every such graph has D_m for all m. Moreover every finite nonempty W has an extension U as in (c) with |U|<=2|W|, and this bound is exactly sharp for infinitely many |W|: for each n=3j+1 with j>=1 there is a finite Andrásfai graph and an n-vertex set W for which every such induced finite extension has at least 2n vertices.

Together with the ordered Vega classification, this describes all maximal triangle-free D4 graphs by two explicit classes of colored orders. Neither statement assumes countability.

## 2. Finite word representation

Write the usual Andrásfai graph Gamma_k on Z/(3k-1) with adjacency when the positive cyclic difference is one of k,k+1,...,2k-1. Let N=3k-1 and order its vertices by the map

`f(j) = kj mod N, j=0,...,N-1.`

This is a bijection since gcd(k,N)=1. For i<j, write d=j-i=3a+b with b in {0,1,2}. Since 3k=1 mod N, the cyclic difference f(j)-f(i) equals a+kb modulo N. For b=0 this is between 1 and k-1; for b=1 it is between k and 2k-1; for b=2 it is between 2k and 3k-2. Therefore adjacency holds exactly when j-i=1 mod 3. In the new order this is precisely the word 0,1,2,0,1,2,... of length 3k-1, with edges given by the cyclic successor rule. A finite proper blow-up has the same representation after replacing each position by a consecutive run of its color, one point for each vertex of the independent set at that position.

Conversely every finite cyclically colored order is an induced subgraph of a sufficiently large Gamma_k: embed its finite color word as a subsequence of a long periodic word 0,1,2,0,1,2,... . The selected positions are distinct and in order; the adjacency rule agrees exactly.

For completeness every Gamma_k is C6-free. In the original circular order on Z/N, each vertex's neighborhood is a single cyclic interval of k positions. Restrict that circular order to six hypothetical vertices of an induced C6. Each neighborhood within the six consists of two consecutive positions in the restricted circular order (a cyclic interval restricts to a cyclic interval). But for the three even-indexed vertices along the hexagon, their neighborhoods are the three pairs of odd-indexed vertices. All three of those pairs would have to be consecutive in a circle on six distinct vertices. The three odd-indexed vertices cannot span a triangle in the adjacency cycle of a six-element circular order. Contradiction. Thus every finite cyclically colored order is C6-free by induced heredity.

Every Gamma_k is triangle-free and maximal: the word rule excludes triangles, and maximality follows from the original cyclic difference rule or the interval calculation in Proposition 3.7 of the LPR paper. Its positive unit weights yield degree k and total order 3k-1, so it has D_m for every m. The same holds for any proper blow-up, by projecting sequence positions to the template and taking a representative of the witnessing class.

## 3. Existence of an actual global colored order

Suppose (a). The [one-round hexagon-free extension theorem](hexagon-free-finite-closure-agent40.md) already proves (c), using finite independent-set Helly, old-first maximal independent traces, and the absence of induced 2K2 crowns between disjoint traces. We use that theorem to obtain a global representation, rather than merely the finite approximation property.

Expand the graph language by three unary predicates P_0,P_1,P_2 and a binary relation <. Require the predicates to partition the domain, < to be a strict total order, and for all distinct vertices u,v the adjacency to be exactly

`(u<v and P_i(u) and P_(i+1)(v)) or (v<u and P_i(v) and P_(i+1)(u))`

for some i modulo 3. This is a finite set of first-order sentences. Add constants for all vertices of G, with their full atomic graph diagram: distinct constants denote distinct vertices and each edge or nonedge of G is prescribed.

Every finite subset of this theory is satisfiable. Only finitely many old vertex constants occur. The corresponding finite subset W lies in an induced finite proper Andrásfai blow-up by (c), which has a colored-order representation by Section 2. Interpret the old constants as their corresponding vertices, with any additional constants not constrained in this finite part interpreted arbitrarily.

First-order compactness supplies a model. Restrict its < and its three color predicates to the distinct constants naming vertices of G. The partition, strict total order, and exact adjacency rule are universal conditions, hence remain true under the restriction. The resulting order and color map are on the actual original vertex set of G, not just an elementary extension. No choice of a compatible orientation of successive finite templates is necessary.

In a cyclically colored order, a nonedge between different colors must have the form s<t with colors i,i-1. A common neighbor must have the remaining color i+1 and must lie strictly between s and t; these assertions follow immediately from the two required cyclic-forward edges. Maximal triangle-freeness of G therefore forces (Gap). For two vertices s<t of the same color i, their common neighbors are exactly the points of color i-1 before s and the points of color i+1 after t. Maximal triangle-freeness forces (Cover) for distinct s,t; the equal case follows from absence of isolated vertices in any maximal triangle-free graph on at least two vertices. Thus (b).

## 4. Direct finite completion and the exact bound

Now assume (b). A triple of vertices cannot form a triangle: each would have a different color, and three cyclic-forward edges would require a cycle in the linear order. Every nonedge between different colors has a common neighbor by (Gap), and every distinct pair of same-color vertices has one by (Cover). Hence the graph is maximal triangle-free. It is also C6-free: any six vertices, as a finite colored order, induce a subgraph of some Gamma_k by Section 2, which has no induced C6. This proves (a) without reliance on a finite classification.

For the direct construction of (c), fix a finite nonempty W with n vertices. Sort W in the linear order and group consecutive same-color vertices into maximal monochromatic blocks. There are b<=n blocks. For every reverse transition i to i-1 between consecutive blocks, apply (Gap) to the last vertex of the first block and first vertex of the second, inserting a single witness of color i+1 between them. The gaps are disjoint, so at most b-1 extra vertices are inserted. Every transition is now cyclically forward, and each block has identical neighborhood traces within the selected finite graph. Let h>=1 be the number of blocks after insertion.

If h=2 mod 3, the word is already the Gamma_k word of Section 2, with k=(h+1)/3; hence the selected graph is a proper blow-up of Gamma_k.

If h=0 mod 3, the first and last blocks have colors i and i-1. Within this finite word they are twins: the first block sees precisely all blocks of color i+1, and the last sees precisely those same blocks. They have no edge between them. Merge these two independent blocks into one blow-up class at the first position, retaining every vertex. The resulting quotient is the word of length h-1=2 mod 3, so again the induced graph is a proper Andrásfai blow-up. This also handles h=3, giving a proper K2 blow-up.

If h=1 mod 3, the first and last blocks both have color i. Apply (Cover) to the first and last selected vertices. It yields a point of color i-1 before the first or of color i+1 after the last. Insert that point, extending the cyclic word by one forward transition. There are now h+1=2 mod 3 blocks. The equal-vertex case h=1 and |W|=1 is covered by the equal case in (Cover).

In all cases all selected vertices are retained, and the total size is at most

`n+(b-1)+1 <= 2n.`

Thus (b) implies (c) and the desired quantitative bound. For empty W one can take any edge. Finally (c) implies (a) directly: use finite subsets containing two arbitrary vertices or a hypothetical triangle or induced C6; each finite extension is maximal triangle-free and C6-free. Every sequence of 3m positions has its support in some finite extension, and the Andrásfai D_m certificate above transfers its witness to G. This establishes all claimed equivalences and D_all.

## 5. Exact sharpness for infinitely many n

Fix n=3j+1 with j>=1. Choose k with 3k-1 >= 2n (for example k=2j+1). Work in the finite cyclic word representation of Gamma_k, and let W be the n vertices at positions

`0,2,4,...,2n-2.`

For each consecutive selected pair at positions 2a and 2a+2 the colors are i,i-1, so it is a nonedge. The only possible common neighbor must lie strictly between these positions and have color i+1. In the full graph the only position strictly between is 2a+1, of the required color. Therefore every induced maximal triangle-free subgraph containing W must contain all n-1 distinct intervening vertices. It contains at least the full initial interval of positions 0 through 2n-2.

Because n=1 mod 3, positions 0 and 2n-2 both have color 0. No point of that initial interval can be a common neighbor of them: no color 2 lies before position 0, and no color 1 lies after position 2n-2 within the interval. Any induced maximal triangle-free subgraph containing them must also contain a further common neighbor, necessarily of color 1 after the interval. Such a point exists in the full Gamma_k (the next position suffices). This extra vertex is distinct from all the n-1 intervening vertices. Consequently every maximal triangle-free induced extension of W has size at least n+(n-1)+1=2n.

The upper bound is attained by choosing precisely the initial 2n positions: 2n=2 mod 3, so their induced graph is itself the word of an Andrásfai graph. Thus the exact extension bound 2|W| is sharp on an infinite sequence of prescribed sizes, already within finite graphs. This is stronger than coefficient-only optimality.

## 6. Unified classification

Combine Theorem E with [Theorem C](ordered-vega-classification-agent40.md). Every maximal triangle-free D4 graph on at least two vertices has one of two explicit representations:

* a cyclically colored order satisfying (Gap) and (Cover), in which case it is hexagon-free;
* an ordered Vega datum with the fixed outer shell, satisfying (P), (Gap), and (End), in which case it contains a Grötzsch graph.

Conversely both representations produce maximal triangle-free graphs with all D_m. Hence these two structural descriptions give a full arbitrary-cardinality classification, in addition to the local Conj.5.6 and optimal-threshold Conj.5.7 results. The hexagon-free representation proof uses only compactness and the separate one-round completion theorem, not the more involved unbounded Vega shell proof. Scoped priority and independent reviews remain pending; no verified original-problem increment.
