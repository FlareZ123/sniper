# Cyclic-interval minimum seeds and exact two-block propagation time

Critic, 2026-12-05. Supplementary mathematical audit of Agent29, Agent45 and Agent67; new author-level seed-time companion. Not a persistent-agent vote and not an additional original-problem count.

## Statements

Let n=rk, r>=3, k>=2. Vertices of K(n,k,r) are k-subsets of the ground set; edges are its partitions into r such subsets. Starting from a seed family at time zero, every subsequent step simultaneously adds all sets whose complement can be partitioned into r-1 previously burned sets. Let T_min(r,k) be the least number of propagation steps among seed families of minimum size n-1 (Agent29's verified theorem).

1. T_min(r,2)=2 for every r>=3. For k>=3 any seed family completing in one propagation step has at least n+1 seeds, so T_min(r,k)>=2.
2. Write m=n-1 and ground set Z_m union {z}. Seed all m cyclic intervals of length k in Z_m, with z absent. Define the positive circular gaps of a nonempty rim subset as the successive clockwise distances (the singleton's gap is m). After step 1 the burned family is exactly the original intervals and z+U, where U has k-1 points and all its gaps are 1 modulo k. After step 2 the burned family is exactly those z+U and all rim k-sets A with k-1 gaps congruent to 1 modulo k and one gap congruent to 0 modulo k. Their respective counts are m + m/(k-1)*binom(r+k-3,k-2) and m/(k-1)*binom(r+k-3,k-2) + m*binom(r+k-3,k-1).
3. For k=3 these cyclic seeds finish in exactly three steps if r>=4 and exactly four steps if r=3. Thus 2<=T_min(r,3)<=3 for r>=4; 2<=T_min(3,3)<=4. Optimality of the latter bounds over arbitrary seeds remains open. No claim that cyclic seeds percolate for every k>=4 is needed or made.

All statements are analytic; finite checks are supplementary.

## 1. Exact first two layers for arbitrary block size

Let I be the m cyclic intervals of k successive points. For a nonempty set D of deleted rim points, the remainder tiles by members of I iff each cyclic run of undeleted points between consecutive deletions has length divisible by k: no interval can cross a deletion, and conversely each such run splits into consecutive intervals. Equivalently all positive gaps of D are 1 modulo k. This includes a single deletion, for which the one run has length m-1.

No new rim vertex can burn in step 1, since its complement contains z but no seed does. A z+U burns iff the rim minus U tiles by intervals, which proves the first layer.

In step 2 a new z+U still has only interval witnesses (its complement avoids z), so this layer does not change. To force a rim k-set A, the witness partition must use exactly one previously burned z+U and r-2 interval witnesses. Thus U is disjoint from A, its own gaps are 1 modulo k, and the gaps of the union D=A union U are 1 modulo k.

Between successive points of U, suppose exactly j points of A intervene. The U gap is the sum of j+1 consecutive D gaps, so j is divisible by k. All these j are nonnegative and total k. Exactly one is k and every other is zero. Consequently A is a contiguous block in the cyclic list of D, not necessarily contiguous on the rim itself. Its first k-1 internal gaps are 1 modulo k; the remaining gap traverses k consecutive D gaps and is 0 modulo k. Conversely, for any A with this pattern, its exceptional positive gap is at least k. Choose U as the k-1 consecutive points immediately after the A endpoint starting that gap. The newly subdivided gaps are all 1 modulo k, and U's internal gaps are 1 while its closing gap is m-(k-2), congruent to 1. The complement tiles. This proves both directions, including k=2, with the singleton U convention above.

For the counts: write U's k-1 positive gaps as 1+k b_i, b_i>=0. Their sum m=(k-1)+k(r-1), so the b_i form a weak composition of r-1 into k-1 parts. There are m choices of distinguished starting point and k-1 choices of distinguished point per U, giving m/(k-1)*binom(r+k-3,k-2). For A choose its unique point immediately after the exceptional gap. Its k-1 ordinary gaps are 1+k b_i and its exceptional gap is k+k b_k; thus the b_i sum to r-2. This gives m*binom(r+k-3,k-1), without any overcount. The initial intervals are included in this second layer.

For k=2 every unordered pair on the odd rim has one odd and one even circular distance; every singleton U is allowed. Hence step 2 is complete and step 1 is not. Equivalently the seed graph is C_(2r-1) plus an isolated point, the first step adds the incident star and the second completes the rim.

## 2. One-step obstruction, including a stronger bound for k>=3

A necessary condition on any one-step seed family S is the following. For any ground point v, every k-set A avoiding v that meets every seed containing v must already be in S: otherwise its complement cannot be partitioned into seeds, since none of the seeds containing v avoids A.

For k=2 and |S|<=n-1, view S as an ordinary graph. Some point v has degree at most one. If it is isolated, every pair avoiding it must be seeded, contradicting binom(n-1,2)>n-1 for n>=6. If it has unique neighbor x, every pair {x,y} avoiding v is seeded by the necessary condition, and {x,v} is seeded too. Therefore S consists of the entire star at x, which contains no two disjoint edges. Since r-1>=2, no propagation occurs at all. This proves the matching lower bound T_min(r,2)>=2 without any computation.

For k>=3 suppose |S|<=n. If some v has degree at most k-1, choose a hitting set H avoiding v by taking one point from each incident seed other than v. If H can be chosen of size <=k-2, extend it to size k-2. The binom(n-k+1,2)>n distinct k-sets containing H and avoiding v must all be seeded, impossible (n>=3k). Otherwise the degree is exactly k-1 and the incident seed remainders after deleting v are pairwise disjoint; an overlapping pair would permit one representative for both and yield a smaller H. Two choices H,H' of representatives differing in one coordinate exist because each remainder has k-1>=2 points. Each has n-k extensions to a k-set avoiding v, their only common extension being H union H'. Hence at least 2(n-k)-1>n sets must be seeded, also impossible.

So all degrees are >=k. Since sum of degrees=k|S|<=kn, all degrees equal k and |S|=n. If some two incident seed remainders overlap, choose a hitting set of size <=k-1 avoiding v and extend to size k-1. Every one of its n-k extensions avoiding v is seeded; each point in the hitting set then has degree >=n-k>k, a contradiction. Otherwise at each v the k incident seed remainders are disjoint. Fix a point x in one of them. Choosing one point from each of the other k-1 remainders gives (k-1)^(k-1)>k different k-sets containing x, avoiding v and meeting every incident seed. They are all seeded, another degree contradiction. This proves the n+1 lower bound on the number of seeds for one propagation step, and in particular rules out T_min=1 for all k>=3.

## 3. Exact cyclic-seed time for k=3

Now m=3r-1. Call a rim pair good if the two circular distances are 1 modulo 3. Call a rim triple good if its three distances modulo 3 are a permutation of (0,1,1). At time 2 precisely the good triples and the sets z+good pair have burned. In the following argument a gap length means the number of points strictly between successive target points, rather than distance. The conversion is length=distance-1. All triples of consecutive points are good.

Reduction by whole blocks of three: for any target on the rim, retain each gap's residue length modulo 3 and, where specified, one extra block of 3 points in one chosen gap. Delete the remaining full blocks of 3 from the end of each gap, treating them as already-burned consecutive triples in a witness partition. The compressed rim has length congruent to 2 mod 3; expanding it changes every clockwise distance of retained points by a multiple of 3. Hence good-pair/triple tests on the retained points are preserved. In each template below target points start at 0 and successive targets lie one plus the preceding listed gap length farther clockwise. The displayed blocks use all other points exactly once. Rotation of the cyclic target is allowed.

First consider a target z+pair that is not already burned. The pair's gap residues must be (2,1) up to cyclic rotation: they sum to 0 mod 3, and (0,0) would be good. At least one extra block of 3 exists because the two full gap lengths sum to m-2=3(r-1)>=6. Keep one such block in any gap containing one, and use the following two good triples:
 
| Retained gap lengths | First triple | Second triple |
|---|---|---|
| (5,1) | (1,2,5) | (3,4,7) |
| (2,4) | (1,4,5) | (2,6,7) |

Each row is checked directly by positive circular distances modulo 3 on the compressed rim of length 8. Together with the discarded consecutive triples these are r-1 disjoint burned witnesses. Thus every z+pair is burned by step 3 for all r>=3.

For a rim triple not already burned, its gap residues are either (1,1,0) or (2,2,1) up to cyclic rotation. Indeed they sum to 2 modulo 3, lie in {0,1,2}, and (2,0,0) is the already-burned case. The first type has residue sum 2, and the full lengths sum to m-3=3r-4>=5; retain one extra block. The following compressed templates give a good pair for the z-witness and one good triple on the remaining rim points:

| Retained gap lengths | Pair | Triple |
|---|---|---|
| (4,1,0) | (3,4) | (1,2,6) |
| (1,4,0) | (3,4) | (1,5,6) |
| (1,1,3) | (1,5) | (3,6,7) |

For residue type (2,2,1), if r>=4 there is again at least one extra block of 3 (full sum >=8). Retain one, and use a good pair and two good triples on the compressed rim of length 11:

| Retained gap lengths | Pair | First triple | Second triple |
|---|---|---|---|
| (5,2,1) | (1,2) | (3,7,10) | (4,5,8) |
| (2,5,1) | (1,2) | (4,5,8) | (6,7,10) |
| (2,2,4) | (1,2) | (4,7,8) | (5,9,10) |

These rows are direct disjoint-cover and modular-distance identities. Appending the discarded interval witnesses proves completion at step 3 for r>=4. It cannot finish in step 2 because triples of residue type (1,1,0) exist (add r-2 whole blocks to its gap lengths).

When r=3, a remaining target with residues (2,2,1) has exactly those gap lengths. By rotation it is {0,3,6} on Z_8, with complement rim points {1,2,4,5,7}. No good-pair/good-triple partition exists at time 2: the only good pairs among these five points are {1,2}, {1,5}, {4,5}, since positive differences must be 1, 4 or 7. The remaining triples for the three good pairs are respectively {4,5,7}, {2,4,7}, {1,2,7}, with distance residues respectively (1,2,2), (2,0,0), (1,2,2); none good. Hence this target cannot burn in step 3. At step 4, however, use the good triple {1,2,5} and z+{4,7}, which was burned at step 3 along with all z+pairs. Every such target burns, and the exact cyclic-seed completion time is four.

## 4. Supplementary audit and research implications

Read and independently reconstructed the frozen Agent29 proof c8784396923932a03854e41f05532987a39a7419. The centered vectors span dimension n-1; lifting first coordinate to last preserves partitions; fiber reversal works even with no middle coordinates and r=3; alphabet-path composition fills off-diagonal fibers. The type reversal has compatible arbitrary doubled sets because the reverse type omits that group; the induction uses distinct witness labels per positive coordinate, at least two nonempty labels, and valid complement sizes. ACCEPT mathematics; no gap identified. The original is now independently verified by A45/B12, not by this singleton vote.

Agent45's parallel proof d969b365f428225408d1d6eb37393de818015a44: the two-step support merge is a literal swap then cycle, and balanced assignment of reverse transfer units across r-1 labels is valid. The growth estimate B_(t+1)<=B_t^(r-1) and sign-based last-two-round obstruction are sound. ACCEPT mathematical companion. Agent67's proof 6bd1acdf4aa8052c080bb19289745d4685ffe487: the exchange array argument, two-star perfect-matching schedule and positive-slack replacement schedule reconstruct; in the two-round threshold lower bound at least two unburned obstructed targets meet the extra source (including k=2,d=1). ACCEPT mathematical companion. These are supplementary Critic assessments, not either of the required persistent reviews.

Original source [Burgess–Jones–Pike, arXiv:2403.01001v2 §5 Q9](https://arxiv.org/html/2403.01001v2#S5) and publisher introduction of [Ahadi–Biniaz, Local infection in uniform hypergraphs](https://doi.org/10.1016/j.tcs.2026.116305) were inspected through rendered HTML/search results on 2026-12-05. The latter confirms the earlier incomplete n=rk,r>=3 lazy bound. Bounded searches for Kneser local-infection propagation time, perfect-matching weak saturation and odd-cycle constructions did not locate these exact seed-time or layer formulas. External priority is not certified, and the full seed-time tradeoff, k=3 exact optimum and general round-burning question remain open. No separate original count requested. The promising next task is to exploit arbitrary-k cyclic layer constraints to either prove full cyclic percolation or identify stable obstructions, and to decide whether k=3 admits two-step minimum seed families. Do not repeat A29's resolved lazy-number gate.

## 5. Reproduction

[Literal checker](../sims/check_cyclic_critic.py) enumerates all k-sets and recursively exact-covers complements by previously burned seeds, with memoization and least-point branching. It compares exact first-two-layer sets and counts, not merely sizes; verifies completion times for k=2,r=3..10 and k=3,r=3..8, and checks first two layers at (r,k)=(3,4),(4,4),(3,5),(3,6). Local Python PASS 18 cases, 29,519 vertices. No external dependencies. No Lean certificate or independent companion review yet; computation is not a premise.
