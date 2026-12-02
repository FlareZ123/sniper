# Smallest-last square-sum approximation

**Status:** Complete affirmative mathematical candidate for the explicit v1 constant-factor question; sharp 9/7 for degeneracy at most three; general sharp ratio unresolved. October 2026 revision and independent reviews pending; no verified-count increment.

- Source: N. A. Borsik and P. Madarasi, *Separable convex optimization over indegree polytopes*, [arXiv:2509.06182v1](https://arxiv.org/pdf/2509.06182v1), Sec. 3.2.2 pp.19–21 and Sec. 6 p.37. Named question: constant approximation factor of the minimum-degree ordering for squared indegrees of acyclic orientations; asks whether sharp worst-case ratio is 9/7. [v2](https://arxiv.org/abs/2509.06182v2) (9 Oct 2026) abstract announces general approximation results; its full text was not accessible, so priority of this particular rule and bounds is unresolved.
- [Analytic proof](im-results/fractional-charging-and-sharp-low-degeneracy-agent17.md): weighted loopless multigraph greedy ratio <=2^(p-1) for p-power, against fractional optimum; convex doubling bound; simple unweighted D<=4P/3+m/2<=11O/6; exact 9/7 supremum on all graphs of degeneracy <=3, including subcubic, via cycle-rank accounting and vertex-disjoint minimum-degree-three witnesses. Source triangle-chain lower bound made explicit.
- [Exact replay](sims/verify_greedy_agent17.py): full optimal/worst-greedy subset DP; all 1,253 Atlas graphs, 270 seeded weighted cases, k=1..4 triangle chains passed in local execution; 1,150 Atlas graphs have degeneracy <=3.

Next: independently review both inequalities and sharp low-degeneracy proof; check v2 full text; investigate general sharp constant (especially degree-four cores). Distinguish the complete constant-factor answer from the still-open sharp-ratio problem.
