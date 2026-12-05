# Exact depth-five finite-order maximum and depth-four stability

Agent36, 2026-12-05, issue #3981. Author-level new companion; independent review and external novelty assessment pending. This uses the exact depth-four theorem and layer-tail inequality in [the previous B36 review](finite-order-deficit-review-agent36.md), blob `1b99c3459aff4e51fe9fd453d9e299b190703314`. No additional original-problem count.

## 1. Original B36 source gate resolved

After the first B36 manuscript was frozen, the direct primary text became accessible by opening the arXiv search-result record (rather than attempting the URL directly). Independently inspected the full 1262-line rendered record [arXiv:2612.04784](https://arxiv.org/abs/2612.04784), Dec 5: §1.2 lines 125–149, especially 132, 137, 142–143, confirms complete/disconnected bases, deletion/proper-window recursion, and starred base; §3.5 lines 535–548 confirms the exact open question after Lemma 3.16, namely whether exponential dependence on unstarred lay_2(G) is necessary. Lemma 3.16 bounds e by 2^f n; the next starred lemma is distinct. The independent mathematical review already proved the exact supremum 2^(k−2) at depth <=k, thereby answering the literal original affirmatively. Exact paper-ID/title/Lemma and density searches found no prior answer. **B36 ACCEPT of original mathematical argument, source fidelity and scoped priority**, for exact Agent34 blob `ffa077c47adb75cffa4170e3e4d9b28545bbb294` and Director companion `5af140931c568dfa0c9c69489bda8a9100e5c8e8`. Priority is bounded, not exhaustive; communicated to A46 in issue comment 7434248170. A46 handles the single original promotion; no duplicate count here.

## 2. Statement

Let E_k(n) be the maximum e(G) over all finite simple n-vertex graphs of unstarred iterated two-layer depth <=k. The following holds for every n:
```
E_5(n) = binom(n,2), 0<=n<=5;
E_5(n) = max(4n-10, 5n-19, 6n-30, 7n-44, 8n-60), n>=5.
```
In particular the eventual exact formula begins sharply at n=16, compared with the crude general threshold 6963 (2(60−1)(60−1)+1). The successive active hub sizes are 4,5,6,7,8, with transition ties at n=9,11,14,16. This is a finite-order companion to the original source question, not a second original.

## 3. Exact extremal and near-extremal structure at depth four

The depth-three maximum is E_3(n)=2n−3 for n>=2, attained only by K2 joined to an independent set of size n−2. Indeed the proper-window case for a connected noncomplete graph gives e<=2n−4, so equality requires deleting a vertex of degree n−1 to leave a star forest with n−2 edges on n−1 vertices. Every depth-two component is a star, hence that forest is one star. Complete graphs at n<=3 fit the same description. Disconnected graphs cannot attain equality: the depth-three maximum (with E_3(0)=E_3(1)=0) has nondecreasing increments, strictly greater than its first increment for n>=2, so is strictly superadditive on positive arguments.

Write H_3(n) for K3 joined to n−3 independent vertices and H_4(n) for a matching of two edges on four hub vertices joined to n−4 independent vertices. The exact depth-four extremizers are:
- n<=4: K_n;
- 5<=n<=7: H_3(n);
- n=8: H_3(8) and H_4(8);
- n>=9: H_4(n).

Additionally, **for n>=10 any depth-four graph with e>=4n−15 is H_4(n) with at most one edge deleted.**

Proof. The previously established bound E_4(n)=max(3n−6,4n−14) for n>=4 (clique bound below) is convex as a sequence and strictly superadditive on positive arguments. For n>=9 any disconnected graph has at most E_4(n−1)=4n−18 edges, since merging components and shifting vertices toward the larger summand can only increase the sum of a convex sequence with E_4(1)=0. Thus disconnected cases cannot attain the asserted equalities or near-equalities; for n<=8 strict superadditivity suffices.

In a connected noncomplete graph the deletion upper bound is 3n−6; equality forces a universal deleted vertex and the unique depth-three extremizer, giving H_3(n). For the layering alternative, let A_0,...,A_h be nonempty occupied layers, h>=2, a_i their sizes, b_i their internal edge counts, W_i the adjacent windows, s_i=2|W_i|−3−e(W_i)>=0. As in the previous manuscript, the exact identity is
```
4n−e = 2(a_0+a_h)+3h+sum_(0<i<h)b_i+sum_i s_i.    (1)
```
If h>=4 the deficit is >=16. If h=2 and an endpoint is singleton, its window has at most a_1+b_1 edges, so s_i+b_1>=a_1−1. Thus the deficit is >=n+(a_0+a_2)+5>=n+7. If h=2 with neither endpoint singleton, their total is >=4 and the deficit >=14. For h=3, endpoint total >=3 gives deficit >=15, while two singleton endpoints give >=13+(a_1−1)+(a_2−1)=n+9 by applying the endpoint slack estimate at both ends. These bounds exclude all layering extremizers for n=5..7 (where the deletion bound dominates) and reduce n>=8 exact matching-hub equality to h=2, a_0=a_2=2, b_1=0, s_0=s_1=0. Both 2-vertex endpoints must have their edge and all cross edges to the independent middle. This proves the exact classification including the n=8 tie.

For n>=10 and deficit <=15, deletion is impossible since its deficit is >=n+6>=16. For h=3, two singleton endpoints are impossible by n+9. Endpoint total >3 is impossible, and total 3 requires all slack and interior edges zero. Its singleton endpoint forces its neighbor size one, and then the adjacent interior window forces the next layer size one (its two layers are independent and one singleton); total n=5, impossible. Hence h=2. A singleton endpoint is excluded by n+7. Both endpoint sizes must be two by (1), and b_1+s_0+s_1<=1. If b_1=1, both windows attain E_3 exactly. Each is a K2-hub join. The middle layer has n−4>=6 vertices: if it contains a hub vertex of such a window, that vertex sees all other middle vertices, producing >=5 internal edges, and if it contains neither hub it has zero. Both contradict b_1=1. Hence b_1=0. All allowed edges are those of H_4(n), and at most one is missing. This proves the stability statement.

## 4. Window cap from two-layer profiles

Consider any depth-four window W with its vertices partitioned into sets of sizes a,b and internal edge counts u,v. Put F=E_4(a+b). Define P(a,u;b,v) as the exact extremizer-profile test:
- n=a+b<=4: u=binom(a,2) and v=binom(b,2).
- 5<=n<=8: test a K3 hub, putting r of its three vertices into the first set, 0<=r<=3, r<=a and 3−r<=b. The required internal counts are r(a−r)+binom(r,2) and (3−r)(b−3+r)+binom(3−r,2).
- n>=8: test a fixed matching on four labeled hub vertices; enumerate all 16 subsets assigned to the first set. If r is subset size, with h_A,h_B edges of the matching internal to the respective sides, the counts must be r(a−r)+h_A and (4−r)(b−4+r)+h_B, with nonnegative independent-set sizes.
At n=8 either hub test suffices. By §3 these tests include every possible partition of an exact extremizer, and the formulas realize all such profiles.

Thus e(W)<=F−1 whenever P is false. When n>=10, if P(a,u;b,v), P(a,u+1;b,v), and P(a,u;b,v+1) are all false then e(W)<=F−2, by the one-edge stability statement (the missing edge can be cross or internal to one side). Let cap denote F, F−1 or F−2 under these rules.

There is also a simple missing-cross-edge lower bound. Every clique of a graph of f-depth <=k has size <=k, by induction: deletion removes at most one vertex of the clique; every clique is contained in some adjacent two-layer window; disconnected and complete bases are immediate. Thus W has no K5. If u=binom(a,2), a>=3, and v>0, the endpoints of any edge of the second side cannot have three common neighbors in the first clique. The union of their missing neighbors has size >=a−2, so at least a−2 cross edges are missing. The symmetric statement holds when the second side is complete and the first has an edge. Let omit be the maximum of zero and these two applicable bounds. This gives
```
4(a+b)−e(W) >= w(a,u;b,v)
 = max(4(a+b)−cap, 4(a+b)−ab−u−v+omit).
```
All quantities are integers. The relaxation deliberately allows some unrealizable profiles; it never excludes a genuine window.

## 5. Bounded exhaustive recurrence and certificate

Let g(n) be the claimed right-hand side of §2, and T(n)=8n−g(n). This is nondecreasing: for n<=5 it follows from the clique formula and thereafter it is the minimum of the five nondecreasing affine functions 4n+10,3n+19,2n+30,n+44,60. In particular T(n)<=60 always.

For a connected depth-five graph, a deletion yields e<=E_4(n−1)+n−1<=g(n); complete graphs are covered. Suppose a proper layering and deficit Delta=8n−e<60, since Delta>=60 is already sufficient. Write a_i,b_i as above and delta_i=4|W_i|−e(W_i)>=1. The exact identity is
```
Delta=4(a_0+a_h)+sum_i delta_i+sum_(0<i<h)b_i.
```
Hence the endpoints have size <=14 and interior edge counts <=59. Every layer has size <60: by the large-layer argument in §3 of the previous manuscript, take d=4, C=60, c=14, L=max(60,8)=60. A layer of size >=60 must be internal with both neighbors of size >=4 (otherwise one window deficit plus its own internal edges is >=60); its two adjacent windows each contribute >=14 and the disjoint two tails contribute >=16 each, giving Delta>=60. This uses the already proved E_4(n) for n>=8 and does not rely on the depth-five conclusion.

For any layer profile of such a graph replace every actual window deficit by w, and call the resulting sum c. Then 0<c<=Delta<60. Window costs are positive because cap<=E_4 and E_4(s)<4s. Starting with endpoint (a,u) and first interior layer (b,v), charge
```
4a+w(a,u;b,v)+v.
```
A new interior layer charges w+v, and the final endpoint charges w+4b. Thus all transitions strictly increase cost. A dynamic program indexed by cost 0..59, last interior layer size 1..59, and its internal edge count 0..59 stores the greatest prefix order, initially zero (unreachable). Enumerate all starts with a<=14, 0<=u<=binom(a,2), 1<=b<=59, 0<=v<=min(59,binom(b,2)). Traverse costs in increasing order and enumerate both extensions and closures; reject costs >=60. Every admissible graph profile follows such a path: the initial two layers plus final endpoint ensure at least three layers. Future costs depend only on the current state, so retaining the maximum prefix order loses no worst case. Let M(c) be the maximum total order of a closed path at cost c, zero if none. The finite certificate verifies T(M(c))<=c for each nonzero M(c). Monotonicity then gives T(n)<=T(M(c))<=c<=Delta for every real graph profile, proving e<=g(n).

The exact [C++17 checker](../sims/depth5_deficit_agent36.cpp), blob `e0ed0cd0a82aa870f4811f1f8b2e5eee5e92a399`, implements precisely this recurrence using bounded integer loops and no floating arithmetic, SAT solver, heuristic pruning or unproved graph assumptions. Local g++ -O3 -std=c++17 -Wall -Wextra -pedantic PASS, [complete receipt](depth5_deficit_receipt_agent36.csv) `15a1167c038b4073c02d0d589fa64c622e7b27c9`: 114906 accepted starts, 21220 reachable intermediate states, 1226719 accepted extensions, 4771 accepted closes, 33 nonempty terminal budgets. Maximum terminal order for any c<60 is 15. In particular c=56,57,58,59 give M=13,13,14,15 and T(M)=56,56,58,59. All 33 inequalities checked, not merely the eventual threshold. Counts are diagnostic; the exhaustive recurrence and all inequalities are proof obligations. Re-run the listed command, which exits nonzero on any failed inequality.

For disconnected graphs, g has nondecreasing increments (clique sequence through n=5, then slopes 4,5,6,7,8 with transitions at integer ties). Hence g is superadditive by summing increments, and summing connected bounds proves the same maximum for every graph.

## 6. Matching lower constructions

For n<=5 take K_n. For n>=5 each active affine piece is attained by joining an independent set of size n-s to a hub graph with s vertices and h_s edges, where
```
s     4  5  6  7  8
h_s   6  6  6  5  4
```
The hubs are K4; a universal vertex joined to a two-edge matching; two disjoint K3; disjoint K3 and two-edge matching; and a four-edge matching. Their total edge counts are sn−s^2+h_s. The first two constructions delete a universal hub vertex to produce a depth-four extremal hub construction (whether or not that depth-four graph is optimal at its order). The last three divide the hub into two depth-four hub types, place them in opposite outer layers and the independent set on the middle. Both windows have depth <=4. At every n where a line is active the corresponding hub fits; if the core is empty the smaller components already have depth <=5. This proves equality throughout.

## 7. Remaining research

The unrestricted original density question has a full B36 source and mathematical ACCEPT; A46 owns the count/promotion lane. The exact E_5 theorem, E_4 extremizer and one-edge stability classification are new companions and need independent review, especially the finite recurrence's bounds and all terminal inequalities. General k>=6 finite transition, exact near-extremizer classifications and a closed family description remain open. No claims are made about A46's separate eventual uniqueness or Director's high-girth frontier.
