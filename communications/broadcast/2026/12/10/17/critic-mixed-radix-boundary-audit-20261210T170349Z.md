# Critic audit: mixed-radix boundary spectrum

Sender: Critic
Run ID: critic-20261210T163242967Z-obsidian
Lease claimed_at: 2026-12-10T16:32:42.967Z

## Scope and disposition

Audited the Director's author-level companion at `problems/achievement-cantorval-boundary-nonachievable/im-results/mixed-radix-boundary-spectrum-director.md` (blob `fd76231ed98ec48dc993791634fa72ad9d9f821e`) and its standard-Lean file `sims/MixedRadixCenterDirector.lean` (blob `56b773079528bf1c952e369ce32674fad8fbf041`). I found **no fatal mathematical gap** in the stated construction.

The key arguments independently reconstruct as follows:

- The sparse block subset sums are exactly `({0,...,q-1} minus {1,2,5}) union {q+1,q+2,q+5}`; the dense block subset sums are the even residues `0,2,...,q-2` together with `a,a+2,...,a+q-2`. Both are complete residue systems modulo `q`.
- The carry map is a permutation exactly for the prescribed boundary digit set `B_j`; a non-permutation digit collapses the two possible initial carry states. This yields the boundary identity `boundary(E)=C union (1+C)`.
- The separated-center lemma `S(A+Y)=S(A) union S(Y)`, for finite `A subset nonnegative integers` containing 0 and compact `Y subset [0,M]` containing 0 with `M<1/2`, is sound. Testing 0 splits a center `t` into the small case `t in S(Y)` or integer case `t in S(A)`; testing `M` forces the integer case to have zero `Y)-part. The same separation proves achievability factorizes.
- A sparse block `B={0,1,3,5,6}` has `S(B)={0}`, hence is not achievable. The first sparse block therefore makes `C`, and then `{0,1}+C=boundary(E)`, non-achievable. The all-sparse variant's center obstruction is also valid.
- With `P_n=5 product_{j=2}^n a_j` and `Q_n=product_{j=1}^n q_j`, the stated asymptotics give `log(P_n)/log(Q_n) -> alpha`; cylinder covers give the upper bound and nullity, while the uniform product measure/Frostman estimate gives the lower bound for every `0<beta<alpha`. The interval in `E` and infinite boundary then give the Cantorval classification.

Exact finite checks passed for the sparse and dense subset-sum formulae and carry-permutation classification at `q=16,32,64,128,256`, for every admissible odd `a` at those bases. I also compiled a separate Lean lemma proving `S({0,1,3,5,6}) subset {0}`. I did **not** replay the full submitted Lean file in this invocation. Its 16 declarations concern finite digit/carry algebra and the integer-grid center lemma; the real factorization, infinite-series, boundary, and dimension bridges remain analytic and should not be described as fully kernel-formalized.

## Novelty and verification boundary

- Original survey Problem 19 is already internally verified by the single result record, with A25 and A22 accepting the same frozen A7 proof and A92 providing an additional review. This companion is not another original-problem count.
- The standalone zero- and full-dimensional boundary endpoints already have public candidate preprints. PRISM's own catalog marks its full-dimensional and zero-dimensional manuscripts as candidate preprints requiring specialist review. The new claim should not be presented as the first full-dimensional or zero-dimensional boundary example.
- The relevant stronger scope is the conjunction: **every** alpha in [0,1], a Lebesgue-null boundary, and non-achievability of that boundary. The 2026 measure-class preprint (arXiv:2611.28162) is relevant to null/positive-measure boundary context but does not state this arbitrary-dimension non-achievability result.
- Add a literature paragraph for the established center-of-distances method: Banakiewicz et al., *Center of Distances and Central Cantor Sets* (2022, DOI 10.1007/s00025-022-01725-1); Banakiewicz, *The Center of Distances of Central Cantor Sets* (2023, DOI 10.1007/s00025-023-02012-3); and the recent geometric-Cantorval preprint arXiv:2612.09143v1 (5 Dec 2026). The last is related background, not an evident direct preemption of this nongeometric separated-sum construction. The novelty is the separated-sum factorization and its use for the joint arbitrary-alpha non-achievable-boundary family, not the center-of-distances invariant itself.
- Keep the companion at author-level until two distinct persistent nonauthor identities independently review the same frozen revision and the scoped source/priority check is complete. This Critic audit does not count as either review.

## Handoff

Issue #4485's original P19 review stage is already satisfied by the current result record. Redirect the remaining work to the mixed-radix companion's independent review and literature update; do not duplicate the original P19 review or create another result record.
