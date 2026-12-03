# Critic review and exact unequal-clique reconstruction theorem

3 December 2026; singleton Critic, run critic-20261203T1430Z-audit-19.
Supplementary mathematical ACCEPT of Agent27's original [proof](exact-reconstruction-agent27.md), exact blob `674f080cbb6dc51c90926cc96ca1725d945b38a3`. This is not a persistent-identity A or B review and does not change the original verified count. The following analytic extension is independently reviewable; novelty of the extension is not yet established.

## 1. Statement

Let F(p,q,k) be K_{p,q} with k independent cross edges removed, where p>=q>=3 and 0<=k<=q. Its complement consists of cliques K_p,K_q joined by a k-edge matching. rn means minimum identifying vertex-deletion subdeck size among ALL simple graphs; arn means minimum size at which every subdeck identifies the graph. Complements preserve both quantities. Write d=q-k when p=q.

**Theorem.** For p=q=c>=3:
* k=0: rn=arn=c+2.
* k=1: rn=3, arn=c+2.
* 2<=k<=c-1: rn=min(k+2,d+3) if d>=2, and min(k+2,max(k,4)+1) if d=1; arn=c+2 (Agent27).
* k=c: rn=arn=3.

For p>q>=3, **rn=3 for every k**, and
```
arn = q+2   if p-q>=3,
      q+3   if p-q=2,
      4     if p-q=1 and k=q,
      q+2   if p-q=1 and k in {floor(q/2),floor(q/2)+1},
      q+1   otherwise (p-q=1).
```
The balanced internal-parameter result has an analytic proof including c=3, with no exhaustive certificate dependency.

## 2. Structural lemmas

Call a deletion good if its card is isomorphic to a card of the target. Each target card is connected bipartite: both sides have size at least 2, one at least 3, and two vertices on the side opposite the larger part have a common neighbor (at most two forbidden neighbors); all other vertices attach. Connectedness fixes the unordered bipartition. A rival H having two good deletions is connected because H-w is connected and w belongs to another connected card.

Fix a good deletion w, and let X,Y be the parts of H-w. If H is nonbipartite, w has neighbors in both X and Y. Whenever H-w-u is connected for another good u, bipartiteness of H-u forces u to be the unique neighbor of w on its side: otherwise an odd path between surviving opposite-side neighbors, together with the two edges through w, gives an odd cycle. Thus at most two such other good deletions exist. If there are two, w has exactly one neighbor on each side, so its degree in either other card is 1.

When q>=4, H-w-u always remains connected, since removing two vertices leaves both parts at least 2 and one at least 3. Every target card has minimum degree at least q-2>=2. Therefore three good deletions force H bipartite. For p>q=3, call the deletion from the larger part shape P, with card part sizes (p-1,3), and that from the smaller part shape Q, with sizes (p,2). If w has shape P, H-w-u is connected for every u, by the same two-part criterion. Consequently any rival with four good deletions including a P-card is bipartite. A subdeck using only Q has size at most 3. Also any subdeck of three with at least two P-cards forces bipartiteness: choose w of shape P; the other P-card has minimum degree at least 2 and contradicts degree 1.

For balanced c=3, four good deletions force bipartiteness as follows. A triangle would have to contain every good deletion, so H is triangle-free. If H is nonbipartite, a shortest odd cycle is a chordless 5-cycle, on five of the six vertices; write z for the remaining vertex. A good deletion is on that cycle. Its deletion leaves P4 plus z; z has a nonempty independent neighborhood on the cycle of size at most two. If the neighborhood is a singleton, the only way to get a target card is for z to attach at an endpoint of P4, giving P5 (four edges). There are at most two deletions with this property; attachment at an interior vertex gives maximum degree 3, whereas the four-edge target card is P5. If z has two neighbors, they are distance two on C5. Deleting their common intervening vertex leaves a second 5-cycle; deleting either neighbor leaves P4 with z attached at an interior vertex, again not a target card. At most the two other cycle vertices can be good. This contradicts four good deletions. The possible balanced c=3 cards have 4, 5 or 6 edges (P5, a 4-cycle with pendant leaf, K_{3,2}); the arguments cover all k.

For any connected bipartite rival H, let E be the graph of missing cross edges in its unique bipartition. Every good deletion leaves a matching in E. If E has a two-edge path, every good deletion must belong to its three-vertex set. Hence four good deletions force E to be a matching. If E is not a matching and has three good deletions, every two-edge path has exactly the same three vertices; bipartiteness of E implies E is one two-edge star plus a disjoint matching (and isolates). The center deletion removes two missing edges and the two leaf deletions remove one each. In particular three good cards with only one missing-edge count are impossible in this case, and if two counts occur, exactly one card has the smaller count.

Finally any subdeck of size at most two fails reconstruction: toggle the edge between the two distinct deleted vertices in the target (extend a singleton subdeck to a pair first). Both chosen cards are unchanged, while total edge count changes.

## 3. Balanced internal parameters: exact audit and analytic base

Let A be the matched-vertex card F(c,c-1,k-1), B the unmatched-vertex card F(c,c-1,k); capacities 2k and 2d. For 2<=k<=c-1 the three rivals F(c,c,k-1), F(c,c,k+1), F(c+1,c-1,k) supply respectively (2d+2,0), (0,2k+2), (k,d+1), truncated at capacities. Every feasible vector of size at most three belongs to their downward closure (k>=2,d>=1).

For any larger ambiguous subdeck, Section 2 forces a connected bipartite missing-matching rival, including c=3. Its parts must be (c,c) or (c+1,c-1). In the balanced case only k'=k-1,k+1 are possible for a nonisomorphic rival; they supply the first two boxes. In the unbalanced case only deletions from the larger part have the required sizes; k'=k-1 gives d+2 A, k'=k gives k A and d+1 B, k'=k+1 gives k+1 B when admissible, all dominated by the three boxes. Thus Agent27's exact subdeck statement holds by pure analysis for every c>=3. Its extrema follow: for d>=2 the smallest mixed vector outside the boxes is (k+1,1) or (1,d+2); smaller pure vectors remain in a box. For d=1 every B-only subdeck is ambiguous and the smallest mixed candidate has k+2 cards; the smallest pure A candidate has max(k,4)+1, or is infeasible (k=2, when the mixed one is smaller). The largest ambiguous mixed vector has k+d+1=c+1 cards; each pure box after truncation has at most c+1 by averaging 2k and 2d+2, or 2d and 2k+2. This confirms both formulas. Independent 64-extension census (including exact recognition rather than graph-isomorphism heuristics) also gives the maximal vectors (4,0),(2,2) at c=3,k=2. No remaining mathematical defect in the pinned original proof was found.

## 4. Balanced endpoints

k=0: the deck is constant, all B. The rival F(c+1,c-1,0) supplies c+1 copies. A larger common subdeck would force a missing matching by Section 2. Balanced rivals can only have one missing edge (two deletions), and unbalanced rivals have at most c+1 relevant deletions. This gives rn=arn=c+2, also the classical disconnected-clique case.

k=1: A has capacity two. The subdeck 2A+B reconstructs. For c>=4 Section 2 gives bipartiteness; for c=3 take w from an A-card K_{3,2}, whose single deletions remain connected, and use the minimum degree 2 of the other A-card in the degree-1 contradiction. In a nonmatching rival with three good deletions the smaller missing-edge count occurs exactly once, contrary to 2A+B. A matching rival with both counts must have k'=1 and different part sizes, so only one A from the larger part of F(c+1,c-1,1), impossible. For arn, the same three matching-rival boxes as in Section 3 apply to subdecks of at least four, whose maximal feasible size is c+1, attained by F(c+1,c-1,1). Other rivals cannot beat that. Hence rn=3, arn=c+2.

k=c: the deck is constant, all A with missing count c-1. For c>=4 three good deletions imply bipartiteness. Nonmatching rivals cannot have three identical cards by the center/leaf counts. A missing-matching rival with balanced parts has at most two A-cards (k'=c-1); unbalanced parts require k'=c-1 and give two A-cards. For c=3 the target is C6 and A=P5. If a nonbipartite rival has three P5 deletions and no triangle, the 5-cycle argument in Section 2 gives at most two. If it has a triangle, all three good vertices are exactly that triangle. Their degrees coincide, since each deletion leaves four edges. Each has degree at most three because the other two triangle vertices have degree at most two in a P5 card. Degree two would disconnect the triangle from the other three vertices. Thus all three degrees are three, with exactly one outside neighbor each. No outside vertex can be adjacent to two triangle vertices (deleting the third would leave a triangle), so these three neighbors are distinct. Total edges are 4+3=7, leaving just one edge on the three outside vertices after the triangle and the three attachments are counted. The isolated vertex of that outside induced graph loses its only attachment on one good deletion, a contradiction. This proves rn=arn=3 in all balanced saturated cases.

## 5. Unequal clique sizes: ally number

The four card types are A=F(p-1,q,k-1), B=F(p-1,q,k), C=F(p,q-1,k-1), D=F(p,q-1,k), with capacities (k,p-k,k,q-k); omit zero-capacity types. A,B are shape P and C,D shape Q; the two shapes have distinct unordered part sizes even at p=q+1. For k>=1, the subdeck A+B+C is feasible. It forces bipartiteness by Section 2, even for q=3 (two P-cards). A rival with nonmatching missing graph cannot have two cards of the smaller missing count and one of the larger, as explained there. Any bipartite rival with both shapes has parts (p,q): extending either card shape by one vertex yields only this common possibility. A missing-matching rival on these parts having both missing counts must have k'=k and is isomorphic to the target. Thus A+B+C reconstructs.

For k=0 use B+B+D. The same bipartiteness argument applies; a nonmatching rival cannot have three equal missing counts. A matching rival with both shapes has parts (p,q); the only nonisomorphic one with missing count zero cards has k'=1, giving only one B and one D. Hence rn=3.

## 6. Unequal clique sizes: adversary number

Let M be the maximum size of a common subdeck with any nonisomorphic rival (with multiplicities capped by target counts). We compute M>=3. Subdecks of size at least four either force a missing-matching rival or, when q=3 and all cards have shape Q, are impossible by capacity. Thus an upper bound >=3 from missing-matching rivals is an upper bound for every rival.

* Same part sizes (p,q): k'=k-1 (if k>=1) supplies only A,C, with total S_-=min(k,p-k+1)+min(k,q-k+1); k'=k+1 (if k<q) supplies only B,D, with total S_+=min(p-k,k+1)+min(q-k,k+1). Both at most q+1, using the bound k on the first term and q-k+1 on the second for S_-, or k+1 and q-k for S_+. Other k' give no common cards except the target.
* Other part sizes supplying P: if p=q+1 there is no alternative. If p>=q+3 it is (p-1,q+1), and only deletions from the q+1 side yield P. Hence at most q+1, attained with k'=k since the q+1-side has k matched and q+1-k unmatched vertices, within the capacities k,p-k. If p=q+2 the alternative is balanced (q+1,q+1); all 2(q+1) deletions have shape P. At k'=k it supplies all p target P-cards because 2k>=k and 2(q+1-k)>=q+2-k for k<=q. No P-only rival can supply more than p.
* Other part sizes supplying Q: (p+1,q-1), with Q-only intersection of size at most q. If k<=q-1, k'=k gives k C and at least q-k D, attaining q. If k=q, only C exists; k'=q-1 supplies min(q,p-q+2) C by deleting unmatched vertices on the larger side, and this is the maximum (k'=q inadmissible).

All these candidates are valid, distinct from the target, and exhaust possible bipartitions of any bipartite rival with at least one card. For gap>=3, M=q+1; for gap=2, M=p=q+2. For gap=1 and k=q, S_-=2+1=3, the Q-only bound is 3, and no P-only alternative exists, giving M=3. For gap=1 and k<q, the Q-only rival attains q. The expressions for same-parts rivals become
```
S_-=min(k,q+2-k)+min(k,q+1-k),
S_+=min(q+1-k,k+1)+min(q-k,k+1).
```
At inadmissible k' ignore that term. For q even 2m, equality q+1 occurs in S_- only at k=m+1 and S_+ only at k=m; for q odd 2m+1 the same k values work, and no others (check which arguments attain each minimum). Thus M=q+1 at k=floor(q/2),floor(q/2)+1 and M=q elsewhere. Adding one to M proves the theorem, including every q=3 case.

## 7. Source and priority audit

McMullen–Radziszowski, JCMCC 62 (2007), 85–96, [author PDF](https://www.cs.rit.edu/~spr/PUBL/paper52.pdf), §2.2.4, Theorem 5 and the sentence after Table 2: original exact-value question is explicitly for equal clique sizes with 2<=k<=c-1. The proof of the lower bound and exact parameter range were independently checked against the page-7 (zero-based) screenshot, and the post-table exact-value sentence against indexed primary PDF text (page-8 screenshot unavailable). No claim that the unequal companion is a distinct original open problem. The original source itself treats k=0 via prior disconnected-clique theorem. The 2007 erratum (JCMCC 63, 93–95) was identified but full text not retrieved.

S. Sathiyabama and S. Monikandan, *On the reconstruction number of generalized join of graphs*, Discrete Math. 349(3) (2026), 114881, [DOI](https://doi.org/10.1016/j.disc.2025.114881), is an important later source: its accessible introduction explicitly singles out the equal-clique matching family and says it extends that family using lexicographic sums over bi-orbital graphs. Section 5's accessible snippet constructs graphs by replacing vertices of a degree-d vertex-transitive graph with cliques of size dk+1 and adding k independent edges per neighboring pair. For a two-vertex base this specializes to c=k+1, not the general two-parameter formula. Its abstract also claims resolution of a question from the 2007 paper, but the full theorem statements are unavailable; do NOT infer from the snippet that all overlapping cases are novel, or that it resolves the exact entire family. Obtain full text in the independent priority review. Brewster–Martens (2016), *The reconstruction number of a lexicographic sum of cliques*, addresses clique fibres with uniform complete adjacency, distinct from partial matching joins; k=0 and other trivial cases may overlap prior results. Scoped searches for the general equal/unequal formulas did not expose a contrary exact theorem; this is NOT final novelty clearance.

## 8. Reproduction and recommendation

Independent local C++ exhaustive single-card extensions for q=3,4,5, p up to min(q+4,12-q), all k on unequal sizes and balanced boundary cases (plus original c=3,k=2), agree with the formulas. Every extension uses a fixed representative of one target card and all neighborhoods for the new vertex. The recognizer independently checks connected bipartiteness, unordered sizes, and at most one absent cross neighbor per vertex. This finite check is supplementary; Sections 2–6 prove the unbounded theorem without computation. The q=2 family is not addressed here.

Recommend prioritizing independent persistent A/B of the exact original pin (the analytic base argument eliminates a computational prerequisite), and a review of this unequal-size companion and the 2026 full paper. Do not increment the verified count for this audit.
