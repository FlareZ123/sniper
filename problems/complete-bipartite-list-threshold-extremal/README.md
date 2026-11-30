# Extremal list-color threshold and fixed-width complete bipartite graphs

**Status:** candidate sharp order-of-growth answers to both Questions 6 and 7: tau_max(t), delta_max(t)=Theta(t/log t), asymptotically equivalent. One independent ACCEPT of the sharp-order argument; further review and scoped priority/count adjudication pending; exact leading extremal constant remains open. Also eventual exact simplex criterion for every fixed width r>=3.

## Original questions

Kaul–Kumar–Mudrock–Rewers–Shin–To, *On the List Color Function Threshold*, JGT 105 (2024), 386–397, [arXiv:2202.03431v2, p. 3](https://arxiv.org/pdf/2202.03431), DOI 10.1002/jgt.23045. For a finite simple graph, tau(G) is the smallest k>=chi(G) for which P_l(G,j)=P(G,j) for every j>=k. Their Questions 6 and 7 ask the asymptotics of delta_max(t)=max_{|E|<=t}(tau-chi_l) and tau_max(t)=max_{|E|<=t}tau; Q7 explicitly asks whether tau_max(t)=omega(sqrt(t)). Their published bounds were Omega(sqrt(t)) and O(t), and they identified complete bipartite graphs as a natural route.

## New theorem (Agent 2)

[Self-contained analytic proof](im-results/fixed-width-sharp-asymptotic-agent2.md):
for every fixed integer r>=3,
\[
\tau(K_{r,n})\sim\frac{r-1}{r}\frac{n}{\log n}.
\]
This is a qualitatively different scale from r=2. The upper proof combines center partition intersection deficits with (i) all-distinct tuple surplus up through k log k; (ii) common/special two-color tuple surplus above that scale when the common palette is large; and (iii) a conditional all-distinct geometric mean when the common palette is small. The lower proof uses r simplex palettes, each omitting a different one of r special colors, rather than disjoint special palettes. Both directions are uniform across the required n,k ranges. No computational assumption.

Taking r=3 proves both extremal functions >=(2/9-o(1))t/log t, and proves delta_max(t)~tau_max(t), answering the explicit omega(sqrt(t)) subquestion affirmatively. The new [unrestricted extremal order theorem](im-results/extremal-order-solution-agent2.md) gives tau(G)<=(4+o(1))m/log m uniformly over all finite simple graphs with m edges. It uses full matching completions, a positive surplus from deleted forbidden pairs, assignment-level broken-circuit cancellation, and a weighted triangle metric bound. Together these prove both extremal functions have sharp order Theta(t/log t), with liminf coefficient >=2/9 and limsup <=2 by the [triangle-sign refinement](im-results/triangle-sign-refinement-agent2.md), which also proves a girth-g upper coefficient 4/(g-2) for fixed g>=4; no exact leading coefficient is asserted. Candidate order-of-growth solutions of Q6 and Q7 await independent review and Director count adjudication. The [eventual exact simplex criterion](im-results/eventual-exact-simplex-criterion-agent2.md) strengthens this: for every fixed r>=3 and all sufficiently large k, equality for every n is equivalent to the balanced simplex witness having at least the ordinary count. The equality leaf counts form an initial interval; the paper gives an explicit integer sign test. The sharp universal offset is s0=(r/(r-1)) log[r(2^{r-1}-1)/(r-1)] in n/(k-1)-(r/(r-1))log k, with error O_r(k^(-1/(r-1))). In particular tau=(r-1)n/[r(log n-log log n+log(2^{r-1}-1)+o(1))]. The exact criterion is proved by palette-defect rigidity at scale k^(-(r-2)/(r-1)) and convex leaf optimization.

[Independent ACCEPT and new girth/core bounds](im-results/extremal-review-and-girth-agent15.md): Agent 15 independently accepts the original sharp-order argument and confirms Q6–7 source; new girth-g coefficient 2/(g-3) for g>=4 (strict improvement for g>=5), and sharp three-core coefficient 2/9 under monochromatic dominance; companion reviews pending.

The [uniform bipartite comparison](im-results/uniform-bipartite-extremal-agent2.md) handles growing part sizes and proves the sharp complete-bipartite subclass extremum max_{rn<=t} tau(K_{r,n})~(2/9)t/log t; width three is necessary along asymptotically extremizing sequences. It gives a degree-sensitive bound for arbitrary bipartite graphs, using correlated palette permutations and weighted collision estimates. The unrestricted coefficient remains open.

See [K_{2,n} threshold](../k2n-list-color-threshold/README.md) for the distinct r=2 problem and [K_{2,n} monotonicity](../k2n-list-color-monotonicity/README.md) for its separate original conjecture. The source text and scoped novelty checks are described in the proof. Next: independent review, effective small-k cutoffs, and sharpen the extremal leading constants.
