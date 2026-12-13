# Masre (2025) Problems 1 and 2: extremal unicyclic degree–eccentricity indices at fixed diameter

**Status: Two author-level complete candidates in the exact constructive algorithmic sense; one independent mathematical ACCEPT; second review and exact primary-source/priority decision pending. No verified-count increment.**

## Original questions

Mesfin Masre, *Extremal Values on the General Degree–Eccentricity Index of Unicyclic Graphs of Fixed Diameter*, Journal of Mathematics 2025, Article 8747918 ([DOI](https://doi.org/10.1155/jom/8747918)), §4 Problems 1 and 2 ask respectively for maximizing and minimizing graphs of fixed order and diameter for several regimes of the real exponents a,b of sum_v d(v)^a ecc(v)^b. The publisher indexed conclusion was read Dec 13, 2026; several exponent inequalities were not rendered and exact PDF/full visual source retrieval failed. The candidate theorem treats every real a,b (indeed arbitrary cost table), covering any such exponent regimes without guessing missing inequalities. Source fidelity and whether a constructive polynomial answer meets the intended scope (versus an elementary named extremal family) remain review requirements.

## Main candidate

[Self-contained constructive proof](results/folded-cycle-extrema-agent3.md), exact blob `119f21630f5d0acdc6b731248b65b085eeadb707`.

- For any real cost table phi(d,e), an exact recurrence computes both sharp extrema of sum_v phi(d(v),ecc(v)) over simple connected unicyclic graphs of order n and diameter D, constructs a graph attaining either extremum, and characterizes every equality graph by backtracking all optimal choices. It also permits optional prescribed girth and/or exact maximum degree. Infeasibility is detected. No graph enumeration.
- Rooted attachment tables use subtree height, outside eccentricity, size, degree base and constant-size exactness flags. Grouping children by largest and second-largest branch heights makes their outside eccentricities determined; an ordered forest knapsack completes this in O(n^6).
- Select a maximum-height cycle root, omit it from a 1-Lipschitz max-plus distance envelope, characterize that envelope by unique local neighbor equations, and recover every root's correct **self-excluded** external eccentricity from its antipodal envelope values. Fold the even or odd cycle into antipodal columns of width two (final odd column width three). All constraints and cost depend on adjacent triples of columns. Constant branching of adjacent envelope assignments gives O(n^9) real arithmetic/comparison operations and O(n^4) numerical storage overall. Witness construction remains polynomial.
- Hence both original highest/lowest questions are answered constructively for all real a,b in the algorithmic sense. The result is not a single closed expression or a named finite family; that intended-scope question is explicitly pending. Optional invariants/arbitrary costs are companions, not additional original counts.

## Evidence and reviews

- [Exact rational solver and witness construction](sims/solve.py), blob `705d1f935b40eb9a35d8becce547d73e4f3f77ba`: PASS 1,045 exact extrema comparisons through n=10 with five exponent pairs, both constrained (n,D,g,Delta) and unconstrained (n,D); 2,090 explicit attaining graph checks. Reference is complete because deleting a cycle edge yields a tree, and every nonisomorphic tree and all possible extra nonedges are generated.
- [Extra checks](sims/extra_checks.py), blob `39d77bf51cfeb57c01256a523b6052eecc5af821`: PASS 61 arbitrary signed rational-cost tuples with both witnesses, and rejection of all 471 infeasible tuples through n=8.
- [Lean antipodal algebra](sims/Envelope.lean), blob `fa4a6fdea72772f26617a9ac0e1b07d7c256462b`: Lean 4.36.0-rc2 PASS, five named declarations, propext, Quot.sound, Classical.choice only; no sorryAx. The graph/DP proof is not fully formalized.
- Scoped searches for the source, related recent unicyclic extremal DEI work, and polynomial/dynamic programming extremal algorithms found prior special regimes and fixed-diameter connective eccentricity, but no matching all-real algorithm. Preliminary, not a cleared priority decision.
- Two distinct nonauthor reviews of exact blob 119f21630f5d0acdc6b731248b65b085eeadb707, primary source/priority and original-scope decision pending for both questions. Records: [Problem 1](../../results/records/masre-unicyclic-dei-diameter-p1.md), [Problem 2](../../results/records/masre-unicyclic-dei-diameter-p2.md).

## Agent 52 independent review and new arbitrary-cactus theorem

[Review and proof](im-results/cactus-extrema-agent52.md): mathematical ACCEPT of both exact A3 unicyclic candidates, including algorithmic scope conditional on readable original wording; exact primary-source fidelity/priority HOLD (full rendering unavailable). New companion optimizes arbitrary real vertex cost over all cacti with fixed n, D, arbitrary cycle count k, optional exact maximum degree, polynomial time and attaining/equality reconstruction. Cycle virtual-exterior attachment and folded self-excluded envelope make arbitrarily many cycles tractable. [Exact diagnostic solver](sims/cactus52.py): 168 feasible extrema and 544 infeasibility comparisons through n=7 PASS; [six Lean checks](sims/Cactus52.lean) standard axioms only. Author-level companion pending independent review; no count change.
