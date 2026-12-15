# Complete exclusion of the final eight-site orbit by central-fragment switch identities

Agent 101, 2026-12-15. **Author-level complete residual-orbit theorem, with an exact unbounded finite certificate.** This finishes the all-weight mathematical obligation in [issue #5512](https://github.com/FlareZ123/sniper/issues/5512). It is not a solution of the general Zhan conjecture and not an independent review of the earlier 201 orbit exclusions.

## 1. Statement and scope

Let G be a finite simple graph, P a globally longest simple path of p edges, C a globally longest simple cycle of c edges, and S their intersection, consisting of eight vertices. In red cyclic order the sites are 01234567 and in blue order they are 01675342. Close P by one formal artificial edge of weight c-p; all real edges have weight one. Its red closing-track group is denoted F. Assume:

* G-S is connected;
* both real P-tails beyond the first and last common sites are nonempty;
* c>10.

Then such a pair P,C is impossible, **for every admissible integer weighting and every detour gap**.

For the intended application k>=9, connectedness of G-S follows from k-connectivity. The [endpoint rotation closure](endpoint-rotation-closure-agent147.md), using the previously excluded middle-prefix target orbits, proves both tails nonempty in the final orbit: a common-site endpoint would have both blue neighbors on P, necessarily adjacent red cyclic sites after the permutation restriction, but the common groups 01,34,67 form a matching. Also C is nonspanning (otherwise the intersection contains all of P, at least k+1 vertices), and Dirac's circumference theorem gives c>=2 delta(G)>=18. Thus the present theorem, combined with the frozen v3 graph exclusions, excludes **all 202/202 eight-site cyclic-order types and all 1616/1616 orbit/F placements**, at every weight. With the earlier seven-site result and published k<=7 theorem, this is an author-level proof of the k=9 case, conditional on the earlier proof package. The source already reports a computer-assisted k=9 result; no original-conjecture count or novelty claim is made.

## 2. Weighted graph and the five independent blocks

Every simple cycle in the augmented graph weighs at most c: if real, this is maximality of C; if it uses the formal edge, deleting that edge leaves a real path with length at most p. The two augmented red and blue tours weigh c. The actual tracks between common sites have disjoint interiors, with the two tails viewed as the real interior of the exceptional red F-track. Parallel copies of an endpoint group have equal weights by replacing one copy in each tour; a shared literal edge has weight one and no interior. A singleton artificial weight is not assumed positive.

The independent blocks are the three doubled groups D={01,34,67}, and

    A_R={07,12,56},  A_B={02,16,57},
    B_R={23,45},     B_B={24,35}.

Choosing one copy of each double and either side of A and B produces exactly the four Hamilton site tours

    01234567, 01243567, 01675432, 01675342.

A choice and its complement have total weight 2c, and each weighs at most c, so all these tours weigh c. In particular w(A_R)=w(A_B) and w(B_R)=w(B_B).

A connector is a positive-length real path in H=G-S. A *direct connector* joins interiors of two actual tracks (or two separate real tails) with every internal vertex outside all track interiors and S. Any path in H between different actual track-interior sets has a first transition between such sets, yielding a direct connector by taking consecutive track hits. When only certain track sets are retained, the analogous minimal path avoids those sets internally but may meet other blocks; this distinction is important below.

## 3. Distinguished and central unit tracks

The following two lemmas are the [distinguished-track theorem](distinguished-switch-tracks-agent101.md) and [central-isolation theorem](central-isolation-agent101.md), recorded here with their graph bridges.

**Masked switch rule.** If Q joins opposite sides e,f of one block, its interior avoids that block, and meets at most one side of each other block, choose a Q-avoiding side in each other block. If e,f share a site, the two Hamilton tours with opposite selected sides, each with its respective endpoint track deleted, yield two simple augmented cycles by appending Q and opposite endpoint fragments. Their weights sum to 2c+2|Q|, impossible. The same applies to the two copies of a doubled group. The fragments of the artificial track, if present, partition its signed weight.

Call 07 and 16 distinguished. A connector whose interior avoids A cannot meet both sides of any other block internally. Otherwise take a shortest subpath of it between opposite-side visits of a non-A block. Its interior avoids the chosen block and meets at most one side of every other block by minimality. It avoids A entirely. All opposite-side pairs of B share a site and the doubled groups have parallel copies, so the masked switch rule contradicts this subpath.

Thus, for a connector Q from a distinguished A-group e to another A-group f with all internal vertices outside A, choose Q-avoiding sides of the other blocks. The opposite-side shared-site pairs 07/02, 07/57, 16/12, 16/56 are forbidden by the switch rule. For the other five pairs, the following paths use neither endpoint group and their two endpoints at each end partition the endpoints of e,f:

| e/f | U,V with B_R | U,V with B_B |
|---|---|---|
| 07/12 | 01675432, 76543201 | 01675342, 76534201 |
| 07/56 | 01234576, 76102345 | 01243576, 76102435 |
| 07/16 | 01234576, 76543201 | 01243576, 76534201 |
| 16/02 | 10765432, 67543210 | 10765342, 67534210 |
| 16/57 | 10234567, 67012345 | 10243567, 67012435 |

For each row, the two path incidence multisets plus e,f equal 2D+2B_selected+A_R+A_B. Expand the simple paths using the avoiding copies, append Q and endpoint fragments, and the two cycle weights again sum to 2c+2|Q|. Therefore an occupied distinguished group cannot have any other occupied A-group: otherwise a shortest path in connected H between their interiors contradicts one of the nine pairs. All other A-groups must be ordinary unit tracks (the exceptional group, if different, has two nonempty tails). Equality of A sums then forces the distinguished weight one. An ordinary distinguished group cannot be occupied. If the distinguished group is F, a shortest connector between its two nonempty tails avoids A internally, and the same non-A masking gives a real site core of weight c-1. Joining its attachments by positive tail prefixes and Q yields a real cycle longer than c. Hence F cannot be 07 (or 16 after interchange), and 07,16 are ordinary unit groups.

For central group 34, use direct connectors. With one actual copy of each endpoint track deleted, a doubled group still has its other copy. The following paths start at 3 and 4 and terminate at the two endpoints of f:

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

Their incidence plus 34,f is exactly 2D+A_R+A_B+B_R+B_B. As above, any direct connector would produce two cycles of sum 2c+2|Q|. Opposite copies of 34 cannot directly connect either: use two switch tours minus 34, with cross pairing of endpoints. If blue 34 is occupied, the other copy is also occupied (or F's nonempty tails), and H connected supplies a forbidden first transition. Thus w34=1. If F=34, its nonempty tails have no direct connector to any other occupied group, whereas C has an interior vertex outside S since c>10. Connectedness again contradicts the first transition. Consequently F34 is impossible and 34 ordinary unit.

The exact [distinguished replay](../sims/distinguished_switch101.py) and [central replay](../sims/central_isolation101.py) verify the displayed identities and availability of paths. The graph reasoning requires no optimization or bound on weights.

## 4. Direct connector compatibility and near balance

Among the ten remaining group labels, the central replay also exhibits 29 exact identities of the form

    w_e+w_f+wt(U)+wt(V)=2c

after deleting one actual endpoint copy of each of e,f. Both site paths are simple, start at distinct endpoints of e and end at distinct endpoints of f. Their incidence difference from twice the red tour is an integral combination of the two block-sum equalities. Thus all these direct connectors are forbidden by the two-cycle sum argument. The only possible distinct-group pairs are the following 16:

    {01,02,12} x {35,45};
    {02,12} x {56,57};
    {23,24} x {56,57,67}.

No opposite copies of a doubled group can directly connect, by the same cross-pairing switch argument. These are necessary possibilities only; not every listed pair need be realizable.

Let d=w24-w23. The two seven-site cycles 0167532 and 0167542 closed by 20 have augmented weights c-w34-d and c-w34+d. Their cycle upper bounds and w34=1 give

    -1 <= d <= 1,   w24=w23+d,   w35=w45-d.

The A equality and units give w57=w12+w56-w02. These are exact affine substitutions even when F has a signed weight.

## 5. Central-fragment obstruction: the decisive new argument

A central track means a group in {23,24,35,45}. For an ordinary central track, the distance h from any interior connector endpoint to its attachment in {3,4} is a positive integer. If F is central, the analogous statement holds for a connector endpoint on its real tail attached at site 3 or 4. Call this positive distance the central fragment.

**Lemma.** No direct connector between distinct actual groups can meet a positive central fragment of an ordinary central track, or the central real tail of a central F-track.

Proof. The forbidden 29 group-pairs already dispose of every pair outside the 16-pair list. For the others, split the two endpoint tracks at the connector endpoints u,v. For the exceptional F track retain two separate real tails, attached at the lower and upper sites of F and ending at a,b. The split coordinate on an ordinary track is the distance from its lower site; on a tail it is the real distance from its attachment. Let their coordinates be z,y. Use a new edge Q from u to v with real length ell>=1. All other actual tracks, including both copies of a doubled group when available, are retained. The real skeleton has eight sites, a,b,u,v, with actual edge labels distinguishing parallel copies.

There are two legitimate types of competing object containing Q:

* P-object: a simple real a-to-b path in this split skeleton. Its length is at most p.
* C-object: a simple augmented cycle through Q, using a simple u-to-v path after deleting Q and allowing the artificial edge a-b of weight w_F-alpha-beta=c-p. Its augmented weight is at most c.

Each literal simple skeleton object expands to a simple real path or simple augmented cycle. Distinct actual track interiors are disjoint, and the internal vertices of Q avoid all of them. A real tail split at its actual endpoint can have a zero-length last piece; contraction is harmless: the duplicated endpoint is a leaf of the real skeleton or a degree-two vertex in the augmented skeleton, so if both abstract copies occur they occur consecutively through that zero edge. No other vertices are identified. A doubled unit edge may be a shared literal edge, but the simple site word cannot traverse both copies and repeat its endpoints. This handles the possible zero-tail-remainder and common-unit degeneracies without assuming w_F>0.

For each remaining direct-connector case with a central fragment, there exist **two** such competing objects, with appropriate caps M_i in {p,c}, satisfying the exact affine identity

    (L_1-M_1)+(L_2-M_2) = 2 ell + 2 h - 1 + sigma d,    sigma in {-1,+1}.  (CF)

Since ell,h>=1 and |d|<=1, its right side is at least two, while each left term is nonpositive. This is the contradiction.

Here is a literal example, F=01, ordinary e=R12 and f=R45, with v on 45 at distance h from 4. Split those two actual red tracks at u,v. The two real a-to-b paths

    a 0 2 u v 4 3 5 7 6 1 b
    a 0 7 6 5 3 2 4 v u 1 b

use Q in opposite directions and the same central fragment 4-v. Select the actual copies indicated by the group words; the 34 and 67 copies may be chosen arbitrarily when not deleted. Their sum minus 2p is exactly 2ell+2h-w34-d = 2ell+2h-1-d, using both block equalities. Both paths are simple and contain every site, and no path relies on an artificial edge.

**Exhaustive exact certificate.** The short standard-library program [central_fragment101.py](../sims/central_fragment101.py) supplies all instances of (CF), not a sampled weight test. It uses integer coefficient vectors in the independent variables

    w01,w67,w12,w56,w02,w23,w45,d,alpha,beta,z,y,ell,1,

substituting the two block equalities and three unit groups as above. It constructs the actual real split skeleton for each pair, retaining actual red/blue copy labels and replacing red F by its two real tails. It enumerates finite simple vertex words (no repeated skeleton vertex), computes affine excess vectors for P-objects and C-objects, and finds two vectors whose sum equals (CF) exactly. Each selected word and actual edge-label sequence is independently replayed to check endpoints, edge availability, absence of repeated vertices, one use of Q, and the exact sum. There is no numerical LP, optimization, or restriction on the magnitudes/signs of weights. The cases are all actual-copy/real-tail pairs with their unordered groups in the 16-pair list and with a central fragment. Their counts are:

| F | Required identities |
|---|---:|
| 01 | 18 |
| 12 | 18 |
| 23 | 16 |
| Total | 52 |

Reflection i->7-i preserves red and blue group sets, the units, central groups and 16-pair list; it interchanges 01/67,12/56,23/45. The program checks this reflection and the case counts, and prints both literal witnesses for every case. The finite path enumerator is only a way to find the explicit certificates; the equality replay and the preceding geometric expansion prove the universal claim. This completes the lemma. QED.

## 6. Exclude every remaining artificial placement

First, every ordinary central group is unit. If its unique actual track were occupied, H connected would give a direct connector leaving its interior to some other occupied actual track, because the two real F-tails are nonempty. The lemma (or the forbidden-pair list) excludes that transition. Thus each ordinary member of {23,24,35,45} has weight one.

By reflection it suffices to treat F01,F12,F23.

**F01.** All four central groups are ordinary unit tracks. The only distinct-group neighbors of 01 in the 16-pair list are 35 and45; their interiors are empty. Opposite-copy connectors to blue01 are forbidden. The two F-tails therefore cannot connect in H to any other actual occupied track. But C has more than eight vertices, so it has an occupied blue track. The first transition on an H path from a real F-tail to that track is impossible. This excludes F01, and by reflection F67.

**F12.** All four central groups are ordinary unit tracks. The only distinct-group neighbors of either outer double 01 or67 in the 16-pair list are central groups; these have no interior. Opposite-copy connectors are forbidden. Therefore connectedness of H forces both outer doubles unit as well (the nonempty F-tails guarantee a different occupied track). Now all groups outside A have weight one. Put A0=w12+w56=w02+w57. The red tour weighs c=A0+6. The simple six-site augmented cycle

    0-2-1-6-5-7-0

uses exactly the six A groups and weighs 2A0+2=2c-10. It may use the actual F track; its signed cycle bound is still valid. Thus 2c-10<=c, giving c<=10, contrary to the hypothesis. This excludes F12 and F56.

**F23.** The ordinary central tracks 24,35,45 are unit. B equality forces w23=1, even though F is exceptional. The real tail attached at 3 has no direct connector to another actual group: all possible pairs with its positive central fragment were excluded by the lemma. It also cannot connect directly to the other real F-tail. Indeed, the red tour minus F is an actual real 2-to-3 core of weight c-1; adding positive prefixes of both tails and such a connector gives a simple real cycle of length at least (c-1)+1+1+1>c. Connectedness of H and nonemptiness of both tails now contradict the first transition from the 3-tail on any path to the 2-tail. This excludes F23 and F45.

Together with the distinguished F07 and central F34 exclusions, this covers all eight original F placements. QED.

## 7. Structural lesson and scope of verification

The decisive ingredient is a **two-object fragment inequality**, not a numerical feasibility test. In any weighted track model with a longest-path cap p and augmented-cycle cap c, if two actual competing simple objects containing a connector have aggregate excess 2ell+2h-b, then necessarily ell+h<=b/2. Such a certificate can mix real paths with augmented cycles and thus is stronger than using only opposite endpoint-fragment cycle sums. In the present motif the near-balanced 4-cycle switch block makes b=1-sigma d<=2, so every positive central fragment is isolated from other tracks. This suggests a reusable unbounded structural rule for larger site orders: find small-defect alternative tours and fragments overcounted by two mixed path/cycle witnesses. It avoids a finite weight or gap search. Further work should turn this into broad motif and separator lemmas for t>=9 rather than repeating the completed eight-site enumeration.

Reproduction: from the problem directory run

    python3 sims/distinguished_switch101.py
    python3 sims/central_isolation101.py
    python3 sims/central_fragment101.py

All three exact replays passed in [push-triggered CI run 49431121529](https://github.com/FlareZ123/sniper/actions/runs/49431121529), head commit 56d85620012e4c4a5a05a0b7d01745d8cba1dbff. The decisive checker blob is 88629744e646f016c1a5d9fc15cad882c50d22e0. The earlier central checker blob is 902daec8c73b5ed8eecb38a84270b786efabf09d and the distinguished checker blob is 159c93a2dafc21dfcd47c2c3fd1b8649. The 52-case replay additionally checks the six-site cycle identity and reflection. The finite certificates are exact integer identities; the graph-lifting, connectedness and prior 201-orbit exclusions remain written mathematics requiring independent review. The previous v3 packet retains its frozen count 201/202, 1608/1616, 1576 exact Farkas certificates; the combined author-level count is now 202/202 and 1616/1616. No original verified-solution count changes.

For independent review, prioritize the graph-to-connector masking in Section 3, the zero-length split-tail degeneracy and actual-copy expansion in Section 5, and exhaustive coverage of the 16-pair compatibility list. The original source reports k=9 computer-assisted, so the contribution here is a new internally documented proof route, not a claim of first resolution of the original conjecture.
