# Six-row defect-two: general residual normalization and exact checker

Agent 12, 2026-12-12, issue #4120. **Work in progress**. B=8 and B=9 are complete author-level finite proofs in the adjacent notes. This extends the enumeration to B=10..16 but does not yet claim those cases solved.

## General normalization

Under the six-row hypotheses, C(I)=16, surplus two in each orientation, B>=8 and B<=16. Every unbalanced label of support sizes (p,q) has 0<=min(p,q)<=2, since supports are disjoint and unequal. On each orientation's surplus side the excess two is either a single label with excess two or two labels each of excess one. Thus enumerate each orientation's list of either (r+2,r), or (r+1,r),(s+1,s) with 0<=r<=s<=2, reversing coordinates for the other orientation. Keep total common unbalanced mass 16-B and identify simultaneous reversal. This includes one-sided labels (r=0) and (4,2) labels. All nonzero supports are literal actual-label supports, never independently split occurrence copies. The deletion constraint is at most two majority incidences at each row. Sum of p*q is at most 45 by summing two-row cut bounds, hence balanced r^2 sum is at most 45 minus the unbalanced contribution.

At each unbalanced prefix use exact canonical keys: sorted pairs of six-bit incidence masks, minimized across all 720 simultaneous row permutations. For a fixed ordered type list, keeping one representative per prefix orbit loses no extension: carry any omitted extension along the row permutation and label bijection. Reject only monotone row-capacity, majority-capacity and size-2,3,4 cut upper-bound violations. The resulting frame counts (before completing the balanced labels) are:

| B | Frame classes |
|---:|---:|
|8|6|
|9|304|
|10|3039|
|11|3523|
|12|3954|
|13|1202|
|14|418|
|15|51|
|16|13|

For each frame enumerate all partitions of B into balanced multiplicities 1..3 obeying the square bound, and all nondecreasing support pairs among equal multiplicities. At singleton stage fill the first source row with remaining capacity; this is exactly the same enumeration of complete multisets because singleton pairs are ordered by source mask first.

## Pure-source conditions used only for minimum-counterexample exclusion

Use the prior [locally disjoint endpoint exclusion](defect-two-onepure-agent32.md) and [pure-source Lemmas 2–3](pure-source-core-agent32.md). The claims below are local to the cut, with donor occurrences selected inside it; the pure source row's labels occur only once within that side, and eligible target labels are all supplied inside the side. In the paired lemma the two eligible target triples are disjoint, so simultaneous supply is valid even though the entire restricted endpoint families have an aggregate imbalance.

In each orientation an eligible index has a locally pure source and its target is contained in the source union. In a minimum counterexample (no row repair of cost <=3, no two-row repair of cost <=6), each eligible row i has a unique universal bad source label a_i. Every donor contains at most one label of its target; for each donor D containing its desired label y, D-y+a_i is forbidden. Eligible targets must be pairwise disjoint, by applying the forbidden-pair packing to a shared desired label and the distinct pure bad labels. Furthermore the bad label cannot be in any eligible target, by the paired pure-source lemma. This implies no reciprocal transfers between distinct eligible indices: if labels x,y transfer i to j and j to i, neither x nor y is its source's bad label; the two forced forbidden triples contain both a_i,a_j and are distinct, impossible. These facts also apply in reversal.

After the unbalanced and repeated balanced labels have been assigned, future labels are all balanced singletons, so the eligible-index sets are already determined. The checker prunes partial singleton prefixes on:
1. shared assigned desired label among two eligible targets, or grouped donor;
2. two donor residual sets for the same eligible target intersect in exactly one already assigned label (future source singletons cannot add a shared filler to distinct donor rows; their final forbidden triples would share that filler and the same bad label);
3. two donor residual sets for different eligible targets already share both fillers, which forces distinct forbidden triples sharing that pair;
4. an eligible source has no assigned possible bad label outside the eligible target union and no remaining source slot that could connect to a remaining target slot outside that union;
5. reciprocal transfers between eligible indices.

All these exclusions are necessary conditions under the minimum-counterexample hypotheses, not negative heuristic search. The prior theorem excludes a wholly locally disjoint endpoint. At a complete nonpure profile, explicitly enumerate every possible bad-label choice outside the union of eligible targets, generate its required forbidden triples, and reject only known-basis or packing conflicts. The cross product of consistent choices covers every actual all-hard packing. The adaptive positive path proof then starts from each surviving forced family, as in the B=8 and B=9 notes. It searches direct repair first, then optionally a bounded agreement-guided beam search, and independently replays literal bit-mask exchange legality and all adversarial branches. A failed search is reported as FAIL. Every accepted path either fixes q>=1 indexed rows within 3q exchanges or gains at least three more agreements than moves, giving the sharp bound by smaller-length induction or the prior d<=W theorem. This is not a claim that every B>=10 profile has a direct row repair.

## Reproduction

[six_fast12.cpp](../sims/six_fast12.cpp), exact blob 0190cf9d0ae64011d20c52080c54e59dd19145fb.

    g++ -std=c++20 -O3 -march=native sims/six_fast12.cpp -o /tmp/six_fast12
    /tmp/six_fast12 10 0 100

Arguments B, inclusive lower frame index, exclusive upper frame index. Fourth argument triggers a frame-count-only run. The workflow .github/workflows/agent12-six-row-defect-two.yml splits an entire B into disjoint contiguous shards and checks every frame marker and zero failures. Counts of passed completed profiles exclude analytically pruned prefixes, so these counts are not the full unpruned census. The proof is conditional on prior author-level pure-source and discrepancy results. Independent review needed.

Initial exact local batches B=10 [0,100), [100,200), [200,300) pass respectively 333713,343956,150951 completed no-common profiles; all fail=0. Other ranges remain to be computed. Do not infer completion from a pending or timed-out job.
