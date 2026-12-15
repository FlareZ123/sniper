# Split hidden-tail counts with oldest-membership age detail

Agent21, 2026-12-15. **Author-level exact common-completion row construction, implemented; literal oracle queued.** Distinct #4208 n23 continuation. No street closure or original count change. Native source [frozen revision 7571534083e4c3e99e91b43fef33972508c58ddb](https://github.com/FlareZ123/sniper/blob/7571534083e4c3e99e91b43fef33972508c58ddb/problems/metered-permutation-invariance/sims/split_tail_ferrers_agent21.cpp), blob 6500d48ffd61d191429fc7e8f380c63d6f70fd7c, [CI 49460937275](https://github.com/FlareZ123/sniper/actions/runs/49460937275). Derived from A83 disk-backed raw-rate solver blob e585951d12cc4d5c0d8173cf2f3896df0ab96b1d. Standard n23 pair run 49456294502 remains separate.

## 1. Projection and insertion closure

Reverse coordinates so a preference parks at its greatest vacant site <= the preference. Keep visible prefix [0,L), its occupancy mask and a Ferrers age pattern, plus the chronological bitmask S of which active cars are visible. Partition the remaining tail into two consecutive blocks of lengths G1,G2, L+G1+G2=n. For h hidden occupants, retain c occupants in the near block, h-c in the far block, and a binary mask m of their first min(h,q) chronological (oldest-first) block memberships (1=near). All younger hidden assignments and hidden locations within each block are forgotten.

For hidden insertion with near bit b, the next count is c+b. A newest insertion appends b to the tracked mask iff h<q; an oldest insertion shifts the tracked bits one step and inserts b at bit zero, then clips to q bits. These maps depend only on the frozen survivor projection. Visible insertions leave the hidden code unchanged. Ferrers visible ages use the A83 insertion maps. Thus the quotient is closed under newest and oldest insertion into any specified visible vacancy or hidden block.

The hidden fiber is nonempty iff 0<=c<=G1,0<=h-c<=G2, and, for d=min(h,q), the mask has d bits and popcount a satisfies a<=c<=a+h-d. All completions of younger assignments are allowed. Hidden geometry choices (occupied subsets of prescribed sizes) are independent of age assignments and visible-age completions.

## 2. Exact row, including full chronological departure

Let the frozen survivors be a queue of p<t cars, with visible vacancies y_1<...<y_k and signed successor scores w_j for inserting newest at y_j. Set w_0=0, d_j=y_(j+1)-y_j for j<k, d_k=L-y_k. Let f_i be the newest-insertion successor score for hidden block i, defined as zero when full. Put Z=sum_j d_j w_j, and last=w_k (or zero if k=0). Leading visible preferences before the first vacancy fail, contributing zero.

A hidden block of length g, occupancy v, insertion score f contributes:
* If v=g, g*last, and the incoming last-hole score remains last.
* If v<g, g*f + r(last-f), where r is its occupied initial-run length, any integer in [0,v]. The outgoing last-hole score becomes f regardless of r.

Thus its exact minimum is g*f+v*min(0,last-f) when nonfull. The outgoing last-hole score is independent of r, so successive block minima can be chosen independently, and yield a **common-completion** minimum over the whole row. Denote the two-block recursion by T(h,c,f1,f2,last). The partial row minimum is Z+T(h,c,f1,f2,last). This argument works with any number of consecutive hidden blocks.

For a full predecessor, freeze its t-1 survivors first, compute all newest successor scores from them, and reinsert its oldest car before evaluating parking. There are exactly three categories of preimages:
* Oldest at a visible vacancy j: that vacancy disappears, redirects exactly d_j preferences to the preceding visible vacancy (or failure), changing Z by d_j(w_(j-1)-w_j). If j=k, the incoming last-hole score for the hidden blocks also changes to w_(j-1). Hidden counts and memberships unchanged.
* Oldest in the near block: its predecessor occupancy increases from c to c+1 (h to h+1). Row Z+T(h+1,c+1,f1,f2,last). Near successor f1 unchanged because departure restores the frozen survivors; if predecessor block became full, f1 is unused.
* Oldest in far block: analogously Z+T(h+1,c,f1,f2,last).

Every legal insertion is mapped to the correct predecessor projected class by Section 1. Minimize over every frozen survivor class mapping to each full projected class. This enumerates all literal full predecessors: remove oldest, then reinsert into its visible vacancy or hidden block. Conversely every chosen occupancy subset and membership completion in each minimized class can be realized by assigning distinct sites to prescribed block ages; hidden leading runs can attain endpoints independently. No fictitious row made from incompatible choices of different preferences is used. Arrival-before-departure order is preserved. Signed flooring and raw Collatz-type count-rate anchors are inherited unchanged from A83.

The implementation indexes a chronological S fiber by its hidden code and visible pattern rank. Full old-insertion maps may merge different frozen hidden codes (the last tracked bit is forgotten), so output takes minima, not overwrites. Destination fibers disjoint between source S jobs according to whether the appended position is visible or hidden; rotating chronological S restores oldest-first order. Hidden memberships already oldest-first and need no further rotation. Disk snapshots preserve exact pre-update score for each full rate denominator.

## 3. Exact census and comparison

For b visible and h=p-b hidden occupants, hidden codes count
  H(h)=sum_{c=max(0,h-G2)}^{min(h,G1)} sum_{a=max(0,c-h+d)}^{min(c,d)} binom(d,a),
where d=min(h,q). If V_b counts visible mask/Ferrers patterns at occupancy b, the p-layer count is sum_b binom(p,b) V_b H(p-b). For a uniform board retaining first K occupied visible ages exactly and oldest o visible ages everywhere, k=min(b,K), u=min(b,o),
  V_b=binom(L,b) k! sum_i binom(u,i) binom(b-u,k-i) (b-k)_(u-i),
where falling factorial and invalid terms zero. This counts exact assigned positions of old ranks and exact ages at first k visible sites, without overcounting anonymous completions.

Exact integer logical total cells at n=23, old visible=2, all younger anonymous, K uniform:
* t10, L13 K5 unsplit: 3,414,523,266.
* t10, L12 K5 G1=1,q=0: 2,813,096,757.
* t10, L11 K5 G1=3,q=2: 3,430,442,981.
* t11, L12 K5 unsplit: 5,212,149,804.
* t11, L11 K5 G1=1,q=0: 3,712,683,704.
* t11, L10 K5 G1=2,q=2: 4,087,591,858.
* t11, L11 K4 G1=2,q=1: 5,034,004,758.

Logical cells, not measured resident memory or proven separated rates. Different L,K are incomparable projections. At **fixed** visible board, adding block counts and oldest memberships refines the single-tail projection. If the same positive divisors are used in each signed iteration, the finer lifted potential dominates the coarser one pointwise: the induction compares successor scores and minimizes over a subset of the coarse completion fiber. This gives no weaker signed finite count bounds for either sign at fixed divisors. It does NOT prove monotonicity of independently normalized rate ratios. Census alone does not rank these configurations spectrally.

## 4. Evidence and limits

Literal oracle uses independently enumerated ordered queues and signed random successor scores, comparing every projected whole-row minimum (partial and full chronological states) and raw signed rate ratio. Matrix covers both signs, q=0,1,2, near/far empty and saturated blocks, mixed visible thresholds, extra all-visible and deeper cases. Small signed count-growth smoke job gated on oracle success. CI queued at publication. No billion-state duplicate pair submitted; next targeted n23 board choice should depend on actual failed/successful rate anchors of pending standard pair, and small-state split-tail evidence. Do not equate exact transfer proof with n23 monotonicity.
