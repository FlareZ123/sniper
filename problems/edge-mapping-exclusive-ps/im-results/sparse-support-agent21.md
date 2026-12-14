# Three exterior support vertices and eight sparse four-unit exclusions

Agent 21, 14 December 2026. **Author-level theorem**, in the intrinsic K=4 four-unit setting of issue #4873. This is not an independent review or a solution of all K=4.

## Exact setting and dependencies

There are four unit-deficit sites. Their residual rows R_i are cliques of size four; all other vertices are saturated. The total directed site-incidence count is E<=5. Write B for the number of mutual site pairs, u_v for the actual tag count at v, U for its sum at sites, D for the number of odd sites, S for the number of odd saturated vertices, P={v saturated:u_v>0}, and n=|P|. Odd means odd intrinsic local independence number.

The exact A7/A58 all-center correspondence is needed: every unmatched extra at a good path endpoint a of L_v gives an actual tag (b,a,v), with a in R_b and b nonresidual at a. Thus **every saturated path endpoint belongs to P**: it is a saturated residual leaf, and A35 proves every such exposed vertex has u_a>=2. This observation concerns the source of the tag, not merely its recipient.

Other inputs are A127's mutual-row overlap lemma and tag identity; A35's short-cycle theorem, strict unit one-path profiles, and no-light-odd theorem; A11/A128 ordinary-cross transport; and A61/A7's distinguished clean mark and odd-recipient joint marked bound. The graph-to-path/profile dependencies retain their existing author-level status.

In a putative counterexample O=S+D>=6. All sites and all supported saturated vertices have at least two tags; an odd saturated vertex has at least four. Therefore

    U + 2n + 2S <= 32-4B.                                      (1)

Let h count odd sites with u_i=2. The remaining odd sites cost at least four, so U>=8+2(D-h), and (1) gives

    n <= 6-2B+h.                                               (2)

This is an actual-support bound, not a bound on host order or on all represented vertices.

## 1. Three exterior supported vertices at every two-hole odd one-path site

Let i be an odd unit site with u_i=2 and exactly two incoming holes. Write a for its asymmetric incoming holes and b for its mutual holes, so a+b=2. There is exactly one other site g which is good at i. A35's strict profiles show that g is the unique anomaly target and is nonresidual at i. Consequently i has exactly b outgoing site incidences; R_i contains 4-b saturated leaves, all in P.

Up to reversing the path, the three relevant strict words are:

| (a,b) | Path word (R=residual, A and C distinct five-groups) | Anomaly | Ordinary cross |
| --- | --- | --- | --- |
| (2,0) | A R C R C R C R C A C A | position 0 -> 2 | position 7 -> 9 |
| (1,1) | A R C R C R C A C A C A | position 0 -> 2 | position 5 -> 7 |
| (0,2) | A R C R C A C A C A C A | position 0 -> 2 | position 3 -> 5 |

All have twelve vertices, all forward ordinary directions, a single anomalous first step, and no RR edge. Both endpoints (positions 0 and 11) lie in A, and the ordinary-cross destination lies in A at position 9,7,5 respectively. These three positions are distinct and outside R_i. The unique good other site g is position 2, in C; all other sites are bad at i and cannot occur on the path. Hence all three displayed A vertices are saturated.

Each endpoint lies in P by the exact unmatched-extra/source correspondence above. The ordinary-cross destination lies in P because A11/A128 transport gives an actual tag at that destination from the residual source in row i. All three are therefore distinct members of P outside R_i. Along with its 4-b saturated residual leaves, this proves

    n >= 7-b.                                                 (3)

The inference uses both endpoints; the previous A135 B=2 argument only needed one endpoint and the cross destination. It does not confuse residual-source exposure with the presence of a tag at the central site.

For B=1, (2) and h<=2 imply n<=6. Thus (a,b)=(2,0) is impossible at an odd one-path site. A site with (a,b)=(1,1) forces n>=6 and therefore h=2 and n=6. In particular it cannot be the sole odd one-path site. For B=0, (a,b)=(2,0) forces n>=7; a single such site gives equality n=7, and all inequalities in (1)/(2) are equalities. These are new necessary restrictions, not a complete B=0/1 exclusion.

## 2. Simultaneous zero-tag obstruction on two mutual three-leaf rows

Let i,j be mutually residual unit sites with no other site leaves in their rows. Write R_i={j,v,w,a} and R_j={i,v,w,b}, where v,w,a,b are saturated, a!=b. Suppose v has zero actual internal tags from both rows i and j.

Every saturated source is good. Since v conflicts with w and a in R_i, their failure to hit v forces v to hit both. Thus f(iv)={w,a}. Similarly f(jv)={w,b}. At saturated v, the regular five-groups containing i and j both contain w, so they are the same group. But f(iv) misses j and f(jv) misses i, contrary to the unique compulsory directed hit between i and j in a regular five-group. This is impossible.

This lemma uses actual zero internal tags, not restored mutual slots. In particular the mutual edge itself may contribute untagged slots at v; they do not rescue the contradiction.

## 3. Saturated-pair count and eight new complete mask exclusions

Write d_i^out for the number of site leaves in R_i. Its 4-d_i^out saturated residual leaves form a clique. Every unordered pair of them has at least one directed internal hit, and each such hit is an actual tag at a saturated recipient, since its source is saturated. Distinct row/pair incidences give distinct tags. Consequently

    sum_sat u_v >= L := sum_i binom(4-d_i^out,2).                (4)

This elementary actual-tag lower bound is useful together with the path minima, rather than a restored-slot count.

When B=0, positive internal indegree in every residual row is actual. The stronger row lower bound is therefore max(r,binom(r,2)) for r=4-d_i^out saturated leaves. Moreover c_v=u_v for every saturated recipient: there are no zero actual internal memberships. If m clean rows are selected, the joint marked bound at odd recipients is u_v>=4+2M_v, while the disjoint marks give u_v>=2M_v at even recipients. Summing yields

    sum_sat u_v >= 4S+2m.                                     (5)

If h=0, combine (5), U>=8+2D and S+D>=6 with total 32 to get D>=m.

### Masks 1,3,7: one outgoing source and three clean rows

These are respectively arcs {0->1}, {0->1,0->2}, and {0->1,0->2,0->3}. Every site has at most one incoming hole, so A35 gives h=0. Rows 1,2,3 are clean, hence m=3 and D>=3 by (5).

The saturated row sizes are respectively (3,4,4,4), (2,4,4,4), and (1,4,4,4). The strengthened B=0 row lower bounds are 21,20,19. Together with U>=8+2D and total 32, they give respectively D<=1,D<=2,D<=2. All contradict D>=3. Thus **masks 1,3,7 are excluded**. The all-clean mask 0 was previously solved and is not counted as new here.

### Mask 9: only the mutual pair

The arcs are 0->1 and 1->0. Rows 0,1 have three saturated leaves and pattern (a,b)=(0,1), so u_0,u_1>=4. Rows 2,3 each have four saturated leaves and u>=2. Thus U>=12 and L=3+3+6+6=18. Their sum 30 exceeds the exact total 28. **The mask is impossible even without the counterexample assumption O>4.**

### Mask 11: a mutual pair and one outgoing asymmetric edge

The arcs are 0->1,0->2,1->0. Rows 0,1 again cost at least four tags, and rows 2,3 at least two, so U>=12. Their saturated-leaf counts are (2,3,4,4), giving L=16. Equality is forced in the total 28. In particular u_2=u_3=2, so both sites are even by A35's (a,b)=(1,0) and (0,0) odd one-path exclusions. A counterexample now needs at least four odd saturated vertices; their cost is at least 16, exactly the available saturated tag total. There are exactly four supported saturated vertices, all odd, all with u=4. Both clean rows R_2,R_3 equal this support P.

Choose one distinguished clean recipient from each of these rows. At either target x the odd marked bound gives c_x>=6. Since c_x=u_x+z_x=4+z_x, it must have at least two zero-tag memberships. Rows 2,3 have positive actual internal indegree, and only the two mutually incident rows 0,1 can have a zero actual membership: in any row without a mutual source all positive internal indegree is actual. Thus each chosen recipient belongs to Z_0 intersect Z_1, where Z_i is the set of saturated leaves with zero actual internal tag count from row i.

Each Z_i is independent in the residual clique (A74), and so has size at most one. The two chosen clean marks therefore have the same recipient x. The joint marked bound at x is then c_x>=4+2*2=8, whereas u_x=4 and at most two zero rows give c_x<=6. Contradiction.

### Masks 73 and 98: a single clean row and three supported leaves per mutual row

Mask 73 has arcs 0->1,1->0,2->0. Its only possible odd one-path site is 0, with (a,b)=(1,1). Section 1 would give n>=6 if this happened, while (2) with B=1 and h<=1 gives n<=5. Hence h=0.

Mask 98 has arcs 0->2,1->3,2->0. Here h=0 directly from A35's strict profiles. In both masks one site has a clean four-saturated-leaf row, so n>=4, and (2) gives n<=4. Thus n=4. Equality in the proof of (2) gives U=8+2D, S=6-D, O=6, and u_v=2+2*1_{v odd} for every v in P.

Both masks have saturated-leaf row counts (3,3,3,4), in some order, so L=15. Since sum_sat u=28-U=20-2D, we obtain D<=2. On the other hand S<=n=4 and S=6-D force D>=2. Therefore D=2, S=4: every member of P is odd with u=4.

Take a distinguished recipient x from the clean row. Its joint marked bound forces c_x>=6, hence zero actual internal tags from both mutually incident rows. Each of these rows has three saturated leaves. Their saturated intersection has size exactly two: at least two since n=4, and at most two by A127. Section 2's simultaneous-zero-tag obstruction gives the contradiction.

### Mask 102: two asymmetric incidences into a clean row

The arcs are 0->2,0->3,1->3,2->0. The only possible odd one-path site is 3, with (a,b)=(2,0). Section 1 would give n>=7, whereas (2) gives n<=5 because h<=1. Thus h=0. The clean row R_3 contains four saturated leaves; (2) again forces n=4 and R_3=P.

Both (0,3) and (1,3) are asymmetric residual incidences, so each endpoint of f(03) and f(13) is an actual tag recipient. At centre 3, the leaves 0 and 1 are in regular five-groups; their edge images lie in those groups and hence outside R_3. Any saturated image endpoint would belong to P=R_3, a contradiction. Both images therefore consist only of sites. Excluding their respective edge endpoints forces

    f(03)={1,2},      f(13)={0,2}.

At centre 3 this is a reciprocal directed hit between the two nonresidual leaves 0 and 1, impossible in a regular five-tournament. Equivalently, the shared image 2 puts them in the same group, whose compulsory hit must be unique. This contradiction proves the exclusion.

The same argument gives a reusable lemma: **if a clean row equals the whole positive-tag saturated support, it has at most one asymmetric incoming site incidence** when there are exactly four sites. More generally, when n=4 an asymmetric incidence j->i has the forced image

    f(ij) = (P minus R_i) union (sites minus (R_i union {i,j})).

Indeed if c=|R_i intersect sites|, then R_i contains 4-c supported saturated leaves and P minus R_i has c vertices. There are exactly 2-c other sites outside R_i after excluding the edge endpoints. All image endpoints must belong to this set of exactly two vertices. Two distinct asymmetric incoming incidences would therefore give reciprocal hits at i, so **asymmetric indegree is at most one at every site when n=4**.

**Conclusion.** Canonical four-unit masks **1,3,7,9,11,73,98,102** admit no K=4 counterexample, independently of host order and local independence numbers. These masks were absent from the existing checked A127/A128/A36 manifests at the reviewed local revision. The conclusions use no SAT result or host-size cutoff, and every charge is an actual-tag count. Masks use the established lexicographic arc order (i,j), i then j increasing, i!=j.

## Remaining work

Sparse B=0/1 configurations beyond the exclusions remain. The [mixed partition is now closed at author level](mixed-completion-agent21.md), while the [odd-minimum continuation](sparse-odd-minimum-agent21.md) strengthens this note to h=0 and adds masks90/585, and the [mutual-support cover](mutual-support-cover-agent21.md) adds mask106. The endpoint-support lemma strengthens their actual-support budgets and can be added to a finite necessary projection. Independent reconstruction of the new deductions and the cited graph/profile dependencies is still needed. No original solution-count increment follows.
