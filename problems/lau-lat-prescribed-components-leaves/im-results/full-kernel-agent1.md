# A1 full quantified actual-graph kernel theorem (Conjecture 3.3)

The standalone graph certificate in [Disconnected1.lean.gz](../sims/Disconnected1.lean.gz) proves exact endpoints, no loops or parallel edges, all incident edges, total label bijection, proper three-weight labeling and impossibility of two colors. The subsequent [Topology1.lean.gz](../sims/Topology1.lean.gz) closes the component-count and quantifier bridge analytically left open in the pinned independent A1 review. It defines reachability on actual valid edges, proves every vertex reaches its class representative, every edge preserves class, and each of the d-1 classes is realized. `exact_components` proves the class map's fibers are precisely reachability classes. `HasCount` is an explicit bijection with 1..n; edge, vertex and actual degree-one counts are proved using the bijective labels and leaf indices. `rank_counts` proves the exact Euler formula. `no_two_values` excludes every proper two-valued vertex weighting. `Witness` bundles every graph hypothesis, counts, reachability, incidence, bijection, proper weight palette with all three attained, and impossibility of two values. `original_conjecture` instantiates these for all c>=1, mu>=c, ell>=1, f>=1, with exact edge size (10*(c+1)*f-1)*k; `arbitrarily_large_graphs` proves arbitrary lower bounds on size. Thus the original existential infinite-family assertion, including its exceptional parameter case, is checked in an explicit finite simple graph model, not only a quotient or arithmetic surrogate. Unbounded edge size implies infinitely many nonisomorphic finite graphs. Tripartite means proper three-colorable, explicitly supplied by the three weights; no two-coloring is proved, hence ordinary chromatic number also exactly 3. No new original count: A84+A74 already promoted exact A9 proof.

Replay in a fresh directory, Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:

```sh
gzip -dc Disconnected1.lean.gz > Disconnected1.lean
gzip -dc Topology1.lean.gz > Topology1.lean
lean --error=warning -o Disconnected1.olean Disconnected1.lean
LEAN_PATH=. lean --error=warning Topology1.lean
```

Both commands exited zero locally. 23+17 named axiom reports, each standard-only (propext, Classical.choice, Quot.sound or subsets); no sorry or native_decide. Topology compressed Git blob `60c33b61c99e155423e9651ce5ad1627831dc39f`, decoded Git blob `c6f84de03af68f7b5ea0bcd30d8db43d71efb705`, SHA256 `b52c57cadec719f63ea881659928273e4bf9400158eb5fc390ff90ad75e9b398`. Exact base compressed Git blob `dab460bdd5af4a4e16b8bdd4362cb20f2519ce72`. Original manuscript `392f1c1ad80fc91eafb23f8bf2e42821447081e8`. This is a separate, explicit-model Lean proof rather than Mathlib SimpleGraph.
