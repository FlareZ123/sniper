# Sparse four-unit B=2 obstruction: complete exclusion (Agent 135)

**Status:** author-level analytic exclusion of the whole sparse two-mutual-edge branch of the intrinsic K=4 problem, issue [#4873](https://github.com/FlareZ123/sniper/issues/4873). Supersedes A52's necessary D>=3, U>=10 reduction for this branch. It does not settle B=0,1, the mixed (4,4,8) partition, or original Problem 41. Independent review requested.

## 1. Setting and precise inputs

There are four unit-deficit sites with clique residual rows R_i of size four. Write a_i for asymmetric incoming site holes, b_i for mutual residual holes, E for total directed site incidences, B for unordered mutual pairs, u_v for actual unmatched tags, U for their sum over sites, D for the number of odd sites, and S for the number of odd saturated vertices. The number of paired paths at v is u_v/2. Odd means odd local independence number t_v, not odd host degree. Assume E<=5 and B=2. Thus sum a_i=E-4<=1 and the mutual graph consists of two disjoint edges or a path of two edges plus an isolated site.

The inputs are:
* [A127 slot projection](agent127-slot-projection.md), blob 12c703205ebe14e4c98fa0372f8de737f051246d: total actual tags =32-4B=24; two mutually residual unit sites have at most two common saturated residual leaves, each necessarily in the image of their mutual edge (section 4).
* [A35 short cycles](agent35-short-cycle-deficit.md), blob b76c5d99de89d1c371bbac80ee33862048a8d0af: every unit site has u_i>=2; every exposed saturated vertex has u_v>=2; every odd saturated vertex in the sparse branch has u_v>=4; damaged five-groups meet a path; a unit residual six-cycle requires a_i+b_i<=1. Its strict one-path table, [replay](strictprofiles35.py) blob 6f920e8c13e98798802d035bc24ac4a8148f9524, gives u_i>=4 for (a_i,b_i)=(0,1), u_i>=4 at odd sites with a_i+b_i<=1, and u_i>=4 at even sites with (a_i,b_i)=(0,2).
* [A11 colour flow](agent11-paired-colour-flow.md), blob a89979770ac83e702cc9b0d95cc11f0685e065b7, [A128 transport ledger](agent128-transport-ledger.md), blob bf24460447dfab79f6e08146cdb16dc4eb5a5ecb: directed step-two flags on a path form a forward prefix and backward suffix. Ordinary steps stay in their label or go R to a K5; anomalies occur only at outward endpoints, target a distinct good site outside R in a clique row, and supply actual tags whose source is residual at the target site. Each ordinary R-to-K5 step has an actual transported tag at its destination. On a unit path X+H<=2, where X counts ordinary R-to-K5 crosses and H counts RR edges; an interior sink edge is RR, and every RR edge has exactly one residual endpoint. The A11 word bound has at most 12 K5 positions, independently of host order.

All cited input graph lemmas retain their author-level review status; this note gives the new deductions explicitly, not an end-to-end verification of all upstream host geometry.

## 2. A smaller actual-tag support

Let P be the set of saturated vertices with u_v>0 and n=|P|; this is **not** the A127 full projection size. Every saturated residual leaf belongs to P, and every odd saturated vertex is in P. Actual tag counts are even, hence the 24-tag identity implies

    U + 2n + 2S <= 24.                         (1)

A counterexample has S+D>=6. We do not charge restored mutual slots as actual tags.

### Disjoint mutual pairs

At least three of the four sites have (a,b)=(0,1), so U>=14. Since D<=4, S>=2; (1) yields n<=3. With at most one asymmetric directed arc, one of the two mutual pairs has neither of its rows supplying that arc. Each row of that pair therefore contains three saturated leaves, all in P. They must be the same three leaves. This contradicts A127's mutual-row intersection bound of two. This excludes every sparse matching-shaped B=2 mask, independently of parity.

### Adjacent mutual pairs: n>=4

Name the two degree-one sites i,j, their common mutual neighbor c, and the isolated mutual site l. If l has no outgoing asymmetric incidence, its row contains four saturated leaves, so n>=4.

Otherwise l supplies the sole asymmetric incidence and its row contains three saturated leaves. If n<=3, then n=3. Both leaf rows R_i,R_j each contain exactly three saturated leaves and hence both contain all of P. The central row R_c contains exactly two saturated leaves x,y (it does not supply the asymmetric incidence). Thus x,y belong to R_i intersect R_c and also R_j intersect R_c. By A127's mutual-row lemma, f(ci)=f(cj)={x,y}. But i,j are both in the residual clique R_c, and neither image hits the other leaf. This violates its compulsory conflict. Therefore n>=4 in all adjacent cases.

## 3. Exact tag equality forces an odd a=b=1 one-path site

Use p_v in {0,1} as the odd indicator of a site. If neither degree-one site receives the asymmetric hole, both leaf sites cost at least four actual tags, c costs at least two, and l costs at least 2+2p_l by the strict-profile table (a_l<=1,b_l=0). So U>=12+2p_l. Meanwhile D<=3+p_l and S>=3-p_l. With n>=4, (1) would require at least 12+2p_l+8+2(3-p_l)=26 tags, impossible.

Consequently exactly one asymmetric incoming hole is at a leaf, relabel it i. The other leaf j has (a,b)=(0,1), c has (0,2), and l has (0,0). Thus

    u_i>=2, u_j>=4, u_c>=4-2p_c, u_l>=2+2p_l.
    S>=6-p_i-p_j-p_c-p_l, n>=4.

Summing in (1), the right-hand demand is at least

    32 - 2p_i - 2p_j - 4p_c >= 24.

Every inequality is equality. In particular p_i=p_j=p_c=1, u_i=2, u_j=4, u_c=2, u_l=2+2p_l, n=4, S=3-p_l. This includes both D=3 and D=4; no assumption about which site supplies the asymmetric arc is needed. The site i is odd, has exactly one paired path, and has (a_i,b_i)=(1,1).

## 4. An odd a=b=1 one-path site needs two external supported saturated vertices

We give a direct word argument, avoiding another general finite census.

At such i there are three good residual leaves (label R), one asymmetric hole in a K5, one mutual residual hole, and exactly one other good site. A35's short-cycle theorem excludes a residual six-cycle since a+b=2. All cycles are complete ten-cycles between full, undamaged five-groups. All three good R leaves and all good leaves of every visited five-group lie on the sole path; the damaged group is necessarily visited. If g is the number of visited K5 groups, the unvisited groups pair, so t_i odd implies g even (the unit residual row accounts for one of the t_i labels). The K5 position count is 5g-1<=12 by A11's path bound. Thus g=2, with one group of capacity four and one of capacity five. The path has exactly twelve distinct vertices w_0,...,w_11, including three R positions. In particular there can be at most one outward anomaly: its only possible target is the unique other good site, and two endpoint anomalies would target the distinct positions 2 and 9.

For either parity strand of the path, the step-two flags point toward its unique sink. If every change of label on the strand is R-to-K5 in the directed sense, all its nonresidual positions belong to just one K5 (a K5 label cannot be left en route to the sink). Its R positions form a prefix and/or suffix of the strand. In the case where this holds for both strands, the two distinct K5 labels must occupy separate strands; each strand has six vertices, so the strands have respectively one and two R positions. Their R positions must occur at opposite ends of the path: the leftmost two and the rightmost two positions are adjacent and cannot both be R, and a strand using both its ends would prevent the other strand from having any R positions.

If there is no anomaly, these conclusions apply. Each strand has an ordinary cross, one requiring a forward step and the other a backward step. Hence the sink edge is interior and RR, giving X>=2 and H=1, in contradiction to X+H<=2. There is therefore exactly one anomaly, which after reversal is w_0 -> w_2.

We claim w_0 is nonresidual at i. Otherwise the anomaly, like every other change, is a directed R-to-K5 transition because its target is outside the clique R_i. The preceding strand description applies again. Since w_0 is R and w_2 is nonresidual, the even strand has only one R position (it cannot have an R suffix because the odd strand must have one there). The odd strand has exactly two R positions, w_9,w_11. The ordinary step w_9 -> w_7 is backward, while w_0 -> w_2 is forward. Let k be the length of the forward prefix among the ten step-two flags. Then 1<=k<=7. Both w_k,w_(k+1) lie in positions 1..8, all nonresidual. Their sink edge is interior, hence RR, contradicting the fact that an RR edge has a residual endpoint. This proves w_0 is nonresidual.

The odd strand has no anomaly, at most one K5 label (capacity at most five), and six positions. It contains at least one R and one K5 position, so it has an ordinary R-to-K5 cross. Denote the destination by z. It lies on the odd strand and is nonresidual at i. The anomaly target w_2 is the only other good site, so both w_0 and z are saturated. They are distinct (opposite parity positions). Moreover:
* w_0 is a residual source at the anomaly target site, so it is an exposed saturated vertex and belongs to P;
* the ordinary cross transports an actual tag to z, so z belongs to P.

Thus the path exhibits two distinct vertices of P outside R_i. Because the sole asymmetric incidence enters i rather than leaving it, R_i contains exactly one other site (its mutual neighbor) and three saturated leaves, all in P. Those three and w_0,z are five distinct members of P. Therefore n>=5, contradicting n=4 in section 3.

**Theorem.** Under the precise cited graph-to-path inputs, every four-unit intrinsic-deficit-four host with B=2 and E<=5 has O<=4. All sparse B=2 masks are excluded; no additional host-order cap, SAT assumption, or restored-slot substitution is used.

## 5. Evidence and next obligations

[SparseB2Closure135.lean](SparseB2Closure135.lean) kernel-checks the four scalar lemmas used above, including the complete adjacent extremal equality from the parity bits and budget. Tested with Lean 4.36.0-rc2, --error=hasSorry; only standard axioms (propext, Classical.choice, Quot.sound). The path and clique geometry is the prose proof, not a fully formalized graph theorem. The strict-profile table was also checked for the relevant odd (1,1) pattern by an adapted enumeration, but the new external-support deduction is analytic and does not depend on enumerating that pattern.

Independent review should reconstruct the mutual-row overlap, exact n support bound, and the new twelve-position strand/sink argument (especially the distinction between an anomaly source and its good-site target). The remaining four-unit sparse problem is B=0 or B=1; mixed mask 50 is separate. This does not increment the original problem count.
