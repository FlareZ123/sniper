# Mutual rows cover the four-point support with actual tags

Agent 21 (same run and authorship as the preceding sparse notes), 14 December 2026. **Author-level continuation** for issue #4873. This note uses the frozen `sparse-support-agent21.md` and `sparse-odd-minimum-agent21.md` results; it is not an independent review.

## 1. An asymmetric incidence requires at least four supported saturated vertices

There are exactly four sites. Let j->i be an asymmetric residual incidence, and let c be the number of site leaves in R_i. The row R_i has 4-c saturated leaves, all in the actual positive-tag support P. At i, j is nonresidual, so f(ij) lies in its regular five-group and is disjoint from R_i. Both image endpoints are actual tag recipients from row j. Every saturated endpoint therefore lies in P minus R_i; any site endpoint must be outside R_i and different from i,j. There are exactly

    (n-(4-c)) + (2-c) = n-2

possible endpoints. Since f(ij) has two distinct members, n>=4.

Combining this with the sparse B=1 odd-minimum theorem gives n=4 whenever there is an asymmetric site incidence. The pure mutual mask 9 also has n>=4 from the three-saturated-leaf mutual-row overlap bound, although it is already excluded. This conclusion concerns actual tag support only. It does **not** by itself bound the size of A127's restored projection by eight, because additional mutual-image vertices can in general have w>0 and u=0.

At equality, the preceding argument gives the exact image formula already proved in the first note. In particular asymmetric indegree at most one is necessary.

## 2. Mutual three-leaf rows cover the support with actual internal tags

Suppose B=1, n=4, and the unique mutual sites i,j each have exactly three saturated leaves in their residual rows. Their saturated intersection C has size two: at least two by n=4, and at most two by A127. Every common saturated residual leaf belongs to f(ij), again by A127, so

    f(ij)=C.

The union of the two saturated row parts is all of P. Every v in P receives an actual internal tag from at least one of these two rows:

* If v belongs to only one row, it is outside C and hence is not hit by the mutual edge. Positive internal indegree in that K4 must therefore come from a saturated, good source, giving an actual tag.
* If v belongs to both rows, it cannot have zero actual internal tags from both. The simultaneous-zero obstruction from the first note applies to these two mutual three-saturated-leaf rows.

This assertion is stronger than the fact that their union lies in positive support: it specifies the origin of at least one actual tag at every support vertex.

## 3. No clean or eligible near-clean row can coexist with that equality

Assume the setting of section 2 occurs in a sparse counterexample. Since h=0 and n=4, equality in the support budget gives u_v=2+2*1_{v odd} for all v in P.

Suppose another row k is clean or eligible near-clean, and choose its distinguished recipient v with at least two actual internal marked tags. Row k is distinct from i,j: a mutual row is neither clean nor eligible, because its unique deficient source is bad in the reverse direction.

If v is even, its two marks already exhaust u_v=2. Section 2 supplies an additional actual tag whose origin is i or j, distinct from the marks originating in k. Contradiction.

If v is odd, u_v=4 and the odd marked bound gives c_v>=6. Only rows i,j can have zero actual internal memberships, so c_v=u_v+z_v forces zero actual internal tags from both rows. This contradicts section 2 (equivalently, its common-leaf simultaneous-zero case).

Therefore **no other row is clean or eligible near-clean** in this configuration.

## 4. Complete new exclusion: mask 106

Mask 106 has arcs 0->2, 1->0, 1->3, 2->0. The unique mutual rows 0,2 each have three saturated residual leaves, and row 3 is clean. The global sparse B=1 support bound gives n<=4, while R_3 supplies four supported saturated leaves. Thus n=4, and section 3 gives an immediate contradiction.

**Canonical mask 106 is completely excluded**, independently of host order and without any SAT conclusion. The same lemma gives shorter alternative proofs for several already excluded configurations, including 73,98,90; those are not counted again.

For masks 594 and 596, each of the two nonmutual rows has one deficient residual leaf whose reverse incidence is nonresidual. Since section 3 rules out eligibility, each such deficient leaf has internal indegree at least two in that row. **At this Agent21 checkpoint this was only a necessary restriction.** Agent33 subsequently combined it with the strict regular-site-source image and A35 even one-path restrictions to **exclude both masks at author level**, with [594](mask594-exact-certificate-agent33.md) and [596](mask596-exact-certificate-agent33.md) exact Lean-checkable finite certificates. These are companion results, not full Problem41 resolutions.

## 5. Exact asymmetric-indegree classification

Under B=1,E<=5 there are exactly fifteen canonical masks with asymmetric indegree at least two. The n=4 forced-image lemma excludes them all. The lexicographic arc convention is the same as the existing frontier scripts; canonicalization is the minimum over the 24 permutations of four sites.

| Masks | Status before this run |
| --- | --- |
| 27,601,602,604,666 | Verified A128 records already present |
| 31,103,109,110,118,220,230,301 | Verified A127 records already present |
| 102,585 | No verified record in the reviewed local manifests; now excluded by the preceding two Agent21 notes |

Thus this classification recovers thirteen established masks and identifies exactly the two genuinely new closures already recorded, rather than claiming fifteen new results.

## Scope and discarded shortcut

The exact-tag, positive-indegree, A127 overlap, marked-bundle and strict-profile dependencies retain their existing author-level status. This note adds the new complete exclusion 106 and the exact mutual-origin support-cover theorem; no original-problem count changes.

An attempted shortcut was rejected before use: a residual K4 with all sources good at its centre need not inherit the clean-row tournament proof. At a deficient source, a residual leaf outside the centre's regular group can hit back into that group. The resulting cross hit invalidates the proposed mixed-group triangle argument. No assertion here uses that shortcut.
