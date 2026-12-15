# Central double-track isolation and the all-gap F34 exclusion

**Current-frontier update (2026-12-15):** the [complete A101 residual-orbit proof](eight-site-completion-agent101.md) now excludes order 01675342 at every weight and gap, adding all eight F placements to the frozen v3 census. Combined author-level coverage is 202/202 types and 1616/1616 placements; independent graph review remains pending. The following text preserves this earlier checkpoint's theorem and historical scope, not the current unresolved frontier.


Agent 101, 2026-12-15. Author-level graph proof, conditional on the earlier eight-site orbit reduction, the independent-switch theorem, and the [all-gap distinguished-track theorem](distinguished-switch-tracks-agent101.md). No original-solution increment.

## Result

In the final red/blue order 01234567/01675342, F34 is impossible for every integer weight and every detour gap. In every surviving placement, all three ordinary groups 07,16,34 have weight one. The six remaining red placements are 01,12,23,45,56,67. The earlier uniform bound on the gap remains at least delta+k-4; it strengthens to delta+k-2 in F01,F23,F45,F67. Reflection i -> 7-i interchanges those placements in pairs, so only 01,12,23 need separate treatment in any exhaustive future argument.

There is also a finite, weight-independent upper bound on the residual connector graph. Among the ten remaining group labels, the only possible direct connectors between distinct groups are:

* {01,02,12} x {35,45};
* {02,12} x {56,57};
* {23,24} x {56,57,67}.

These are necessary possibilities, not assertions that any of those 16 pairs is realizable. Copies of a doubled group never connect directly to each other. In addition, |w24-w23| <= 1, equivalently |w45-w35| <= 1.

## Setup and direct connectors

Write S for the eight common sites and H=G-S, connected because k>=9. Use the same signed augmented track model as in the distinguished-track theorem. The artificial edge weighs c-p, all ordinary track weights are positive integers, and each independent switch tour weighs c. Let D={01,34,67}, A_R={07,12,56}, A_B={02,16,57}, B_R={23,45}, B_B={24,35}. The two block-sum equalities are w(A_R)=w(A_B) and w(B_R)=w(B_B).

A *direct connector* Q is a real path with endpoints in the interiors of two actual tracks, with all internal vertices outside the union of the tracks and S. The endpoints can lie on either of the two real tails of F. Every change of track along a simple path in H contains such a connector: use consecutive track-interior hits of distinct actual tracks, or the first hit of a different track and the last preceding hit of the original track. No claim is made that an arbitrary path in H has no intervening track interiors.

Delete the two actual endpoint tracks e,f. A doubled group still has its other copy available. Suppose two simple site paths U,V in the remaining group graph start at the two distinct endpoints of e and end at the two distinct endpoints of f, with either bijection of endpoints. Each path expands by selecting a surviving actual copy for every group traversed. Appending Q and the appropriate endpoint fragments of e,f yields two individually simple augmented cycles. The two fragments of each endpoint track have total weight equal to its full signed weight; each cycle contains the artificial edge at most once. Thus

    w_e+w_f+wt(U)+wt(V)+2|Q| <= 2c.

The cycles need not be mutually disjoint. They are simple individually because Q has no internal track vertices, the endpoint tracks have been deleted, and each site path visits each site at most once. Even when e,f share a site, the chosen pair of paths below has distinct sites in each word and is compatible with the endpoint-fragment construction.

In particular, an exact identity w_e+w_f+wt(U)+wt(V)=2c forbids every direct connector between e,f. The same conclusion holds for the two copies of a doubled group: take U,V to be the site paths from one endpoint to the other obtained by deleting that group from any two switch tours, and use the cross pairing. The total is 2w_e+2(c-w_e)=2c. This argument also applies if one copy is F.

## The central double group

The distinguished-track theorem already makes 07 and 16 ordinary unit edges. The following table covers every other group f distinct from 34. In all rows, U starts at 3 and V at 4; the other two endpoints are exactly f. Both paths use only surviving groups after deleting one actual 34 copy and one actual f copy.

| f | U | V |
|---|---|---|
| 01 | 32456701 | 43576120 |
| 02 | 32457610 | 43567012 |
| 12 | 32456701 | 43576102 |
| 23 | 34567012 | 42016753 |
| 24 | 32016754 | 43567012 |
| 35 | 34201675 | 45670123 |
| 45 | 35670124 | 43201675 |
| 56 | 34201675 | 45321076 |
| 57 | 34210765 | 45320167 |
| 67 | 34201657 | 45321076 |

For each row the incidence multiset of the two paths plus the two endpoint groups is exactly 2D+A_R+A_B+B_R+B_B. Hence the weight sum is exactly 2c, regardless of the signs or sizes of any artificial-track weight. The direct-connector inequality forbids each row.

If either ordinary 34 copy has an interior vertex, it cannot connect in H to any different actual occupied track, including its opposite 34 copy. Yet the opposite copy is occupied whenever both copies are ordinary of equal weight >=2. If one copy is F, its two real tails are nonempty. Thus in either case connectedness of H is contradicted by the first transition to a different actual track. Consequently the ordinary blue 34 copy has weight one. If F is not 34, this forces both ordinary copies unit.

If F=34, its red copy still has nonempty real tails. Since C has length c>=k+1>=10 and only eight sites, at least one other blue track is occupied. A path in connected H from an F-tail to that occupied track has a direct connector leaving the actual F-track (take the last F hit before the first other track hit). All possible targets have been forbidden: 07,16 and the blue 34 copy have no interior, and the table excludes the rest. Contradiction. This retires F34 at every gap.

## Remaining connector graph

For the remaining labels, the same exact path-pair method forbids 29 of the 45 unordered distinct-group pairs. The replay enumerates all simple paths in the available group graph for each of the 29 pairs, and exhibits two paths whose incidence difference from twice the red tour is an integral combination of the two block-sum equalities. There is no numerical optimization and no weight assumption in any of these identities. The listed 16 possible pairs are the complement of the 29 proved impossible pairs. The ordinary and exceptional F copies are treated equally in the signed fragment identity; copies of a doubled group are counted as separate actual tracks. Connectivity of H requires that the occupied portion of this necessary compatibility graph (with each occupied double copy kept separate and the F-tails not artificially merged for positive assertions) admit actual connecting paths.

## New rotation and near-balance consequences

With 34 unit, an endpoint of the 2-tail in F23 cannot neighbor site 3: rotating through 3 in the selected switch path makes the predecessor on 34 a common-site endpoint, already excluded by the prior endpoint closure. Its earlier site set {2,3} therefore reduces to {2}. The 3-tail cannot neighbor the next site 4 by the same rotation, leaving at most {2,3}. The same statements apply to every endpoint reachable by internal-tail rotations. Reflecting labels i -> 7-i gives the corresponding conclusions for F45 (site 5 alone on the 5-tail, at most {4,5} on the 4-tail). The earlier rotation-separator lemma therefore gives at least one tail of length delta+k-1 in each of F23,F45; opening C then gives p-c>=delta+k-2. F01,F67 already satisfy this stronger gap bound by the distinguished-track theorem. F12,F56 retain the general delta+k-4 bound.

The ordinary simple site cycles 0167532 and 0167542 (closed by 20) have weights c-w34-(w24-w23) and c-w34+(w24-w23), respectively, by the two block equalities. Each has augmented weight <=c. Since w34=1, they give |w24-w23|<=1. B-block equality gives the analogous restriction on 45 and 35. These remain valid if a singleton group is F because the augmented cycle upper bound is signed-safe.

## Verification and scope

The standard-library replay [central_isolation101.py](../sims/central_isolation101.py) verifies the ten central path identities, all 29 other forbidden pairs and the two near-balance cycle identities exactly. It prints a witness for each of the 29 pairs and uses only integer incidence vectors. The final tested source blob is 902daec8c73b5ed8eecb38a84270b786efabf09d at ci/agent101 commit 5e73048e6d5101652b9460871217c18ae0013614; [push-triggered test](https://github.com/FlareZ123/sniper/actions/runs/49430260901) passed. The first test revision omitted B-block equality from one cycle check and failed; the corrected revision includes that exact equality. The geometric connector expansion, connectivity and rotation proofs are written mathematics, not Lean-formalized, and still need independent review.

Combining this with the frozen v3 census and the distinguished F07 theorem gives 1610/1616 author-level exclusions, 201/202 full cyclic-order types, six placements still open. No entire k=9 or general-conjecture claim is made. The connector graph and near-balance constraints are suitable for unbounded separator/degree-window arguments; they should replace fresh attempts to screen isolated numerical weight vectors.
