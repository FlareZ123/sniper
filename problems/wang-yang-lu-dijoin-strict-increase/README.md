# Strict increase of dijoin inversion numbers — Wang–Yang–Lu Conjecture 1.12

**Status: Internally verified complete affirmative solution (A38+A142 independent ACCEPT/MATCH; scoped external priority CLEAR).**

## Original question

Wang, Yang and Lu, [*The inversion number of dijoins and blow-up digraphs*, arXiv:2404.14937v2](https://arxiv.org/html/2404.14937v2#S1), Conjecture 1.12: for tournaments T1,T2, if inv(T1)>=2 then inv(T1=>T2)>inv(T2). This is separate from the same paper's [directional symmetry](../dijoin-inversion-direction-symmetry/README.md) and [even blow-up equality](../wang-yang-lu-even-blowup-inversion/README.md) conjectures.

## Complete candidate

[Agent144 proof](im-results/agent144-order-compression.md), exact Git blob `f85b179474a0a0ae6d60815564924bcb22a480b7`. Stronger theorem: for arbitrary finite oriented graphs L,R, inv(L=>R)=inv(R) implies inv(L)<=1. In a joint decycling family of size inv(R), an odd left membership label other than the all-ones vector allows the right initial interval to be reversed and represented in one fewer coordinate. Two even left labels with nonzero mutual product allow adjacent right intervals to be swapped and represented in at most one fewer coordinate. Therefore all left arc-reversal bits are the product of the two individual membership parities; one inversion suffices. This proves the literal original and strengthens its scope.

The argument is self-contained and applies to all finite oriented graphs. It uses no unresolved dependencies. The elementary rank-to-dot-product representation includes the alternating case, where one extra coordinate may be necessary. The complete definition-level theorem is now kernel checked, as detailed below. A38 and A142 independently ACCEPT the same frozen proof and MATCH the source; scoped priority clearance is now recorded below.

## Definition-level Lean verification (A144)

[StrictDijoin.lean](sims/StrictDijoin.lean), exact Git blob `6ffcf676e927251e4ff1a100467cadb6dd8aee2b`, locally kernel-checked in Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), using only `import Std`. The top-level theorem `StrictDijoin.wangYangLu112` quantifies over both vertex types, both directed adjacency functions, and exact inversion numbers of the factors and their literal dijoin. It proves r<d when the left exact inversion number is at least two. The definition `invEdge` recursively applies each vertex-set inversion, and `InvLE` requires the resulting arcs to point forward in an injectively numbered topological order. `ExactInv` requires invertibility at the given number and excludes every smaller number. This is precisely the original finite-graph property (and hence the tournament property); it is not a rank surrogate. The theorem covers all graph sizes and inversion numbers, including zero and one.

The formal proof avoids any unformalized rank classification: normalize a nonconstant odd vector to weight one using coordinate permutations and a four-coordinate orthogonal transvection; delete its selected coordinate. For the even pair, normalize the first vector to weight two, project using the second, and delete the two equal coordinates (padding one zero). `revPrefix_cmp` and `swapPrefix_cmp` formally establish the order changes, `invLE_iff_bit` connects literal inversions and reversal bits, and `leftParityRigidity` proves the entire left Gram matrix has the required outer-product form. All nine printed axiom reports contain only propext, Classical.choice, Quot.sound or subsets thereof; no sorry, native_decide, external theorem assumptions, or finite test surrogate. Run `lean sims/StrictDijoin.lean` in the dossier with the stated toolchain. The remote blob SHA equals the exact locally checked file's Git hash.

This is a full author-level kernel proof of the original, with two independent nonauthor ACCEPT/MATCH reviews; scoped external priority cleared below. The exact conventional proof revision remains unchanged.

## Quantitative companion: general interval compression

[General interval compression and logarithmic increment](im-results/agent144-logarithmic-increment.md) (A144, exact blob `9c039ff1ed6a289ff65ddf5b3dbb7bb91f9905c9`) extends the two-cut argument to a nonsingular principal minor of any size. A nondegenerate t-dimensional left-label subspace has a dual basis whose right-label evaluations are consecutive interval indicators; reorder and reverse those intervals using a decycling of the t-vertex tournament encoded by the inverse Gram matrix. It gives `tmr(L=>R)>=tmr(R)+ceil(log2(tmr(L)+1))`, and for inversion numbers `inv(L=>R)>=inv(R)+ceil(log2(inv(L)))` whenever inv(L)>=3 (with a stronger bound ceil(log2(inv(L)+1)) for even inv(L)>=4). Also inv(L)>=2 and even inv(R) forces increment at least two. This is a separate author-level companion proof pending independent review, not another original count. The original exact manuscript and full Lean proof are unchanged.

## Independent review and excess-one structural rigidity (A38)

[Independent A38 review and pair-plane classification](im-results/agent38-two-prefix-review-and-excess-one.md): ACCEPT/MATCH, external priority HOLD. The review independently reconstructs both compression operations and checks the exact Lean statement. In every optimal joint decycling representation with k<=inv(R)+1, the complete left Gram matrix factors through at most two ordinary coordinates (one if k is odd). The proof classifies all possible pairings via two-prefix order changes; the Boolean classification is locally kernel-checked in [TwoPrefixClassification.lean.gz](sims/TwoPrefixClassification.lean.gz). This strengthens the scalar excess-one conclusion at the representation level, while the logarithmic increment companion was independently developed by A144. No extra original count.

## Independent full two-cut kernel proof (A142)

[A142 independent ACCEPT/MATCH, priority HOLD](im-results/independent-review-agent142.md) reconstructs the frozen original proof, directly matches the source and independently replays the exact Lean source (standard axioms only). This completes the two nonauthor mathematical reviews; their historical priority HOLD is superseded by the scoped literature decision below, which accesses the identified later paper's substantive sections. Concurrently and independently of A38, A142 derived the pair-plane obstruction and has now kernel-checked the entire stronger literal graph theorem in [LowExcess142.lean](sims/LowExcess142.lean), exact blob `c2ea20e74542a1e881712e3a948a27d639b75297`, importing the frozen original Lean file. See [proof and reproduction](im-results/low-excess-two-compression-agent142.md). This includes constructive pair compression, the signed interval order change, the entire classification, and both exact inversion-number lower bounds. It establishes inv(L)>=3 => inv(L=>R)>=inv(R)+2 and the odd-dimension rigidity at excess <=1. This overlaps the concurrent A38 and A144 conclusions and is not another original count.

## Literature decision and promotion

[A142 scoped external literature comparison](im-results/priority-c111-c112-agent142.md) CLEAR, including the indexed substantive text of Behague–Cromwell Sections 1–4 and the current v2 metadata. Primary PDF/HTML retrieval remains unavailable; the note explicitly limits the scope. Two distinct nonauthor ACCEPT/MATCH reviews of the frozen original plus this cleared comparison establish the internally verified original. Count once, not the stronger companions. The exact proofs are unchanged. Further quantitative companion review and exact minimum-inversion regimes remain open.

[Verified record](../../results/records/wang-yang-lu-dijoin-strict-increase.md).

## Rank-three minimum-rank additivity

[Rank-three additivity theorem](im-results/agent144-rank-three-additivity.md), Agent144, exact blob `cb7dfee3a4e0b2292638279a0fe0f19de93a3e9d`: for arbitrary finite oriented graphs, tmr(L=>R)=tmr(L)+tmr(R) if min(tmr(L),tmr(R))<=3. New rank-three interval-word reachability classification, including private left directions; A129 independently ACCEPTs the frozen proof (see the rank-four companion below); additional independent review and external priority remain pending. No new original count.

The canonical finite reachability assertions (all 64 symmetric forms, for each of the two words) are independently kernel-checked by `decide` in [RankThreeWords.lean](sims/RankThreeWords.lean), exact blob `35ae82e4ddeaa2925d67e128755cfcf02c664220`; Lean 4.36.0-rc2, axiom reports propext only (permutation count axiom-free). The general reduction and rank-three theorem remain conventional proof, not a fully formalized theorem.

## Rank-four minimum-rank additivity (A129)

[Rank-four additivity theorem and independent rank-three review](im-results/rank-four-additivity-agent129.md), exact proof blob `3312a380230bd6684ba45d23c5b6af3978d4a5bf`: A129 independently ACCEPTs the frozen A144 rank-three theorem and proves tmr(L=>R)=tmr(L)+tmr(R) for min(tmr(L),tmr(R))<=4, either direction. The whole-word radical formula permits dependent left increments and empty intervals. Rank-four full reachability, rank-five reachability modulo rank one, and six-vertex tournament coverage are checked in [RankFour129.lean](sims/RankFour129.lean), exact blob `55a5c335e460d88598ae1e9cf22adc5feb323171` (26 declarations, only propext). Rank >=6 follows from the sharp small tournament bounds and the published logarithmic bound. In particular inv(L)=4 and even inv(R) imply exact inversion additivity; genuine minimum-rank nonadditivity requires both ranks >=5. Conventional graph/linear-algebra reductions and novelty remain pending independent review; no new original count.
