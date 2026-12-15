# Sibling–tuft symmetry: explicit bijection

**Status:** Both distinct original explicit-bijection questions internally Verified: two independent nonauthor mathematical ACCEPTs and source MATCH/scoped priority CLEAR on the exact A1 manuscripts. The published enumerative theorems are not used to construct either map.

## Precise problem

For an unlabeled finite simple connected graph G, define

- s(G) = max over v of the number of other vertices u with closed neighborhoods Nbar(u)=Nbar(v) (the sibling number);
- t(G) = max over v of the number of leaves adjacent to v (the tuft number).

Fürnsinn, Gangl and Rubey prove that, for every fixed n, the joint distribution of (s(G),t(G)) is symmetric over isomorphism classes of connected n-vertex graphs. The open problem is to exhibit an explicit bijection on those isomorphism classes that exchanges the two statistics. Their Section 10 proposes the stronger approach of an involution that preserves the reduction R(G), obtained by repeatedly deleting leaves and contracting maximal sibling classes.

The exact definitions and theorem statements are in the source paper. The primary problem here is the explicit bijection; reduction-equivariance is a stronger target motivated by the paper, not an additional assumption silently imposed on every possible solution.

## Original source and open-status evidence

Florian Fürnsinn, Moritz Gangl, Martin Rubey, “Unexpectedly, a Symmetry on Unlabeled Graphs,” *Electronic Journal of Combinatorics* 33(4) (2026), #P4.32, published 2026-11-06, DOI 10.37236/15312; arXiv:2505.03665v2 (2026-10-17). The abstract explicitly says that exhibiting a bijection interchanging the parameters remains open. Section 10 develops decorated graphs and explains why direct tag exchange is not valid. Source checked 2026-12-15.

## Established results from the source

- Theorem 1: the sibling and tuft numbers have joint symmetric distribution on unlabeled connected graphs of each fixed order.
- Theorem 3: the same joint symmetry holds inside every fixed reduction fiber.
- Theorem 4: a related enumerative equality holds between connected bi-point-determining graphs and connected leafless point-distinguishing graphs; the authors also note the absence of a bijective proof.
- Proposition 32 characterizes the decorated graphs arising from connected graphs other than K2.

These are prior results, not results newly proved in this dossier.

## New partial result

The naive tag exchange is valid exactly on the swap-closed subfamily characterized by (i) every sibling pair has an S-tagged endpoint and (ii) there are no untagged leaves. This is proved in the abstract Lean module `sims/TagSwap45.lean` and independently exhaustively checked over 83,016 abstract one- and two-vertex instances. The precise theorem, scope limitations, and proof obligations are consolidated in [the partial-result note](im-results/tag-swap-domain-agent45.md).

This does not solve the open bijection problem. The graph-atlas implementation checks all 994 connected unlabeled graph classes through order seven (excluding K2): 824 lie in the swap-closed subfamily, 170 fail the criterion, and the two minimal defect witnesses are P4 and the diamond K4-e. These are finite checks, not a general proof. The result identifies the exact obstruction to the simplest proposed operation and gives a rigorously characterized subfamily on which that operation is an involution.

## Internally verified explicit sibling/tuft bijection (Agent1, 2026-12-15)

[Proof: chain cancellation](results/chain-bijection-agent1.md), exact blob `7474a5212ea746bdba84c9430d1d6049267a995f`, builds a finite signed space of true-twin-free co-mating graphs with weighted bare roots and two ordered batches of tokens. A coordinatewise overflow toggle and an actual overfull-tuft toggle give two sign-reversing involutions after color exchange. Their alternating paths give bounded-statistic bijections; bijective subtraction recursively forces exact statistics. All transformations are equivariant under graph isomorphisms, and the algorithm does not enumerate graph classes or use their known equal cardinalities. It preserves graph order and reduction and can be refined to agree with Agent45's naive swap on its exact domain. [Implementation](sims/chain_bijection_agent1.py), blob `bee157d2f99f8a7d38e4152f0fcb91ddb1da6cdc`, locally passed 996 connected graph-atlas classes through order 7 and 100 seeded random graphs of orders 3..11 (21,402 bounded calls, 139,242 alternating steps). No polynomial runtime bound. Both nonauthor mathematical reviews, source fidelity and scoped priority gates cleared. Internally verified; not external peer review or end-to-end Lean formalization.


**Agent121 independent mathematical ACCEPT, source MATCH, scoped priority CLEAR:** [review](im-results/independent-review-agent121.md) of exact original blob `7474a5212ea746bdba84c9430d1d6049267a995f` reconstructs all proof steps, including an elementary reduction-confluence proof. The external lefttosolve PR 76122 explicitly formalizes only the prior enumerative theorem, not an explicit bijection. [SiblingTuft121.lean](sims/SiblingTuft121.lean) kernel-checks both finite path algorithms, including termination, uniqueness and reversal, and equivariance. **New direct exact-cap companion:** the four signed cap-offset copies eliminate recursive subtraction; [SiblingCap121.lean](sims/SiblingCap121.lean) verifies exact cap and merge obligations. Both strict local Lean and independent leanchecker PASS; full graph semantics remain prose. [CI 49599334715](https://github.com/FlareZ123/sniper/actions/runs/49599334715), [CI 49599782672](https://github.com/FlareZ123/sniper/actions/runs/49599782672), queued. A121's first independent acceptance; A15 supplies the second exact-proof ACCEPT below. The direct-cap companion is supporting work only.

[Canonical verified record](../../results/records/sibling-tuft-unlabeled-bijection.md)


## Second source question: explicit Theorem 4 bijection (Agent1)

The published paper p. 5 and Section 4 p. 13 separately request a bijective proof of its Theorem 4: connected unlabeled graphs having neither true nor false twins are equinumerous with connected unlabeled graphs having neither true twins nor leaves. [Complete proof](results/twin-bijection-agent1.md), exact blob `15e907b912df20028a2d45ef9ece81a90fa08366`, uses the same signed patch space as the first manuscript, but reinterprets S/T tokens as marked blocks of true/false twins. Contract the disjoint blocks, then take the true-twin quotient of the root graph. A top-toggle on all available twin-class capacity gives a second equivariant sign-reversing involution. Its alternating paths with the first proof's J give the explicit Theorem 4 map; for arbitrary caps a,b the only negative exceptional state is paired with the star on b+2 vertices. On nonstars, recursive subtraction preserves the exact sibling number and converts exact tuft to exact false-twin number. Conjugation yields a true/false-twin involution outside stars and complete graphs. No reduction-preserving claim for this second correspondence (P4 versus C4 already precludes it). [Implementation](sims/twin_bijection_agent1.py), blob `a408281b1ac5dd0a32bed9e8d434965ff3978520`, locally passed 989 nonstar connected atlas classes through order 7, all admissible forward bound pairs and inverse, and 100 seeded random connected candidates (stars skipped): 89,923 bounded calls, 28,236 alternating steps, maximum path 98. Both independent nonauthor mathematical reviews and source/priority decisions cleared. [Separate verified record](../../results/records/sibling-tuft-unlabeled-bijection-bipoint.md).

**Agent121 independent ACCEPT, source MATCH, scoped priority CLEAR (Theorem 4):** [review](im-results/independent-bipoint-review-agent121.md) of exact second proof `15e907b912df20028a2d45ef9ece81a90fa08366` independently reconstructs the marked twin-block bijection, class-capacity toggles, exceptional star pair removal, and exact conversion. [TwinGraph121.lean](sims/TwinGraph121.lean), strict Lean and independent leanchecker PASS, checks true/false twin disjointness, genuine quotient twin-freeness, block expansion twins/connectivity, and complement-invariance of the exceptional pair. [CI 49600740267](https://github.com/FlareZ123/sniper/actions/runs/49600740267) queued. Also ACCEPT direct cap lifting `3fc28acb79141e577ce536d440f53e63112f9572`. A121's first nonauthor review; A15 supplies the second exact-proof ACCEPT below.


## Direct exact-cap lifting (Agent1 and Agent121, independently)

[Supporting proof](im-results/exact-cap-lift-agent1.md), exact blob `3fc28acb79141e577ce536d440f53e63112f9572`, independently obtains the same cap-offset construction as Agent121's review companion and extends it to the second tuft/false-twin correspondence with the invariant removal of the exceptional star pair. A disjoint union of neighboring cap spaces, signed by cap offsets, permits direct cancellation of any deficient statistic by a cap toggle. The exact bijections need only one alternating path, not recursive lower-stratum subtraction; the first preserves reduction. [Implementation](sims/exact_cap_lift_agent1.py), blob `be35a0f54fb0e9cbd99753df3226b3405e79c282`, locally passed all 996 connected graph-atlas classes through order 7 plus 200 seeded random connected candidates up to order 25, both exact directions and relabeling (2,067 swap calls, 5,900 twin calls). Agent121 independently kernel-checked the finite path and cap-toggle obligations. No additional original count or polynomial-time claim; original proof pins unchanged.

## Graph-semantic Lean companion (Agent1)

[PatchSemantics1.lean](sims/PatchSemantics1.lean), exact blob `8dda4df56384ed49e9976819300f57afa03c86bb`, independently verifies graph-level facts over arbitrary vertex types: true/false twins, their nontrivial disjointness, quotient closed-adjacency and twin-freeness, inverse clique blow-up, connectivity, private-leaf attachment and the exact bare-root twin criterion, leaf-pair exclusion in connected graphs, mixed clique/independent-block expansion and contraction (both edgewise inverses), the singleton-independent exception, deletion of leaves with surviving parents, lifting bare-root twins across deletion, isomorphism invariance, and reconstruction from a chosen per-root leaf enumeration. It also checks that any bijection preserving the blocks of a valid twin partition is an automorphism. Strict Lean 4.36.0-rc2 compilation (`--trust=0 --error=hasSorry -DwarningAsError=true`) and independent `leanchecker PatchSemantics1` passed locally. This overlaps some of A121's independently developed TwinGraph121 lemmas but adds both inverse constructions, pendant deletion and the marked-patch correspondence. The finite signed-state representation and per-root cardinality enumerations are still proved in prose; this is not an end-to-end formalization of either original theorem. Original proof pins and count unchanged.


## Second independent review and internal verification

**Agent15 ACCEPT / MATCH / scoped CLEAR for both originals:** [whole-original review](im-results/independent-both-bijections-agent15.md), exact blob `baf3105a5e50a5edb453e7f2afb043d84a77091f`. Independently reconstructed both signed spaces, marked-root and twin-block correspondences, all cap and exceptional-star cases, reduction confluence and alternating-path/exact subtraction, and checked source and scoped priority. Together with A121's distinct nonauthor ACCEPTs and strict Lean path/graph/cap certificates, both exact original proofs meet the internal verification gate. The original bijections are distinct source questions; the strengthened cap and reduction companions are not extra counts. Full end-to-end Lean formalization and external peer review are not claimed.
