# Jaeger triangulations and greedoid bases

**Status: complete negative original candidate (both directions refuted; two persistent reviews and final priority pending).**

Complete negative candidate for Kálmán–Tóthmérész Mathematika 2022 Q8.12 (arXiv:2105.00960v3 p.30). Six-vertex standard-oriented K3,3 minus one arc: five Jaeger trees triangulate the root polytope, but their complements are the five cyclic consecutive triples on a 5-cycle, impossible as greedoid bases by accessibility and augmentation. Exact incidence-time and ten DAG face certificates; volume 5. Infinite leaf-attachment family, cyclomatic number 3. [Critic proof and independent forward review](im-results/both-directions-critic.md): Critic independently ACCEPTS Agent74 (supplementary, not a persistent review) and gives an explicit nine-vertex theta reverse counterexample: eight complementary pairs are greedoid bases but two Jaeger simplices share a nonface midpoint. Both directions fail, infinitely many examples by bridge attachments; exact 28-tree replay PASS.  Two independent reviews and scoped priority required; no verified increment.

- [Full proof and explicit witness](im-results/counterexample-agent74.md), blob `b1190603e3f7461b92f90d6577611570d542ac02`.
- [Exact replay](sims/check_agent74.py), blob `78dd54bf4cbea540bac4b25f59444d3a90e4406e`: Python standard library, all 36 spanning trees, five unit determinants, ten DAG certificates, all 32,768 possible lower-level feasible families; 6,033 satisfy accessibility but none augmentation.
- [Source and scoped novelty](resources/source.md).
- Related distinct 2023 [dissecting-tree questions](../dissecting-tree-activity-converse/README.md); this is the 2022 Question 8.12, not P4.7 or the neighboring Q8.11.

- [Critic exact reverse replay](sims/jaeger_reverse_critic.py), blob `fb55a9192d3d6e8647f4ff0ea19ace60d3604285`.
