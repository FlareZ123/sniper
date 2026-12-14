# Improved universal seven-path density and sharp quartic subclass (Agent 90)

**Status:** author-level partial theorem for the unrestricted k=7 question; sharp asymptotic coefficient for the maximum-degree-four subclass, pending independent mathematical/computational review and scoped novelty. No additional original-problem count. Uses the earlier [A130 seven-path theorem](seven-density-agent130.md) and its good-block census, and the general structural lemmas from [exact-five](exact-five-agent145.md). All degrees are recomputed after insertions; a path is simple and weakly degree-increasing (reversal covers decreasing).

## Results

For every n>=7,
```
677 h(n,7) >= 921 n - 933.
```
For n>=14 the independent stronger-at-small-order estimate
```
35 h(n,7) >= 47 n - 6
```
also holds. Thus the unrestricted lower asymptotic coefficient improves from 47/35=1.342857... to 921/677=1.360413..., with upper coefficient 32/23=1.391304... unchanged.

For every 7-saturated graph G of maximum degree at most four,
```
46 |E(G)| >= 64 |V(G)| - 142.
```
The A130 construction (32 edges on 23 vertices, maximum degree four) proves that the coefficient 32/23 is **sharp** for this entire subclass, not just for graphs with paired lows. For a graph sequence with total excess delta=sum_{d(v)>=5}(d(v)-4)=o(n), the same asymptotic lower coefficient 32/23 holds. In particular any family beating 32/23 by a fixed positive density margin must have linear total degree excess above four.

As further consequences of the [all-order six formula](six-all-order-agent90.md) and [exact five formula](exact-five-agent145.md), h(n,6)>h(n,5) for every n>=6, and the new 47n-6 bound gives h(n,7)>h(n,6) for every n>=32 (previous sufficient onset 100). These are partial consecutive-k results for CLZ Problem 4, not the general assertion.

## 1. Notation and useful universal refinements

Use A130's notation: high vertices have degree at least three, cubic vertices degree three, anomalies degree at least four; F is the high-induced graph, with H=a+h highs, a anomalies and h cubics, D=sum_high(d-3), C=H+D, delta=D-a. Let E_A count anomaly-anomaly edges, K the number of components of F, s_A the number of singleton-low incidences at anomalies, P_A the number of paired-low incidences at anomalies, and L graph leaves. Singleton lows have two distinct high neighbors; paired lows have one high neighbor and one paired mate. There are no isolated graph vertices, at most one leaf, and no leaf at a cubic. Write p=4e-5n; then 2C=n+p+2L. Each cubic block B has (h_B,t_B,s_B,e_B) as in A130; t_B counts anomaly attachments. Put t=sum t_B, s_C=sum s_B.

A weak local maximum is a high vertex with no increasing six-path ending there. **Every weak local maximum is globally maximum degree.** Otherwise choose a global maximum v of larger degree and add the missing edge uv from the weak maximum u. Both promoted vertices are terminal relative to old edges; if the new edge is used, it is the last edge and must run u to v. An old six-prefix at u avoiding v is impossible. A promoted endpoint alone can be restored to its old degree without invalidating the path. Thus the addition fails. This argument also shows that two weak highs cannot be nonadjacent. Consequently in the presence of any anomaly, every cubic block is good in A130's sense.

If P_A>0, the A130 insertion argument gives a unique high local maximum w, and all such incidences at w. In fact P_A<=2: if low vertices u,v at w belong to different low pairs, add uv. Both become cubic, neither can be entered from w, and w is the unique (strict) global maximum. A new path using uv has at most one low preceding u,v and then terminal w, order at most four. The old edges through u or v alone gain no directed transition. This fails saturation. Thus at most one low pair has incidences at anomalies. The leaf lemma gives unique high local maximum and no paired neighbors of it when L=1; hence L=0 or P_A=0, P_A<=2.

**Anomalies always exist when n>=7.** Indeed, if all highs are cubic then each high component is a pure cubic block; A130's finite census proves no good pure cubic block (already before the paired-stub test). Each contains a weak high, so there is just one. It has at most 14 vertices by a subcubic spanning tree with diameter<=5. The separate [cubic-only enumeration](../sims/seven_cubic90.py) generates all 99 connected subcubic no-P7 graphs, and all choices of paired and singleton slots with even totals and n=h+B+S/2>=7. A weighted high path uses weight two at a start with a paired stub, one with a singleton stub, zero otherwise. Of 101 old-six-or-shorter assignments, none passes all high-high nonedge insertions: if two cubics promote to four they must terminate a newly long path with the new edge, needing an old six-prefix avoiding the other. The test visits every simple path in the high graph with one vertex deleted. Every permitted prefix can be realized using the corresponding low(s); no low matching assumptions enter this exclusion. The generator is complete by deleting a leaf of a spanning tree and inducting by all possible neighbor subsets, with exact isomorphism checks; WL is only a bucket key. This excludes every all-cubic graph.

Hence in every graph under consideration there is no bad cubic block. We use A130's exact 18-row good-block catalogue; removing its mixed (4,3,2,3) row leaves 17. The removed row is not necessary for the liability inequality below, but we use A130's proof of its impossibility and the one-anomaly component bound. In particular 2K<=a+2, and all blocks have order<=5.

## 2. First improved finite bound

Define g_B=4(e_B-h_B)+3t_B+s_B-h_B. The good-block census gives 12g_B>=12(t_B-1)+h_B-t_B. The quotient forest bound is a-K<=E_A+sum(t_B-1). The degree identities are
```
t+2E_A+s_A+P_A+L=3a+D,
2p-C=2delta+2E_A+sum g_B-P_A-5L.
```
Therefore, retaining the positive anomaly-edge and singleton terms rather than dropping them,
```
G0 := 24p-13C >= 22delta+14E_A+s_A-11P_A-59L+6a-12K.   (1)
```

For n>=14 we have a>=2. To see this, if there is only one anomaly w then every block has t_i<=1 and A130's list (after excluding the mixed row) has every cubic attached to w. If d(w)=4, then h<=4, and at most h+4 low slots remain after counting the w-cubic edges; n<=1+h+(h+4)<=13. If d(w)>=5, the noncomplete blocks in A130's one-anomaly list (paired P3, singleton P3/P4, C4/C5) all fail an internal high-high insertion: the promoted endpoints have degree four and the only possible final anomaly is w, with at most h_B+max low weight+1<=6 vertices. Thus all blocks are K1, K2 or K3 with respectively 2,2,0 singleton slots and no paired slot. There cannot be two such blocks, since inserting an edge between their cubics promotes them to four and a new path can have at most an old weighted prefix of order three in one, the other promoted endpoint and then w, order at most five. With only one block, h<=3, there are at most two singleton lows (each needs a cubic slot since w is the only anomaly), at most two anomalous paired-low endpoints, or one leaf, so n<=8. If no cubic exists, singleton lows are impossible and at most two paired endpoints or one leaf cannot supply d(w)>=4.

If P_A=L=0, (1) gives G0>=-12. Otherwise F has a unique high local maximum, K=1, and every other anomaly has a strictly higher anomaly neighbor, so E_A>=a-1, delta>=1 when a>=2. Substitution in (1), with P_A<=2 and exclusive special types, gives G0>=-12-13L. As 2C=n+p+2L, this is 35e>=47n-6, as asserted for n>=14.

## 3. Liability pairing: the only negative block

Define A130's f_B=36(e_B-h_B)+25t_B+9s_B-13h_B. The good row inequalities now give
```
f_B=-6 if (h_B,t_B,s_B,e_B)=(1,1,2,0),
f_B>=3s_B otherwise.
F0 := 18p-13C = 16delta+14E_A-2s_A-11P_A-47L+sum f_B.
```
The negative row is a cubic x with exactly one anomalous neighbor w and two singleton lows, called a cheap root. Each of its two singleton incidences has liability 3; each anomaly singleton incidence has liability 2. All other cubic singleton incidences have enough f credit (at least 3 apiece) to pay a bad endpoint of their singleton low. Thus the negative term sum f_B-2s_A is bounded below by minus the total liability J of singleton lows whose **two** endpoints are cheap roots or anomalies. Such a low has liability 6,5,4 according to endpoint types.

Fix one global maximum z, an anomaly. For each of these bad-bad singleton lows u not adjacent to z, add uz. The new u is cubic, z terminal. If a new seven-path uses only z among promoted vertices, restoration gives an old path. A path using uz must end there; a prefix to u from its cheap-root endpoint has at most one low, that root and u, hence too short. Consequently a new seven-path must use u on old edges. The following necessary alternatives hold.

* Two anomaly endpoints: impossible, since raising u from two to three gains no old-edge increasing transition.
* A cheap-root endpoint x and an anomaly w: to gain a transition one must enter u from x. The prefix before w has at most one other low, x,u. Therefore there must be a nondecreasing simple anomaly path of order at least four starting at w.
* Two cheap roots x,y: to gain a transition one must enter u from one of them and leave through the other. At most one low precedes x,u,y. Therefore one of their attached anomalies w has a nondecreasing simple anomaly path of order at least three starting at w.

In each case z's promotion can be restored along any witness avoiding the new edge, since it is an old global maximum and terminal. A cheap root at w requires every increasing anomaly path starting there to have order at most four (old singleton+x followed by that path); a direct singleton incidence at w requires order at most five. Thus the possible source w has longest anomaly path length 3..4 for cheap roots, 4..5 for direct anomaly singleton endpoints.

Charge the full liability 6 of a cheap-cheap low to one qualifying cheap-root attachment at its anomaly w, and liability 5 of a mixed low to the qualifying direct singleton slot at w. Each root slot has two lows and pays at most 12; each direct singleton slot pays at most 5. All slots are non-anomaly slots, at most d(w)-d_A(w) at w. The exception of a bad-bad low adjacent to z can be charged directly to its slot at z, at most 5 per such slot. No slot pays twice for the same incidence.

### First global charge bound
For ordinary charges the source is in an anomaly connected component of order at least three. In a component of order three that is a path, the middle cannot start an anomaly path of order three, so only the two leaves qualify, with at most 6+delta_component free slots total. If the component is a triangle, free slots total 6+delta_component. In components with v>=4 and E edges, E>=v-1>=3 gives 4v+delta_component-2E <= (10/3)E+delta_component. Components of order one or two have no ordinary source. Include all slots of the triangle and components of order >=4 in these bounds, and just the leaves of an order-three path. If z is in the counted set its exceptional slots are already covered at capacity 12 per slot; otherwise add at most 5d(z)<=20+5delta_z, with delta_z not counted. Thus
```
J <= 40 E_A+12delta+20,
F0 >= 4delta-26E_A-11P_A-47L-20.              (2)
```

## 4. Closed quartic anomaly components

Call a connected component Q of the anomaly-induced graph closed quartic if every vertex in it has full degree four. These are all local maxima. An increasing path can first enter Q at i after some prefix of degree at most three. Let L(i,j) be the longest simple path order in Q from i to j and L_i=max_j L(i,j). The maximum possible prefix weight before i is at most q_i=6-L_i (or zero if i has no free slot). This follows by appending a longest anomaly path starting at i. A real six-prefix ending at j needs max_i(q_i+L(i,j))>=6. Adding a missing edge ij within Q promotes both to five, so they are terminal on old edges. It requires a six-prefix ending at one endpoint avoiding the other; the same test with L in Q minus that other endpoint is necessary.

A quartic connected no-P7 graph has order<=26: a spanning tree has degree<=4 and diameter<=5, with a central edge bounding its size by 2(1+3+9)=26 (even-diameter center gives a smaller bound). The [quartic census](../sims/seven_quartic90.py) exhausts all such graphs by connected vertex extension and exact isomorphism. It uses q_i at its upper bound, hence tests only necessary properties, not speculative realizability. Counts at orders 1..26 are
```
1,1,2,6,21,78,59,66,67,75,76,83,80,80,70,65,53,44,31,24,14,10,5,3,1,1
```
(total 1016). Only ten pass all internal high-high insertions, of orders 1,2,3,4,5 with counts 1,1,2,3,3. Only four also permit every vertex strong: K1,K2,K3,K4. Since weak highs in distinct anomaly components are nonadjacent, at most one closed quartic component fails the strong condition. In the ten HH survivors the crude maximum of 12 times the free slots at vertices with L_i in 3..5 minus 14E_Q is 88 (attained in the overestimate by K1,4). The census asserts both facts.

For a strong K1 or K2 there is no ordinary charge source. For K4 there are only four free slots, so liability<=48<14E_Q=84. For K3, there are six free slots and longest anomaly path order three: only cheap-root sources can receive ordinary charges. We show there are at most three cheap roots attached to the triangle.

Suppose x is cheap attached at v in a triangle v,w,u. Add the missing edge xw. The promoted x has degree four and w degree five, terminal. Without the new edge, a path through x can enter it from v but can then only end there; a prefix through Q-v's other vertices avoiding w has at most two anomalies and three prior vertices (q_i<=3), so this is too short. A path starting at x with a low prefix has at most one low, x, and three anomalies, too short. A path using xw must end x,w; the only chance is a prefix of order five into v avoiding w and x, requiring three pre-anomaly vertices before entering the third anomaly u. Thus u must have at least one non-cheap cubic attachment (a cheap root gives at most two vertices, a direct low at most two). Exchanging w and u forces this at both other triangle vertices. If cheap roots occur at one triangle vertex only, at most two fit; if at two vertices, each must reserve one slot and at most two fit total; if at all three, each reserves one slot, at most three total. So liability<=36<14E_Q=42. The exceptional slots at z if it belongs to a closed component cost at most 20 extra.

Consequently the sum of ordinary charges at all closed quartic components is <=14 times their total anomaly edges +88. For maximum degree four this immediately gives F0>=-11P_A-47L-108. Substitution yields 46e>=64n-142 (using exclusive P_A,L). Disjoint copies of the A130 23-vertex seed all have maximum degree four, so the coefficient is sharp along orders divisible by 23 (the K6 fillers used for the unrestricted all-residue upper bound are not needed for this sharp subsequence).

## 5. Mixed-degree components and new universal coefficient

Every other anomaly connected component contains at least one anomaly of degree>=5, so its delta_component>=1. All its charged slots (including any exception at z) are bounded by 4v+delta_component-2E <=2E+5delta_component since v<=E+1. At most 12 liability per slot gives J<=24 E_A+60delta+108 when combined with the closed quartic bound. More precisely, writing E_open for edges of these mixed/high components,
```
J <= 14E_A+10E_open+60delta+108,
F0 >= -44delta-10E_open-11P_A-47L-108
   >= -44delta-10E_A-11P_A-47L-108.            (3)
```
A sequence with delta=o(n) has E_open=o(n): the degree-four induced components within these anomaly components each have order<=26 and each touches an anomaly of degree>=5. The sum of full degrees of the latter is <=5delta, so at most 5delta quartic components, at most 130delta quartic vertices and at most delta higher-degree vertices. Thus E_open <= (520delta+5delta)/2 <=263delta. Equation (3) gives the claimed sharp asymptotic lower bound.

To improve the unrestricted coefficient, combine 99 times (2), 157 times (3), and 296 times (1), using 6a-12K>=-12 and dropping s_A>=0. The coefficients on delta and E_A cancel exactly. The left side is 256F0+296G0. Dividing by 24 gives
```
488p-299C >= -253P_A-1229L-937.
```
Substitute 2C=n+p+2L and p=4e-5n:
```
677e >= 921n - (253/2)P_A -465L -937/2.
```
With P_A<=2, L<=1 and the exclusive special types, the maximum constant is 933.5. Both other sides are integral, hence 677e>=921n-933 for all n>=7.

## 6. Consequences and reproducibility

The [Lean arithmetic file](../formal/SevenSharp90.lean) kernel-checks 13 declarations: row liabilities, the exact G0 bound, special-case finite bound, capacity inequalities, the two F0 bounds, the cancellation, both new density inequalities, and the strict h5-to-h6 / h6-to-h7 arithmetic deductions. The fixed-k formulae and analytic graph facts are hypotheses, not claimed end-to-end formalized. Lean 4.36.0-rc2, warningAsError, standard axioms only.

The two exact graph enumerators run in sims: python seven_cubic90.py and python seven_quartic90.py (NetworkX 3.6.1 for exact isomorphism). They enumerate 99 and 1016 graph representatives respectively. Cubic-only: 101 old-free slot assignments, zero HH pass. Quartic: ten HH pass, four strong-compatible, worst liability overestimate 88. No random graph search or numerical fit is used. Completeness is conditional on the cited structural lemmas, plus the explicitly explained generation and necessary path tests. The full graph proof and census require independent review.

The unrestricted seven-path coefficient still lies in [921/677,32/23]. The new sharp maximum-degree-four result isolates the remaining obstruction in positive-density degree excess above four; resolving that case and exact seven-path residues remain research tasks. No claim to resolve the original all-k problems.
