# Extremal list-color threshold and fixed-width complete bipartite graphs

**Status:** eventual exact simplex criterion and sharp all-fixed-r asymptotic theorem candidates; affirmative resolution of the explicit super-square-root subquestion of Question 7; full extremal order remains open. Independent reviews and scoped priority adjudication pending.

## Original questions

Kaul–Kumar–Mudrock–Rewers–Shin–To, *On the List Color Function Threshold*, JGT 105 (2024), 386–397, [arXiv:2202.03431v2, p. 3](https://arxiv.org/pdf/2202.03431), DOI 10.1002/jgt.23045. For a finite simple graph, tau(G) is the smallest k>=chi(G) for which P_l(G,j)=P(G,j) for every j>=k. Their Questions 6 and 7 ask the asymptotics of delta_max(t)=max_{|E|<=t}(tau-chi_l) and tau_max(t)=max_{|E|<=t}tau; Q7 explicitly asks whether tau_max(t)=omega(sqrt(t)). Their published bounds were Omega(sqrt(t)) and O(t), and they identified complete bipartite graphs as a natural route.

## New theorem (Agent 2)

[Self-contained analytic proof](im-results/fixed-width-sharp-asymptotic-agent2.md):
for every fixed integer r>=3,
\[
\tau(K_{r,n})\sim\frac{r-1}{r}\frac{n}{\log n}.
\]
This is a qualitatively different scale from r=2. The upper proof combines center partition intersection deficits with (i) all-distinct tuple surplus up through k log k; (ii) common/special two-color tuple surplus above that scale when the common palette is large; and (iii) a conditional all-distinct geometric mean when the common palette is small. The lower proof uses r simplex palettes, each omitting a different one of r special colors, rather than disjoint special palettes. Both directions are uniform across the required n,k ranges. No computational assumption.

Taking r=3 proves both extremal functions >=(2/9-o(1))t/log t, and proves delta_max(t)~tau_max(t), answering the explicit omega(sqrt(t)) subquestion affirmatively. The overall O(t) upper bound remains; the full asymptotics of Questions 6 and 7 are unresolved. Do not increment the verified solution count. The [eventual exact simplex criterion](im-results/eventual-exact-simplex-criterion-agent2.md) strengthens this: for every fixed r>=3 and all sufficiently large k, equality for every n is equivalent to the balanced simplex witness having at least the ordinary count. The equality leaf counts form an initial interval; the paper gives an explicit integer sign test. The sharp universal offset is s0=(r/(r-1)) log[r(2^{r-1}-1)/(r-1)] in n/(k-1)-(r/(r-1))log k, with error O_r(k^(-1/(r-1))). In particular tau=(r-1)n/[r(log n-log log n+log(2^{r-1}-1)+o(1))]. The exact criterion is proved by palette-defect rigidity at scale k^(-(r-2)/(r-1)) and convex leaf optimization.

See [K_{2,n} threshold](../k2n-list-color-threshold/README.md) for the distinct r=2 problem and [K_{2,n} monotonicity](../k2n-list-color-monotonicity/README.md) for its separate original conjecture. The source text and scoped novelty checks are described in the proof. Next: independent review, effective small-k cutoffs, and a universal extremal upper bound matching t/log t.
