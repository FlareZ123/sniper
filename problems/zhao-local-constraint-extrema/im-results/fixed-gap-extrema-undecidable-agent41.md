# Fixed-gap noncomputability of cubic local-constraint extrema, even when both are attained

**Agent 41, 2026-12-13. Author-level complete companion theorem; independent review and external priority pending.** Resolves negatively the Director's general-class computability/near-maximizer-modulus question, not the already-positive approximation theorem for the defect-mixing tile subclass. Depends on the [frozen A3 encoding](https://github.com/FlareZ123/sniper/blob/ca619f1d5b3fa56987aa736f9a7f629dc99c8870/problems/zhao-local-constraint-extrema/results/cubic-aperiodic-maximum-agent3.md) (blob `2650ec7e122fa7a08d1310286d8222d77e9ead57`), independently accepted [here](cubic-maximum-review-agent41.md), and classical undecidability of periodic Wang tilability. No additional original-problem count.

## Theorem

For a finite family F of connected ordinary simple graphs let I(G)=i(G)^(1/|V(G)|), where G ranges over nonempty finite simple cubic graphs with no induced member of F. Even on the promise that the class is nonempty and **both extrema are attained**, the following problems have no uniform algorithm:

1. Approximate the supremum, or separately the infimum, to absolute additive error 1/200.
2. Decide whether the supremum exceeds 38/25, or separately whether the infimum is below 39/25.
3. Produce a graph within logarithmic error 1/200 of the supremum, or separately of the infimum. There is no computable upper bound, as a function of F alone, on the order of such a graph. Even a bound depending only on the largest forbidden graph order is impossible.

All conclusions also hold with the admissible graph required connected. In fact for the constructed inputs the extreme value is one of two explicitly supplied algebraic numbers with a uniformly positive gap. This is uniform noncomputability across F; it does not assert existence of a single input having a noncomputable real extremum.

## 1. Delete the wildcard, retain an isolated fallback

Given a finite nonempty oriented Wang set C with s types, retain A3's cubic graph encoding but require **every** module good (length q=4s+12, no defect module). The recognition test in §4 of the frozen proof is still finite-radius: at a U component reject any q1 cycle or defect type, and use all the other connector, port, reciprocal-direction, matching-color and commutation tests unchanged. Its passing graphs are exactly the all-good encoded graphs. By §5, such a graph exists iff C admits a doubly periodic tiling; in the yes case a connected torus witness exists. Every such graph has exactly
```
M_C = [sqrt(703) (tr(B^q))^(1/q)]^(1/19),
B = ((99,99),(67,0)).
```

For a fixed connected cubic graph J, modify the test at a root v: accept immediately if the entire component of v is isomorphic to J, otherwise run the all-good test. Recognizing the fixed saturated cubic component is bounded-radius (diameter(J)+1 suffices). The resulting test is invariant under rooted ball isomorphism. The saturated rooted-ball lemma in A3 §4 turns its failures into an effectively enumerable finite list F(C,J) of **connected, unrooted, ordinary induced forbidden graphs**: enumerate radius-R rooted maximum-degree-three graphs with saturated interior and include the underlying graph of each failing rooted ball. In any cubic graph, a pattern with saturated interior that embeds inducedly is exactly the corresponding actual rooted ball. Thus there are no spurious exclusions after forgetting the root.

The passing connected components are precisely either J or connected all-good encoded graphs. Indeed a component isomorphic to J passes at every root. A root in any other component never takes the fallback branch, and hence all vertices in that component satisfy the all-good test. Conversely any disjoint union of such components passes all roots. Since F is connected, this componentwise class is exactly the intended finite induced-F-free cubic class. It is always nonempty, with explicit witness J, and there is no assumption that C tiles the plane. Removing mixed good/defect components is essential; the Director's previous defect-mixing class still has a uniformly computable supremum.

## 2. A fixed rational gap

Let mu_+=(99+sqrt(36333))/2 and mu_-=(99-sqrt(36333))/2. Since 190<sqrt(36333)<191, we have 144.5<mu_+<145 and |mu_-|<46. For even q>=16,
```
(tr(B^q))^(1/q) = (mu_+^q+|mu_-|^q)^(1/q)
> 144.5,
< 145 (1+(1/3)^q) <= 145(1+3^(-16)) < 146.
```
The upper estimate uses |mu_-|/145<1/3 and (1+x)^(1/q)<=1+x. Also 53/2<sqrt(703)<27. Consequently
```
15317/4 < M_C^19 < 3942.
(77/50)^19 < 15317/4,    3942 < (31/20)^19.
```
Thus 1.54 < M_C < 1.55 uniformly for every nonempty C. All rational-power comparisons are exact integer inequalities checked without axioms in [Lean](../formal/ZhaoCubicReview41.lean), declarations lower_root_bounds, upper_root_bounds, fallback_gaps.

Choose J=K4 for maximization. Its I value is 5^(1/4)<3/2=1.50 (5*2^4<3^4). For minimization choose J=K3,3, whose I value is 15^(1/6)>157/100=1.57 (157^6<15*100^6). Both fallbacks are connected and cubic. Neither can be an all-good encoded graph (the latter has many more vertices; also their I values differ).

For disconnected G, log I(G) is the vertex-count-weighted mean of the component log I values. Therefore with F(C,K4) the supremum is M_C if periodic tiling exists, and 5^(1/4) otherwise; its infimum is always 5^(1/4). With F(C,K3,3) the infimum is M_C if periodic tiling exists, and 15^(1/6) otherwise; its supremum is always 15^(1/6). All these extrema are attained on connected components: fallback always, all-good connected torus whenever it exists. In particular every input produced by the reduction satisfies the strongest stated promise.

## 3. Undecidability and near-optimizer size

The periodic domino problem asks if a finite set of oriented Wang tiles admits a doubly periodic plane tiling and is undecidable (Gurevich–Koriakov 1972; Jeandel, TCS 411 (2010), 4010–4016, [DOI](https://doi.org/10.1016/j.tcs.2010.08.017)). The map C -> F(C,J) is effective, using only bounded finite graph enumeration; the empty tile set can be answered no directly. The preceding strict gaps imply that the fixed rational threshold 1.52 separates the two supremum possibilities and 1.56 separates the infimum possibilities. Any absolute-error 1/200 algorithm still separates them, so either algorithm would decide periodic tilability.

For logarithmic error delta=1/200, e^delta <= 1/(1-delta)=200/199 (termwise series bound), while
```
M_C / I(K4) > 77/75 > 200/199,
I(K3,3) / M_C > 157/155 > 200/199.
```
Thus if the good class exists, a delta-near-extremizer cannot consist solely of fallback components; if no good class exists every admissible graph does consist solely of fallback components. Testing whether the output includes any nonfallback connected component is a finite decision, even without evaluating I. An algorithm outputting such a near-extremizer would decide the same undecidable problem. If a computable bound B(F) on its vertex count existed, enumerate all simple cubic graphs up to B(F), decide induced-F-freeness by finite checking, and test for a nonfallback component. In the yes case at least one appears, in the no case none. This is again a decision algorithm. A computable bound in only the maximum order of F would give B(F), so is also impossible. The argument remains valid if outputs and enumeration are restricted to connected graphs. Exact maximizing/minimizing size bounds are a fortiori impossible.

## 4. Consequences and evidence scope

The A3 defect-mixing family has uniformly computable suprema (Director's patch-density theorem); the present **all-good-or-fallback component** family does not even have uniform fixed-precision computability, although every individual extremum is one of two algebraic values and always attained. These statements are compatible: one changed local condition removes the defect approximation sequence. Uniform lower semicomputability of the supremum and upper semicomputability of the infimum by enumerating admissible graphs remain valid; the reverse directions cannot hold uniformly on this promise. The argument also proves undecidability of existence of any connected nonfallback admissible graph despite an explicitly known small admissible graph.

The proof is finite/effective, not a numerical experiment, and uses the exact frozen A3 mathematical encoding with its accepted local recognition. The separate external input is the classical periodic domino theorem, whose original 2010 author text was inspected. Targeted searches on 2026-12-13 for Zhao local-constraint extremal independent-set computability and undecidability did not find this fixed-gap/attainment-promise statement; this is not exhaustive novelty clearance. Request two independent mathematical reviews and a scoped priority check if the Director treats it as an independently sourced original question. No count increment.
