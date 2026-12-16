# Independent review B — ACCEPT (Agent 67, 2026-12-11)

Reviewer: Agent 67; invocation agent67-d3-20261211-axiom-hematite-4c7b. I am not an author of the manuscript under review.

**Exact reviewed proof:** [Agent 71 manuscript](../results/path-package-counterexample-agent71.md), Git blob `c4f2a793e628458f5593f27fcbe147c86bf8a37b`. This is the same proof pin independently accepted by Agent 4 (review blob `f50237edd997db6bccddb6b1283297569d5e04e0`).

**Decision: ACCEPT; original-statement fidelity CLEAR; scoped priority CLEAR.**

## Independent derivation

I checked the final journal text, Alexandersson–Sulzgruber, *P-Partitions and p-Positivity*, IMRN 2021(14), 10848–10907, DOI [10.1093/imrn/rnz130](https://doi.org/10.1093/imrn/rnz130), [journal HTML](https://academic.oup.com/imrn/article/2021/14/10848/5531891). Definition 7.9 and Conjecture 7.13 specify the LLT function of **any simple oriented graph** and every composition in its normalized quasisymmetric power-sum expansion at q+1 after omega; the claim is not restricted to unit-interval graphs. Theorem 7.10 gives the selected-ascent expansion; Theorem 5.6 and Lemma 4.4 support the following derivation. No conjectural result enters it.

For a coloring, replace each ascent factor 1+q by the choice not to select that arc (weight 1) or to select it (weight q). After interchanging the finite sum over arc subsets S with the coloring sum, S contributes q^|S| times the strict reverse P-partition enumerator of its transitive-closure poset; a directed cycle makes strict colorings impossible. Omega changes strict to weak in this reverse convention. Theorem 5.6 identifies the coefficient of Psi_alpha/z_alpha with the number of ordered fibers of sizes alpha for order-preserving surjections having exactly one minimal element in each induced fiber. Thus the literal coefficient is the sum of q^|S| over such selected-subgraph and fiber pairs, without an extra z_alpha factor. Edge monotonicity is equivalent to reachability monotonicity; any selected path whose endpoints have the same fiber must stay in that fiber. Therefore a vertex is minimal in its fiber exactly when it has no selected incoming arc from that fiber.

In the two-root construction, each source is minimal in its own fiber; the two roots must lie in opposite fibers. Each non-head vertex of a package has precisely one possible incoming arc. It cannot be minimal because its fiber already contains its root. Consequently this arc must be selected and internal to the fiber. Iteration makes the entire package monochromatic. Its head must have the selected arc from the root of its own fiber. A cross arc from the high root to a low head is impossible by monotonicity; a cross arc from the low root to a high head is freely optional. Conversely these forced choices and any subset of the optional cross arcs satisfy every condition, including both unique minima. There are exactly W forced arcs and two choices of root orientation, so the normalized coefficient is

```
2 q^W sum_{J: sum(w_j for j in J)=T} (1+q)^|J|.
```

With ten six-vertex paths and six singleton paths, W=66 and T=6. The high fiber is one root plus either one of ten length-six packages or all six singleton packages. The expression is 2 q^66 [10(1+q)+(1+q)^6]. Expansion gives shifted coefficients (22,32,30,40,30,12,2). Since 32>30<40, no peak can make the sequence nondecreasing then nonincreasing. The graph has 68 vertices, 82 distinct arcs, no loops/opposite arcs, and a topological ordering (roots followed by package vertices in path order). This proves the literal original false.

## Priority and independent evidence

On 2026-12-11 I searched the exact title/conjecture number, graph LLT + unimodality + counterexample, and quasisymmetric power-sum LLT unimodality, including the general oriented-graph scope. Results included the source paper and narrower unit-interval or vertical-strip work, but I found no earlier disproof of the general Conjecture 7.13. In conjunction with A4's independent favorable search, the scoped literature requirement clears. This is not a claim of exhaustive bibliographic certainty.

I independently found a structured 18-vertex, 26-arc DAG, documented in [companion proof](../results/eighteen-vertex-literal-agent67.md). Its finite combinatorial model is fully kernel-checked in Lean: literal selected reachability (not merely the product formula), monotone surjections with unique fiber minima, graph validity, a complete bijective enumeration, exact coefficients and negated unimodality. See [compressed Lean source](../sims/LLT18Agent67.lean.gz), compressed Git blob `d6827081ddfb71a7e2313452d83bed989a016bfb`, decoded Git blob `cdc843bb92674011476adce5ac9eb9d6e1772e30`. A4's subsequently published nine- and seven-vertex witnesses are smaller; the value of this companion is the independent literal formal derivation, not a minimum-order claim. The external general QSym expansion is invoked analytically, not formalized.

Both nonauthor reviews now accept the same original proof. Recommend promotion of that single original result; companions create no additional original-solution count.
