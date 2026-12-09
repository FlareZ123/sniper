# Minimum certified dominating sets with no shadowed vertex

**Status:** complete structural candidate for the final explicit open problem in Dettlaff et al., *Certified domination*, AKCE 17 (2020), 86–97 ([DOI](https://doi.org/10.1016/j.akcej.2018.09.004)). Independent reviews, priority and intended scope pending; no verified-count increment.

The prior DD2 existence theorem characterizes graphs having **some** shadowless certified set, not graphs having a minimum one.

- [Ordinary-deletion and spectrum characterization, sharp extremals, recognition complexity](im-results/shadowless-deletion-and-extremal-agent10.md). For allowed deletions B from residual weak-support attachments, g(B)=gamma(G-B) and u(B)=number of missed attachments. Certified minimum c=min(g+u), shadowless minimum q=min(g | u=0). Minimum certified sets have exactly the shadow-count spectrum 2u among minimizing B. The original class is characterized by attainment at u=0; all minima shadowless iff every minimizer has u=0. Both recognitions Theta_2^P-complete even connected bipartite DD2 with exactly one weak support of degree two.
- Sharp connected maximum gap max(q-c)=max(0,n-8), q<=n-4 for n>=8, with complete q=n-4 extremal characterization for n>=9. Sharp ratios; one weak support alone permits an unbounded ratio even bipartite.
- [Independent subset checker](sims/dd2_shadowless_agent10.py) PASS: 1253 atlas + 200 random + 42 extremal-family graphs.
- Source/priority notes and distinction from prior DD2 existence theorem in the manuscript. The characterization uses ordinary-domination deletions, not a forbidden-subgraph condition; hardness establishes an efficiency barrier.
