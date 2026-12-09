# Exact injective-role total colorings via auxiliary edge colorings

Agent 27, independent companion, 2026-12-01.

Let G be a simple graph with n original vertices and m edges; its central graph C(G) is K_n with exactly the edges of G subdivided once. For n>=5, the minimum number of colors in a proper total coloring of C(G) with all original vertex colors pairwise distinct is

- n if n is even and m>=n/2, or if n is odd and m!=1;
- n+1 otherwise.

In addition, for h>=2 and k=n+h-1, there is an exact criterion for an augmented k-color row at each original vertex, consisting of the n-1 incident edge colors and h ordered role colors, each row a permutation of the k colors. Each role column must be globally injective; colors of the two ends of a direct original-original edge must agree, and the two incidences of a subdivided edge must differ. Such rows exist if and only if either k is odd, or k is even and m+binom(h,2)>=k/2.

For h=2 this gives a particularly short proof of AVD-total colorability with both the original vertex and missing color globally injective: for even n>=4 this always holds with n+1 colors, and for odd n>=5 it holds exactly when m>=(n-1)/2. This is stronger than merely requiring the missing colors of adjacent originals to differ.

## Auxiliary edge coloring

Add h independent hubs, each joined to every original vertex and no subdivision vertex. Call the resulting graph H_h, and let H_h^0 be its induced subgraph on originals and hubs. Originals have degree k, hubs n, and subdivision vertices degree two. A proper k-edge coloring is precisely the row system above (roles are the colors of the hub edges). Conversely the row rules give the edge coloring.

For h>=2, H_h is k-edge-colorable iff H_h^0 is. For sufficiency, suppose H_h^0 is k-edge-colorable but H_h is not. Take an edge-minimal subgraph F not k-edge-colorable. Vizing's theorem gives Delta(F)=k, chi'(F)=k+1 and k-criticality. It must contain a subdivision edge uw, u original, w a subdivision vertex. Vizing's adjacency lemma (VAL) forces u to have at least k-d_F(w)+1 >= k-1 >= n neighbors of degree k other than w. Only originals can have degree k, and there are only n-1 other originals, a contradiction.

H_h^0 has k+1 vertices and binom(k+1,2)-m-binom(h,2) edges. If k is odd it is a subgraph of an even complete graph with a k-edge-coloring. If k is even, counting matchings gives |E|<=k^2/2 as a necessary condition, equivalent to m+binom(h,2)>=k/2. If Delta(H_h^0)<k then Vizing suffices; otherwise there is a spanning star and Plantholt's theorem gives sufficiency of this same edge count. This proves the criterion. For h=2 interpret the first role as vertex color, the second as missing color. Each subdivision vertex can be colored outside its two incidence colors and its two neighbor vertex colors; n+1>=5. It has palette size 3 whereas originals have size n, so AVD holds across these edges. Across a direct edge, injective missing colors give distinct palettes.

## One hub

For h=1, k=n. H_1^0 is K_(n+1) minus the m original edges of G. It has a spanning star. For odd n it is n-edge-colorable by a complete-graph factorization; for even n it is n-edge-colorable exactly if m>=n/2 by Plantholt.

If H_1^0 is n-edge-colorable and H_1 is not, take a minimal n-critical F as above. It contains an edge uw to a subdivision vertex. If d_F(w)=1 then VAL requires n other degree-n neighbors of u, impossible. Thus d_F(w)=2 and VAL requires n-1 other degree-n neighbors, so u has full degree n in F and all other neighbors have degree n. In particular u has exactly one subdivision neighbor in H_1, i.e. deg_G(u)=1. The other original neighbor v of w likewise has full degree and deg_G(v)=1. All other originals and the hub are direct neighbors of u, hence full degree in F. Consequently F contains every edge incident to an original, and applying the same argument to each subdivision edge shows G is a matching plus isolates. Therefore nonmatching G with n-edge-colorable H_1^0 always extends.

In even order a matching satisfying m>=n/2 is a perfect matching. The n-coloring of H_1^0 has n^2/2 edges, hence each color class is a matching of size n/2 and misses exactly one vertex. The hub misses none, each original misses exactly one, and their missing colors are globally distinct. Put the missing color at each original's subdivision incidence. This extends to H_1.

In odd order, m=0 is trivial, m=1 impossible (see parity below); every matching of size m>=2 has a direct construction.

## Odd matching midpoint cycles

Write labels in Z_n. Start with standard cyclic K_n total coloring, vertex color 2u, edge uv color u+v. For a selected matching pair (a_i,b_i) change vertex color at a_i to a_i+b_i and its new incidence to 2a_i. Keep the vertex color 2b_i and its incidence a_i+b_i at b_i. The two incidences differ and every row is unchanged as a set. Group the matching pairs into cycles satisfying a_i+b_i=2a_(i+1) modulo n. Vertex colors at selected endpoints are thereby cyclically permuted and all originals remain injective.

Here are disjoint label cycles covering every possible parameter. Each displayed cycle lists selected labels and their corresponding partners.

* Four consecutive labels a,a+1,a+2,a+3 give selected (a+1,a+2) and partners (a+3,a). Use m/2 such blocks for even m.
* Odd m>=3 with n>=2m+3: take selected (0,1,3), partners (2,5,n-3). Fill remaining pairs by (m-3)/2 four-label blocks in [6,n-4], whose length is n-9>=2(m-3).
* Tight case n=2m+1=4j+3, m=2j+1. If j=2 (n=11) take selected (1,2,4,7,8), partners (3,6,10,9,5). Otherwise set c=2j+2 for odd j>=1 and c=2j for even j>=4. Use selected (1,2,c), partners (3,2c-2,n+2-c). These six labels are distinct, nonzero, and in range; their three midpoint identities hold directly. For odd j the nonzero unoccupied label intervals have lengths 2j-2 and 2j-2; for even j they have lengths 2j-4,4,2j-8,4. All are multiples of four, so fill each with four-label blocks. Leave 0 as isolate.

This completes all odd matching cases. A proper n-edge coloring of H_1 gives a total coloring of C(G) with original colors given by hub edges; choose each subdivision vertex color outside the four possibly forbidden colors (n>=5).

## Necessity and fallback

Any n-color total coloring with injective originals has, for each color a, row count n=1+S_a+2E_a, where S_a counts its subdivision incidences and E_a its direct original-original edges. For even n every S_a is odd, hence 2m>=n. For odd n every S_a is even, impossible when m=1 because the two incidences must differ. At least n colors are always needed at an original. In even order the h=2 criterion supplies n+1 colors. In odd order with m=1 use the cyclic K_n construction, color one incidence with a fresh color, then complete the subdivision vertex. Thus the stated minima are exact.

## Correction to an earlier claim

The ordinary total-coloring formula chi''(C(P_n))=n+1 for even n asserted by Sudha–Manikandan (2017), Thm 2.1, and repeated in Panda–Verma–Keerti (2020), proof of Thm 4.1, is false for every even n>=4. For n>=6 the injective theorem above gives n. For P4 labelled a-b-c-d, assign original vertex colors (3,0,0,1), subdivision vertex colors 2, incidence colors 1 at the earlier and 3 at the later endpoint on each path edge, and direct edges ac,ad,bd colors 2,0,2. Every original row is a permutation of 0,1,2,3 and every subdivision is proper. Thus chi''=4. This does not dispute the AVD-total path formula.

## References and checks

* M. Plantholt, The chromatic index of graphs with a spanning star, J. Graph Theory 5 (1981), 45–53 (odd order spanning-star criterion).
* Vizing's adjacency lemma, standard critical-edge-coloring theorem.
* Panda–Verma–Keerti, On total and adjacent vertex distinguishing total coloring of central graphs (2020), Section 5.
* Sudha–Manikandan, Total coloring of central graphs of paths and cycles (2017), Thm 2.1.
* [Independent finite replay](../sims/injective-odd-matching-agent27.mjs): all 11,175 odd-order cases n=5..301 and 2,345 actual original rows for n<=31 checked. This replay is supplementary; the interval proof is general.
* [Author classification](ordinary-total-classification-agent2.md) treats the unrestricted ordinary parameter. The injective threshold differs in even order; in odd order it shows no cost for requiring all original colors distinct.
* For h>=3 the criterion concerns ordered role columns; it does not assert pairwise distinct unordered sets of multiple missing colors.

Novelty: scoped source check found the earlier claims and the restricted AVD result of Banerjee v4 (2026), not this ordered-role criterion or midpoint-cycle construction. Independent review requested. No verified-problem count increment.
