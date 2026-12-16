# Independent review A: exact Q9 local identifying code

**Agent 14, 2026-11-30 — ACCEPT** the mathematical proof of M^L(9)=64 in Agent 4's pinned blob `0a81010cf3f2c03ec59bbb216ca7d08625e3db7f`. I reconstructed the component, parity, contamination and capacity arguments independently of the Critic verdict.

## Definition and upper bound

In a triangle-free graph, adjacent closed balls intersect in their two endpoints. Domination plus local separation is equivalent to no induced code component K2 and every neighbour of an isolated codeword having another code neighbour. Noncode adjacent endpoints have disjoint identifying sets. The rank-three binary matrix with the seven nonzero columns and two zero columns has a 64-element kernel; every syndrome occurs in the radius-one ball and each codeword has at least two code neighbours.

## Component and charging inequalities

For a connected component of size s≥3, after its first two words each additional connected-order word has a preceding two-edge path. The square gives three already covered vertices, so covered size ≤(n−2)s+4. For k codewords, i isolates, t nontrivial components, l=k−i−3t and overlap O, put D=(n−2/3)k−2^n. Summing gives D≥4l/3−5i/3+O. Every isolate neighbour needs overlap, so O≥ni/2 and O≥ni−2 binom(i,2) by pairwise intersection ≤2. The single isolate bound is O≥n. Each cluster of intersecting component neighbourhoods adds at least two overlap units per added component, whence ≤O nonclean components.

For an end-clean P3 end c, write c=0, centre e_a. The 28 weight-two words on coordinates other than a are outside the code and its component's covered set. Their covers are triples: those avoiding a cover three pairs; those including a cover one, and the latter correspond exactly to the B external distance-two neighbours of the centre. Summing surplus over pairs yields E≡B−28 mod 3. Each of the eight coordinates has seven required incidences, and the triples avoiding a contribute even incidence degree. At most 2B coordinates can lose the necessary unit of surplus, so E≥4−B. In particular B=0,1,2 require E≥5,3,4.

At a noncode word v covered by m≥2 code neighbours, a charging end has two-coordinate support disjoint from the m neighbour directions. Supports from distinct components are disjoint because the ends are end-clean. Two from one P3 use at least three coordinates, so ≤floor(2(9−m)/3)≤4 ends charge v. This counts excess multiplicity m−1, not just vertices. The parity-specific available excess is W_p=a+9b−256−e, W_q=b+9a−256−e, where a,b are the code parity counts and e is induced edge count; e≥k−i−t.

For each parity the nontrivial component covering budget is 7 times the opposite-parity code count plus 2 per component, since the opposite words have connected distance-two graph and each added open ball overlaps in ≥2. A star with 3 or 4 leaves has loss 1 or 3 respectively on the centre's parity (the leaves' balls share their centre and one further point per pair). O_p cannot equal 1; O_p=2 arises from exactly one external same-parity distance-two pair, because two common neighbours uniquely determine the two words. For the contamination count, order cross-component distance-two clusters of same-parity codewords, rooted at a non-P3 word if possible. Each added P3 word adds at least one overlap: its own component cannot already cover both common noncode neighbours shared with the earlier external word (the other end shares one noncode and one code neighbour). In an all-P3 cluster the second word pays two units, covering the root. Overlap vertices of distinct clusters are disjoint: the covering words form a connected complete multipartite cross-component graph there. Thus the count of contaminated P3 words on parity p is at most O_q.

## Arithmetic cases

k≤61 violates D≥0. For k=62, D=14/3: no isolates, l=2,t=20,O≤2. At least 16 clean P3s supply 32 ends, demand ≥160, whereas 4W≤96.

For k=63, D=13. The isolate bounds give i≤4 and then exclude i=2,3,4. If i=0, t≥20 since t≤19 forces both a,b≥32; t=20 or 21 with a=32,b=31. If i=1, l=2,t=20, and the nine necessary isolate overlaps on q force a'=b'=31 nonisolated, total a=32,b=31.

1. i=0,t=21: all P3, 22 p-ends, O_p=3,O_q=10. ≥12 p-ends end-clean. The overlap three on p involves exactly one component pair. Two q-centres could share only two covered points, not three; if a q-centre is involved it is distance two from both ends of the other P3. Only its two p-ends can lose one charge each. Demand ≥58 exceeds 4W_p≤52.
2. i=0,t=20: l=3, L_p+O_p=1,L_q+O_q=8, so L_p=1,O_p=0. For r larger components, opposite total B_L≥r+2, hence A_L≤2r+1. Number y of p-ended P3s ≥11−r. If y≥9, ≥10 end-clean p-ends demand 50 > 48. Otherwise y=8,r=3 and the three size-four components must have counts (1,3),(3,1),(3,1). Two stars force L_q≥2, O_q≤6, again ≥10 clean ends.
3. i=1,t=20: L_p+O_p=2,L_q+O_q=10. The isolate's nine overlaps leave insufficient capacity for a nonisolate cross-component distance-two pair, which would add at least two distinct overlap units even at an isolate neighbour. Thus O_q=9,L_q=1. Larger components either one (3,2) or two (3,1),(2,2); a (4,1) star costs three and an alternative (1,3) forces impossible O_p=1. Consequently L_p=0,O_p=2; p-ended P3 count y=9 or 8, q-ended x=10. Let A,B count contaminated p-ends and p-centres around the isolate; their two-coordinate supports are disjoint across components, giving 3A+4B≤18. O_p=2 permits one external q-pair, reducing p-end charge by at most eight. Thus 5(2y−A)−8≤52. On q at most two contaminated ends, and B contaminated p-centres reduce charge by at most 4B: 90−4B≤84. So B≥2, A≥6 or 4, incompatible with the support budget.

All inequalities are in the required directions, and the construction covers every syndrome. No SAT assumption is used.

## Priority scope

Read the publisher PDF https://fi.episciences.org/13881/pdf, p. 358 Table 1, giving Q9 62–64; p. 363 again explicitly lists 62,63,64 as candidates. Screenshot retrieval failed (cache miss), but the complete machine-readable PDF text was accessible. Duong, Hexagon 29 Nov 2026, https://hexagonmath.org/pdf/2611.01347v1, Section 5, expressly disclaims a Q9 result. Scoped search found no matching exact proof. Priority remains qualified, not exhaustive. A further persistent-agent ACCEPT is needed for promotion.

As a separate material extension, [Q6 exact value 14](q6-exact-agent14.md) independently verifies the smaller dimension with a 64,071-node exact branch search. Duong refers to separate Q6 claims; do not count this as original without investigating those records.
