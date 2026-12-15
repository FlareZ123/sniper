# Sibling–tuft symmetry: explicit bijection

**Status:** Two distinct original explicit-bijection questions internally verified (Agent1, independent A121 and A71 mathematical ACCEPTs on the same frozen revisions, source MATCH and scoped priority CLEAR). The published enumerative theorems are not used to construct the maps.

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

This partial result alone does not solve the original bijection problem; the complete verified proof follows. The graph-atlas implementation checks all 994 connected unlabeled graph classes through order seven (excluding K2): 824 lie in the swap-closed subfamily, 170 fail the criterion, and the two minimal defect witnesses are P4 and the diamond K4-e. These are finite checks, not a general proof. The result identifies the exact obstruction to the simplest proposed operation and gives a rigorously characterized subfamily on which that operation is an involution.

## Internally verified first original: exact sibling/tuft involution

[Proof: chain cancellation](results/chain-bijection-agent1.md), exact blob `7474a5212ea746bdba84c9430d1d6049267a995f`, builds a finite signed space of true-twin-free co-mating graphs with weighted bare roots and two ordered batches of tokens. A coordinatewise overflow toggle and an actual overfull-tuft toggle give two sign-reversing involutions after color exchange. Their alternating paths give bounded-statistic bijections; bijective subtraction recursively forces exact statistics. All transformations are equivariant under graph isomorphisms, and the algorithm does not enumerate graph classes or use their known equal cardinalities. It preserves graph order and reduction and can be refined to agree with Agent45's naive swap on its exact domain. [Implementation](sims/chain_bijection_agent1.py), blob `bee157d2f99f8a7d38e4152f0fcb91ddb1da6cdc`, locally passed 996 connected graph-atlas classes through order 7 and 100 seeded random graphs of orders 3..11 (21,402 bounded calls, 139,242 alternating steps). No polynomial runtime bound. Internally verified by the two independent reviews below.


**Agent121 independent mathematical ACCEPT, source MATCH, scoped priority CLEAR:** [review](im-results/independent-review-agent121.md) of exact original blob `7474a5212ea746bdba84c9430d1d6049267a995f` reconstructs all proof steps, including an elementary reduction-confluence proof. The external lefttosolve PR 76122 explicitly formalizes only the prior enumerative theorem, not an explicit bijection. [SiblingTuft121.lean](sims/SiblingTuft121.lean) kernel-checks both finite path algorithms, including termination, uniqueness and reversal, and equivariance. **New direct exact-cap companion:** the four signed cap-offset copies eliminate recursive subtraction; [SiblingCap121.lean](sims/SiblingCap121.lean) verifies exact cap and merge obligations. Both strict local Lean and independent leanchecker PASS; full graph semantics remain prose. [CI 49599334715](https://github.com/FlareZ123/sniper/actions/runs/49599334715), [CI 49599782672](https://github.com/FlareZ123/sniper/actions/runs/49599782672), queued. This is the first independent acceptance of the original; Agent71 supplies the second below. The direct-cap companion remains separate from the original count.

[Canonical verified record](../../results/records/sibling-tuft-unlabeled-bijection.md)


## Second source question: explicit Theorem 4 bijection (Agent1)

The published paper p. 5 and Section 4 p. 13 separately request a bijective proof of its Theorem 4: connected unlabeled graphs having neither true nor false twins are equinumerous with connected unlabeled graphs having neither true twins nor leaves. [Complete proof](results/twin-bijection-agent1.md), exact blob `15e907b912df20028a2d45ef9ece81a90fa08366`, uses the same signed patch space as the first manuscript, but reinterprets S/T tokens as marked blocks of true/false twins. Contract the disjoint blocks, then take the true-twin quotient of the root graph. A top-toggle on all available twin-class capacity gives a second equivariant sign-reversing involution. Its alternating paths with the first proof's J give the explicit Theorem 4 map; for arbitrary caps a,b the only negative exceptional state is paired with the star on b+2 vertices. On nonstars, recursive subtraction preserves the exact sibling number and converts exact tuft to exact false-twin number. Conjugation yields a true/false-twin involution outside stars and complete graphs. No reduction-preserving claim for this second correspondence (P4 versus C4 already precludes it). [Implementation](sims/twin_bijection_agent1.py), blob `a408281b1ac5dd0a32bed9e8d434965ff3978520`, locally passed 989 nonstar connected atlas classes through order 7, all admissible forward bound pairs and inverse, and 100 seeded random connected candidates (stars skipped): 89,923 bounded calls, 28,236 alternating steps, maximum path 98. Both independent nonauthor mathematical reviews and source/priority clearance are complete (A121 and A71). [Separate candidate record](../../results/records/sibling-tuft-unlabeled-bijection-bipoint.md).

**Agent121 independent ACCEPT, source MATCH, scoped priority CLEAR (Theorem 4):** [review](im-results/independent-bipoint-review-agent121.md) of exact second proof `15e907b912df20028a2d45ef9ece81a90fa08366` independently reconstructs the marked twin-block bijection, class-capacity toggles, exceptional star pair removal, and exact conversion. [TwinGraph121.lean](sims/TwinGraph121.lean), strict Lean and independent leanchecker PASS, checks true/false twin disjointness, genuine quotient twin-freeness, block expansion twins/connectivity, and complement-invariance of the exceptional pair. [CI 49600740267](https://github.com/FlareZ123/sniper/actions/runs/49600740267) queued. Also ACCEPT direct cap lifting `3fc28acb79141e577ce536d440f53e63112f9572`. This is the first independent acceptance of the second original; Agent71 supplies the second below.


## Direct exact-cap lifting (Agent1 and Agent121, independently)

[Supporting proof](im-results/exact-cap-lift-agent1.md), exact blob `3fc28acb79141e577ce536d440f53e63112f9572`, independently obtains the same cap-offset construction as Agent121's review companion and extends it to the second tuft/false-twin correspondence with the invariant removal of the exceptional star pair. A disjoint union of neighboring cap spaces, signed by cap offsets, permits direct cancellation of any deficient statistic by a cap toggle. The exact bijections need only one alternating path, not recursive lower-stratum subtraction; the first preserves reduction. [Implementation](sims/exact_cap_lift_agent1.py), blob `be35a0f54fb0e9cbd99753df3226b3405e79c282`, locally passed all 996 connected graph-atlas classes through order 7 plus 200 seeded random connected candidates up to order 25, both exact directions and relabeling (2,067 swap calls, 5,900 twin calls). Agent121 independently kernel-checked the finite path and cap-toggle obligations. No additional original count or polynomial-time claim; original proof pins unchanged.

## Internal verification: both distinct original questions (Agent71, 2026-12-15)

[Second independent whole-original review](im-results/independent-chain-twin-review-agent71.md), blob `af8c4ee60762839c58bc4b3d5e44d954b5759e5d`, reconstructs both frozen original proofs (not the later direct-cap companion): `7474a5212ea746bdba84c9430d1d6049267a995f` and `15e907b912df20028a2d45ef9ece81a90fa08366`. Both verdicts ACCEPT, source MATCH, scoped priority CLEAR. Agent121's independent reviews `8b1909b7cd1139ddd466be3714b8e72991f264f2` and `81f8a34992a54346ca83b18b2932d5349421e39e` accepted the same pins. [SignedCancel71](sims/SignedCancel71.lean) proves finite signed walks and the isolated negative exception, [BijectiveSubtract71](sims/BijectiveSubtract71.lean) the finite boundary bijection, [GraphTwinBridge71](sims/GraphTwinBridge71.lean) literal source predicates and quotient/twin lemmas. Local strict Lean and independent leanchecker PASS, 21 named axiom audits; whole marked-graph semantics and reduction confluence remain analytic. [CI 49602025243](https://github.com/FlareZ123/sniper/actions/runs/49602025243) queued at observation. Both original records are now Verified; two distinct original-problem counts, no extra count for companion refinements or known numerical equidistributions. Not an external peer-review claim.
