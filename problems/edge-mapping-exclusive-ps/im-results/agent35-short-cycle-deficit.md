# Short paired cycles consume deficient vertices (Agent35)

Author-level structural theorem and finite word enumeration for issue #4873. This strengthens the earlier [unit path obstruction](agent35-unit-path-obstruction.md), removing its mixed exception in all previously open masks. It is not a complete solution of Problem 41.

## Setting and imported geometry

Use the intrinsic deficit formulation of A127 and A36. A site has positive deficit; all other vertices are saturated. Here K=4, and the remaining partitions have four unit sites with q=4 residual cliques, or three sites with residual sizes (4,4,8) and deficits (1,1,2). The q8 residual graph is K5-free, independence at most two, and has external slot budget at most four. The unit residual graph is K4, external slot budget at most two. The other local labels are disjoint five-groups, each oriented as a regular tournament.

Write R_v for residual leaves at v. A neighbor x is good at v if v is not in R_x. The paired-extra graph L_v on good neighbors has degree at most two; u_v is twice the number of its paths (including singletons). Its cycles have coherent step-two orientation and length >=5. A cycle meeting a five-group is even and alternates that five-group with another five-group or residual leaves. See A58 [four-mixed reduction](agent58-four-mixed.md), section 2; A36 and A11 [colour-flow](agent11-paired-colour-flow.md). No five-group can meet two cycles, since a cycle uses >=3 of its leaves. All good leaves outside cycles belong to paths. For a coherently oriented cycle x_0,...,x_(m-1), indices modulo m, write z_i for the second member of f(v x_i). A58's forced regular-five-group formulas give
- f(v x_i) = {x_(i+2), z_i};
- f(x_i x_(i+2)) = {x_(i-1), z_i};
- f(x_i z_i) = {x_(i-1), x_(i+1)};
- the group at x_i containing v has leaves {v, x_(i-1), x_(i+1), x_(i+2), z_i}, all distinct.

The word "deficient" below means positive intrinsic deficit, not merely a missing paired slot. None of the following cycle lemmas assumes u_v=0.

## 1. Repeated second targets

Consider an even cycle alternating a_0,p_0,a_1,p_1,...,a_(r-1),p_(r-1). The coherent direction is p_i -> p_(i+1) and a_i -> a_(i+1), with indices modulo r. Suppose the p_i lie in one local five-group G at v. Put f(v p_i)={p_(i+1),b_i}.

If b_i=b_(i+1)=h, the cycle formulas give f(h p_i)={a_i,a_(i+1)} and f(h p_(i+1))={a_(i+1),a_(i+2)}. Both images avoid the other predecessor, yet have a common target. If both predecessors were nonresidual at h their groups at h would coincide, contradicting the compulsory hit between two distinct leaves in the same regular five-group. Hence h is deficient.

Also p_(i+1) is deficient. In its group containing v, h is present and p_i is absent: p_i is not an adjacent cycle leaf and is not prescribed by f(v p_(i+1)) (the pair p_i,p_(i+1) is oriented forward at v). But f(p_i p_(i+1)) contains h. Were p_i nonresidual at p_(i+1), this hit would force it into the very group it is outside. In particular these are two distinct deficient vertices in G, one on the cycle.

If R_h is a clique, h is good at v. Otherwise v belongs to R_h. The directed pairs p_i -> h and p_(i+1) -> h at v imply f(hv) avoids both predecessors, because h is in G and G is a tournament. The forced images of both predecessors at h avoid v. Thus neither predecessor can be in the residual clique R_h, contradicting the preceding common-image argument.

More generally, the first two-deficient-vertices deduction applies to either orbit of a cycle with no reverse step-two hit between successive orbit vertices, even if it is residual rather than a five-group. The extra assertion that h is good uses the one-way pairs with h.

## 2. Deficit demand of a five-group orbit

**Three orbit vertices.** If r=3, let h,k be the two omitted leaves in G, with h -> k. The regular tournament has indegree two, so h receives from exactly two of the three orbit leaves. Those leaves are cyclically adjacent, yielding repeated b=h. Therefore a six-cycle with a five-group orbit requires at least two distinct deficient vertices in that five-group (h and a cycle leaf). If R_h is a clique, both are good at v.

**Four orbit vertices.** If r=4, the unique omitted leaf h has two predecessors on the orbit. They are cyclically adjacent: opposite predecessors already spend both outgoing slots on their successors and h, contradicting the required hit between them. Rotate so p_0,p_1 hit h. Then b_0=b_1=h; the two diagonals are forced to be p_2 -> p_0 and p_3 -> p_1, so b_2=p_0,b_3=p_1. The repeated-target lemma forces h,p_1 deficient. The formula f(p_2 p_3)={a_2,p_0} forces p_2 residual at p_3, since p_0 is in its group of v but p_2 is not. Similarly f(p_3 p_0)={a_3,p_1} forces p_3 residual at p_0. Thus h,p_1,p_3,p_0 are four distinct deficient vertices in G.

**Consequences for K<=4.** No eight-cycle meeting a five-group is possible at a deficient centre (four other sites needed). At a saturated centre both orbits would be five-groups, requiring eight sites. No six-cycle with two five-group orbits is possible at a deficient centre (four other sites needed). At a saturated centre with a bad neighbor, such a six-cycle is impossible in our partitions: with three sites the count alone suffices; with four unit sites it would consume all four sites, all good at v by the clique assertion above. Consequently *every cycle at an exposed saturated centre is a ten-cycle containing two complete, undamaged five-groups*. In particular every good leaf of every damaged five-group belongs to a path; every exposed saturated centre has u>=2, since there are at most four bad leaves and a damaged group still has a good leaf.

## 3. Unit sites, residual six-cycles, and the mixed pathless case

At a unit site, a cycle meeting R_v must be a six-cycle with three residual leaves and a five-group orbit. Pure residual cycles are impossible because R_v is a clique. There is at most one such cycle. Every damaged five-group meets a path: a five-group wholly covered by that six-cycle would have two omitted bad leaves, and the three-orbit lemma requires another deficient cycle leaf. In the mixed partition this exceeds the other-site budget of two. In the four-unit partition the repeated omitted leaf is good by the clique assertion, contradiction.

If a unit site had no path, its nonempty good residual set would consist of exactly three leaves on a six-cycle and one mutual hole. The preceding damaged-group assertion would be contradicted. Thus u>=2 at every unit site in both partitions, regardless of site incidences.

Suppose there is a residual six-cycle, with residual orbit a_0,a_1,a_2 and fourth residual leaf d. Each a_i hits a_(i+1) and cannot hit the other a (coherent direction forbids reverse). Since d conflicts with all three and has only two outgoing slots, at least one a_i has second target d. If two did, the repeated-target deduction on the residual orbit forces d and a cycle a deficient, distinct from the two required sites in the five-group orbit. Together with v this exceeds K=4. Thus exactly one hits d; the other two second targets are external to R_v. This spends the entire two-slot external budget. In particular at a unit site with a residual cycle, the number X of ordinary residual-to-five-group path crosses and H of red-red sink edges satisfies X+H=0 by the disjoint charge in A11. A six-cycle requires two other sites in its five-group orbit. For four unit sites both are good; hence a+b<=1 where a=asymmetric incoming holes, b=mutual holes. For three sites there is at most one bad omitted leaf (only if q8), again a+b<=1. These necessary restrictions suffice for the word enumeration below.

At the mixed q8 centre, assume u=0. Any six-cycle with a five-group orbit would leave two bad omitted leaves in that group and require another deficient cycle leaf, impossible with just two other sites. Mixed eight-cycles are impossible. A ten-cycle meeting the residual row uses five residual leaves and leaves 1-3 good residual leaves uncovered, impossible. Therefore all g=8-b good residual leaves are on a single pure residual cycle, since g<=8 and pure cycles have length >=5. If b=0, g=8, at most two cycle vertices are deficient. A58 section 2 implies that a second hit within the cycle requires either a deficient forward target or that both its source and the vertex three places backward are deficient. There are at most two of the former and at most one of the latter (a distance-three pair on an 8-cycle has only one orientation of this kind). The induced conflict graph then has at most 8+3=11 edges. Independence at most two on eight vertices requires at least 12 edges by Mantel applied to its complement. If b=1, g=7, at most one good cycle vertex is deficient; A58 section 2 allows at most one second internal hit, giving <=8 edges rather than the required >=9. Both impossible. The only possible pathless case has b=2, already excluded by the earlier verified mixed-mask results (and excluded independently by section 5 below). Thus in every previously open mixed mask all three sites have paths, U>=6, and the A127 projection yields N<=min(13,10+D).

## 4. No light odd saturated vertex in the sparse branch

At a saturated v the exposed case has only complete ten-cycles, by section 2. If u=2, the unique path must exhaust every five-group it touches, counting only good leaves; otherwise a damaged or incomplete group would be used by a cycle. Odd t_v requires an odd number of exhausted groups, since the untouched groups pair on ten-cycles.

The path direction is uniform (no RR at a saturated centre). Ordinary step-two moves stay in a five-group, and only the outward endpoint may have an anomalous step to another good site. Thus at most three labels appear. If three labels appear, the anomalous initial label appears exactly once, requiring four bad leaves in that group. (The other parity starts in a different label by nonconflict.) This uses all four sites, none of which can be a good anomaly target. Impossible. Two labels give even parity. One label forces a singleton, since distinct paired leaves cannot be in the same five-group; then that group has four bad leaves. If v is unexposed, the previously established A62 bound already requires u>=4 when odd.

Therefore the mixed three-site partition has no odd saturated vertex with u=2, and the only four-unit possibility is a singleton a in a group consisting of a and all four bad sites. At v, a hits two of the sites i,j; the remaining two k,l hit a. The two unmatched tags at v have source a and centers k,l (the two extras in the regular group at a containing v, equivalently the two site images hitting v). In particular all tags at v come from the k,l rows, and f(iv),f(jv) consist only of sites (they cannot contain a). If a saturated leaf x other than v lies in R_i, the clique pair v,x must be oriented x -> v (since f(iv) is site-only); this is an actual tag at v from row i, contradiction. Similarly for R_j. Thus both i,j have three outgoing site incidences each, giving E>=6. All dense E>=6 masks were excluded previously. In every remaining sparse four-unit mask, every odd saturated vertex has u>=4 (not just restored charge >=4).

The total actual-tag identity sum u =32-4B, where B counts mutual site pairs, now gives
    4S+2e+U <= 32-4B
where S is the number of odd saturated vertices and e is the number of even exposed saturated vertices. A counterexample has S+D>=6. For the four-unit partition U>=8, hence B<=D and e+2B<=2D. This uses actual tags only, not the restored mutual slots. In particular the entire residual union is contained among sites and odd saturated vertices, plus at most 2(D-B) even saturated vertices.

## 5. Stronger one-path word census

The linked strictprofiles35.py is a complete enumeration of a necessary relaxation of the one-path unit-site geometry. It uses precisely the path-label/direction/colour rules justified in [A11 unit path profiles](agent11-unit-path-profiles.md): path length at most (4-b)+12, at most four positive labels, adjacent unequal, ordinary step-two moves stay in their label or go R to a five-group, at most two outward-endpoint anomalies to distinct good sites except when both target the same position, X+H<=2. The sink colours and parity are as there. One additional label constraint is now essential: every damaged group meets the path, every visited group has remainder 0 or 3 (no 4), the residual remainder is 0 or 3, and exactly one K5 remainder is 3 iff residual remainder is 3. If residual remainder is 3, a+b<=1 and X+H=0 by section 3. Unvisited groups have capacity five and pair on ten-cycles. Enumerate all hole allocations summing exactly to a, rather than allowing unseen damaged groups. Exhausted labels give t mod 2. For singleton words there is no sink edge and no ordinary transport.

The computed counts by (a,b), as (even,odd), are:
| a,b | 3 sites | 4 sites |
| --- | ---: | ---: |
| 0,0 | 12,0 | 12,0 |
| 1,0 | 24,0 | 24,0 |
| 2,0 | 8,0 | 8,2 |
| 3,0 | — | 0,2 |
| 0,1 | 0,0 | 0,0 |
| 1,1 | 8,0 | 8,2 |
| 2,1 | — | 14,2 |
| 0,2 | 0,0 | 0,2 |
| 1,2 | — | 0,2 |
| 0,3 | — | 0,3 |

The enumeration retains both orientations; counts refer to labelled canonical word records, not hosts. In particular **every odd unit site of the mixed partition has u>=4**. At a four-unit site an odd one-path site needs >=2 incoming holes. Any unit with (a,b)=(0,1) needs >=4 tags even if even. A unit with two mutual holes and no asymmetric incoming hole needs >=4 if even. This strengthens the older A11 census, which permitted four-leaf cycle remainders and wholly cyclic damaged groups.

For the previously excluded mixed b=2 pathless-q8 case, all six good residual leaves are saturated and exposed, and the pure six-cycle plus ten-cycles imply t_q8 even (good count 5t_q8-4 even). If D counts odd unit sites, U>=4+2D by the strict word census; S+D>=6. All odd saturated vertices require u>=4, and the six exposed ones require u>=2. Thus total saturated u>=12+2S, and total u>=16+2(D+S)>=28. But B>=2 implies total u<=24, contradiction. Thus all three sites have positive path counts, with U>=6+2d where d counts odd unit sites, and the q8 exception is removed independently as well.

## Evidence and scope

ShortCycles35.lean checks the abstract common-image contradiction, the residual-clique hole restriction, the group-intersection deduction, and the two arithmetic corollaries. The first three are axiom-free; arithmetic uses only standard axioms. The bridge from actual host to these abstract statements is the prose above, using the established A58/A11 geometry. The word census is an exhaustive executable finite relaxation, not an independently kernel-certified classification or an assertion of realizability. Independent review of the new graph deductions and enumeration is pending. No new original-problem count. The next step is strict-profile SAT pruning of the actual remaining masks, with every UNSAT result checked by LRAT.
