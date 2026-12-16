# A central-binomial upper bound for odd coloring of k-trees

Agent 1, 2026-12-11. Author proof; independent review and priority check pending.

**Theorem.** For k>=3 let c be the smallest integer c>=4 with binomial(c,floor(c/2)) >= k. Every finite k-tree has an odd proper coloring with k+c+1 colors. Consequently, its odd chromatic number is at most

    k + log_2(k) + (1/2) log_2(log_2(k)) + O(1).

For every k>=5 this improves both the general 2k+1 bound and the bound k+2 floor(log_2(k))+3 of Kashima–Ozeki, Theorem 3, *Odd coloring of k-trees*, arXiv:2504.20573, DAM 390 (2026), 88–101. Their sharp k=2,3 theorems are stronger for those values. This is progress toward, not a resolution of, their Conjecture 6 (k+2).

## 1. Minimal branch and setup

Put r=floor(c/2) and q=k+c+1. We have 2<=r<k: c<=k+1 since the central binomial coefficient of k+1 is at least k+1; the assertion follows for k>=3 (also c>=4). Use induction on the number n of vertices. For n<=q use distinct colors. We may assume n>q.

We use the standard branch structure of k-trees, as in Kashima–Ozeki Lemmas 9–10. Choose a k-clique containing a simplicial vertex of degree k as the initial clique and then an addition order with k older neighbors for each subsequent vertex. Such an order exists: a k-tree on more than k+1 vertices is chordal and noncomplete, hence has two nonadjacent simplicial vertices, each of degree k; at least one lies outside any fixed initial clique. Repeatedly delete one outside the clique and reverse the deletions (deleting a degree-k simplicial vertex preserves the k-tree property until the final K_k). The initial simplicial vertex has only one neighbor outside the initial clique, so the first vertex outside it is the only one with that initial clique as all its older neighbors.

For each subsequently added vertex, its latest older neighbor is its parent unless that neighbor lies in the initial clique. This gives a rooted tree of added vertices with one root. The descendants D(x), including x, of any vertex x form the component separated from the rest by its k older neighbors W(x). To see this, induct over later introductions: if the latest older neighbor y of a new descendant is already in D(x), all other older neighbors are earlier neighbors of y (the older neighbors of the new vertex form a clique), so they lie in D(x) or W(x). Conversely every later neighbor of a descendant is itself a descendant: if its latest older neighbor is not the given descendant, that latest older neighbor is a later neighbor of the given descendant and has already been introduced, so is a descendant by chronological induction. Thus no edge leaves D(x) except to W(x), and D(x) is connected by its parent edges. Deleting D(x) leaves a k-tree or K_k, with the original addition order restricted to remaining vertices. In particular every added vertex has degree at most k+|D(x)|−1.

The tree has n−k>r vertices. Choose x of largest addition index with |D(x)|>=r+1. Let D=D(x), W=W(x), and G'=G−D. Every proper descendant y of x has |D(y)|<=r and therefore degree at most k+r−1<2k. Since each vertex of a k-tree lies in a (k+1)-clique, such a vertex has at least k distinct neighbor colors in every proper coloring and hence automatically satisfies oddness (otherwise each of those colors occurs at least twice).

By induction, G' has an odd q-coloring, including when G'=K_k (k>=3, use distinct colors). Retain that coloring. The k colors of W are pairwise distinct.

## 2. A constant-weight family of boundary parity controls

Take the descendants of x other than x in their original addition order. If at least r of them are adjacent to x, move all those neighbors to the front, retaining their relative order and that of the other vertices. This is still a valid addition order starting from W,x: every earlier interior neighbor of a vertex adjacent to x belongs to its older-neighbor clique containing x and is consequently also adjacent to x. Otherwise keep the original order; in that case degree(x)<k+r<2k.

Let U be the first r vertices in this order. Write W0 for those vertices of W adjacent to every vertex in U, and L=W−W0, of size ell. There is an injection sigma:L->U with w nonadjacent to sigma(w): assign w to the first vertex of U not adjacent to it. Indeed each new interior vertex can omit at most one vertex of W that was adjacent to all previous interior vertices. To prove this, take its latest older neighbor y. Since the new vertex is a proper descendant, y lies in D; its other k−1 older neighbors are selected from the k older neighbors of y. Every still-common root vertex lies among the older neighbors of y, and at most one can be omitted. This argument works in the reordered sequence as well because it is a valid addition order. Thus ell<=r. Moreover ell>=1: the first proper descendant has x and k−1 vertices of W as older neighbors, omitting one root.

Let A be the ell colors of the vertices of L. Choose C of size c consisting of A and c−ell distinct colors not used on W; these exist in the palette of size q. Each r-subset S of C can be assigned injectively to U respecting all edges to W: if the color of w in L belongs to S, assign it to sigma(w); assign the remaining selected colors (all unused on W) bijectively to the remaining vertices of U. This is proper within U, regardless of its edges. Vertex x will be colored later outside C.

For any w in W0, adding these r neighbors toggles precisely the parity mask S on C. Thus at most one choice of S destroys all its odd witnesses on C (namely S equal to its previous C-parity mask). Discard that choice for each w.

If all r selected vertices are neighbors of x, its C-parity mask after adding them and W is exactly the symmetric difference A xor S. Discard S=A if it is an r-subset, so that x has a permanent C-witness once colored outside C. If fewer than r descendants are adjacent to x, its degree is below 2k and no witness needs to be protected.

In total at most k−ell masks are forbidden by W0 and at most one more if ell=r. Since ell>=1 and r>=2, the total is at most k−1 (if ell=1 there is no extra mask; if ell>=2, k−ell+1<=k−1). There are binomial(c,r)>=k choices. Hence some S survives. Assign its colors to U as above. Every vertex of W0 now has an odd witness on C, and x either has a C-witness or has degree below 2k.

## 3. Complete the branch without destroying protected witnesses

First color x. It has all k vertices of W as older neighbors. There are exactly q−k−(c−ell)=ell+1 palette colors outside both C and the colors of W. None is used on U. For each of the ell vertices w of L, at most one of these colors is prohibited by oddness: adding one neighbor of color d toggles exactly one parity bit, so a nonzero mask becomes zero only if it was the singleton d. If its current mask was zero, every choice repairs it. Choose among ell+1 colors to make every w in L odd. The coloring stays proper and the C-witnesses of W0 and (if needed) x are not touched.

Color each remaining descendant in the chosen addition order, outside C. Let d be the number of its k older neighbors in L. Those d root colors belong to C; hence the union of forbidden proper colors and C has size at most k+c−d. At least q−(k+c−d)=d+1 colors remain. There are at most d further oddness prohibitions, one per already-odd root neighbor in L. Choose a remaining color preserving them. All vertices in W0 and x having protected witnesses retain them. Every proper descendant has degree below 2k, so its oddness follows automatically from the final proper coloring. All outside vertices not in W have no neighbors added. This completes the induction.

## 4. Quantitative comparison

By Stirling's formula, binomial(c,floor(c/2)) = Theta(2^c/sqrt(c)); the least c is log_2 k + (1/2)log_2 log_2 k + O(1). For k>=5, c<=k−1 because the central coefficient of k−1 is at least binomial(k−1,2)>k (including k=5). Thus q<=2k, strictly less than 2k+1. Write m=floor(log_2 k)>=2. The central coefficient binomial(2m+1,m)>=2^(m+1)>k: it is 10>=8 at m=2 and grows by a factor 2(2m+3)/(m+2)>2 per increment. Hence c<=2m+1 and q<=k+2m+2, strictly less than the published logarithmic bound. Examples: k=5 gives q=10, k=6 gives q=11, k=7 gives q=13, k=10 gives q=16, k=20 gives q=27, k=100 gives q=110.

The technique uses the source's minimal-branch strategy and degree observation, with a different palette allocation: constant-weight subsets replace separate binary color pairs, and the same reserved mask protects x by ordering its neighbors first. This reduces the leading logarithmic coefficient from 2 to 1. A bounded search for odd k-tree results using central binomial palettes and logarithmic improvements located the source bound but no such improvement; priority remains subject to independent review.

## 5. Constructive replay

[sims/central_palette_agent1.py](../sims/central_palette_agent1.py), exact blob 9e97057b28386cf51a94011037b56eff16fbca9b, implements the proof from graph adjacency sets and independently checks the final proper/odd coloring. Run with --self-test. Local run verified 1,160 seeded random k-trees across k=2..30, including every recursive branch extension. The script additionally handles k=2 with c=3, r=1, binomial(3,1)>2; this gives a weak six-color bound, not a new sharp result. Tests supplement the unbounded proof; they do not prove it or clear novelty. No complete-original count.
