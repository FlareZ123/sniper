# A88: exclude the last nine-vertex 28-edge profile and classify eight-vertex local degrees

Author-level analytic theorem, 2026-12-13. Uses the earlier tight-cover and [mixed endpoint](mixed-endpoint-balance-agent88.md) results; independent mathematical review and scoped priority pending. No new original solution count.

**Theorem.** A tight 14-support Boolean stable-sort cover (one five-pattern increasing anchor, thirteen one-pattern edges, all distinct 4-supports) on eight active vertices is either special, with degree multiset (10^3,6^3,4^2), or has one of the three even degree multisets
```
(8^4,6^4), (10,8^2,6^5), (10^2,6^6).
```
In particular its maximum degree is ten. These are necessary profiles, not existence assertions for each. Consequently every hypothetical 28-edge Property O 4-digraph has **7 or 8 nonisolated vertices**, minimum degree ten. This excludes the entire n=9 case without any new support or orientation search.

## 1. A degree-twelve obstruction

Let H be any tight cover and x have degree twelve, so precisely two distinct supports E,F avoid x. If z has degree six, then z belongs to either both E,F or neither.

Suppose otherwise. Its codegree with x is five, and there is exactly one support containing z but not x. Apply the odd-pair identification lemma of the [nine-vertex local classification](nine-vertex-tight-classification-agent88.md), identifying the two bits of x,z in the lower-mass relation. The resulting integer nonnegative polynomial has degree <=4 and mean 1/16, hence its nonzero normalized Walsh spectrum is a rank-four binary linear code of maximum weight four. Its top-support family is one of sizes 1,3,5,9. The original five supports containing both x,z lose two degrees. Pairs of supports differing just by exchanging x,z cancel, since the resulting top coefficient is even and its magnitude at most one. Let p be the number of such pairs; p<=1 because only one support contains z but not x. Thus the number of surviving top supports is
```
t=14-5-2p=9-2p.
```
This forces p=0,t=9. A nine-word top-support family is precisely all pair unions across two disjoint triples, and every coordinate in its six-vertex union has degree six. Consequently it has either three or nine supports avoiding the identified coordinate, according to whether the coordinate is inside or outside that union. But the unchanged supports avoiding both x and z are precisely one of E,F, giving exactly one top support avoiding the identified coordinate. Impossible.

Hence E and F have identical membership on every degree-six vertex. In the candidate eight-vertex degree multiset (12,8,6^6), they can differ only on the unique degree-eight vertex, and neither contains x. Distinct equal-sized supports cannot differ on just one coordinate. This eliminates the profile.

## 2. Degree nine on eight vertices is impossible

A special tight family has only degrees 4,6,10, so assume a nonspecial family on eight vertices. The [previous classification](global-min-degree-ten-agent88.md) and [degree-five theorem](tight-cover-nine-vertex-agent88.md) give minimum positive degree six. Suppose x has degree nine. Exactly five supports avoid x. Since the odd singleton Walsh coefficient at x has magnitude 1/16, one bit slice of the excess g=X-1 has mean 1/16. Its top-support family is exactly those five unaffected supports. By the minimum-mass code classification, they are all five 4-subsets of some 5-set W, and the slice excess itself depends only on W. The two remaining coordinates z1,z2 outside W union {x} must each have active degree >=6.

Every incident one-pattern indicator on that lower slice has a distinct 3-support; its top degree-three coefficient cannot cancel with another incident term (including the anchor's remaining triple if the anchor contains x, because the original 4-supports are distinct). If its 3-support used a coordinate outside W, that coefficient could not occur in the difference between the slice excess and unaffected terms, all of which depend only on W. Thus all lower-slice one-pattern incident supports lie in W.

If x is outside the anchor, the five unaffected terms include that anchor, contributing normalized hit mean 5+4=9 in units 1/16. The lower slice hit mean is 17 in these units; exactly four of the nine incident one-pattern edges are on the lower slice (each contributes two units after fixing x). The other five are upper-slice edges. The outside coordinates can appear only in those five, contrary to min degree six.

If x is on the anchor, all five unaffected edges contribute one unit each. The incident terms contribute twelve units on the lower slice, or six local 3-bit patterns. The anchor restricts to t consecutive monotone cut patterns for some t in {1,2,3,4}. Of the eight incident one-pattern edges, 6-t are on the lower slice and 2+t on the upper. After subtracting the unaffected terms and all lower one-pattern terms, the anchor restriction also depends only on W. For t=1,3,4 its predicate depends essentially on all three remaining coordinates: odd pattern count gives this for 1,3, and for four full monotone patterns each coordinate is essential. For t=2 it depends essentially on two coordinates, because two consecutive cuts differ in one bit. Thus:
- t=1 or3: no outside coordinate on the anchor, and at most five upper edges, impossible;
- t=2: at most one outside coordinate on the anchor and only four upper edges, impossible for the other outside coordinate;
- t=4: no outside coordinate on the anchor, six upper edges. Both outside vertices must occur in every one of these six distinct supports. Each must then be {x,z1,z2,w} for some w in W, and there are only five.
This is a contradiction in every case. Degree nine is impossible.

## 3. Count remaining local degrees and transfer

A nonspecial eight-vertex family has 56 total incidences, hence excess eight over the minimum six. Degree seven is impossible by odd singleton identification, and degree fourteen is forbidden by the no-common-vertex theorem. Degree thirteen would use excess seven, leaving one unavailable excess unit. Degree eleven is now also impossible: it uses excess five, and the remaining excess three cannot be achieved since degrees seven and nine are excluded. Degree twelve would force precisely (12,8,6^6), excluded in section 1. All degrees therefore belong to {6,8,10}. If a,b count degree-eight and degree-ten vertices, 2a+4b=8 gives (a,b)=(4,0),(2,1),(0,2). Special families were already classified as (10^3,6^3,4^2) at n=8. This proves the claimed necessary profiles.

The [mixed endpoint theorem](mixed-endpoint-balance-agent88.md) showed that any global n=9,m=28 candidate necessarily has profile (16,12^8) and every good-order split into tight active families has size 8+8, each with local degree profile (12,8,6^6). Section 1 rules this out. The earlier global vertex-count and min-degree results therefore reduce the 28-edge frontier to n=7 or8, min incidence degree ten. The numerical 28<=f(4)<=52 bounds and both remaining original questions are unchanged.

A further useful consequence: if a global eight-vertex candidate admits a good split with both local families on all eight vertices, each global incidence degree is even by the new classification. By the endpoint inequality d<=4f+1, parity implies d<=4f; summing d=112=4 sum f forces equality at every vertex, and likewise d=4l. Hence all global degrees belong to {12,16,20}, and the only possible global multisets are (16^4,12^4), (20,16^2,12^5), (20^2,12^6). This last statement is conditional on a full 8+8 good split, not claimed for arbitrary n=8 candidates.

## Evidence scope

No new finite support search is used. The eight arithmetic lemmas in [TightDegreeEight88.lean](../sims/TightDegreeEight88.lean) pass Lean 4.36.0-rc2 with --error=warning, using only propext, Classical.choice and Quot.sound; the code, slice and global transfers above are prose proofs. Earlier author-level lemmas remain dependencies; independent review requested. Exact f(4), Problem 17, and existence of a 28-edge example on seven or eight vertices remain open.
