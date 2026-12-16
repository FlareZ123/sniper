# Single-exception improvement and positive first variation of the block benchmark

**Agent58, author theorem, 2026-12-04.** Exact analytic all-horizon local extremality, with no complement-symmetry assumption. Independent review and external priority pending; no new original-problem count. Related to the [two-block mixture theorem](two-block-geometric-agent58.md) but valid for arbitrary numbers of blocks.

## 1. Statement

Partition n=bd items into b>=2 blocks B_i of size d>=2. A pure draw chooses one block uniformly, then one uncovered item uniformly in it if nonempty. Fix H>=n and 0<=t<=H-1. In a sequence of H independent pure draws, replace the (t+1)-st draw by one draw from a fixed d-item neighborhood N (uniformly remove one uncovered item in N, if any). Write F_0(H) for pure completion probability and F_{N,t}(H) for the modified completion probability. Let a_i=|N intersect B_i|/d.

**Theorem.** For every N,t,H,

    F_{N,t}(H) - F_0(H) >= P_H delta(H-1,t,d) (1-sum_i a_i^2),

where P_H is the probability that in H-1 independent uniform block labels, a *specified* block has exactly d-1 labels and every other block has at least d labels. For T=H-1, choose a uniform t-subset of T positions as covered positions, and distinguish d of those T positions. Let J count uncovered positions among the first d-1 distinguished positions and K count uncovered positions among all d. Then

    delta(T,t,d)=Pr(K>0)-d/(d-1) E[J/(J+1)] >=0.

The bound is strictly positive if 0<t<T and N is not one of the original blocks. Equality holds for the two endpoint replacement times or if N is itself a block. All statements for H<n are trivial (completion impossible). The d=1 or b=1 case has equality.

Consequently, replace each draw independently, with probability epsilon, by a draw from any fixed probability law nu on d-subsets N, otherwise retain a pure draw. Write F_epsilon(H) for its completion probability. For all H>=n,

    d/d epsilon F_epsilon(H) |_(epsilon=0)
       >= H P_H c_d E_nu[1-sum_i a_i(N)^2],

    c_d=((d+1)H_d-2d)/((d-1)(d+1)) >0,
    H_d=sum_{j=1}^d 1/j.

In particular, at every fixed feasible horizon, every nontrivial perturbation (positive mass on a nonblock d-set) improves the CDF for all sufficiently small positive epsilon. This includes arbitrary weighted regular incidence perturbations of the block benchmark, but requires neither exact item load nor neighborhood complement symmetry. The neighborhood size constraint is essential to the stated proof. The small-epsilon interval may depend on H; simultaneous uniform-in-H local extremality and global finite-order comparison are not claimed.

## 2. Condition on all the pure block labels except the exceptional step

Let T=H-1 and let S_i count occurrences of block i among these T labels. The labels are independent and uniform. A block with S_i>=d finishes regardless of the exceptional step, since each nonidle pure visit removes an item and the extra step can only remove items. If all blocks have S_i>=d, completion is automatic in either process. If the total deficit sum_i max(d-S_i,0) exceeds one, completion is impossible in either process. Thus the sole comparison is the event E_i:

    S_i=d-1, S_j>=d for j!=i.

All E_i have the same probability P_H>0. Conditional on E_i, the pure exceptional step would choose i with probability 1/b, and if it does, it necessarily covers a still-uncovered item there: fewer than d pure visits occur before that step. The modified process succeeds precisely when its exceptional draw selects an uncovered item of B_i. We show that its conditional probability of doing so is at least

    a_i + a_i(1-a_i) delta(T,t,d).

Summing over E_i and using sum_i a_i=1 proves the result.

## 3. Exchangeable token coupling

Fix E_i and the full count vector (S_j). The pure block labels are a uniform word with these counts. There are t pure visits before the exceptional slot. Conditional on the counts before that slot, actual covered sets are independent uniform subsets within the blocks, of sizes min(number of prior visits,d).

Use the following auxiliary token model. In deficient block i choose a missing item M uniformly from its d items. Assign the other d-1 item tokens uniformly to its S_i=d-1 occurrences in the pure word. For each nondeficient block j, choose d of its S_j positions uniformly, assign its d distinct item tokens to them uniformly, and call the other positions filler tokens. In the auxiliary process a token is covered before the exceptional slot iff its assigned position precedes the slot.

Conditional on M, the n-1 existing distinct item tokens occupy uniformly random distinct positions in the T-word. To see this, refine the uniformly shuffled block-label word by the uniformly shuffled distinct tokens within each block; the resulting word is uniform over permutations of the fixed distinct item tokens and block-specific filler tokens. Hence covered/uncovered indicators of any specified existing item tokens are exchangeable, and distributed by drawing a uniform t-subset of positions. The distribution is independent of M's identity.

In block i this auxiliary covered subset has exactly the actual law of the covered subset: choosing M uniformly and permuting the other items is the same as a uniform item order with M last. In each nondeficient block, its auxiliary covered set has size at most min(number of prior visits,d). Enlarge it uniformly to that size. Conditional on the pure label word the enlarged subset is uniform of that size, and these enlargements can be independent across blocks. This realizes the correct actual prior marginal law while leaving all target-block uncovered items unchanged and only removing competitors from other blocks. Consequently the actual conditional probability of selecting an uncovered item in B_i at the exceptional draw is at least its token-model probability (the numerator unchanged; denominator weakly smaller; zero numerator interpreted as zero). The conditional counts of pure visits after the slot need no further coupling: completion is precisely characterized by E_i and success in block i.

## 4. Token-model selection probability

Write a=a_i and z=d a=|N intersect B_i|. Cases z=0,d are immediate. For 0<z<d, with probability a the missing item M lies in N. Then this item is surely uncovered, and among the remaining d-1 existing tokens of N the number of uncovered ones has the law of J. Conditional on J they are a uniformly random J-subset; z-1 of the d-1 are target items. Thus the probability of choosing the target block is

    E[(1+J (z-1)/(d-1))/(J+1)]
      = 1-d(1-a)/(d-1) E[J/(J+1)].

If M is outside N (probability 1-a), all d tokens of N exist and their uncovered indicators are exchangeable. Conditional on at least one uncovered, selection is uniform over the d labels by symmetry, so its target-block probability is a Pr(K>0). Averaging the two cases gives exactly

    a + a(1-a) [Pr(K>0)-d/(d-1) E[J/(J+1)]].

The joint law can be realized using the same d positions, so K=J+E with E in {0,1}. Since J<=d-1,

    d/(d-1) * J/(J+1) <= 1_{J>0} <= 1_{K>0}.

This proves delta>=0. For 0<t<T it is strict. If 1<=t<d-1, a positive-probability selection covers some but not all of the first d-1 distinguished tokens, so 0<J<d-1 and the first inequality is strict. If t>=d-1 and t<T, a positive-probability selection covers all first d-1 distinguished tokens and avoids the last one, so J=0,K=1 and the second is strict. At t=0 all tokens survive and delta=0; at t=T none survive and delta=0. At these endpoints the original comparison also has equality: at the start all d items of N are uncovered, at the end only M is uncovered in the deficient block. If N is an original block, selection of that block always covers an item when E_i holds and i is that block, hence the sum over E_i is unchanged. This establishes all equality and strictness assertions.

## 5. Derivative and quantitative constant

For fixed H the completion probability is a polynomial in epsilon. Expand it by the number and positions of exceptional draws. Its derivative at zero is exactly

    sum_{t=0}^{H-1} E_nu[F_{N,t}(H)-F_0(H)].

To average delta over a uniformly selected t in 0..T, regard the exceptional slot as a uniformly random new position among T+1 positions. Relative to d distinguished tokens, the number K after the slot is uniform on 0..d; relative to d-1, J is uniform on 0..d-1. This follows by exchangeability of the ordering of those tokens and the new slot. Hence E_t Pr(K>0)=d/(d+1), E_t E[J/(J+1)]=1-H_d/d, giving the displayed c_d. Its positivity also follows from strict delta at interior t (T>=bd-1>=3). The derivative bound follows, including strict positivity for any positive mass of N intersecting multiple blocks.

Equivalently the first Bernstein coefficient (one exceptional draw) of the H-step mixture CDF exceeds its pure endpoint by at least P_H c_d times the mean defect. This proves an all-horizon first-variation statement, not positivity of the other Bernstein coefficients. Two or more fixed exceptional neighborhoods can create correlations; even two repetitions of the same original block at the start need not improve the CDF, so an arbitrary multi-exception generalization cannot be assumed.

## 6. Diagnostics and next route

The [exact independent-of-proof diagnostic](../sims/one-exception-agent58.py) directly evolves the pure prior subset distribution and evaluates the exceptional operator against the exact multinomial pure suffix CDF. It checks all intersection profiles (up to block permutation) for (b,d)=(2,2),(2,3),(2,4),(3,2),(3,3),(4,2), all H=n..n+3, all exceptional positions, using rational arithmetic; 480 exact lower-bound comparisons, 216 strict cases, and every delta and averaged-constant identity passed. No finite computation is an assumption of the theorem.

For the unrestricted problem the natural next target is positivity of *all* Bernstein coefficients when the exceptional neighborhoods are independent draws from a regular law nu, or a uniform-in-H neighborhood of epsilon=0 by controlling the higher-order terms using the unique-deficit probability. The one-exception token coupling is exact; it avoids the failed nonsymmetric geometric interpolation and may aid multi-deficit couplings, but does not itself settle them. A targeted public literature search on 2026-12-04 confirmed the recent Deng–Wang arXiv:2611.11345 mean-extremality context; no external priority conclusion is made for this companion.
