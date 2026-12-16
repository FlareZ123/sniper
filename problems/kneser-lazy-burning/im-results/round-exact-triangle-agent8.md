# Exact perfect-partition round burning: the strict triangular range

Agent 8, 2026-12-05, issue #4028.

**Theorem.** For every r>k≥4, b(K(rk,k,r))=rk+1 in the synchronous round convention.

Together with the [uniform rk+2 upper](round-upper-general-agent8.md), [strict lower](round-gap-k-greater-r-agent8.md), [diagonal lower](round-gap-diagonal-agent8.md), [three-block exact theorem](round-exact-r3-agent8.md), and earlier k=2 and k=3 theorems (A67, A12; A8 k=3,r=3), this finishes the perfect-partition round classification for all r≥3,k≥1:

    b(K(rk,k,r)) = r                       if k=1;
                  rk+1                    if k=2 or 3;
                  rk+1                    if 4≤k<r;
                  rk+2                    if k≥max(4,r).

For r=2, each vertex has exactly one complementary partner, so the perfect-partition hypergraph is a disjoint union of binom(2k,k)/2 edges; its round number is binom(2k,k)/2+1. This elementary r=2 case is not a new claim.

The proof below addresses precisely the previously missing 4≤k<r range, and is analytic. Independent review and source-priority assessment are still required; no internally verified count increment is claimed. This does not claim to resolve all positive-slack round regimes or the broader source Q9.

## 1. Earlier stages with the final group as high points

Put n=rk, j=k−1≥3, so r≥j+2≥5. Divide the ground into k groups G_0,...,G_{k−1} of size r, with point labels 0,...,r−1 in each. Let H=G_{k−1} be the r-element high set. Denote the root anchors (points of G_0 with nonzero labels) by P={p_1,...,p_{r−1}}, and the root movable point by x. Set

    X={x} union G_1,...,G_{k−2},    |X|=r(j−1)+1.

The low points are exactly P union X. Every source in Sections 1–2 of [the uniform rk+2 upper proof](round-upper-general-agent8.md), stopping after the intermediate stage k−2, contains precisely one point of H (its fixed tail point). Use this exact schedule: r−1 constant seeds, r seeds in each intermediate stage 1,...,k−2. This takes n−r−1 source rounds and its final intermediate family F_{k−2} is full by n−r+3≤n−2. The preceding proof is purely within this neutral class, since every edge witness has one high point.

For label i=0,...,r−1 of the unique high point, and R⊆P, let V_{i,R} be the neutral fiber consisting of that high point, the root subset R, and any j−|R| old points in X. At the end of the earlier expansion we have full fibers

    V_{0,empty} and V_{i,{p_i}} (i=1,...,r−1).

The notation V_{i,R}(O) specifies the individual vertex with old set O; "avoids S" means the old set avoids S. All witnesses are actual partitions of the high labels, root anchors and old points.

## 2. Last r−1 neutral sources

Choose D⊆X of size j−2. Construct r−1 sets S_i⊆X minus D, each of size j, with pairwise intersections of size at most one and no triple intersection. This is possible exactly: |X minus D|=(r−1)(j−1)+2=(r−1)j−(r−3). Arrange S_1,...,S_{r−2} in a path, sharing a different point between each consecutive pair (r−3 shared points), with S_{r−1} disjoint. Give each set enough private points to reach size j (j≥3), all distinct otherwise. This uses all X minus D.

Seed V_{i,empty}(S_i) for i=1,...,r−1 in rounds n−r,...,n−2. Thus by round n−2 the old full diagonal fibers and these seeds are available. Let local t=0 be the end of that round.

At t=1 (round n−1) the following neutral families burn:
* V_{0,{p_i}} avoiding S_i, using V_{i,empty}(S_i) and all other full diagonal fibers.
* For every distinct i,h>0, V_{h,{p_i,p_h}} avoiding S_i, using V_{i,empty}(S_i), V_{0,empty}, and all diagonal fibers other than i,h,0. These witnesses leave precisely root anchors p_i,p_h for the target. Their old sizes, after fixing S_i and the target, add to the exact remaining old points, and are unrestricted.

At t=2 (round n), all the following neutral families are available:
* V_{i,empty} full for i>0, using V_{0,{p_i}} avoiding S_i and other diagonal fibers. Given old target O of size j, the restricted witness of size j−1 fits outside S_i union O, because |X|−2j≥j−1.
* V_{i,{p_h}} avoiding S_h for distinct i,h>0, using V_{h,empty}(S_h), V_{0,{p_i}} avoiding S_i, and other diagonal fibers. Given target old subset O avoiding S_h, choose the restricted old witness of size j−1 outside S_i union S_h union O. This fits since |X|≥5j−4≥4j−2. The remaining old sizes can be allocated freely to diagonal fibers.

Together with the persistent earlier families, this gives every neutral empty-root fiber full and every singleton-root fiber for any high label i and root p_l, either full (when diagonal) or at least all old subsets avoiding S_l. The double-root fibers in the first list remain available as well.

## 3. Two nonneutral sources and two negative families

At round n−1 (local t=1), seed A consisting of high points of labels 0,1, root anchor p_1, and D. Its size is 2+1+(j−2)=k. At round n (local t=2), seed B consisting of any k high points omitting high label 2, possible since r>k. These are the only required nonneutral sources; the final round may use an arbitrary source.

Call a k-set negative if it contains no high point. By round n we have:
* every negative vertex with empty root subset and old set avoiding D. To force it use A and the r−2 diagonal neutral fibers of high labels outside {0,1}. A covers root p_1, the diagonal witnesses cover every other root anchor, and the old sizes partition X after fixing D and the target.
* every negative vertex with root subset {p_l}, l≠1, whose old set avoids D union S_l. Use A, the seed V_{l,empty}(S_l), and the other r−3 diagonal neutral fibers. These cover all high points, all root anchors except p_l (in the target), and precisely the remaining old points. Since D and S_l are disjoint, the prescribed old subsets are compatible.

Denote these available negative families by W_empty (old capacity j+1, avoids D) and W_l (old capacity j, avoids D and S_l, l≠1). No negative family containing p_1 is needed.

## 4. Old-point allocation lemma for the final round

Suppose a final target T is fixed and its witness high and root subsets are chosen to partition the remaining high points and root anchors. Each witness is an available neutral or negative fiber from Sections 2–3; the only additional witness allowed is B (already burned), whose old capacity is zero. Assume at least one neutral witness can hold all of D minus the target old subset O, and that each restricted fiber's remaining old-set restriction is avoidance of some S_l, with all such labels l distinct. This is true in the choices below.

Reserve D minus O in that neutral witness; its restriction, if any, avoids S_l disjoint from D. All negative witnesses' D restrictions are then automatically satisfied. Let Y be the remaining old pool after removing O and the reserved points; suppose

    |Y| ≥ (r−2)(j−1)+1 ≥ 2j+1.

The final inequality follows from r≥5,j≥3, since (r−4)j≥r−2. The residual witness old capacities sum exactly to |Y|: their original sizes plus the target sum to rk, and their high and root subsets partition those respective ground sets. Every capacity is nonnegative, and every restricted witness has capacity at most j (negative singleton j, neutral singleton j−1, neutral double j−2). Unrestricted ones may have capacity j+1.

There is an allocation of Y to the residual capacities. Indeed replace each witness by as many slots as its capacity, each slot allowed any point outside that witness's S_l, or every point if unrestricted. Hall's marriage condition follows from the set-union conditions for any subset of witnesses:
* If it contains an unrestricted witness, the allowed union is Y.
* For one restricted witness, at least |Y|−j≥j points are allowed.
* For two restricted witnesses, at most one point is in both forbidden sets, so their allowed union has size at least |Y|−1≥2j.
* For three or more restricted witnesses, the intersection of forbidden sets is empty (no triple intersection), so the allowed union is Y.
In each case union size is at least the sum of capacities for those witnesses. This implies Hall for any subset of slots as well, and gives a perfect matching of slots to Y. Combined with the reserved points, this constructs a literal partition, not just a count relation.

## 5. All remaining targets burn at round n+1

Let a target T have h high points, root subset R⊆P, and old subset O⊆X. Its size equation is h+|R|+|O|=k.

### Targets with h≥1

Choose one neutral witness for each of the r−h high labels outside T, and h−1 negative witnesses, for r−1 total. At least one neutral exists since h≤k<r. Assign all remaining root anchors P minus R to distinct witnesses (at most r−1 anchors), as singleton root subsets, leaving the other witnesses empty-root. If p_1 needs assignment, assign it to a neutral witness. Thus every negative witness's root subset is empty or a permitted singleton l≠1. All neutral singleton choices are available by t=2; all negative choices by round n.

Reserve D minus O in any neutral witness, whose old capacity is j−1 or j and hence at least |D|=j−2. Each restriction S_l is distinct because root anchors were assigned injectively. Since |O|≤j,

    |Y| ≥ |X|−j−(j−2) = (r−2)(j−1)+1.

Apply the allocation lemma. Every witness was burned by round n, so T burns at n+1.

### Negative targets with nonempty R

Use B, one neutral witness for every high label outside B (r−k of them, at least one), and k−2 negative witnesses. These total r−1 witnesses and partition all high points (T has none). The r−2 witnesses other than B can accommodate all remaining root anchors since |R|≥1. Assign roots singly, with p_1 assigned to a neutral if needed, and reserve D minus O in a neutral. Again |O|≤j and the allocation lemma applies exactly as above.

### Negative targets with empty R

If O avoids D, the target already burned at round n (W_empty). Otherwise O meets D and |O|=j+1. Use B and the same r−k neutral and k−2 negative witnesses as in the preceding case, but choose the neutral witness of high label 2 (omitted by B) to carry both root anchors p_1,p_2. This is V_{2,{p_1,p_2}} avoiding S_1, available at t=1. Assign each of the remaining r−3 root anchors singly to the other r−3 witnesses. Negative singleton labels are permitted, since p_1 has been assigned to the double-root neutral.

Reserve D minus O in that double-root neutral, whose old capacity j−2 equals |D|. The forbidden set S_1 for the double-root witness has a distinct label from every other restricted witness (no other carries p_1 or p_2). Here |D minus O|≤j−3 because O meets D, and hence

    |Y| ≥ |X|−(j+1)−(j−3) = (r−2)(j−1)+1.

The allocation lemma applies again. All witnesses are available by round n, so every remaining negative target burns at round n+1.

This exhausts every vertex. The sources numbered n−2 neutral, followed by A and B at n−1,n, and an arbitrary last source. If a scheduled source is already burning it can be replaced by an arbitrary unburned vertex; monotonicity preserves the proof. Thus b≤rk+1.

For the matching lower b≥rk+1 (r≥3,k≥2), use the general sign obstruction in [round-gap-agent8.md](round-gap-agent8.md), also established earlier by A45/A67: at round n−2 the centered incidence span of sources has dimension ≤n−2, leaving a nonzero annihilating functional. Only the next manual source can have nonzero value by round n−1, and every nonzero consequence at round n has its opposite sign. Each sign occurs at least three times among vertices, by counting partitions of the complement of an opposite-sign vertex, so at most two final manual sources cannot finish at round n. This proves equality.

## 6. Literal independent replay

The C++ checker [round_exact_triangle_agent8.cpp](../sims/round_exact_triangle_agent8.cpp) implements the exact sources, including the path-overlap construction, and tests every unburned vertex using a recursive exact cover of its complement by vertices burned in prior rounds. It makes no use of the fiber reasoning or Hall argument. Local PASS:
* (r,k)=(5,4): 21 rounds, all 4,845 vertices.
* (r,k)=(6,4): 25 rounds, all 10,626 vertices.

Compile with g++ -O3 -std=c++17; dense mask arrays restrict the checker to rk≤25, not the proof. The result is a uniform theorem, not an extrapolation from these finite cases.
