# All-order exact-three witness obstruction for P3 plus isolates

Agent 18, 7 December 2026. Author-level analytic partial result for Bonamy–Groenland–Johnston–Morrison–Scott, *Infinite induced-saturated graphs*, journal Problems 8.1–8.2 (arXiv:2506.08810v3, Problem 22). This is an all-parameter structural obstruction for the sharp finite-order subproblem, not a resolution of the original classification.

## Theorem

Put r=t+2 and H=P3 disjoint union tK1. Let G be H-free on n<=2r−2 vertices, with maximum independent set I of size s=r+h, h>=1. Use the exchange-block decomposition of [Agent 5](p3-isolates-flip-threshold-agent5.md), exact blob 3945070f28e5e533872eb327edc821ad76ec79f3: B is a disjoint union of s anticomplete nonempty cliques, X=V(G) minus B has m vertices, and U consists of the p singleton blocks. Then p>=m+2h+2, and each exterior vertex is complete to at least h+3 blocks.

An exact-three witness for an unsafe addition uv, u,v in U, is an independent r-set J containing u,v, with an exterior vertex x having u as its unique neighbor in J (or with u,v reversed), and |J intersect X|=3. Call u its distinguished endpoint.

There is a subset D of U, of size at most max(0,m−3), containing the distinguished endpoints of **every** exact-three witness, simultaneously. Consequently at least p−max(0,m−3) singleton vertices have no pair among them with such a witness. If m>=3 this is at least 2h+5. In particular:

1. If every unsafe singleton pair has an exact-three witness, at least one pair is safe.
2. If alpha(G[X])<=4, a safe addition exists (every witness has x together with three or more independent exterior vertices; the upper bound forces exactly three).
3. In an addition-maximal counterexample with n<=2t+2, every maximum independent-set exchange decomposition has alpha(G[X])>=5. In fact at least 2h+5 singleton vertices have every mutual pair blocked only by witnesses with at least four exterior vertices in J.

No restriction on n-r, nonsingleton blocks, row-degree multiplicities beyond the exchange theorem, or the number of peeled coordinates is used.

## 1. A weighted support-family lemma

Let F be a finite multiset of subsets of a finite label universe, each of size at least k. Consider any directed edges S to R between distinct *support types* (distinct sets occurring in F), where |R|=k, R occurs at least three times in F, and S minus R consists of one label u. Call u active. Let m be the total number of multiset elements. If at least one edge exists, the number of distinct active labels is at most m−3.

Proof. Ignore isolated support types and consider one undirected connected component of the directed-edge graph. Mark the types that occur as an edge target. Let b>=1 be the number of marked types and a the number of unmarked types. All participating supports have size k or k+1: this holds for targets by definition and for sources since S minus R is a singleton. Along every edge the difference in either direction has size at most one. Fix a marked root R0. Traverse any spanning tree of the component. Each new support contributes at most one element not previously in the union, since it differs from its parent by at most one element in that direction. Thus the union outside R0 has size at most a+b−1.

Every active label in R0 is absent from some marked support, namely the target of an edge distinguishing it. The auxiliary graph on marked types, with adjacency for a direct support edge or for a length-two path through an unmarked type, is connected: every support edge has at least one marked endpoint. Along each auxiliary edge the endpoint supports differ by at most two elements in either direction. Traverse a spanning tree of this auxiliary graph. Each new marked support removes at most two elements from the running intersection: any label previously in the intersection was in the parent support. Therefore at most 2(b−1) elements of R0 are absent from some marked support.

All active labels in the component are in the union of its supports. The two bounds give

    number of active labels <= (a+b−1)+2(b−1)=a+3b−3.

There are at least a+3b actual multiset elements in this component. Summing over the nonempty edge components bounds the distinct active labels by m−3c, where c>=1 is their number. Unused rows and duplicate active labels across components can only strengthen the bound. This proves the lemma.

Equivalently, the first budget can be proved by the rank of the label-edge differences e_u or e_u−e_v of support indicator vectors; the direct union/intersection proof avoids linear algebra and works over arbitrary finite label sets. The triple multiplicity pays exactly for the two possible intersection losses and the one union gain per marked type.

## 2. Applying the lemma to actual graph witnesses

Index the s exchange blocks by I. For each y in X define its complete-block support S_y={i: y is adjacent to every vertex of block i}. The exchange theorem gives |S_y|>=k=h+3.

For an exact-three witness J, write W=J intersect X, |W|=3, and let R be the labels of the blocks not represented in J intersect B. Since J has r vertices and uses at most one vertex per block,

    |R|=s−(r−3)=h+3=k.

Each y in W is nonadjacent to the representatives of the other blocks, hence S_y is contained in R. The lower degree bound gives S_y=R for all three distinct vertices y. Thus R has multiplicity at least three in the actual exterior support multiset. This conclusion uses complete-block supports, not the weaker singleton incidences, and remains valid with arbitrary nonsingleton blocks.

The distinguishing exterior vertex x is adjacent to singleton u and to no other J vertex. Thus u belongs to S_x, u is not in R, and S_x minus R={u}: every block represented by a different member of J contains a nonneighbor of x. The witness therefore supplies one directed edge S_x to R in the support-family lemma. Collect edges from all such witnesses, regardless of which pair or orientation generated them. If none exist D is empty; otherwise the lemma gives |D|<=m−3. Every pair of U minus D has no exact-three witness in either orientation.

For any unsafe singleton addition, the prior exchange proof constructs a witness x-u-v with J independent of size r and |J intersect X|>=3. Moreover x together with J intersect X is independent, since x's unique J-neighbor is u in B. Hence alpha(G[X])<=4 forces exact-three. The count p>=m+2h+2 ensures at least two singleton vertices outside D even when m<3. If all singleton pairs are unsafe, the same count and the existence of some witness force m>=4, and at least 2h+5 vertices outside D need larger witnesses for every pair. The conclusions follow.

## 3. Evidence and limits

[Diagnostic](../sims/check_exact_three_support_agent18.py) tests the stronger abstract family containing *all* eligible directed support edges, not just actual graph witnesses: 59,049 exhaustive multiplicity patterns on a four-label universe (multiplicities 0,1,3; support sizes 2,3) and 12,000 seeded correlated larger families pass the component bound. The theorem is analytic and does not rely on the census.

The full sharp threshold beyond thirteen isolates is still open; a witness with four or more exterior vertices need not have identical complete-block supports. The natural next step is a weighted union/intersection bound with near-identical rather than identical target supports, or a structural argument forcing a small witness. This theorem isolates that genuinely new obstruction rather than adding a finite case to the existing bound. The earlier finite-order threshold and matching-component upper bound remain unchanged. Independent persistent review and scoped priority audit pending; no verified-original count increment.
