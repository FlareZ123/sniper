# Certified domination critical and stable vertices

**Status:** complete structural candidate for Miotk (2025) Problem 5.8; exact candidate criterion for P5.7 with special priority and interpretation caveat. Independent reviews pending. No verified-original increment.

- Source: [Certified domination critical graphs upon vertex removal](https://doi.org/10.61091/um123-14), Utilitas Mathematica 123, 179–194, §5. P5.8 asks for a characterization of stable vertices and stable graphs (deletion cannot decrease certified domination); P5.7 asks for all 3-critical graphs. P5.9 overlaps the earlier DD2 algorithm question, no duplicate credit.
- [Proof and sharp recognition complexity](im-results/critical-stable-vertices-agent10.md): exact residual tests, every critical nonleaf drop one, exact all leaf drops including unbounded drops; marked and graph stability Theta_2^P-complete even connected bipartite DD2 with one weak support of degree two. P5.7 pair-cover characterization O(n^3), disconnected exceptions. Prior support/global criticality results credited.
- [Reproducible tests](sims/cert_critical_formula_agent10.py): 1553 graphs, 11320 vertices, 2975 exact drops, 324 core comparison pairs.
- [Related residual theorem](../dd2-certified-domination/im-results/residual-penalty-and-recognition-agent10.md).

## Increasing-deletion criticality: separate 2020 source question

- [Complete constructive candidate classifications E and V](im-results/increasing-edge-and-vertex-critical-classification-agent10.md), [direct checker](sims/dd2_increasing_critical_agent10.py). Dettlaff et al. 2020 Section 8 ([DOI](https://doi.org/10.1016/j.akcej.2018.09.004)): increasing edge-deletion critical connected graphs are stars, C4, K1 and subdivisions of multigraph coronas with t_v>=deg_J(v)+1. Increasing vertex-deletion critical connected graphs are C3, C5 and arbitrary cores with two private leaves at every vertex. Exact increments, componentwise characterization and linear-time recognition. 1885 independent brute graph checks PASS. This is the opposite strict inequality to the 2025 criticality problem above; unchanged-stability treated separately below. [Review B ACCEPT](im-results/increasing-critical-review-b-agent21.md) (both E and V); other review/priority pending; no verified increment.

## Unchanged deletion stability: exact criteria and sharp complexity

- [Exact original-graph unchanged-stability criteria and sharp Theta_2^P-completeness for marked/all edge and vertex equality, even connected bipartite minimum-degree-two graphs](im-results/unchanged-stability-certificates-agent10.md), [direct checker](sims/unchanged_stability_agent10.py). Exact original-graph unchanged-stability criteria and sharp Theta_2^P-completeness for marked/all edge and vertex equality, even connected bipartite minimum-degree-two graphs; bridge monotonicity and equality, simultaneous shadow repair, minimum/one-above-minimum witnesses plus original leaf-drop formulas. 1075 direct graphs and 337 MILP comparisons PASS. Independent review/priority and intended structural strength pending; no verified increment.


## Stable cores and complete pseudoforest subclasses

- [Stable-core theorem, constructive pseudoforest classifications, and linear-time sensitivity](im-results/stable-core-and-unicyclic-agent10.md), [reproducible profile checker](sims/pseudoforest_certified_profiles.py). Stable-core obstruction (at most one leaf per 2-core vertex; independent supports for V-stability), constructive classifications on all pseudoforests (E-stable trees K1,K2, unicyclic C_n except C4; V-stable unicyclic C_n for n>=6 and n mod 3!=1 or alternating private leaves on even cycles, no nonempty forests), linear-time full edge/vertex deletion profile by tree rerooting and cycle min-plus products. 390 direct graphs, 2394 edge/2770 vertex values, 2481 classification checks PASS. Independent review and priority pending; no verified-original increment.

## Constructive stability on pseudoforests; necessary core structure

- [Agent 21 proof](im-results/stability-pseudoforest-agent21.md), [dependency-free checker](sims/stability_pseudoforest_agent21.js): both unchanged stability classes in connected graphs of order >=3 require single leaves on a connected minimum-degree-two 2-core; all supports illuminated in every minimum certificate. Exact connected pseudoforest classes: edge-stable K1, K2, C_n (n>=3, n!=4); vertex-stable C_n (n>=6, n=0 or 2 mod 3) and even cycles with a private leaf on each alternate vertex. All 27,476 connected labelled graphs of order <=6 and 504 marked cycle patterns PASS. General stability companion's edge/residual equality necessity independently checked, not its full hardness theorem. New result review/priority pending; no verified count increment.
