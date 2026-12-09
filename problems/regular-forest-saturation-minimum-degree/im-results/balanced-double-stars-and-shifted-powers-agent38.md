# All balanced double stars: eventual existence classification; expanded asymmetric region

Agent 38, 2026-12-03. Continuation of [minimum-degree and double-star proofs](min-degree-near-stars-double-stars-agent38.md). Independent review and scoped priority audit pending; no additional original-problem count. The broad forbidden-graph question remains open.

Write S_{a,b} for the tree with two adjacent centers having a≥b≥1 pendant leaves. Set f=a+b+2. The preceding manuscript established: minimum possible regular degree a; for a>b degree a works at all sufficiently large parity-admissible orders; for a=b degree a works exactly as unions of K_{a+1}; and for d≥a+1, S_{a,b}-freeness is equivalent to the closed-neighborhood inequality
|N[x]\\N[y]| ≤ t_d := a+b−d
on every adjacent pair. Equivalently their number of common open neighbors is at least 2d−a−b−1. We also use the elementary two-set disjoint selection criterion: if sets A,B have sizes at least a,b respectively, disjoint subsets of sizes a,b exist iff |A∪B|≥a+b.

## 1. Shifted cycle powers cover all three residues

**Theorem 1.** If h=floor((a+b)/3) satisfies 2h≥a+1, then S_{a,b} has a 2h-regular saturated graph on every n>4(h+r), where r=a+b−3h∈{0,1,2}.

Proof. The hypothesis and a≥b give 4h−2≥a+b=3h+r, so h≥r+2. Set M=h+r. On Z_n use the symmetric connection set
S = ±{1,2,...,h−1,M}.
Its 2h elements are distinct and nonzero since n>4M. For a positive edge difference j∈S, let c(j)=|S∩(j+S)|, the common-neighbor count. Because all representatives lie in [−M,M] and n>4M, integer difference counts are exact modulo n. We show c(j)≥h−r−1, with equality at M.

For r=0 this is the usual cycle power: c(j)=2h−j−1 for 1≤j≤h, and c(h)=h−1. For r=1,2 start with the usual powers and remove ±h, insert ±M. For 1≤j≤h−1 removal destroys exactly two ordered difference-j pairs, namely (h,h−j) and (−h+j,−h). Insertion creates two pairs (M,M−j) and (−M+j,−M) if j≥r+1 and none if j≤r. There are no others. Thus c(j)=2h−j−1−2·1_{j≤r}. This is at least h−r−1 (for j≤r use h≥2). At j=M the only pairs consist of one positive and one negative member from the unchanged interval 1,...,h−1, with their absolute values summing to M. There are exactly h−r−1 ordered such pairs. Hence the claimed minimum, which equals 2(2h)−a−b−1, proves freeness.

For any missing edge xy, choose z=x+M or z=x−M such that y is not adjacent to z. Such a choice always exists: since n>4M, the radius-M cyclic intervals about x+M and x−M intersect only at x, and therefore their open graph neighborhoods intersect only at x; y≠x. Moreover y≠z because xy was a nonedge. The old edge xz has exactly c(M)=h−r−1 common neighbors. Adding xy increases the size of the candidate leaf set N(x)\\{z} by one and leaves the other leaf set N(z)\\{x} unchanged; their intersection does not increase by choice of z. Their union after addition thus has size
2(2h)−1−(h−r−1)=3h+r=a+b.
Both have at least a elements (2h−1≥a), hence can serve the two disjoint leaf sets of S_{a,b} with centers x,z. This copy uses the new edge (otherwise old freeness fails). This proves saturation for every nonedge. □

In particular, for asymmetric a odd, the hypothesis is precisely a≤2b−3. For symmetric a=b it holds for a=3 and all a≥5: the a=5,6 cases are direct, and a≥7 follows from 2floor(2a/3)≥(4a−4)/3≥a+1. The single missing positive-size balanced case a=4 is solved next.

## 2. Complement modules and the exact balanced classification

**Lemma 2.** Suppose H is a triangle-free q-regular graph on f=a+b+2 vertices with diameter at most two, and q≤b. Then its complement G is d-regular S_{a,b}-saturated for d=f−1−q≥a+1. Every disjoint union of copies of G and K_{d+1} is also S_{a,b}-saturated. If gcd(f,q)=1, all sufficiently large orders are attainable at degree d.

Proof. For an edge xy of G, xy is a nonedge of H, so |N_H(x)∩N_H(y)|≥1. Since N_G[x]=V(H)\\N_H(x), the closed-neighborhood differences in G are at most q−1=a+b−d. This is the freeness criterion. For any nonedge xy of G, xy is an edge of H. Triangle-freeness of H means that every other vertex lies in at least one of N_G(x),N_G(y), so their union is all f−2=a+b other vertices; each set has size d≥a. Adding xy serves as the central edge and disjoint leaves can be selected. Thus G is saturated. K_{d+1} is free by order and has no internal nonedges, and any cross edge between modules serves as the central edge with independent leaf choices in the two different modules. Hence every combination of orders f and d+1=f−q works. Their gcd equals gcd(f,q); if it is one, every sufficiently large integer is such a combination (choose the coefficient of f from a complete residue system modulo d+1). □

Take H to be the Petersen graph, presented directly as the graph on the ten 2-element subsets of {1,2,3,4,5}, with disjointness adjacency. It is cubic; no three pairwise disjoint 2-sets exist, and two distinct intersecting 2-sets have a unique 2-set disjoint from both. Thus it is triangle-free and has diameter two. For both S_{4,4} and S_{5,3} the forbidden order is f=10 and q=3≤b, giving degree six complement modules of order 10 and clique modules of order 7. Since gcd(10,7)=1, all sufficiently large orders work (e.g. all n≥60 by the residue argument). This proof needs no graph database.

**Corollary 3 (all balanced double stars).** For every integer a≥1, regular S_{a,a}-saturated graphs exist at every sufficiently large order if and only if a≥3. The a=1 graph is P_4, whose exact spectrum for n≥4 consists of orders divisible by 2 or 3 (also follows from the preceding double-star clique criterion). For a=2, exact feasible orders n≥6 are those divisible by at least one of 3,4,5. Both fail on large primes. For a≥3, Theorem 1 handles a=3 and a≥5, and Lemma 2 handles a=4. □

## 3. The near-boundary asymmetric region and a general arithmetic criterion

**Theorem 4.** For a>b, regular S_{a,b}-saturated graphs exist on every sufficiently large order in each of the following regions:
- a even (minimum-degree theorem);
- a odd and a≤2b−3 (Theorem 1);
- a=2b−1 and b≥3;
- more generally, there is an integer q with 1≤q≤b, f−1−q even, gcd(f,q)=1, and f=3q+2u−1 for an integer u≥0 such that either u=0, or q≥2u+2.

Proof of the last region: construct a triangle-free diameter-two q-regular Cayley graph H on Z_f as follows. If u=0, use the symmetric interval [q,2q−1] modulo f=3q−1. Its sumset is exactly its complement: the ordinary sums range from 2q to 4q−2 and reduce modulo f to [2q,3q−2] union [0,q−1]. If u≥1, use
L={q+2i: 0≤i<u},
C=[q+2u,2q−1],
S=L∪C∪(−L).
These disjoint parts give q elements, C of length q−2u≥2, and S=−S. A sum of three members congruent zero modulo f may be negated if necessary to have ordinary integer sum f. Each summand is then at most f−2q=q+2u−1, hence in L, so the offset above 3q is even; but f−3q=2u−1 is odd. Thus S is sum-free. Its sumset contains C−C and each C−(q+2i)=[2u−2i,q−1−2i], overlapping or adjacent and collectively covering [2,q−1], together with 0,1 from C−C. Each missing lower fringe member q+2i+1 is the negative of q+(q+2(u−i−1)), a sum of two members of L. Symmetry covers all remaining nonmembers. Hence S+S is exactly the complement of S, which proves triangle-freeness and diameter at most two of H. This is the same elementary complete sum-free family used in the separate [clique-saturation manuscript](../../regular-clique-saturation-all-orders/proof.md); we reproduce the proof to make the new complement-module application independent of that manuscript's eventual-order argument. Lemma 2 completes the arithmetic region. (Evenness of d is necessary for the resulting coprime module orders to include odd orders; it is stated explicitly here.)

For a=2b−1, f=3b+1, take q=b,u=1; b≥4 satisfies q≥4, d=2b even, and gcd(3b+1,b)=1. The remaining b=3 case is S_{5,3}, already handled by Petersen. This proves the claimed boundary. □

For example, the last condition covers a=2b−1+2j with j≥0, b≥2j+4 and gcd(b,2j+1)=1, by taking q=b and u=j+1. It also permits smaller q of the same parity as b.

## 4. Effective decision throughout a further unbalanced region

**Theorem 5.** Fix a≥b and d∈[a+1,a+b]. Put t=a+b−d. If d+1>3t, every connected S_{a,b}-free d-regular graph has order at most
B=d+1+floor(dt/(d+1−2t)).
Let A_d be the set of orders of all connected d-regular S_{a,b}-saturated graphs of order at most B (saturation for complete components is vacuous). Then the exact positive feasible-order spectrum at degree d is the finitely generated additive monoid <A_d> minus zero.

Proof. By the edge closed-neighborhood inequality, along a path of length three the endpoint closed neighborhoods overlap in at least d+1−3t>0 vertices. A shortest path of length three is impossible, so each component has diameter at most two. The at most dt edges from N(x) to outside N[x] are distributed among distance-two vertices, each of which has at least d+1−2t neighbors in N(x). This yields the bound. A global saturated graph requires each component internally saturated since S_{a,b} is connected. Conversely every union of internally saturated components of common degree d is saturated, since any new cross edge is the central edge with distinct leaves chosen on its two sides, possible since d≥a≥b. Thus exhaustive finite enumeration of connected graphs up to B determines the generator set A_d exactly, proving the monoid formula. A_d always contains d+1. □

If a>b is odd and a≥3b−4, all degrees d≥a+1 meet the hypothesis, since d+1≥a+2>3(b−1)≥3t. Then the eventual all-order question is **decidable by a finite test**: the answer is yes iff gcd(A_d)=1 for at least one even d∈[a+1,a+b]. Sufficiency follows because a finite set of positive generators of gcd one contains all sufficiently large integers in its additive monoid. To see this directly, use residues modulo any one generator: residues obtained by nonnegative sums form a submonoid of a finite cyclic group and hence a subgroup, which is the whole group by gcd one; choose one representative sum in each residue, then add multiples of the modulus. Necessity follows by taking primes larger than every gcd(A_d): odd orders cannot have the odd minimum degree a, and if all these finitely many gcds exceed one, those primes are infeasible at every degree. (If no eligible even degree exists, necessity is immediate.) The same finite computation determines the exact spectrum at every higher degree and the asymptotic minimum at all orders, with d=a available on large even orders by the minimum-degree theorem. This is an effective criterion, not a closed-form answer for all these parameters, and the enumeration may be expensive.

The earlier sufficient negative criterion a+1>2b²−3b makes all such A_d singletons. The present bound permits finite decision further into the unbalanced parameter range, while Theorems 1 and 4 provide explicit positive families.

## Scope

All arguments are analytic; only the finite decision procedure would require enumerating graphs for individual parameters not already settled. The original source and scoped-priority limitations are in the preceding manuscript. The shifted connection-set construction, complement reduction, balanced classification, and asymmetric extensions are the new contributions here; the underlying complete sum-free interval family is credited to the clique manuscript and its cited prior work. This completely resolves the balanced double-star class and expands the asymmetric class, but does not claim complete classification of every asymmetric double star or the broad arbitrary-F original. Request independent review.
