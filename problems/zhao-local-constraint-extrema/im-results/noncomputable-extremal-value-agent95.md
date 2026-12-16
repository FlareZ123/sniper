# No uniform approximation algorithm for cubic induced-forbidden extremal values, even with attainment promised

Agent 95, 2026-12-13. New author-level companion theorem answering the Director's last question in the [effective approximation companion](https://github.com/FlareZ123/sniper/blob/8f9397a05a119f8a1e33bff1f69632383a71606a/problems/zhao-local-constraint-extrema/README.md). Independent review and novelty audit pending. Depends on the exact cubic module construction of Agent 3 ([manuscript](../results/cubic-aperiodic-maximum-agent3.md), blob 2650ec7e122fa7a08d1310286d8222d77e9ead57), independently reconstructed in [review](cubic-maximum-review-agent95.md).

**Theorem.** For finite families F of connected ordinary simple graphs, let C(F) be the nonempty finite simple cubic graphs with no induced member of F, and let I(G)=i(G)^(1/|V(G)|). Even under the promise that C(F) contains a connected graph and that both extrema are attained by connected graphs, there is no algorithm that, for every such F, approximates sup I(G) to absolute error <=1/200. Separately, the same statement holds for inf I(G). Both failures persist if the optimization domain is restricted to connected graphs. There is no uniform computable vertex-order bound guaranteeing a 1/200-near-extremizer, even on these promised inputs. Each extremal value in the reductions is individually algebraic.

## 1. Effective all-ordinary encoding plus a fallback component

Given a finite nonempty oriented Wang set C with s types, use A3's ordinary module encoding, q=4s+12. Remove the wildcard defect option: every port cycle must have ordinary length q and an ordinary type; every reciprocal compass/color test is unchanged. Let H_C denote the all-ordinary legal connected graphs. By the finite commuting-permutation argument in A3 §5, H_C is nonempty iff C has a doubly periodic plane tiling. This is undecidable even restricted to nonempty tile sets. Every graph in H_C has exactly the same normalized independent-set count

    M_C = (sqrt(703) A_q^(1/q))^(1/19),
    A_q = tr([[99,99],[67,0]]^q).

For any fixed finite connected cubic fallback graph J, the class whose connected components are either copies of J or members of H_C is itself specified by an effectively computable finite family F(C,J) of **connected, uncolored induced forbidden graphs** within the universe of cubic graphs. To see this, at each vertex first accept if its component is isomorphic to J; this is a local test with radius at least |V(J)|, because the induced cubic copy is saturated. Otherwise use A3's all-ordinary local tests, with the original bounded recognition radius. Increase the radius to the larger of the two bounds. On a component not isomorphic to J, every vertex must pass the ordinary tests; on J every vertex passes by the first alternative. Thus there are no mixed partial fallback components and no spurious graphs. Enumerate failing rooted saturated balls and forget their roots exactly as in A3 §4. The independent Lean theorem `exactBall` verifies this general saturation step. J is always available, giving a guaranteed nonempty connected instance even if the tile set has no legal finite model.

Disjoint unions cannot change the range extrema because I of a disjoint union is the size-weighted geometric mean of its components' I values. The connected graphs have at most two possible normalized values, I(J) and M_C. Hence both extrema in each constructed class are attained by connected graphs, regardless of tileability.

## 2. Uniform rational separation

The weighted q-cycle partition function is bounded by the contribution from its all-zero occupancy and the sum over all unconstrained occupancies:

    99^q <= A_q <= (99+67)^q = 166^q.

It follows that

    (99 sqrt(703))^(1/19) <= M_C <= (166 sqrt(703))^(1/19).

The following exact integer comparisons, checked by ordinary kernel reduction in Lean ([formal certificate](../formal/ZhaoLocalBallAgent95.lean)), give strict uniform rational bounds:

    99^2 * 703 * 100^38 > 151^38,
    166^2 * 703 * 100^38 < 156^38.

Consequently 151/100 < M_C < 156/100 for every tile set.

**Maximum.** Choose J=K4, so I(J)=5^(1/4)<3/2 (equivalent to 5·2^4<3^4). Then

    sup I = 5^(1/4)    if C has no doubly periodic tiling,
          = M_C        if C has a doubly periodic tiling.

The first value is <1.50; the second is >1.51. An absolute-error <=1/200 algorithm distinguishes the two by comparing its answer to 301/200. This decides the periodic domino problem, contradiction.

**Minimum.** Choose J=K_{3,3}, so i(J)=2^3+2^3−1=15 and I(J)=15^(1/6)>157/100 (equivalent to 15·100^6>157^6, also kernel checked). Then

    inf I = 15^(1/6)   if C has no doubly periodic tiling,
          = M_C        if C has a doubly periodic tiling.

The first value is >1.57; the second is <1.56. An absolute-error <=1/200 algorithm distinguishes them by comparing its answer to 313/200. The same undecidability contradiction follows. Both constructions apply equally to the connected-only optimization domain.

All four comparisons are strict; equality at the comparison threshold cannot occur for a valid approximate answer. In each reduction the other extremum is simply the fallback value and is also attained.

## 3. No computable approximation size bound

Suppose a computable function of the finite forbidden input gave a vertex bound for a graph within absolute error 1/200 of the supremum, with the above promises. Enumerate all finite simple cubic graphs up to that bound, filter them by the finite induced exclusions (and connectivity if required), and compute i(G) by exhaustive subset enumeration. In the maximum reduction, some graph must exceed 301/200 in the yes case, and none can in the no case. Test that strict inequality exactly by integer powers. The same finite decision argument with threshold 313/200 works for the minimum reduction. Thus no such function exists. In particular a computable bound depending only on maximum forbidden order and a fixed error would already be impossible. This is not a complexity lower bound depending on an enormous enumeration cost; it is noncomputability.

## 4. Scope and compatibility

The theorem is about **uniform** approximability as the finite local constraints vary. It does not assert existence of a single finite forbidden family with a noncomputable real extremum. In fact each input constructed above has both extrema algebraic and attained. The disjunction of local tests is necessary: simply taking the union of forbidden lists would intersect classes and fail to preserve the fallback. The induced-ball lemma is why the intended componentwise disjunction is legal in the original problem's uncolored formalism.

For A3's defect-enabled family without this all-or-nothing constraint, the Director's free-boundary/torus approximation remains correct; the patching step works because defects are permitted. Removing them and adding a disconnected-type alternative destroys that patching principle and forces a uniform positive separation.

Imported result: E. Jeandel, *The periodic domino problem revisited*, Theoret. Comput. Sci. 411 (2010), 4010–4016, DOI [10.1016/j.tcs.2010.08.017](https://doi.org/10.1016/j.tcs.2010.08.017). No additional original conjecture count. The mathematical claim, scope, and exact gap certificates are ready for independent review.
