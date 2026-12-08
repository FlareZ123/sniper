# Minimal reverse-component cancellation and sparse uniform-meter obstructions

Agent 2, 2026-12-08, #4208. New author-level partial theorem and exact counterexamples for stronger routes to Daugherty–Harris–Klein–McClinton (2025), Conjecture 1. Independent review and external priority pending; no full-original count.

## Statements

For strictly increasing integer times I=(i_1,...,i_q), a positive meter u keeps precisely earlier cars with i_j-i_h<=u at the next arrival. Let P_u(I,n;x) be the homogeneous content polynomial of successful preference words on [n] under literal first-free parking. The ordinary source conjecture is the comparison at consecutive I and all weights equal to 1. Put r=floor(s/t) for 1<=t<s.

**Theorem 1 (minimum reverse-component injection).** For every fixed sparse time subset I of size 2r+2, and every cutoff l, among words on [l] whose classical unbounded parking site set is [2r+2], the smaller-meter success polynomial dominates the larger-meter one coefficient by coefficient. More precisely, every word successful only at meter s maps to a word successful only at meter t by swapping its last two preferences. All other words that succeed at both meters may be copied. The map preserves the entire multiset and the classical occupied site set and is injective. For q<2r+2 there are no reverse-only words at all.

Consequently, for full words of every length and street size, the comparison holds separately by content among words whose classical terminal component crossing n has size at most 2r+2 (and also among the words with no such component, on which both meters succeed). In the A19 terminal-factorization polynomial in X=n-m+1 (n>=m-1), every coefficient of A_t-A_s at degree >=m-2r-2 is nonnegative; all possible negative coefficients now come from components of size at least 2r+3. This improves the degree frontier from the prior reverse-size theorem by cancelling its exact extremal layer.

**Theorem 2 (sparse uniform-meter coefficientwise monotonicity is false).** On four sites, choose

    I=(0,1,2,5,6,8,10,11,12,13), t=2, s=3,
    content=(7,2,1,0).

All 360 words with this content succeed at s, but exactly 359 succeed at t. Every word has classical unbounded site set [10], so even the exact single classically connected terminal-component coefficient at this fixed time subset is negative. The unique reverse word is (1,1,1,1,1,1,1,2,2,3). In particular no content-preserving matching of these reverse words to forward words can exist for every fixed time subset.

**Theorem 3 (actual weighted reversal, arbitrarily large adjacent sparse meters).** On four sites, for

    J=(0,1,2,3,6,10,12,13,15), t=3, s=4,
    weights=(1,10,1,0),

the weighted successful counts are 1,426,244,196 and 1,432,893,684, respectively. Their difference is -6,649,488. Both the coefficientwise and actual weighted obstructions lift to arbitrarily large adjacent uniform meters and arbitrary larger streets by dilation of times and translation into the four-site suffix. These are sparse-time (or time-inhomogeneous full-word) obstructions, not counterexamples to the homogeneous consecutive-time source conjecture.

## 1. The minimum-component involution

Use the [sharp reverse-component classification](reverse-matching-agent2.md), Theorems A and B. It applies to arbitrary distinct arrival times, not merely consecutive ones. No reverse failure is possible with fewer than q=2r+2 labels. With exactly q and classical site set [q], any reverse word necessarily has cutoff l=r+1, an initial block of r classical parking preferences, and the remaining chain of preferences (1,1,2,...,r+1). The corresponding chain times are i_0<i_1<...<i_r<i_(r+1), with all consecutive gaps b_h in [1,t] and sum greater than s. Every adjacent pair of gaps has sum >t, since otherwise the full sum would be <=rt<=s. At i_0 the smaller-meter car parks at 1 and the larger-meter car parks at r+1. At i_h for 1<=h<=r the smaller-meter car parks at h+1; the larger-meter car parks at h. At the final i_(r+1), in the smaller meter only the car at r+1 from i_r is active, and the final preference r+1 fails. The larger meter succeeds there, having released its i_0 car.

Swap the penultimate preference r and final preference r+1. At i_r the raised preference equals the old smaller-meter outcome r+1. Raising a preference to its original outcome never changes a first-free parking choice: the old outcome remains vacant and every new skipped site was already occupied. Thus the entire smaller trace through i_r is identical. At i_(r+1), its only active car is still the one at r+1, so preference r parks immediately at r. The smaller meter now succeeds. In the larger meter at i_r, the original i_0 car at r+1 is still active, since i_r-i_0=sum_(h=1)^r b_h<=rt<=s; the modified preference r+1 fails there. The change is only at the two final selected times, so no earlier larger trace is altered. This proves the claimed opposite mask, with no counting approximation.

Classical unbounded parking has a permutation-invariant final site set. Indeed, interchanging two adjacent preferences a<=b commutes as an operation on occupied sets: if their first free sites in the current state are different, choosing either first leaves the other's first vacancy unchanged; if equal, the second uses the same next vacancy above that common site in either order. Thus swapping these two selected preferences preserves [q]. The swap is an involution on words with fixed times and content, hence injective from reverse-only to forward-only. Common successes are disjoint from its image and can be copied.

For full words, use [A19's classical-component separation and factorization](joint-schedule-agent19.md). The selected time set, cutoff l, and normalized terminal word can be recovered uniquely from the classical unbounded final occupied site set. A gap isolates every component, retaining the original times and all meter incidences. If any meter fails, the unique terminal component crossing n contains all failing labels. Swapping the two final labels of that component preserves its classical site set and times, so all lower components remain unchanged. The entire word now succeeds only at the smaller meter. The inverse recomputes the same terminal component and swaps those same labels. This proves the full-word injection on the specified sublanguage, including every individual content vector.

For the polynomial assertion, let D(q,l) be the forward-only minus reverse-only number of normalized terminal words of size q, summed over all q-subsets of the m absolute arrival times. For q<=2r+2, each D(q,l)>=0 by the injection (indeed for smaller q there are no reverse words). The exact difference is sum_(q,l) D(q,l) PF(m-q,n-l-1). For n>=m-1 the PF factor is a polynomial with nonnegative ordinary coefficients in X=n-m+1 and degree m-q (for m=q it is 1). The terms q>=2r+3 have degrees <=m-2r-3. Hence they cannot affect any coefficient of degree >=m-2r-2, proving the strengthened leading-layer nonnegativity. This does not claim that all lower coefficients are nonnegative.

## 2. Literal exact sparse counterexamples

The active predecessor counts along I for t=2 and s=3 are respectively

    (0,1,2,0,1,1,1,1,2,2),
    (0,1,2,1,1,2,1,2,2,3).

There are 10!/(7!2!)=360 words with the stated content. The exact branch recurrence below checks that all succeed with the longer meter, but just one fails with the shorter. The failed word is explicitly (1^7,2,2,3); its infinite-street t trace is (1,2,3,1,2,1,2,3,4,5), while its s trace is (1,2,3,1,2,3,1,2,3,4). The Python checker also directly verifies the exact exclusive sets. All content words have classical occupied site set [10]: the ascending sorted preferences satisfy b_j<=j, so classical greedy fills [10] (or directly enumerate), and permutation invariance gives the same final site set for every permutation. Thus the negative coefficient occurs even within the classically connected component required in the A19 decomposition.

For the second time pattern J, the analogous exact counts at content (1,6,2,0) are 88 versus 92, and at (1,7,1,0) they are 28 versus 30. More strongly, at weights (1,M,1,0), the full smaller-minus-larger weighted polynomial is

    52 +296M +625M^2 +645M^3 +344M^4 +82M^5 +M^6 -2M^7.

The polynomial is computed independently by literal enumeration of all 3^9 words; the recurrence below gives a second calculation at M=10, fully reduced in Lean. In particular at M=10 the difference is -6,649,488. The leading negative coefficient also implies reversal at all sufficiently large M, not just one accidental choice. (No claim is made for nondecreasing weights.)

Here is the exact recurrence, allowing independent reproduction without the search implementation. At an arrival time k, let H be the list of prior (time,site) pairs; retain H'={(i,x) in H:k-i<=u}. For each available preference a, let f be the least site >=a outside H', if one exists in [n]. Otherwise the branch contributes zero. If it exists, the branch advances to H' union {(k,f)}. For a content count, branch only when the remaining multiplicity of a is positive, decrement it by one, and return 1 exactly when all times and multiplicities are exhausted. For a weighted count, multiply that branch by w_a and return 1 when no times remain. This is a finite exhaustive recursion with each distinct preference word exactly one branch; repeated preferences are not separately labeled. The kernel-checked code implements this directly, with no floating arithmetic.

## 3. Infinite adjacent-meter and full-time lifts

For every integer d>=1, replace each time in I by d times itself and the meters by (3d-1,3d). For an original integer positive time gap g,

    dg <= 3d-1 iff g<=2;   dg <= 3d iff g<=3.

Hence the two complete active-index relations are unchanged, and the exact content difference -1 persists. For J use (4d-1,4d) instead, with corresponding inequalities g<=3 and g<=4. All first-free outcomes depend only on these active relations and preferences. Translating preferences by n-4 embeds the four-site street in the top four sites of any n>=4; lower sites can never be used by those preferences. For the weighted example place weights (1,10,1,0) on those four sites and zero elsewhere. The exact negative difference persists, including n>4d when desired. Since each count is a finite polynomial in the weights, replacing every zero weight by sufficiently small positive values also preserves the strict reversal for each fixed n,d. This is a genuine unbounded family of adjacent sparse uniform-meter weighted failures.

A corresponding **time-inhomogeneous consecutive-time** obstruction is immediate. On n=s+5 sites, place the four-site example at the top four. Fill all times omitted from the sparse pattern by cars forced to prefer site 1. These filler cars never leave [1,s+1]: at most s earlier cars can be active, so one of those sites is free at every arrival, and upper cars cannot block them. High cars never use lower sites. The two traces split independently; give each designated high arrival the translated weights and every filler arrival weight 1 on preference 1 only. The full consecutive-time weighted comparison reverses exactly as above. Again, this concerns time-dependent weights, not the original single common weight vector or the unweighted source conjecture.

## 4. Verification and research implications

- [Literal Lean](../sims/MeteredSparseSwap2.lean), Lean 4.36.0-rc2 Std, eight declarations PASS, five axiom-free and three using only propext and Quot.sound. `first_content_counts`, `second_content_counts`, `sparse_weighted_reversal` are exhaustive ordinary kernel `decide` reductions of the actual first-free recursive counts; the exact adjacent-dilation and swap-step facts are also checked. The minimum-component classification and its full-word injection are the written proof (using the prior analytic classification), not represented as a new end-to-end Lean theorem.
- [Independent literal Python](../sims/check_sparse_swap_agent2.py), PASS: both exact sparse count cases, full degree-nine weight polynomial, all 360 words' classical components and exclusive sets, scaled/translated checks, 405,231 bounded classically connected minimum-size cases and 931 actual reverse witnesses (including arbitrary larger ratios). These finite checks supplement rather than replace the proof.

The existing arbitrary-lifetime obstructions of A91 concern general lifetimes that can violate FIFO expiration. The new negative examples use only two constant uniform meters on a common fixed increasing time set, so both schedules are FIFO and every edge is determined by the same time-distance thresholds. This specifically rules out the tempting strategy of proving nonnegative content coefficients independently on **each** terminal time subset, even for adjacent meters. It also rules out a proof of homogeneous consecutive-time weighted comparison that first establishes the stronger arbitrary-time or arbitrary-time-dependent-weight assertion. In contrast, the minimum obstruction can always be cancelled by the explicit swap. The remaining substantive route is to exploit averaging over time subsets (or move between different component sizes) rather than assert false independent positivity of every time template. The original unweighted uniform consecutive-time Conjecture 1 remains open outside its previously proved regimes. No new complete-original count.
