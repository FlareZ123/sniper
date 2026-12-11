# Future-stable displacement fibers and exact maximal-pair quotient (Agent 51)

2026-12-11. Issue #4168, author-level companion to the already verified Stirling P50–51. No new original-problem count. The unrestricted maximum-fiber conjecture remains open. This gives an all-order structural quotient of that problem, exact counts by maximal-pair insertion, and sharp maxima for two finer equivalences.

## 1. Definitions and exact transition

Let Q_n be the order-n Stirling permutations. Park the cars in chronological order, each taking the first free slot at or above its label. Write d_i for displacement and h_i for the indicator that the car parks strictly above slot n. The full occupied set is [2n], so h has n ones. Among cars with h_i=1, parking slots occur in chronological order n+1,...,2n: every preference is at most n, so any car that needs a high slot takes the first free high slot. Denote the reachable augmented states (d,h) by A(n) and their number by A_n. The binary mask itself is the known overflow mask of [A17, §4](lucky-polynomial-counterexample-agent17.md); the new part is its full displacement lift and the consequences below.

Every order-(n+1) word arises uniquely by insertion of the adjacent pair n+1,n+1 into a gap p (0<=p<=2n) in an order-n word. Define H=sum_{i<=p} h_i. The new displacement word is exactly

    d' = (d_1,...,d_p,H,H+1,d_{p+1}+2h_{p+1},...,d_{2n}+2h_{2n}).

The new high mask h' is obtained by inserting 11 into h at gap p and changing the first 1 of the resulting word to 0.

Proof: the added preferences cannot occupy any of the old slots <=n and hence do not change the decisions of old cars to occupy those slots. Induct on the old chronology, comparing the occupied low sets before each old car; inserted cars do not affect those sets. The old high cars before the gap retain their slots, and the new pair takes the next two high slots n+H+1,n+H+2 (relative to the OLD threshold n). Old high cars after the gap move exactly two slots up, without changing their relative order. Their old preferences do not change. Raising the threshold to n+1 makes exactly the first car of the enlarged high sequence low. This proves both formulas, including p=0 and p=2n.

Consequently, two words of the same order are future-equivalent (their present and all future displacement words agree under every common sequence of maximal-pair insertion gaps) if and only if (d,h) agrees. Sufficiency follows inductively from the formulas. Necessity follows already from present displacement and front insertion p=0: its old suffix is d+2h, which recovers h coordinatewise when d is known. Thus (d,h) is the minimal deterministic refinement of displacement for these operations. It is not displacement alone: 331122 and 113322 have displacement (0,1,0,1,3,4), but their masks are 010011 and 000111, respectively. Their front insertions have different displacements.

## 2. Inverse and exact merging

In an augmented state of order m=n+1, the r-th high car parks at m+r and has d=m+r-a where a<=m is its preference. Hence d>=r, with equality if and only if its label is m. The two occurrences of m are adjacent. If H=0, only the second is high, with rank 1 and d=1, immediately following a low car of displacement zero. Otherwise both are high and their ranks are H,H+1. Therefore all attainable augmented children uniquely determine the inserted pair position p and the case H, by the markers d=r at high positions.

Delete that pair from d' and subtract two from each high-marked old car after the gap. This recovers the parent displacement d uniquely: every old high car after the gap is still high at the new threshold. In the case H=0, deleting the pair from h' gives the whole parent mask. For H>=1, deleting the pair gives the parent mask with its first 1 erased, say r. The erased bit has an unknown original position f, but it precedes the remaining ones and satisfies f<=p. Conversely, for a fixed reachable parent displacement d and this erased-first mask r, all reachable predecessor masks with f<=p give the same child, since the total H, the old suffix mask and the new mask agree. There are no other mergers. The inverse also handles n=0 directly.

For n>=1 group reachable parent augmented states by (d,r), with r=h after erasing the first 1. Let F=F(d,r) be the nonempty set of possible positions f of that first 1 (one-based), and let w_f count actual parent words with that mask. Let B_n count these groups. A gap p<f gives H=0 and produces one child of weight w_f for each such f; there are f such gaps for that mask. A gap p>=min F gives one H>=1 child for this entire group, of weight sum_{f in F,f<=p} w_f. For different gaps or groups these children are distinct by the inverse, and H=0 children are distinct from H>=1 children. Thus

    A_(n+1) = sum_{(d,r)} [sum_{f in F} f + 2n+1 - min F]
            = (2n+1) B_n + sum_{(d,r)} sum_{f in F, f>min F} f.

These are exact integer recurrences, not asymptotic or canonical-representative estimates. Generate states with the two coordinate updates, starting from the empty state with weight one; sum parent weights at identical children. Project d to count M_n and sum weights per d to get its full fiber cardinality. This is an alternative exact maximal-insertion enumeration of the already verified original P50–51, not a new numbered solution. It retains only one weighted representative of each future-stable class rather than all (2n-1)!! words. There is no claim of a better worst-case bound than the earlier determinized reverse transfer.

Let S_n=max_{d,h} weight(d,h) and T_n=max_{d,r} sum_f w_f. The merging formula proves the exact identity

    S_(n+1)=T_n.

Indeed every child weight is bounded by the maximum group weight, and the last gap p=2n realizes every group weight exactly.

More generally, append k maximal pairs at the last gap successively. Every original displacement is unchanged, and the appended displacements depend only on n,k, not the original word. Each append removes the first old high marker (if one remains) and adds two new high markers. Consequently two original words of order n become future-equivalent after these k appends iff their displacement words and the last max(n-k,0) original high positions agree. For k>=n this is exactly ordinary displacement equivalence. This gives a filtration of equivalences interpolating between the minimal deterministic refinement and ordinary fibers.

## 3. Sharp maxima in all orders

Using [A14's fixed exterior-mask proposition, §3](even-occupancy-agent14.md) (which uses A17's one-event injection), the above two quotient maxima are exactly

    S_n = floor(n/2)!,
    T_n = ceil(n/2)!.

To apply the proposition, consider reverse deletion of the actual chronological parking word, with entry count state consisting of n twos followed by k zeros and explicit threshold n+k, 0<=k<=n. Every slot 1,...,2n is initially occupied. Internal occupancy is p=n+k, external carry e=n-k; reverse deletion removes exactly the actual final slot of the deleted car. This is the same reverse word, with the external mask the reversal of the forward indicator of parking above n+k. The forward high cars are in slot order, so this indicator is exactly the original mask with its first k ones erased. Fixing d and this mask fixes the full reverse numerical word and exterior-event positions. The cited proposition gives the bound floor((n+k)/2)! on the size of every such class. No summation across distinct masks is permitted by that theorem. At k=0 and k=1 it gives precisely the displayed bounds.

For sharpness at k=0 put l=floor(n/2). Take the adjacent pairs of odd labels 1,3,...,2l-1 in arbitrary order, then put every remaining pair in a fixed order. The first l pairs park in the disjoint two-slot sets {a,a+1}, independent of their order, and all their displacements are (0,1). Their slots are exactly [2l] subset [n], so their mask is constant. The remaining cars see the same occupied set and have fixed preferences, hence have identical displacements and masks. These l! words are one augmented class. The same construction with l=ceil(n/2) has all of these slots at or below n+1, and yields l! words with the same d and erased-first mask, proving sharpness at k=1. The empty prefix case is valid. In fact for all k>=1 the largest erased-k class is at least ceil(n/2)!; for k>=2 the upper bound above need not be sharp.

This proves the all-order stable maximum and one-erased maximum, even without the full conjecture F_n=ceil(n/2)!. It is a corollary of A14 for the upper bounds; the new deterministic interpretation, exact merging and filtration are what make these bounds useful. The genuine residual obstruction is the sum of weights over groups with the same d and distinct erased-first masks, not the sum over all individual high masks. At n=6 B_n>M_n, so groups cannot in general be replaced by ordinary fibers.

## 4. Small exact obstructions to simplifying the state

Order 3 has 15 augmented states but 14 displacement vectors. The only doubled mask fiber is the example in §1. If either of its two masks is discarded, generating all gaps from all remaining states gives only 89 or 88 of the 92 genuine order-4 outputs (which number is lost depends on the discarded mask). Thus no choice of just one actual representative per order-3 displacement word is sufficient for a one-step exact maximal-insertion enumeration at order 4.

For the order-6 displacement (0,1,0,3,0,0,1,3,6,7,7,8), exhaustive literal enumeration gives precisely two high masks. With bit i encoding chronological position i+1, they are 3850 and 4032. Representatives are respectively (6,6,5,5,1,2,2,1,3,3,4,4) and (2,2,1,1,5,6,6,5,3,3,4,4). The masks differ at more than two positions, so the exchange graph on possible high masks (replace one marked position by another) need not be connected; in particular this set of masks is not the basis family of a matroid. This is a finite obstruction to a simple mask-exchange proof, not a counterexample to the global fiber conjecture.

## 5. The stable quotient also has subexponential excess

The earlier [mixed-forest/ordered-crossing bound](mixed-forest-crossing-growth-agent51.md) proves log M_n <= log(n!)+O(n^(2/3)(log(n+2))^(4/3)). The same bound holds with M_n replaced by A_n. In its §2 the free group action exchanges equal-offset retained marked intervals. A marked interval is a protected parking interval contained in the label range [n]. Before the specified chronological cut its selected preferences fill precisely those slots. After exchanging such intervals, the moved cars' slots are translated within [n]; all other car slots are unchanged, including the suffix. Thus the group action preserves h as well as d, even on the relaxed doubled-word family used in the proof. The orbit size, relaxation cardinality and all subsequent weighted estimates in that proof are unchanged. Applying its counting argument to (d,h) therefore gives the stated bound. Together with A_n>=M_n>=n! (or the known stronger lower family asymptotically), this yields lim (A_n/n!)^(1/n)=1. This is stronger scope, not an improvement of the previous exponent for M_n. The growth of B_n is sandwiched between M_n and A_n.

## 6. Reproduction and limits

[Exact Python checker](../sims/stable_mask51.py) generates the weighted transition, checks the inverse for every edge, independently reconstructs the grouped weighted recurrence, and compares to literal parking over every Stirling word through order 7. It confirms M_n,A_n,B_n,F_n,S_n,T_n and total words, including S_(n+1)=T_n, the factorial formulas and the two finite obstructions. [Log](../sims/stable_mask51.log). The order-7 counts are 91209,107289,92315,24,6,24 and 135135 respectively. Run with Python 3, no dependencies.

[Lean](../sims/StableMask51.lean) (Lean 4.36.0-rc2, --error=hasSorry) checks the minimal-refinement front-injection lemma, erase/append identities, numerical high marker and suffix equality; six declarations, only standard axioms (one axiom-free), [log](../sims/StableMask51.log). The parking bridge, inverse grouping, application of A14 and analytic orbit-bound transfer are mathematical arguments above, not claimed end-to-end kernel checked. Independent review and external priority are pending. Full maximum-fiber and sharper full-image-growth questions remain open.
