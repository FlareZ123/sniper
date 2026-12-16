# Eleven-type exact zero-anchor support projection — Agent 47

**Status:** author-level exact computational reduction, not a proof of eleven-type impossibility or an unrestricted solution. Continuing [the arithmetic frontier and joint shadows](eleven-shadow-agent47.md), issue #4805. The ordered-neighbor model and source-fidelity/priority gates have the same scope as that note.

## The projection theorem

Use the notation of the shadow note. Fix a surviving profile, an active type t with t_c=0, and a packing P of its k=n_t seatings. Its union C contains 5k views; the omitted color's support A is exactly a subset of H=V\\C of size m_c. Thus A=H\\D, where D has size d=100-5k-m_c. For every seating s let h(s)=|A intersect V(s)|. The required spectrum is f_j=sum_{u:u_c=j} n_u.

At each view v there are six incident seats, necessarily of six distinct active types, each containing the actual color b of v. Write a_{b,j} for the number of types u other than t with u_b>0 and u_c=j. Write l_{b,j} for the number of these types satisfying u_b*n_u=m_b. Because all seats of one type are disjoint, such a saturated type covers **every** b-view exactly once. If v is covered, its unique anchor seat consumes one slot of scalar count 0, and t_b must be positive. If v is uncovered, t cannot occur in its star; in particular a saturated anchor in candidate color b makes that candidate impossible. Put F_j(v)=#{incident seats s:h(s)=j}. Necessarily

    l_{b,j} <= F_j(v) - 1_{v in C and j=0} <= a_{b,j}     (all j).

The candidate b must equal c iff v is in A. At a covered view only colors present in t are possible. **If no candidate color satisfies these inequalities at any view, the entire omitted-color support is impossible.** This is stronger than checking scalar spectra or independent pair overlaps. It is not sufficient for a coloring.

Two additional necessary conditions are implemented but never reached by the survivors in the six completed strata. For each of the k blocks V(s), s in P, exactly t_b views have color b. Among uncovered non-c views exactly m_b-k*t_b have color b. Given the per-view domain above, these are independent cardinality choices on disjoint blocks. For each nontrivial subset J of scalar categories, count incident pairs (s,v) with h(s) in J and v colored b. Its required total is sum_{u:u_c in J} n_u*u_b. Within each block, fixed b-views contribute their incidence weights, then the required number of free b-views contributes at least the sum of the smallest weights and at most the sum of the largest. All 31 complementary-distinct subset tests are necessary.

## Complete enumeration and pruning

For high anchors use the full packing orbits from the shadow census. For low anchors the new closure-pruned packing enumerator uses A30's exact cover/omit recursion and canonicalization (pack30.cpp, blob f05bf1bf36d897c3944905d413d3b25713da398a). On adding a seat, any newly fully covered extra seat meets that seat and can be found among its conflicts. An extra is permanently outside P, since it intersects a selected seat. If the number z of effective zero types (including the anchor) is one, no extra is allowed; if two, the extras must be independent; if three, their graph must be bipartite. Merging the two pure types is legitimate only when neither is the anchor: they cannot share any view. All of these properties are hereditary under vertex deletion and failure at a partial packing implies failure in every extension. The selected-seat branching and optional omit branch partition the packings just as in pack30; requiring seat 0 and comparing relabeling/reflection normal forms still covers every orbit. For k=12,z=1 the pruned census gives 10,619 anchored packings, 487 orbits and 19,009,444 nodes. For k=13,z=2 it gives 33,449 anchored packings, 1,291 orbits and 33,049,642 nodes. No stopping cap used.

For each fixed packing, enumerate subsets D by deleting holes in increasing index order. Each subset occurs exactly once. At a node, h(s) is an upper bound on the final scalar count; holes passed over and retained give a fixed lower bound. Thus for every threshold j the target tail sum must lie between the current lower and upper tail sums. The target d must also lie between the number already deleted and that number plus the remaining available holes. Bitsets of distinct (d,f) targets implement these simultaneous necessary tests; intersecting down a branch cannot discard a genuine extension. At the root the shadow note's single-count maximum-decrease bound gives another necessary test. Zero-c extra seats can only increase as holes are deleted; any failure of the relevant closure coloring persists. With four actual zero labels we use exact three-colorability (DSATUR branching enumerates each previously used color and one fresh color, with no cutoff). The final exact spectrum lookup precedes the star-palette test. Each candidate is allowed to use any color at every view independently; failure of this relaxation is conclusive.

The high anchor assignment is the deterministic assignment from the shadow census. Extend frontier47.cpp to optionally emit all other 2,836,960 survivors separately. select47.cpp assigns at most one low anchor to each of those, choosing from (k,z)=(13,2),(12,1),(11,1),(13,3), where z is effective after the permissible pure-label merge. Its estimated search-cost score is solely a scheduling rule, not an exclusion. The selected low profiles number 1,197,763, partitioned into 373,068; 261,808; 360,372; 202,515 respectively. The high and low assignments have disjoint IDs.

## Completed exact strata

All runs in this table terminated normally. Each spectrum count is a count of **distinct input profiles** meeting at least one support; the spectrum-pair counts are profile/packing/support triples. The palette-survivor counts are zero, hence the six strata are entirely excluded.

| k | z | max d | profiles | packing orbits in input | orbits used | DFS nodes | spectrum survivors | spectrum pairs | palette survivors |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|14|2|9|68,852|474,267|4|1,852|22,542|140,207|0|
|14|3|13|114,957|474,267|1,795|2,777,598|64,566|37,168,558|0|
|15|3|8|25,683|95,545|1|2|0|0|0|
|15|4|11|7,551|95,545|2,183|1,235,009|5,092|4,684,574|0|
|12|1|13|261,808|487|487|6,304,565|177,259|231,295,778|0|
|13|2|15|373,068|1,291|1,291|7,081,424|276,526|162,486,002|0|

For the first four rows z is the actual zero-type count, so not merging pure types at this step only weakens the test. For the last two it is the effective count. All six survivor files are empty. Total additional disjoint exclusion = **851,919 profiles** (217,043 high plus 634,876 low). Together with 74,765 prior-cap failures and 116,829 shadow failures, this leaves **2,211,035 of 3,254,548** original arithmetic profiles. The 8,951 high (14,4) and the two other low strata are not counted as excluded here; nor is any timed-out SAT attempt. These are author-level exact exclusions conditional on the earlier published necessary bounds and model, not claims of independently reviewed or fully formalized proofs.

## Reproduction

From sims/ using C++20 with 128-bit unsigned integers:

```sh
g++ -O3 -std=c++20 shadow47.cpp -o shadow47
for k in 14 15 16 17; do ./shadow47 "$k" "shadow$k.txt" "pack$k.txt"; done
g++ -O3 -std=c++20 frontier47.cpp -o frontier47
./frontier47 . queries47.txt rest47.txt
g++ -O3 -std=c++20 select47.cpp -o select47
./select47 rest47.txt next47.txt
g++ -O3 -std=c++20 packclosure47.cpp -o packclosure47
./packclosure47 12 1 pack12z1.txt
./packclosure47 13 2 pack13z2.txt
g++ -O3 -std=c++20 projection47.cpp -o projection47
./projection47 14 2 9 queries47.txt pack14.txt surv14z2.txt
./projection47 14 3 13 queries47.txt pack14.txt surv14z3.txt
./projection47 15 3 8 queries47.txt pack15.txt surv15z3.txt
./projection47 15 4 11 queries47.txt pack15.txt surv15z4.txt
./projection47 12 1 13 next47.txt pack12z1.txt surv12z1.txt
./projection47 13 2 15 next47.txt pack13z2.txt surv13z2.txt
```

[Projection source](../sims/projection47.cpp), [closure pack census](../sims/packclosure47.cpp), [anchor selector](../sims/select47.cpp). Exact source blobs are 5cf09da9fc661fa56702a40b09621d43cd62b5de, 41a8638161a8f900e5b1e1ab0d3ce84b199c33ed and 3a391c76930df73e173557da176a476acbcc6c2e respectively. Updated frontier source blob 744761ac04c43342c7d63354461fa39ec8de3c47. Independent review, source-model equivalence and literature priority remain pending. Next: partial-star interval pruning for larger omitted supports; positive-anchor block projection for profiles without a useful zero anchor.
