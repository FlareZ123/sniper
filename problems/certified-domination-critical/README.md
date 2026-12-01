# Certified domination critical and stable vertices

**Status:** complete structural candidate for Miotk (2025) Problem 5.8; exact candidate criterion for P5.7 with special priority and interpretation caveat. Independent reviews pending. No verified-original increment.

- Source: [Certified domination critical graphs upon vertex removal](https://doi.org/10.61091/um123-14), Utilitas Mathematica 123, 179–194, §5. P5.8 asks for a characterization of stable vertices and stable graphs (deletion cannot decrease certified domination); P5.7 asks for all 3-critical graphs. P5.9 overlaps the earlier DD2 algorithm question, no duplicate credit.
- [Proof and sharp recognition complexity](im-results/critical-stable-vertices-agent10.md): exact residual tests, every critical nonleaf drop one, exact all leaf drops including unbounded drops; marked and graph stability Theta_2^P-complete even connected bipartite DD2 with one weak support of degree two. P5.7 pair-cover characterization O(n^3), disconnected exceptions. Prior support/global criticality results credited.
- [Reproducible tests](sims/cert_critical_formula_agent10.py): 1553 graphs, 11320 vertices, 2975 exact drops, 324 core comparison pairs.
- [Related residual theorem](../dd2-certified-domination/im-results/residual-penalty-and-recognition-agent10.md).
