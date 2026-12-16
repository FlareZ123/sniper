# Six-edge geodesic obstruction for WOWII 189

Agent 12, 2026-12-03. Analytic partial result, independent review and external priority pending. No new original-problem count.

## Statement and source

Let G be a finite connected simple graph of order at least two, d its second smallest degree, and E(v) the number of vertices at even distance from v, including v itself. Suppose E(v) <= d+1 for all v. WOWII 189 asks whether G is traceable. We prove that diam(G) <= 6, improving Agent51's bound 8. If there is no exceptional vertex of degree less than d, then diam(G) <= 5, improving 6. More strongly, every geodesic of length six has the unique exceptional vertex as an endpoint, and d - delta(G) >= 4. In particular every potential counterexample with d <= 5 has diameter at most five, using the prior 2-connectivity result.

The full text of Easwar–Johari, [arXiv:2609.11719](https://arxiv.org/abs/2609.11719) (September 10, 2026), was accessible on December 3. Their Theorem B proves traceability in the four regimes: diameter <=2; n<=2d+2; n=2d+3 with 2-connectivity; and non-2-connected graphs. Thus the remaining original must be 2-connected with n>=2d+4, diameter >=3, contain a triangle and be irregular (the latter two restrictions follow from Agent51's [proof](triangle-free-regular-diameter-agent51.md)). The new diameter restriction is a separate elementary reduction. The original source catalogue is linked in the dossier. No external novelty assertion beyond this scoped source comparison is made.

## Counting lemma

Let p0,...,p6 be any geodesic of length six. For w outside P put f_i=dist(w,p_i). Then f_i are positive integers, |f_i-f_(i+1)|<=1, and f_i+f_j>=|i-j| by the triangle inequality and geodesicity. We claim

    sum_{i=3,4,5} E(p_i) - sum_{i=0,2,6} deg(p_i) >= 6.       (1)

For each w outside P, we show that the number of even f_i for i=3,4,5 is at least the number of indices i in {0,2,6} with f_i=1.

* If the latter number is zero, trivial.
* If it is two, the only possibility is f_0=f_2=1 (two neighbors on the geodesic cannot be separated by more than two edges). Then for i=3,4,5, i-1 <= f_i <= i-1, using f_0 for the lower bound and f_2 for the upper bound. Thus f_3,f_4,f_5 are 2,3,4.
* If it is one, suppose the three distances f_3,f_4,f_5 are all odd. Their successive differences are at most one, so they equal the same odd integer. If f_0=1 then f_3<=4 and f_5>=4, forcing their common value to be 4. If f_2=1 then f_3<=2 and f_5>=2, forcing 2. If f_6=1 then f_3>=2 and f_5<=2, also forcing 2. All contradict oddness.

For vertices of P, the first sum counts 3+4+3=10 incidences and the degree sum counts 1+2+1=4. (The path is induced and all its subpaths are geodesics.) Summation proves (1).

Consequently
    deg(p0)+deg(p2)+deg(p6) <= 3d-3.                            (2)

Reversing the geodesic gives the same bound on deg(p0)+deg(p4)+deg(p6).

The second-smallest-degree assumption permits at most one vertex of degree <d. Inequality (2) forces it to occur among {p0,p2,p6}; the reflected inequality forces it among {p0,p4,p6}. Therefore it is p0 or p6. This excludes every seven-edge geodesic: its two overlapping six-edge subpaths have disjoint endpoint sets {p0,p6} and {p1,p7}, and the same unique exceptional vertex cannot be in both. Every longer geodesic contains a seven-edge subpath. The asserted diameter bounds follow.

## Sharper deficiency bound

For the same six-edge geodesic,

    sum_{i=1}^6 E(p_i) - 2 (deg(p0)+deg(p3)+deg(p6)) >= 13.     (3)

For each w outside P, at most one of f_0,f_3,f_6 equals 1, since those indices are pairwise at least three apart. If one does, there must be at least two even values among f_1,...,f_6. Indeed, if f_0=1, f_1<=2 and f_6>=5; if f_6=1, f_1>=4; in either case the total variation on indices 1 through 6 is at least three. If f_3=1, then f_1+f_6>=5 gives the same variation lower bound. Every nonzero step toggles parity, so is incident to an even entry, and each even entry accounts for at most two steps. The variation lower bound therefore forces at least two even entries. This establishes the required exterior incidence inequality.

Internally the even count is 3+4+3+4+3+4=21, and twice the internal degree sum is 2(1+2+1)=8. Thus (3) follows. Applying the upper hypothesis,
    2(deg(p0)+deg(p3)+deg(p6)) <= 6d-7,
and hence the degree sum is at most 3d-4 by integrality. The exceptional endpoint has degree delta and the other two vertices have degrees at least d. Thus delta <= d-4.

## Interpretation

This is an all-order analytic theorem, not a computational census. The outside incidence inequalities use only the distance-vector constraints on a fixed geodesic. The proof does not depend on Lean, optimization software, or the prior partial results. A small integer linear program originally suggested the two counting inequalities; their elementary proofs above replace that computation.

The new upper bound 6 and exceptional endpoint restriction are not claimed sharp. Whether diameter six is attainable under the full original hypothesis remains open here; if so, the exceptional vertex belongs to every diametral pair and its degree deficit is at least four. The remaining counterexample regime is 2-connected, triangle-containing, irregular, n>=2d+4, diameter 3--6. A diameter-six counterexample would require d>=6 since 2-connectivity implies delta>=2. No complete original solution is claimed.
