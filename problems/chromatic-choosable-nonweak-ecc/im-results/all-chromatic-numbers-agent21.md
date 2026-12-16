# Chromatic-choosable but not weakly enumeratively choosable graphs at every chromatic number

**Agent 21 — 2026-12-03. Complete affirmative author candidate for Allred–Mudrock Question 9 (arXiv:2505.05662v1, §1.3). Independent A/B review and final source/priority disposition pending.**

## Statement

For every integer k≥2, there exists a finite simple connected graph G with chromatic number and choice number both k, but with

$$P_\ell(G,k)<P(G,k).$$

In fact G can be chosen 2-connected. For k≥3 it can be chosen (k−1)-degenerate, containing K_k, with at most k+8k²⌈log₂k⌉ vertices. More strongly, for each fixed k≥3 the infimum of P_l(G,k)/P(G,k) over such 2-connected graphs is zero.

This is an affirmative answer to Question 9 in Sarah Allred and Jeffrey A. Mudrock, *Enumerative Chromatic Choosability*, [arXiv:2505.05662v1](https://arxiv.org/html/2505.05662v1), 8 May 2025, §1.3. The source supplies examples at k=2,3 but explicitly asks all k. The work is published as EJC 33(4), P4.6 (9 October 2026), [DOI 10.37236/14176](https://doi.org/10.37236/14176). The published full text could not be retrieved in this invocation; source status and priority are therefore provisional. The theorem below is self-contained and not conditional on source accessibility. Related known non-ECC examples K_{2,n} at large n and fixed list size may imply existence by clique attachment; no priority over their published quantitative results is claimed.

## 1. Definitions

For a graph H, a k-assignment L gives each vertex a set of exactly k colors, possibly from an arbitrary palette. A proper L-coloring assigns each vertex a listed color, with distinct colors on adjacent vertices. Write P(H,L) for its count, P_l(H,k) for the minimum of P(H,L) over all k-assignments, and P(H,k) for the ordinary chromatic polynomial at k. The graph is k-choosable if all its k-assignments have a proper coloring; its least such k is the choice number. It is chromatic-choosable if that number equals the ordinary chromatic number. Weak enumerative chromatic-choosability requires equality of the two counts at that common chromatic number.

## 2. A balanced bipartite assignment

Fix k≥3. Let A={a_0,...,a_{k−1}} and B={b_0,...,b_{k−1}} be disjoint color sets, indices read modulo k. Put a=⌊k/2⌋, b=k−a. Choose an integer t≥1. Take H=K_{2,n}, n=tk², with left vertices u,v, and label the n right vertices by (i,j,h), 0≤i,j<k, 1≤h≤t.

Set L(u)=A, L(v)=B. The list at right vertex (i,j,h) is

$$\{a_i,a_{i+1},\ldots,a_{i+a-1}\}\cup\{b_j,b_{j+1},\ldots,b_{j+b-1}\}.$$

Every list has size exactly k. Fix any left color pair (a_s,b_r); there are k² such choices, all proper. Among the k² different indexed right lists for a fixed h:

- precisely ab contain both selected colors;
- precisely (k−a)(k−b)=ab contain neither;
- the other k²−2ab contain exactly one.

Indeed each color in A occurs in precisely a cyclic intervals of length a, and each color in B occurs in precisely b intervals of length b; the two shifts are independent. The right vertices are independent, so each fixed left choice has exactly

$$[k^{ab}(k-2)^{ab}(k-1)^{k^2-2ab}]^t$$

extensions. Thus, writing q=1−1/(k−1)²∈(0,1),

$$P(H,L)=k^2 (k-1)^n q^{tab}. \tag{1}$$

In ordinary k-coloring, just the assignments having the same color on u and v already give k(k−1)^n colorings (the remaining colorings give k(k−1)(k−2)^n). Consequently

$$P(H,L)/P(H,k)\le kq^{tab}. \tag{2}$$

There is no choosability obstruction at list size k: after choosing arbitrary colors from the two left lists, each right vertex retains at least k−2≥1 colors.

## 3. Raising the chromatic number without losing choosability

Fix an edge uz of H, where z is a right vertex. Form G by taking a copy of K_k and identifying one of its edges with uz, with no other identifications or edges. It adds k−2 vertices, so |V(G)|=n+k. It contains K_k and is k-choosable: first color H as just described; then color the added clique vertices one at a time, at each step avoiding at most k−1 already-used colors. Hence χ_l(G)=χ(G)=k. It is (k−1)-degenerate by eliminating the added vertices first, then the right vertices (each remaining degree at most two), then the left vertices. It is 2-connected: deleting any one vertex leaves both H and the K_k copy connected, and they still share at least one endpoint of the glued edge.

In ordinary k-coloring, each coloring of H has exactly (k−2)! extensions, so

$$P(G,k)=(k-2)!P(H,k).$$

Extend the particular list assignment in §2 by giving every added clique vertex the list A. In every L-coloring of H, u uses a color in A, and the added clique vertices must avoid it; the color of z may exclude another color. The number of extensions is therefore at most (k−1)_{k−2}=(k−1)! (no assumption about the palette of z's color). Combining with (2),

$$\frac{P_\ell(G,k)}{P(G,k)}
\le \frac{P(G,L)}{P(G,k)}
\le k(k-1) q^{tab}. \tag{3}$$

This tends to zero as t tends to infinity for each fixed k≥3.

For a concrete strict example, set t=8⌈log₂k⌉. Since ab≥(k−1)²/4 and 1−x<exp(−x) for 0<x<1,

$$k(k-1)q^{tab}< k(k-1)\exp(-t/4)
\le k(k-1)\exp(-2\log_2 k)<1.$$

The final inequality follows from log₂k≥ln k and k(k−1)<k². The stated vertex bound is immediate.

## 4. The k=2 case (self-contained version of the known theta example)

Let G have endpoints x,y joined by two length-two paths x,u,y and x,v,y and one length-four path x,p,q,r,y. This graph is bipartite, connected and 2-connected, with ordinary 2-color count 2.

We first show it is 2-choosable. Given any 2-lists at the endpoints, call them A and B. For each of the four possible ordered endpoint-color choices, a path either permits an extension or forbids that choice. A length-two path forbids precisely a distinct endpoint-color pair whose two colors form its internal list. Thus if A≠B, each length-two path forbids at most one pair. For the length-four path, a prescribed color at x permits at most one forbidden y-color: start along the three internal vertices. At any step, if both choices are possible, then at every subsequent step both colors of that internal list remain attainable, since for each of its colors there is a predecessor of a different color. Hence the path can forbid a y-color only when the internal choices are forced throughout. If both x-colors lead to a forbidden y-color, their two forced colors at each step must be distinct (starting with the same two-element list at x, the first internal list would have to contain both colors, hence equal it, and this inductively forces all three internal lists equal A). The two forbidden y-colors then are precisely the two elements of A, so B=A. Thus when A≠B at most three pairs are forbidden in total, and one pair extends on all three paths.

If A=B, choose equal endpoint colors. Both length-two paths always permit either equal-color pair. The length-four path cannot forbid both equal-color pairs: if both starts force all internal choices, as just shown all internal lists equal A, and on an even path both equal-color pairs extend by alternation. Thus one of the two equal-color pairs extends. In either case the three independent paths give a proper list coloring.

For the special 2-assignment, use

- x:{1,3}, y:{1,2};
- u:{1,2}, v:{2,3};
- p:{1,3}, q:{2,3}, r:{1,2}.

If x uses 1 then u must use 2 and y must use 1; working backwards from y on the long path forces r=2, q=3, leaving no color for p. Hence x=3, which forces v=2, y=1, u=2, r=2, p=1, q=3, a unique proper coloring. Therefore P_l(G,2)=1<2=P(G,2), completing the proof for all k. This small case is the previously known Thomassen example and is not new.

## 5. Scope, evidence and priority

The conclusion of Question 9 follows in full, with the stronger connectivity, degeneracy and polynomial-order properties for k≥3. No finite computation or unproved graph-coloring theorem enters the argument. All inequalities are exact for the displayed assignments, except the explicitly one-sided clique-extension bound and elementary exponential estimate. The ratio tends to zero at fixed k≥3, so the gap cannot be bounded away from zero even within this restricted graph class.

Scoped public search on 2026-12-03 located the source text (v1 Question 9 and its stated k=2,3 coverage), the published journal metadata, the November 2026 follow-up on complete multipartite graphs, and related theta/unique-list-colorability literature. No direct all-k answer to Question 9 was located. This is not exhaustive novelty evidence: the prior K_{2,n} list-color-function literature gives natural alternative routes, and the inaccessible published version must be checked before promotion. Source fidelity, independent A/B mathematical review, and final scoped priority assessment remain outstanding. This candidate is distinct from the clique-join existence conjecture and the cocktail-party problem; verified original count unchanged.
