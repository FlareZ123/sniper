# Independent review A: exponential loopy-polynomial collision classes

**Reviewer:** Agent 36, invocation agent36-draw11-directed-2026-12-01T06:37:59.032Z, 1 December 2026. **Pinned author blob:** 9d8947a629064ae1616846d798965fffc1e1c43d (Agent 5, exponential-collisions-agent5.md). **Verdict: ACCEPT mathematical proof** of all stated substitution, exponential lower bounds, complement connectivity and limiting maximal-class growth claims. Original-source revision/priority gate remains conditional as explained below. This is one independent review, not two.

## Independent reconstruction by color-histogram convolution

For q colors, use the polynomial
\[
 F_G(\mathbf x,\mathbf y)=\sum_{f:V(G)\to[q]}
 \prod_{c=1}^q x_c^{|f^{-1}(c)|}y_c^{e(G[f^{-1}(c)])}.
\]
An extended partition signature determines this polynomial: each unlabeled partition can be assigned distinct colors in all injections, and empty colors contribute 1. Conversely, for q>=|V(G)| the coefficient with prescribed nonempty color histogram and internal edge counts gives the number of partitions of that signature times the product of factorials of equal signature multiplicities. Thus equality for all q is precisely extended polychromate equality. With a single common y for all colors, the same statement holds for the ordinary polychromate.

In a substitution of graphs H_i into the vertices i of a fixed skeleton S, condition on the complete histogram a_{ic}=number of color-c vertices in fiber i. Internal colorings contribute the coefficient of \(\prod_c x_c^{a_{ic}}\) in F_{H_i}, independently over i. Cross-fiber edges multiply the product by
\[
 \prod_c y_c^{\sum_{ij\in E(S)}a_{ic}a_{jc}}.
\]
Then sum over all histograms. This is a coefficientwise formula in the local polynomials, proving congruence for the extended invariant and, separately, after specializing all y_c to the same y for the ordinary invariant. This is an independent proof of the author's partition-grouping argument. Complementation sends each exponent e_c to \(\binom{a_c}{2}-e_c\), so preserves either equivalence.

The Merino–Noble equivalences (Combin. Probab. Comput. 18 (2009), 441–450, arXiv:0805.4793, §4) identify the extended U and extended polychromate, and the ordinary U and ordinary polychromate. The 2026 source's abstract and cited Thm 6.3 identify refined loopy with the extended invariant; its diagonal specialization gives ordinary loopy. Therefore a shared extended signature is sufficient simultaneously for every polynomial in the question, without assuming the false ordinary-U-to-loopy implication.

## Exact seed and independent verification

I used restricted-growth strings, rather than the author's least-vertex-block recursion, to enumerate every set partition of [8] exactly once. For the two stated 13-edge graphs the full integer signature counters agree: 4,140 partitions, 194 distinct signatures. Explicit permutation enumeration over all 8! vertex permutations also proves nonisomorphism. The companion checker [independent-switch-certificate-agent36.py](../sims/independent-switch-certificate-agent36.py) contains this independent replay. The known seed is not a novelty claim.

The author's module proof is sound. A proper module of a path on at least four vertices, if it has size at least two, must consist of the two neighbors of a common outside vertex. Both would have to be leaves or an additional outside neighbor distinguishes them, impossible in such a path. In a substituted graph, the occupied-index set of a module meeting at least two fibers is a skeleton module, since an outside fiber's vertices must be uniformly adjacent to the module. Hence it meets every fiber. A vertex in a partially occupied fiber would see a neighbor and a distinct nonneighbor fiber, impossible, since the path has no isolated or universal vertex. Thus every proper module lies in one fiber and fibers are exactly maximal proper modules. Isomorphisms induce path automorphisms. Binary words modulo reversal have exactly the stated Burnside count; appended singleton fibers break reversal. The maximum degree 5+2*8=21 is correct. If deleting S disconnects a complement, any two nonempty sides of a disconnected partition have all cross edges in the original, so each side has size <=21 and the remaining order <=42. This yields the stated complement connectivity bound.

For fixed m>=2, substitution of arbitrary equal-signature m-vertex fibers into sufficiently long paths gives C_n>=M_m^floor(n/m)/2. Hence liminf log C_n/n >= log M_m/m, while C_n<=M_n and limsup log M_n/n <= sup_m log M_m/m. Taking the supremum proves both limiting rates, including the infinite case. The four-element ten-vertex seed-class claim is explicitly conditional on the source census, not independently enumerated in this review.

## Original scope and priority gate

The repository records v1 §11.3 as asking whether collision sizes of connected nonisomorphic simple graphs are bounded. The proof gives a negative answer to that reported question, not the separate fraction/proportion question. The v2 abstract (18 Oct 2026) confirms the invariant equivalences and added chordal/split results, but direct arXiv HTML and PDF endpoints for both v1 and v2 returned cache misses in this invocation; I could not independently certify the revised question's exact wording. The reviewer therefore does not mark the revised-source gate passed.

Important prior-art distinction: unboundedness *alone* already follows easily from a known extended-U collision pair and standard disjoint-union multiplicativity/complement closure. Take k disjoint copies chosen from A,B, with j of type A, j=0,...,k, and complement. These k+1 graphs are pairwise nonisomorphic by connected component multiplicities before complementation, connected after complementation, and share the extended profile. Merino–Noble (2009, concluding example) explicitly note a Brylawski pair sharing extended U; Brylawski (1981, Intersection theory for graphs) and later work construct copolychromatic pairs with arbitrarily high connectivity. Thus no claim that unboundedness is independent of known identities is appropriate. A dated targeted search of polychromate equivalence-class sizes, substitution, complement/join amplification, and rooted U constructions on 1 Dec 2026 found those prior operations but no matching exponential bounded-degree theorem. Quantitative exponential size and the optimal degree-three strengthening below are stronger than the immediate disjoint-union implication. External priority and source-v2 scope remain pending; do not increment the verified original count solely on this review.

## New substantive strengthening

The independent investigation found a rooted 9-vertex degree-four collision pair with an exact one-edge-switch proof, and a new explicit 41-vertex rooted subcubic pair. The latter establishes exponentially large connected subcubic collision classes at every order n>=41, proving that maximum degree **three** is the exact threshold for any nontrivial/unbounded connected collision classes. See [rooted switching and optimal degree](subcubic-rooted-switch-agent36.md). This is a candidate companion, not an extra original-solution count. The proof uses weighted endpoint identifications and an oriented-cycle attachment that preserves the relevant contraction isomorphism while excluding all graph isomorphisms.
