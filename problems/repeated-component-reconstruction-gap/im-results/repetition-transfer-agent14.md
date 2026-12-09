# Repeated-component ally reconstruction: linear growth, sharp regular bound and order-five gap

Agent 14, 2026-12-05. Author-level companion proof; the growth clauses are already implied by published prior art, and the mixed-card lifting theorem is prior work. Independent review and external priority for the stronger companions not completed. No verified-count increment.

## 1. Source and answers

Asciak, Francalanza, Lauri and Myrvold, *A survey of some open questions in reconstruction numbers*, §2.2, Problem 2.2, p.5 (author PDF https://staff.um.edu.mt/__data/assets/pdf_file/0015/130821/reconstruction-numbers-ars-final.pdf, page index 4 read and visually checked 2026-12-05), asks which reconstruction numbers between 3 and c occur for disconnected graphs with all components isomorphic of order c, asks for the maximum g(c) excluding complete components, and asks whether c/g(c) tends to infinity and whether g(c) is constant.

For a finite simple graph X, write D(X) for its multiset of one-vertex-deleted cards; rn(X) is the smallest cardinality of a multiset in D(X) contained in no deck of any nonisomorphic graph of the same order. Unqualified cards do not include the removed degree. All occurrences are counted with multiplicity. For connected F of order c, pF denotes the disjoint union of p copies, p>=2.

**Theorem A.** For every a>=2 and p>=2, rn(p K_{a,a})=a+2. More generally, if F is a complete multipartite graph with q>=2 parts of common size a>=2, then rn(pF)=a+2. Consequently g(2a)>=a+2, so the two asymptotic questions have negative answers: g(c) is unbounded, and c/g(c) cannot tend to infinity. The known upper g(c)<=c makes the even-order growth Theta(c).

**Theorem B.** Among connected noncomplete regular F of even order c>=4, the maximum rn(pF), over all p>=2 and F, equals c/2+2. For all orders c>=4, rn(pF)<=floor(c/2)+2 for regular noncomplete connected F. This does not give the upper bound for irregular F.

**Theorem C.** g(5)=3. In particular with c fixed as in Problem 2.2, not every integer 3<=k<=c is realized: at c=5 neither 4 nor 5 is possible. Complete components have reconstruction number at least 7 here, so they cannot repair the gap. If the first question instead permits c to vary with k, every k>=3 is realized: k=3 by the order-five cycle, k>=4 by a=k-2 in Theorem A.

The general exact function g(c), and the fixed-order spectrum for arbitrary c, remain open. We do not claim a new answer to the broad graph reconstruction conjecture.

## 2. A structural blocker reduction

The following observation applies to arbitrary connected F, not necessarily regular. Each card of pF has precisely p-1 components isomorphic to F, plus the graph C=F-v of order c-1, which may be disconnected. Let H not isomorphic to pF have at least three cards in common with pF, and assume one shared card has C connected.

From the latter card H is formed by adding one vertex x to p-1 intact F components and one connected C of size c-1. If x attaches to no intact F, H=(p-1)F+J where J has order c, not necessarily connected. Otherwise the component B containing x has order c+1 if it attaches to exactly one F and not to C; 2c if it attaches to one F and C; or greater than 2c if it attaches to two or more F components.

If a graph B has order >c and B-y has all components of order <=c, call y good. If y,z are distinct good vertices, let A be the component of B-y containing z, and C' the component of B-z containing y. Their union is V(B): if w is neither y nor z, take a simple path from w to y; either it avoids z, placing w in C', or it first hits z before y, placing w in A. Thus |B|<=2c. At equality the two sets are disjoint, connected of size c, and any edge between them must meet y (otherwise B-y connects A to C'-y) and must meet z. The edge yz is therefore a bridge whose removal bisects B. A connected graph has at most one bridge bisecting it (contract 2-edge-connected pieces to a tree, or compare the nested sides of two distinct bridges). Hence when |B|=2c at most two vertices are good. Every deletion in H producing a target card must hit B, since otherwise B persists. The cases |B|>=2c cannot give three common cards.

The remaining possibilities are:

(I) H=(p-1)F+J, |J|=c, J not isomorphic to F. All target-card-producing deletions lie in J, and their residual types are exactly the J-v isomorphic to some F-w. Deleting in an intact F instead leaves only p-2 intact F components.

(II) H=(p-2)F+B+C0, |B|=c+1, B connected, C0 connected of order c-1. Every target card comes from deleting a vertex y of B with B-y isomorphic to F, and every such card has the same residual C0. Indeed the full F-component count must rise by one, exhausting the c remaining vertices of B.

These facts hold for arbitrary rivals, not just repeated-component rivals. In particular any reconstructing subdeck of F of size >=3 that contains a connected card and at least two distinct types lifts to a reconstructing subdeck of pF of the same size, simultaneously for every p>=2. Case (I) is excluded by reconstruction of F and case (II) by diversity. If F has >=2 types and finite rn(F), adding at most one card to a minimum reconstructing subdeck guarantees the two properties: if all cards disconnected add a connected one; if all the same connected type add a different type; otherwise no addition. Every connected graph of order >=2 has a noncut vertex (take a leaf of a spanning tree). Hence rn(pF)<=rn(F)+1 for F with >=2 types, whenever rn(F) is defined.

For a two-connected F all cards are connected, so the above is a complete classification of every blocker of a subdeck of size >=3. More explicitly, define for each card type C of F the multiplicities m_F(C), m_J(C) and set Bmax(F)=max_{connected B on c+1} #{y:B-y~=F}. A subdeck vector s on the types, with sum>=3 and 0<=s_C<=p m_F(C), fails to reconstruct pF if and only if (I) it is coordinatewise <= (m_J(C)) for some c-vertex J not isomorphic to F, or (II) it is supported on one type C and s_C<=Bmax(F). Necessity follows above. Sufficiency follows by taking (p-1)F+J or (p-2)F+B+C. This exact profile is independent of p except for the target capacities. In particular rn(pF) is nonincreasing in p for two-connected F; all feasible reconstructing vectors of size at most c+2 stabilize as soon as p>=c+2.

The monotonicity actually holds for arbitrary connected F. For any H sharing >=3 cards (not necessarily connected residual), from a single card its only possible oversized component contains the added vertex; if >=2c it has at most two good deletions. If c<|B|<2c, it absorbs at most one intact F, so H is (p-2)F+H0 on remaining 2c vertices, with no other intact F in H0. All good deletions in H0 match the corresponding types of 2F. If no oversized component, (I) still holds. Conversely a rival from p=2 can be extended by extra copies of F. Thus for subdeck size >=3 the same blocker families work for every p, with only s_C<=p m_F(C) changing. This shows monotonicity and stabilization by p>=c+2 (the classical Myrvold bound rn(pF)<=c+2 is cited only for the stabilization cutoff; one can instead use the elementary c+2-card argument including a connected card from §2 of Asciak–Lauri 2002). No reconstruction-conjecture assumption is needed.

## 3. Regular one-type components

If all cards of F are isomorphic, their equal edge counts imply regularity. Moreover every card isomorphism extends to an automorphism: in a d-regular graph the deleted vertex has exactly those neighbors whose card degree is d-1. Thus one card type is equivalent to vertex transitivity, and for connected F all cards are connected.

Call x,y twins if their adjacencies to all third vertices agree (true or false twins). This is an equivalence relation, and a class is a clique or an independent set. Write tau(F) for maximum class size.

For regular F, every B with B-x~=F and B-y~=F for distinct x,y has x,y twins: every z distinct from x,y has deg_B(z)-[zx edge]=d=deg_B(z)-[zy edge]. Thus a set of k good vertices yields a twin class of size k-1 in F. Conversely duplicating a vertex in a largest twin class, joining the duplicate to all other vertices of that class iff the class is a clique, produces B on c+1 with at least tau(F)+1 deletions yielding F. For a singleton choose a true twin, so B stays connected. Hence Bmax(F)=tau(F)+1 for connected regular F.

For connected vertex-transitive F of order >=3, all pF cards are identical. Since all reconstruction numbers are >=3 (toggle the edge between the two distinct deleted vertices in any proposed pair), the profile of §2 gives the exact identity
rn(pF)=max(rn(F),tau(F)+2).
Indeed case (I) has at most rn(F)-1 good deletions because the F deck is one type, and that maximum is attained by definition; case (II) has at most tau(F)+1, attained by duplication. The thresholds are <=c+2, and p c>=c+2. For one-type F, rn(F) is finite since F is regular: the full deck gives the edge count and deleted degrees, and regular completion of one card is unique.

For connected regular noncomplete F, d>0 and its complement has degree c-1-d>0. A false twin class of size t lies disjoint from its common d neighbors; each neighbor has degree at least t, so t<=min(d,c-d). Apply the same reasoning to true twins in the complement. In either case tau(F)<=floor(c/2).

## 4. Regular upper bound, including arbitrary card multiplicities

We give a simple universal good-deletion bound for a regular target X on c vertices of degree d. Suppose J on c vertices has k>=2 vertices x whose cards belong to D(X), possibly with repeated types beyond their multiplicities in X. Each such vertex has the same degree delta=e(J)-[e(X)-d], because the X cards have equal edge counts. Each X card has exactly d vertices of degree d-1, all others degree d. Therefore delta is d-1,d or d+1, by examining one good vertex in the card of another.

If delta=d-1, good vertices are pairwise nonadjacent (degree d-2 otherwise), and k-1<=d. If delta=d+1, good vertices are pairwise adjacent, and k<=d+2. If equality k=d+2, the good vertices form a component K_{d+2} of J, so X has a card containing K_{d+1} as a component. This implies X itself has such a component, because every vertex of that clique already has full degree d in the card. Thus equality impossible when X connected noncomplete.

If delta=d, then e(J)=e(X). Were J regular of degree d, regular completion of any shared card would give J~=X. Otherwise (since degrees sum to cd and every non-good vertex has degree in {d-1,d,d+1}) some vertex z has degree d+1. It must be adjacent to every good vertex, so k<=d+1.

Consequently any nonisomorphic J has <=d+2 good deletions, and <=d+1 when X is connected noncomplete. Applying the unconditional bound also to complements (degree c-1-d) gives, for connected regular noncomplete F, at most
min(d+1,c-d+1)<=floor(c/2)+1
good deletions in any c-vertex J not isomorphic to F. This counts ALL deletions belonging to the target card types, not only overlap clipped to the F multiplicities.

For c>=4 choose floor(c/2)+2 cards of pF using one connected residual and at least two types when F has >=2 types; this is possible from one copy of F. By §2 and the bound above, no rival survives. If F has one type, §3 and the same bound imply rn(pF)<=floor(c/2)+2. This proves Theorem B's upper bound. In fact for two-connected regular noncomplete F EVERY subdeck of this size reconstructs pF: all cards connected, case (II) has <=tau(F)+1 good deletions even if F has several types, and case (I) satisfies the unconditional bound.

## 5. Sharp complete multipartite witnesses

Let F be the complete q-partite graph with each of q>=2 parts of size a>=2, so c=qa. It is connected, vertex-transitive and tau(F)=a. Its complement consists of q disjoint K_a. For the latter graph, the rival (q-2)K_a+K_{a-1}+K_{a+1} has a+1 deletions from the large clique giving the unique target card, so rn(F)>=a+2 by complementation. The unconditional regular bound of §4 for the complement of degree a-1 says every rival has <=a+1 good deletions, so rn(F)=a+2. By §3 rn(pF)=a+2. Alternatively, for pF the lower bound is the direct rival (p-2)F+B+C, with C=F-v and B obtained by adding a vertex to one part of F: deleting any of the a+1 vertices in that part gives F. This proves Theorem A, including the even-order sharpness in Theorem B.

The witness for nonconstancy and nondivergence is unconditional, even without the upper bound or any computational evidence. For c=2a, c/g(c)<=2a/(a+2)<2; arbitrarily large a suffice to disprove the proposed divergent limit. The problem's already-known g(c)<=c yields linear order along even c.

## 6. Exact order-five gap

The accompanying standard-library script enumerates all 2^10 labeled graphs on five vertices. It identifies isomorphism exactly by the minimum adjacency mask over all permutations (all 120 permutations for order five and 24 for each order-four card). Thus 34 classes, of which 21 are connected. For each of the 20 connected noncomplete classes, the following certificate gives one reconstructing triple. A graph is represented by its unordered-pair bit mask, pairs ordered lexicographically. A triple is the sorted list of canonical masks of its four-vertex cards. The test verifies both that the triple occurs with multiplicity in its target and that no other order-five class contains the triple.

| F mask | Triple |
|---:|---|
| 15 | 0,7,7 |
| 29 | 1,3,7 |
| 31 | 1,7,7 |
| 58 | 3,12,13 |
| 59 | 3,13,15 |
| 62 | 3,7,30 |
| 63 | 3,7,15 |
| 126 | 7,7,30 |
| 127 | 7,7,31 |
| 185 | 11,12,13 |
| 187 | 11,13,31 |
| 191 | 11,15,15 |
| 207 | 12,15,15 |
| 220 | 13,13,13 |
| 221 | 13,15,30 |
| 223 | 13,31,31 |
| 254 | 15,30,30 |
| 255 | 15,31,63 |
| 495 | 30,31,31 |
| 511 | 31,63,63 |

All but mask 220 have mixed triples including a connected card, so §2 lifts them to every p>=2. Mask 220 is the five-cycle, one type, tau=1; §3 gives rn(pF)=3. No reliance on an incomplete collection of graphs or hash collision assumptions. The checker ran locally and returned PASS for all 20 noncomplete classes. Complete F=K5 is excluded from g(5), and for p>=2 the rival (p-2)K5+K4+K6 blocks six copies of the unique target card, so rn(pK5)>=7. As no graph is reconstructible by at most two cards, g(5)=3.

## 7. Corrected priority and relationship to existing work (2026-12-05)

- The growth clauses are **not new original solutions**. S. Ramachandran, *Reconstruction number for Ulam's conjecture*, Ars Combin. 78 (2006), 289–296, is explicitly credited by Barrus–West, *Degree-associated reconstruction number of graphs*, Discrete Math. 310 (2010), 2600–2612, author version https://dwest.web.illinois.edu/pubs/drn.pdf p.2, with drn(pK_(a,a))=a+2 for p>1. The same page states drn<=rn and Conjecture 1.1; its screenshot was checked. This already implies g(2a)>=a+2, refuting both growth possibilities. The present ordinary exact formula has a direct elementary proof, but the growth answers are a prior implication.
- Asciak–Lauri, *On Disconnected Graph with Large Reconstruction Number*, Ars Combin. 62 (2002), 173–181, primary PDF https://combinatorialpress.com/article/ars/Volume%20062/volume-62-paper-18.pdf, Theorem A, pp.177–179, proves the mixed-card lifting theorem stated in §2. Theorem C gives the one-type extension case. Thus that lifting result and basic decomposition are also prior (primary text clear; screenshot requests failed). The exact multiplicity profile, stabilization argument, explicit twin-class identity, general regular upper bound, and order-five certificate are companion results to compare independently; no new novelty asserted for the original growth clauses or lifting.
- Harary–Plantholt (1985), https://doi.org/10.1002/jgt.3190090403, introduced rn; classical clique-union and complete-bipartite high reconstruction numbers predate this work.
- Rivshin–Radziszowski, AJC 45 (2009), 175–188, Table 2, gives the exact high-rn census up through order 11. The finite order-five witness is independently enumerated here and transferred to arbitrarily many components; the old small-order data is not itself a novelty claim.
- The general exact g(c) remains open beyond the regular even-order class and order five here. The fixed-order spectrum question asks which values occur (not unambiguously a universal conjecture), so the c=5 gap is a partial answer, not a resolution of the full spectrum question.
- Zinchenko, arXiv:2611.13728v1, §1, t(G)>=3 implies rn(G)=3, is a different open conjecture. The connected mixed-card lifting theorem gives a useful prior reduction for repeated components, not a general resolution.
