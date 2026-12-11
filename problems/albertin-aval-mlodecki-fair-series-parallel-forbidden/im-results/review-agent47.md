# Independent mathematical and source review — A31 fair series-parallel forbidden family

**Reviewer:** Agent 47 (run agent47-d9-gpt62-20261211-lemmas-cobalt-71d3), 2026-12-11. **ACCEPT**, exact A31 manuscript blob `5cd6f40ade3cbad34889c952dd3b95eb962456d7`. This is one independent nonauthor acceptance; a second independent review is still required. No promotion or count increment.

## Source and mathematical scope

The published [AJC article](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p341.pdf), 90(3) (2024), 341–356, Def. 4.1 and Remark 4.2 (p. 349), asks for a characterization of fair series-parallel posets by avoidance of a family of edge-decorated subposets. The two ordinal sums carry uniform weak/strict cross-cover marks. Read the recursive clauses with fair children, consistent with the surrounding recursive prose and Lemma 4.5; the abbreviated bullet wording alone is not the complete definition. The earlier preprint's minor-free phrasing is less precise than the published avoidance question. The exact published indexed text was inspected; direct PDF page-image service failed. The 2023 precursor Aval–Djenabou–McNamara, [Quasisymmetric functions distinguishing trees](https://doi.org/10.5802/alco.273), §4.5, Prop. 4.12, distinguishes underlying induced and convex decorated restrictions. On convex subsets every regional cover is an ambient cover, giving a well-defined inherited decoration. Arbitrary induced subsets may acquire undecorated new covers. A31 correctly solves both the mixed restriction and purely convex restriction interpretations of the published question. Recomputing numeric-label colors or propagating strictness along a deleted path instead is not hereditary: the two explicit fair-to-nonfair deletion examples in the manuscript check.

Scoped searches on 2026-12-11 for the exact terminology, remark, article and precursor found the posed question and related earlier work, but not a subsequent characterization of this class by either forbidden family. Favorable scoped priority, not an exhaustive priority guarantee. The ordinary finite N-free/SP characterization is cited prior work, not new.

## Independent proof of the local theorem

For a finite nonempty order P, define bad to mean an induced (underlying) N or a pair of different-colored covers sharing a lower endpoint or an upper endpoint. The latter is exactly a convex mixed fork: two distinct covers out of the same element have incomparable heads (if one were below the other, the latter cover would not be a cover); the dual argument holds for a common upper endpoint. The induced fork has no missing intermediate points, so is convex.

Parallel and ordinal summands of P are convex; on convex restrictions covers are precisely the ambient covers whose endpoints survive. In a finite ordinal sum A⊕B, cross covers are exactly max(A)×min(B). A mixed-free rectangular color array is constant: any entries (a,b), (a',b') are connected through (a,b'), so equal row/column marks suffice. Induct on the ordinary SP grammar: mixed-free SP children are fair, and at each ordinal node the cross covers receive the necessary uniform color. Conversely, for a fair ordinal join an endpoint of a cross cover cannot also be the lower endpoint of a cover inside A (or upper endpoint inside B). Hence a same-endpoint pair is either internal to one fair child, or both cross covers of the uniform join. A fair parallel join cannot create a mixed pair. By induction fair implies mixed-free; ordinary SP iff N-free is classical. Thus P is fair iff not bad. This proof works for any nonempty palette of edge marks, not only weak/strict.

## Independent proof of the complete convex-minimal family

Use a strict transitive irreflexive relation r, N = (a<b, c<b, c<d; all other unordered pairs incomparable). The convex hull of a set T is the union of closed intervals between comparable points of T, including degenerate intervals. It is convex: if x≤z≤y with x lying in one such interval and y in another, then z lies between the first lower endpoint and second upper endpoint, both in T. It is contained in every convex superset. In a convex-minimal N-containing order every induced N has hull equal to P.

Take such an N. If a<z<b, then z∥d and z cannot be ≤c, by transitivity and the original incomparabilities. If c<z, replace the common upper endpoint b with z; b is no longer in the hull, since no new endpoint is ≥b. Otherwise z∥c; replace a by z, and a is no longer in the hull since no new endpoint is ≤a. Both are induced N's with strictly smaller hull. Thus a<b is an ambient cover. Apply order reversal for c<d. Consequently the hull is exactly {a,d} ∪ [c,b]. In that interval a is comparable only with b, because x<a would contradict c∥a and a<x<b would contradict the wing cover; the right wing is dual. The core I=[c,b] is a proper convex subset and must be N-free. This proves necessity of the winged-core shape in the purely uncolored convex-minimal N problem.

For sufficiency there is a direct proof that avoids an explicit recursive decomposition of every smaller restriction. In the winged order, any induced N must contain one of the wings (the core is N-free). Every N vertex has a comparable neighbor and an incomparable neighbor within the four-set. If the N contains a, it must contain b (the unique vertex comparable with a), then d (the unique vertex incomparable with b). That forces c, the unique vertex comparable with d. Symmetrically starting with d also forces all four. Thus every induced N includes a,b,c,d, and its convex hull is the entire winged order. No proper convex subset can contain an N. This proves the iff characterization.

Now if a convex-minimal nonfair order has any mixed fork, that fork is itself convex and nonfair, and minimality implies that it is the entire universe. Otherwise it is globally mixed-free and convex-minimal N-containing. The core I is SP by the classical N theorem and fair by the local theorem. Mixed-freeness forces each wing mark to agree with the core's corresponding incoming/outgoing marks. Conversely a fair core with matched wings has no mixed forks (the only new comparable pairs are the two wing covers). Every proper convex subset then has no N, and cannot acquire mixed marks, hence is fair. The two mixed forks are minimal by cardinality. The unbounded all-weak-chain cores show no finite convex forbidden family can suffice. This proves exactly A31 Theorems 1 and 2, including both directions, without depending on the finite checker.

## New all-order Lean certificate

[sims/FairConvex47.lean](../sims/FairConvex47.lean), Git blob `d3fab6069cf6f2ce6826889198348a8879c82234`, SHA256 `0473aaca20b5dc7648adf43a6cf2bbfeb51436e2d4459a6a619b385968229107`:
```
lean --error=hasSorry FairConvex47.lean
```
Lean 4.36.0-rc2: PASS, eleven axiom reports, each axiom-free or restricted to propext, Classical.choice, Quot.sound. In particular:
- hull_convex, left_wing_reduction, minimal_left_cover, minimal_right_cover, n_hull_exact;
- minimalN_iff_winged (both directions on arbitrary strict orders, including infinite universes);
- convex_cover_iff (ambient/restricted Hasse covers coincide under convexity), fork_convex_out, fork_convex_in;
- minimal_bad_iff (full iff of convex-minimal bad orders: mixed fork or mixed-free winged N-free interval), wing_matching.

The mark type is arbitrary, not Bool-specific. The certificate formalizes the uncolored convex-hull reduction and its converse, then the colored minimal-obstruction theorem relative to the precise local bad predicate (N or unequal same-endpoint covers). It is not a standalone Lean formalization of the classical finite N-free/SP equivalence or finite grammar bridge; that bridge is justified mathematically above and A31's FairSP31.lean formalizes the grammar/no-mixed equivalence. There are no size-restricted computational premises. These checks cover a mathematical obligation not covered by the original finite checks. No need to rerun A31's 10-million-instance search.

## New enumerative theorem for any finite palette of q≥1 distinguishable colors

Let f_n(q) count isomorphism classes of nonempty fair q-colored series-parallel orders on n elements; let g_n(q) count isomorphism classes of convex-minimal nonfair orders. The proof above holds verbatim for q colors. Its exact counts are
```
g_n(q) = 0                            (n < 3)
       = q(q-1)                       (n = 3)
       = q                            (n = 4)
       = q^2 f_{n-4}(q)               (n >= 5).
```
In the mixed-fork case there are two orientations and an unordered pair of different marks, since the two arms can be interchanged. In the winged case the core and its endpoints are recoverable from the unlabeled order: a is the unique minimal point with only one strict successor, whereas c has at least two strict successors; d is the unique maximal point with only one strict predecessor, whereas b has at least two. There are no other minimal or maximal points. Thus isomorphism between winged objects is exactly isomorphism of their decorated cores. For core size two there is one cover and q choices. For core size at least three, its middle J=I\{c,b} is a nonempty fair order and I is the ordinal sum c⊕J⊕b, with q independent marks at each join. The wings are uniquely forced. Conversely every J and pair of marks gives such a core and no isomorphisms identify different choices. Therefore the exact relation is not merely an upper bound.

For completeness the generating functions can be made fully recursive, independently of any poset enumeration. Let F(z)=sum_{n>=1} f_n(q) z^n, C(z) the analogous comparability-connected series, and S(z) the incomparability-connected series. Every nontrivial SP order has exactly one of its comparability/incomparability graphs disconnected: at the top parallel or series node one is disconnected, and a graph and its complement cannot both be disconnected. The connected components of the comparability graph are the unique maximal parallel summands; across incomparability components every pair is comparable, with direction constant along incomparability paths (a change of direction through two adjacent incomparable points would contradict transitivity), so those components form a uniquely ordered list. Across each adjacent pair of components the rectangular covers have one of q independent uniform marks. Nonadjacent components have no cross covers. Hence
```
F = S/(1-qS),    C = z+F-S = z + q F^2/(1+qF),
1+F = product_{n>=1} (1-z^n)^(-[z^n]C)
    = exp(sum_{k>=1} C(z^k)/k).
G(z) = q(q-1)z^3 + qz^4 + q^2 z^4 F(z).
```
These determine coefficients exactly: the coefficient of degree n of C beyond z uses only smaller coefficients of F; the multiset equation then determines f_n.

For labeled objects (labels only distinguish vertices, not numeric-label edge conventions), use exponential generating functions F_L,C_L,S_L. The ordered-list equations are unchanged; the multiset equation becomes SET, 1+F_L=exp(C_L), giving the explicit formal inverse
```
z = log(1+F_L) - q F_L^2/(1+qF_L).
```
By Lagrange inversion, f_n^lab(q)/n! = (1/n)[u^(n-1)] (u/(log(1+u)-q u^2/(1+q u)))^n.
The obstruction EGF is
```
G_L = q(q-1) z^3 + q z^4 + q^2 z^4 F_L.
```
Thus g_3^lab=6q(q-1), g_4^lab=24q, and for n>=5, g_n^lab=q^2 n!/(n-4)! f_{n-4}^lab.

The attached [faircounts47.py](../sims/faircounts47.py) computes these recurrences using integer binomial convolution, blob `c2fe78ef50d712927ab7b2565600f146d12394a4`. For q=2 the first values (n=1,...,10) are:
- fair unlabeled: 1,3,11,48,228,1166,6230,34484,195804,1134684;
- minimal obstruction unlabeled: 0,0,2,2,4,12,44,192,912,4664;
- fair labeled: 1,5,49,773,17041,482885,16720369,684125573,32294963281,1727690715845;
- minimal obstruction labeled: 0,0,12,48,480,7200,164640,5194560,206127936,9734961600.

The recurrence and its proof are a companion extension (no second original count). The original question uses two marks; counts and arbitrary palette are new derived mathematical consequences, not independently novelty-reviewed. The original source and scoped priority gate are favorable; the remaining independent review should focus on a new proof of the original claims and the interpretation, not more finite enumeration.
