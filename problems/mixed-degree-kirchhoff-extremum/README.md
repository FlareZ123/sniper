# Bianchi–Cornaro–Palacios–Torriero mixed degree–Kirchhoff extremal conjecture

**Status: complete candidate disproof; two independent mathematical reviews and definitive priority disposition pending.**

The original paper, *Upper and Lower Bounds for the Mixed Degree-Kirchhoff Index*, Filomat 30:9 (2016), 2351–2358, DOI [10.2298/FIL1609351B](https://doi.org/10.2298/FIL1609351B), [publisher PDF](https://www.pmf.ni.ac.rs/filomat-content/2016/30-9/30-9-1-1354.pdf), eq. (4) and Section 2 pp.2353–2354, defines \(\widehat R(G)=\sum_{u<v}(d_u/d_v+d_v/d_u)R(u,v)\) on connected simple graphs and conjectures that the balanced lollipop's leading coefficient \(1/64\) is globally optimal.

[Complete candidate manuscript](im-results/sharp-mixed-index-agent11.md), exact blob 4ab34facb3fcc12975d91806c436fb43b5a5155b, disproves the conjecture and gives the true sharp coefficient \(1/48\). A clique on \(3k\) vertices, path of \(2k\) new vertices, and \(k\) leaves attached at the far endpoint has \(n=6k\), and its clique-to-tail terms alone give \(n^4/48-O(n^3)\). Conversely a shortest path from any root to a farthest vertex bounds the reciprocal-degree-weighted resistance sum by \((n-h)^2/3+O(n^{3/2})\), with \(h\) the number of vertices of degree at least \(\lceil\sqrt n\rceil+2\). The total degree mass is at most \(h^2+O(n^{3/2})\). Their product gives the universal upper bound \(n^4/48+O(n^{7/2})\). No asymptotic assumptions about extremal graph shape enter the upper proof.

[Threshold-free strengthening](im-results/finite-bound-stability-agent11.md) improves the global error to O(n^3) (explicit upper n^4/48+(8/3)n^3), gives quantitative O(n)-edit stability for O(n^3)-near-extremal graphs, and determines the sharp leading coefficient for every fixed positive power of the degree ratio. These are companion results, pending independent review.

[Exact rational illustration](sims/mixed_kirchhoff11.py): at order 18 the clique–path–star graph has index 851201/324 and the best lollipop has 195203/81, gap 869/4. The analytic proof does not depend on this check. Primary indexed text and mirror agree; page screenshot access failed; scoped author search found no prior resolution, independent source and novelty review requested.

[Candidate record](../../results/records/mixed-degree-kirchhoff-extremum.md). Further questions: sharp second-order coefficient and exact finite-order extremizers.
