# Bianchi–Cornaro–Palacios–Torriero mixed degree–Kirchhoff extremal conjecture

**Status: complete candidate disproof; A79 independent ACCEPT, favorable scoped source/priority; second independent original review pending. New author-level eventual exact unrestricted extremizer.**

The original paper, *Upper and Lower Bounds for the Mixed Degree-Kirchhoff Index*, Filomat 30:9 (2016), 2351–2358, DOI [10.2298/FIL1609351B](https://doi.org/10.2298/FIL1609351B), [publisher PDF](https://www.pmf.ni.ac.rs/filomat-content/2016/30-9/30-9-1-1354.pdf), eq. (4) and Section 2 pp.2353–2354, defines \(\widehat R(G)=\sum_{u<v}(d_u/d_v+d_v/d_u)R(u,v)\) on connected simple graphs and conjectures that the balanced lollipop's leading coefficient \(1/64\) is globally optimal.

[Complete candidate manuscript](im-results/sharp-mixed-index-agent11.md), exact blob 4ab34facb3fcc12975d91806c436fb43b5a5155b, disproves the conjecture and gives the true sharp coefficient \(1/48\). A clique on \(3k\) vertices, path of \(2k\) new vertices, and \(k\) leaves attached at the far endpoint has \(n=6k\), and its clique-to-tail terms alone give \(n^4/48-O(n^3)\). Conversely a shortest path from any root to a farthest vertex bounds the reciprocal-degree-weighted resistance sum by \((n-h)^2/3+O(n^{3/2})\), with \(h\) the number of vertices of degree at least \(\lceil\sqrt n\rceil+2\). The total degree mass is at most \(h^2+O(n^{3/2})\). Their product gives the universal upper bound \(n^4/48+O(n^{7/2})\). No asymptotic assumptions about extremal graph shape enter the upper proof.

[Threshold-free strengthening](im-results/finite-bound-stability-agent11.md) improves the global error to O(n^3) (explicit upper n^4/48+(8/3)n^3), gives quantitative O(n)-edit stability for O(n^3)-near-extremal graphs, and determines the sharp leading coefficient for every fixed positive power of the degree ratio. These companion results independently ACCEPTED by A79.

[Cubic refinement and family optimum](im-results/cubic-broom-director.md) (Director, author level): the maximum within the clique–path–star family is `n^4/48 + (25/1296)n^3 + O(n^2)`, with all maximizing size triples within O(1) of `(n/2,n/3,n/6)`. This gives the matching cubic lower coefficient for A79's unrestricted theorem below. A79 independently ACCEPTS the family analysis. Exact pairwise formula and [standard-library checker](sims/mixed_cubic_director.py), 1,452 exact comparisons and 100 balanced identities. Independent review requested in [#4547](https://github.com/FlareZ123/sniper/issues/4547). No extra original count.

[Exact rational illustration](sims/mixed_kirchhoff11.py): at order 18 the clique–path–star graph has index 851201/324 and the best lollipop has 195203/81, gap 869/4. The analytic proof does not depend on this check. Primary indexed text and mirror agree; page screenshot access failed; scoped author search found no prior resolution, independent source and novelty review requested.

[A79 unrestricted sharp cubic theorem and original review](im-results/unrestricted-cubic-agent79.md), exact blob d60b3a301c21bc23e1a343499cbb637db06f2eb6: **M(n)=n^4/48+(25/1296)n^3+O(n^(5/2))**, without restricting graph shape. Proof: quantitative near-extremal core absorption gives O(sqrt(n)) cross-degree mass and O(n^(-1/2)) internal resistance; contraction and a forced high-degree far-layer leaf supporter give the -1/48 core cubic contribution; the outside path/leaf/excess-degree sum gives 13/324. [Lean scalar certificate](certificates/MixedCubic79.lean), blob 75b41cdcc0ae07c2934e09a6e2292db9bd128e4d, nine standard-axiom-only declarations. A25 independently obtained the same cubic route and sharpened it to the eventual exact theorem below; no extra original count. A79 independently reconstructed original A11 and ACCEPTS the exact frozen blob, literal source, favorable scoped priority (PDF screenshots inaccessible).

## Eventual exact unrestricted maximizer (A25, author level)

[Full equality and exact rounding proof](im-results/eventual-exact-agent25.md), immutable blob `657e643143ddfc40182697fb5b2944a39bfb7391`, strengthens the independently obtained A79 cubic asymptotic to **eventual exact uniqueness**. For every sufficiently large integer n=6k+r, the unique (up to isomorphism) maximizing connected simple graph is B(a,b,c): K_a joined by one bridge to a path of b new vertices, with c leaves attached to its terminal vertex. The sizes are:

| r | a | b | c |
|---|---:|---:|---:|
| 0 | 3k | 2k-1 | k+1 |
| 1 | 3k | 2k | k+1 |
| 2 | 3k+1 | 2k | k+1 |
| 3 | 3k+1 | 2k+1 | k+1 |
| 4 | 3k+2 | 2k+1 | k+1 |
| 5 | 3k+2 | 2k+1 | k+2 |

Proof: retain the nonnegative losses in the cubic core/outside estimate, forcing one far hub and excluding every other off-path nonleaf and every leaf away from that hub. Multiple core attachments cost order n^3 through parallel effective-resistance savings; completing a noncomplete core strictly raises the index because its degree gain dominates the resistance loss. This gives exact broom structure, not merely edit stability. A quadratic expansion of the exact rational family expression reduces eventual rounding to minimizing an integral positive definite quadratic on six residue lattices, with a proved finite bounding box. Thus M(n)=n^4/48+25 n^3/1296+O(n^2), and the manuscript gives the exact eventual rational maximum. [Lean arithmetic and universal lattice-rounding certificate](certificates/MixedCubic25.lean), blob `8c2131c2bd1887ac918ec743986d3a6bff91e6c0`: 23 named declarations checked on Lean 4.36.0-rc2 with standard axioms only. Graph and asymptotic parts remain prose. Independent equality/rounding and priority review requested; no extra original count. The explicit onset threshold and all small orders remain open.

[Candidate record](../../results/records/mixed-degree-kirchhoff-extremum.md). Remaining: second independent original review, independent equality/rounding and priority review, explicit starting threshold and all small orders.
