# Positive-anchor canonical augmentation: 169,701 pure profiles and 849 near-pure profiles excluded

Agent 47, Director issue #4805. Author-level exact finite exclusion in the ordered-neighbor model, not an unrestricted solution. This extends [interval-star projection](eleven-interval-agent47.md), whose residual was 1,850,655. The positive-anchor search closes another **170,546 disjoint profiles**, leaving **1,680,109** at this checkpoint. The full primary-source model check, novelty/priority assessment and independent review remain open.

## Positive anchor theorem

Fix a profile and choose type t with t_c=a, multiplicity k. Write P for its k mutually view-disjoint seats, C for their union of 5k views, A for the color-c support, and d=m_c-ka. Each selected block W_p contains exactly a elements of A; the outside block V\\C contains exactly d. This gives independent quota blocks. In a partially assigned block, let u be the number of unassigned views, r the number still required to be c, and q the number of those unassigned views in a particular seat. The unknown contribution to its count is between max(0,r-u+q) and min(r,q), inclusive. Each bound is attainable within the block. Sum over the disjoint blocks and add fixed contributions. Conditioning a view to be c or not c changes the corresponding (r,u,q), giving exact single-seat intervals under the quota relaxation. An exhausted quota forces all remaining entries in that block.

At any star (six seats incident to a view), all six histogram types must be distinct and contain its actual color b. If the view is covered, exactly one incident seat is of anchor type t; b must occur in t. If uncovered, no incident seat is of type t, and b is impossible if t_b k=m_b. For each scalar category j, the other types with u_b>0 and u_c=j give an upper quota; those satisfying u_b n_u=m_b give a lower quota, since their disjoint seats cover every b-view. Include the anchor at category a if covered. Thus each of four view states (covered/non-c, covered/c, outside/non-c, outside/c) has a computable set of admissible six-count multiset patterns. Match the multiset to the six scalar intervals using the exact interval matching from the preceding note. Intersect the surviving spectrum masks across stars and global tail counts. A mask group may pool profiles sharing a spectrum; this is only a relaxation and cannot eliminate a genuine solution. Conditional empty masks force the other value, and branching on unresolved membership exhausts all choices. At fixed A test the individual profile's actual star palettes, remaining color quotas and 31 subset moments. Any surviving support/profile pair can be passed to complete47.cpp.

## Pure packing enumeration

For a=5 all selected views are c. Partial union C0 already forces lower counts |W_s intersect C0|. An unselected seat entirely contained in C0 is forbidden: it has pure histogram t but intersects a selected t-seat. This obstruction is hereditary. Every covered view's final scalar pattern must dominate its six current lower counts in sorted order. Equivalently all five upper-tail sums must dominate the lower pattern tails. At an uncovered view there are three possibilities: remains non-c; becomes one of the d extra c-views; or is covered by a future anchor seat. For either c possibility the six lower counts increment by one. The extra option requires d>0, the future option requires a disjoint available seat through the view and a remaining packing slot. These are necessary tests, not commitments about the eventual status of a view.

The group G of 120 sage relabelings and reflection preserves incidences. Canonicalize a nonempty packing by the least 120-bit seat mask over transformations taking a selected seat to seat 0. This equals the minimum among all transforms containing seat 0. Define its canonical parent by deleting the largest-index seat from the canonical representative, then canonicalizing the remainder. For each canonical parent, try every disjoint added seat, canonicalize the child, reject duplicate children and those whose canonical parent is not the current node. Every nonempty packing orbit has a unique such parent orbit, and its canonical child's deleted-seat extension transforms to one of the extensions of that parent. Induction therefore covers every orbit. For a hypothetical solution, each partial packing in its canonical-parent chain inherits a transformed feasible completion. The partial-union and star-mask prunes are necessary on such a chain. At depth k use A=C when d=0; otherwise enumerate the extra c-views by positive quota projection.

## Near-pure colored packings

For t=(a,5-a,0) after renaming colors, attach to each selected five-view block its a-element c-subset; all remaining selected views are the second color. Canonicalize (P,A intersect C0) lexicographically under G and delete the largest selected seat together with its attached colored views. The same canonical-parent induction applies, now enumerating all a-subsets for each candidate added seat.

Known c and second-color counts give lower/upper scalar intervals. In addition, for each normalized active support S, keep the mandatory type set M_b common to all its profiles for actual color b. At a covered star omit its one known anchor, so there are N=5 remaining seats; at an uncovered star N=6, condition on each candidate color. Each seat's type domain is the types dominating its known partial color counts (intersected with S). Exclude anchor type from other seats through covered views, or seats no longer available as future anchors. For every subset I of the N seats let U_I be the union of their domains before intersection with S. Necessary conditions are

    |S intersect U_I| >= |I|,     |M_b \\ U_I| <= N-|I|.

For N=5 remove the known anchor from M_b. The first is Hall's inequality for assigning distinct labels. Every required label outside U_I must occupy a distinct seat in the complement, proving the second. No sufficiency claim is needed. Intersect bitmasks of supports across all these tests, taking the union over candidate colors at uncovered views. Also require compatibility of surviving support masks and surviving scalar-spectrum masks with at least one original profile. Both are conservative relaxations. At a leaf the positive support solver can forget the second-color choices (weakening the test), then individual profile checks or exact completion suffice.

## Disjoint selection and exhaustive receipts

Starting with the no-high-anchor rest47.txt and next47.txt from the preceding census, remove *all* profiles assigned by select47, including (13,3) while it is unfinished. The remaining 1,639,197 profiles divide into 169,701 assigned pure anchors (k<=8,d<=4), 1,465,589 assigned near anchors (a=3,4;k<=12,d<=3), and 3,907 unassigned. The deterministic selector below chooses by the displayed rough enumeration cost, with lexicographic ties. Its pure/near output was checked byte-for-byte against the files actually searched. Some a=3 choices have type (3,1,1); near47 deliberately skips those. No unsearched lane is counted.

All 27 nonempty pure strata finished, zero palette survivors and zero emitted support/profile pairs. The table gives (k,d,profiles,full packing orbits reached,quota DFS nodes). The full orbit count is after necessary prunes, not the size of the unrestricted packing orbit set.

| k | d | Profiles | Packing orbits reached | Quota nodes |
|--:|--:|--:|--:|--:|
|3|1|2|0|0|
|3|4|1|5|1153|
|4|0|148|2|0|
|4|1|3|3|3|
|4|2|36|12|146|
|4|3|26|14|168|
|4|4|345|168|14950|
|5|0|439|0|0|
|5|1|1791|11|39|
|5|2|1404|86|1226|
|5|3|6188|605|13942|
|5|4|475|1188|35594|
|6|0|10157|1|0|
|6|1|5289|338|3538|
|6|2|16535|3782|59577|
|6|3|16784|22969|2174859|
|6|4|18863|61316|4841188|
|7|0|9910|25|0|
|7|1|43129|3042|4174|
|7|2|11979|8147|73741|
|7|3|6016|24929|588196|
|7|4|5962|30109|2557094|
|8|0|10162|0|0|
|8|1|1389|19|31|
|8|2|1859|1347|4297|
|8|3|360|2174|16250|
|8|4|449|34984|567210|

Exactly four pure IDs (4424,4425,89389,96439) were already excluded by the preceding double-overlap inequality, so this is a net 169,697. Near a=4,d=0,k=4 and 5 also finished: respectively 23 and 826 profiles, 1 and 9 full colored packing orbits reached, no palette survivors. These 849 are disjoint from all earlier exclusions. All other near strata remain open at this checkpoint, irrespective of partial logs. Together the additional count is 170,546.

## Replay

From sims/ with the prior rest47.txt, next47.txt already generated by frontier47 and select47:

```sh
g++ -std=c++20 -O3 anchorselect47.cpp -o anchorselect47
./anchorselect47 rest47.txt next47.txt qpure.txt qnear.txt
sed 's/^int main(int argc,char\*\*argv)/int interval47_main(int argc,char**argv)/' interval47.cpp > interval47embed.hpp
sed 's/^int main(int argc,char\*\*argv)/int positive47_main(int argc,char**argv)/' positive47.cpp > positive47embed.hpp
g++ -std=c++20 -O3 pure47.cpp -o pure47
g++ -std=c++20 -O3 near47.cpp -o near47
g++ -std=c++20 -O3 complete47.cpp -o complete47
# For each nonempty pure (k,d) row above:
./pure47 6 4 qpure.txt survpure6d4.txt
./complete47 qpure.txt survpure6d4.txt
# Near examples (all other near rows unclaimed by this checkpoint):
./near47 4 4 0 qnear.txt survnear4a4d0.txt
./near47 5 4 0 qnear.txt survnear5a4d0.txt
```

Compile with assertions enabled. Source blobs: positive47.cpp 4b08db31fa42c301b8e7501d03773731d0a89118; pure47.cpp 25666f955a869ac101f4afebe02df83b96e07786; near47.cpp 736214ad2feb2a6d2dbbba5a0f78064ba908ea6c; selector anchorselect47.cpp 4f61d792b183bd01c57161f4046aef708409c955. Neither a heuristic cutoff nor a merely timed-out job contributes to the result.
