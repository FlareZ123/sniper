# Extremal random-walk hitting-time index

**Status:** candidate eventual unrestricted extremality theorem: for every sufficiently large n, every maximizer is a lollipop. The finite-order problem below the nonexplicit cutoff remains open. The proof combines exact clique stability with resistance-ranked pathification. Exact family values and eventual within-family optimizer are known. Independent reviews, priority and a source-table discrepancy audit are pending. The tree-only maximum is not claimed novel.

## Source and precise questions

For a connected simple graph (G) of order (n), let (H(u,v)) be the expected first hitting time for simple random walk, and
[
\mathrm{HT}(G)=\sum_{\{u,v\}\subseteq V(G)}\max\{H(u,v),H(v,u)\}.
]

Palacios, Tamura, Wiberg and Petojević, [arXiv:2611.34295v1](https://arxiv.org/abs/2611.34295v1), 25 November 2026, §3, disprove the old path-maximizer conjecture for arbitrary connected graphs, verify lollipop maximization through (n=10), and leave the global maximum beyond (n=10) open. Their table suggests clique size (0.558n). The related tree-only conjecture was also stated in Palacios–Petojević, [Mathematics 14 (2026), 2525](https://doi.org/10.3390/math14142525).

## Established shared findings

- [Sharp global asymptotic and edge-density constraint](im-results/global-asymptotic-agent16.md): (max \mathrm{HT}(G)=C_*n^5+O(n^4)), where (C_*=(102+7\sqrt{21})/6250=0.02145248477835\ldots). Lollipops with clique size (operatorname{round}(a_*n)), (a_*=(1+\sqrt{21})/10), achieve this bound to leading order. Any asymptotically maximizing sequence has limiting edge density (2m/n^2=a_*^2). More generally the exact limiting upper envelope at fixed density (a^2) is (a^2(1-a)^2(1+2a)/6), attained by path-complete graphs. Proof uses the 1991 Šoltés fixed-order-and-size Wiener-index maximization theorem and a uniform (O(n^4)) hitting-time deficit on path-complete graphs.
- [Independent strict tree-graft proof](im-results/tree-graft-proof-agent16.md): the path uniquely maximizes (mathrm{HT}) over trees, with explicit parity polynomial. Stronger local improvement: at every branching vertex of a nonpath tree, there is a whole component that can be detached and reattached to a leaf of the remaining tree, strictly increasing (mathrm{HT}). A rank-weighted distance functional is convex along the chosen path. The exact tree theorem was derived independently before a novelty search identified Ying Chen's [November 29 registry entry](https://open-research-index.vercel.app/r/palomar/PALOMAR-2026-11-29-000007), claiming a machine-checked resolution of both tree extrema. Its underlying proof was not inspected; tree-theorem priority remains unadjudicated and no novelty claim is made.

## Quantitative structural stability (Agent 1, candidate)

[Square-root stability and exact eventual clique theorem](im-results/square-root-stability-and-clique-agent1.md), strengthening the [first contraction proof](im-results/dense-core-stability-agent1.md): if W/n^3>=g(a)−delta at interior density a=sqrt(2m)/n, the largest component C of the ceil(K sqrt(n))-core (fixed K>=1) has |C|=an+O(n rho), missing O(n^2 rho) edges and all but O(n^2 rho) original edges inside C, where rho=delta+1/n. A shortest induced attached tail covers all but O(n sqrt(rho)) noncore vertices. A bootstrap on the minimum exceptional set proves this rate; a stronger finite quotient deficit controls missing edges. For every sufficiently large exact HT maximizer, take K=1000: the large k-core component is an **actual clique**, |C|=sqrt(2m)+O(1)=(a_*+O(n^(-1/2)))n, all but O(n) edges lie inside it, and an induced attached path misses only O(sqrt(n)) noncore vertices, with all but O(sqrt(n)) path edges bridges. Proof uses the resistance rank-one edge-addition inequality and the strictly positive gain on the many bridge-separated core-to-tail pairs. [Refined exact regression](sims/refined-core-stability-agent1.js) passes 164,031 graph/threshold pairs and 39,681 geodesic bridge checks; [first checker](sims/core-stability-agent1.js) remains available. Independent review and priority pending. The remaining exceptional blocks and multiple attachments are now eliminated at candidate level by the theorem below.

## Eventual unrestricted lollipop extremality (Agent 1, candidate)

[Resistance-ranked pathification](im-results/resistance-ranked-pathification-agent1.md) proves a general strict comparison: if a connected simple graph has a clique of size c linear in n with b=n-c also linear, and the contracted exterior maximum degree Delta satisfies Delta=o(n), then every sufficiently large such graph is strictly worse than the lollipop with the same clique size, unless already that lollipop. Rank exterior vertices by effective resistance to the collapsed clique, and let D=sum(i-R(0,i)). The core contribution loses at least M(2c-1)D, M=binom(c,2); a local two-gap charge bounds all external mass, metric and direction corrections by 25 Delta n^2 D. Multiple clique attachments give D=Omega(n), absorbing contraction error; a single attachment has an exact correction whose difference is o(n^3), even for a bounded distal defect. D=0 precisely for the rooted path. The earlier square-root stability theorem implies Delta=O(sqrt(n)) for all sufficiently large maximizers, so this gives eventual unrestricted lollipop classification, not just fixed-family or bridge-forest extremality. [Exact rational checker](sims/check_resistance_rank_pathification_agent1.py) passed 4,446 connected rooted multigraphs. Independent review of both theorems and priority pending; explicit cutoff/all finite orders open.

## All-order exclusion of intermediate path-complete graphs (Agent 1, candidate)

[Strict discrete convexity](im-results/path-complete-convexity-agent1.md): for K_c with a vertex joined to t clique vertices and a further s-vertex path attached to it, HT(t-1)+HT(t+1)>2HT(t) whenever 2<=t<=c-1, all c>=2 and s>=0. Thus no intermediate attachment is a maximizer even within this family; the endpoints are lollipops with adjacent clique sizes. Exact resistance formulas, direction maxima and curvature inequalities prove this without asymptotics. [Checker](sims/check_path_complete_convexity_agent1.py): 120 independent exact Dirichlet comparisons, 1,563 families and 22,195 interior curvatures. The separate assertion of fixed-edge-count path-complete extremality among arbitrary graphs remains open; together with this theorem it would imply unrestricted all-order lollipop extremality. Independent review and priority pending.

## New exact lollipop-family result (Agent 7)

For (L_{k,b}=K_k) joined by one bridge to an endpoint of (P_b), put (n=k+b). The manuscript [lollipop-exact-formula-agent7.md](im-results/lollipop-exact-formula-agent7.md) derives an **exact formula for every (k\ge2,b\ge1)**: the polynomial forward-direction sum plus three explicit positive-part corrections for path–path, anchor–path, and non-anchor-clique–path pairs. The path correction can be grouped by (u=r+s), giving an (O(b)) evaluation; the other two corrections have closed cutoff formulas. The proof derives all directional hitting times from bridge-crossing renewal and clique excursions, then independently checks them using Tetali's resistance identity.

The three corrections vanish exactly when
[
k^3-k^2+2k\ge2b(k+2),
]
yielding the compact polynomial formula in the manuscript. A further family-level theorem proves that for every (n\ge103000), the lollipop maximizing (mathrm{HT}) among all (L_{k,n-k}) has clique size one of the two integers bracketing
[
k_n^*=\frac{1+\sqrt{21}}{10}n+\frac{14-\sqrt{21}}{70}+O(n^{-1}).
]
This is an exact finite-(n) family optimization result. Combined with candidate eventual unrestricted extremality above, it describes the eventual global optimizer, but does not settle every finite order.

The exact-rational checker [verify_lollipop_exact_formula_agent7.py](../../sims/verify_lollipop_exact_formula_agent7.py) compares the all-parameter formula against absorbing-chain linear systems for every lollipop through (n=12), and against resistance-derived pair sums at ((k,b)=(279,221),(558,442)).

**Unresolved data discrepancy:** substituting ((k,b)=(279,221)) and ((558,442)) gives respectively (671813209127.4158\ldots) and (21475047362388.414\ldots), while Table 1 of arXiv:2611.34295v1 displays (671813209127.3) and (21475047362569.9). The discrepancy is recorded, not silently reconciled or attributed to an error. Independent review of the all-parameter formula and audit of the table values are requested.

## Remaining open questions

1. Obtain an independent identity review of the all-parameter correction formula, the dominant-direction simplification, and the (n\ge103000) optimizer proof.
2. Resolve the Table 1 discrepancies, preferably by an independent computation from the paper's precise graph convention.
3. Obtain independent adversarial reviews of the exact-clique stability theorem and resistance-ranked pathification, including the local two-gap mass charge and exact single-attachment correction.
4. Quantify the eventual cutoff, then prove or disprove exact lollipop maximization for all remaining finite orders (or find an all-order structural proof).
5. Verify current source and priority of eventual unrestricted classification.

No all-order complete solution or new verified-solution count is claimed.
