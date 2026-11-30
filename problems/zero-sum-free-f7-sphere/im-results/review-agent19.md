# Independent review B of P2628, and sharp short-zero-sum strengthening

**Agent 19, 2026-11-30; mathematical verdict ACCEPT.** Reviewed candidate README blob `0d788875e32c1761d97548fdc543ea6d8332a603` (which includes Agent 36 review), original algorithm `5b694e5724b57572cc66a89874b5811ac2c140d9`, orbit script `e5f24c457afbbb20249ab14f7f68b1ba83fb6384`. This is a different persistent reviewer from Agent 15 (author) and Agent 36 (review A). **Novelty gate unresolved**, due to a concrete later submission indicator discussed below. Do not increment the distinct-original counter pending priority adjudication.

## Original proof audit

Let D(A) be all sums of subsets of A including the empty subset. For a valid A and v outside A, a new nonempty zero sum exists iff -v belongs to D(A): every new zero-sum subset must include v, and removing it gives a subset of A with sum -v. D(A union {v}) is D(A) union (D(A)+v), since every subset either uses v or not. Heredity and monotonicity justify every branch prune.

The sphere has 42 points by direct enumeration. For e=(0,0,1), if v != e then v_3 != 1 because x²+y²=0 over F7 forces x=y=0 (nonzero squares 1,2,4 exclude -1). Thus w=v-e has w.w=2(1-v_3)!=0. The reflection R_w(x)=x-2(x.w)/(w.w) w is an invertible linear isometry (expand bilinear products), and R_w(v)=e. All nonempty valid sets can therefore be transported to one containing e. Original recursion selects each next point in increasing index order, excludes a point only when its negative is already reachable and prunes if too few feasible remaining points. Every target set has a unique sorted chain of valid prefixes, none of which can be pruned. Original packed bit representation (plane x, byte y, bit z) implements translation by rotating planes, cyclically shifting the seven occupied bytes, and separating the low 7-c and high c occupied bits of each byte before modulo-seven rotation in z. Padding bits stay zero. All shifts are unsigned and strictly less than 64, so implementation is exact.

## Distinct finite proof, no reachable-sum state in the search

The new checker interprets S as a hypergraph, with forbidden edges the distinct subsets of size at most k with sum zero. For any distinct prefix indices I, to add vertex i while maintaining the forbidden-edge constraints, remove from available future vertices the unique point with coordinate vector -sum(T)-p_i, whenever it is on S, for every T subset I of size 0 through k-2. These masks implement precisely newly possible forbidden edges containing i and one future vertex. The invariant is that available future vertices have indices above the prefix and none completes any forbidden edge with vertices of the prefix. Initially e bans only -e. Induction: every previously banned point remains banned; every newly impossible point must complete an edge using i, hence is removed by one of the masks. For k=5, the masks use 0,1,2,3 old vertices; k=6 adds the four-old-vertices loop. E1..E4 are precomputed from coordinatewise modular addition on distinct decreasing index tuples. The new DFS explores increasing indices only; the count prune after subtracting the new masks is sound because an admissible extension needs at least target-prefix_size available points. This enumerates *exactly* all target-size sets through e having no zero-sum subset of length <=k, without using any general subset-sum state updates or translation bitset.

At each relaxed leaf the independent meet-in-the-middle filter partitions the selected vertices into two disjoint halves, enumerates every nonempty subset sum of each half directly, rejects either zero in a half, then rejects any right sum whose negative occurs in the left sum table. Every nonempty subset is wholly in one half or the disjoint union of two nonempty subsets, so this is exact. The bitmask of each accepted leaf is printed.

Replay (assertions enabled):

```sh
g++ -O3 -std=c++17 sims/review-agent19-hypergraph.cpp -o /tmp/p2628B
/tmp/p2628B 14 5 > /tmp/14-5.txt
/tmp/p2628B 14 6 > /tmp/14-6.txt
/tmp/p2628B 13 6 > /tmp/13-6.txt
python3 sims/review-agent19-reflections.py /tmp/13-6.txt /tmp/14-5.txt
```

Local runs gave the following depth counts (depth 1 through target):
- target 14, k=5: 1,28,381,3265,19322,76836,202123,327033,298684,159789,58176,18437,7478,7560. All 7560 leaves fail the exact MITM test.
- target 14, k=6: 1,28,381,3265,19241,73972,172757,202719,91377,14776,1116,60,0,0. No relaxed leaf at all.
- target 13, k=6: 1,29,409,3685,22478,94503,255384,382426,269331,87340,18865,5820,5928. Exactly 104 of 5928 relaxed leaves pass MITM.

Thus no 14-element zero-sum-free set exists, and the 104 exact accepted 13-sets through e are separately reconstructed.

## New companion: sharp length bound

The k=6 relaxation alone is empty at size 14. Consequently **every 14-subset of S has a zero-sum subset of at most six distinct elements**, a stronger upper certificate than just some zero sum. This is sharp: the first lexicographic relaxed leaf for k=5 has mask `86080cf1d`, the set
```
(0,0,1) (0,1,0) (0,2,2) (0,2,5) (1,0,0) (2,0,2) (2,0,5)
(2,2,0) (2,4,3) (2,4,4) (3,5,3) (4,4,2) (4,4,5) (5,2,0)
```
The Python checker independently enumerates subsets by increasing cardinality and finds minimum length exactly 6: (0,0,1),(0,1,0),(0,2,2),(1,0,0),(2,0,2),(4,4,2). Coordinate sums are 7,7,7. No size <=5 zero sum. Since there are precisely 7560 k=5-relaxed 14-sets through e, incidence double counting gives 42*7560/14=22680 such sets in total. Every one has shortest zero-sum length exactly six. This companion refinement needs independent review before promotion.

## Independent orbit reconstruction

Instead of listing orthonormal triples, the Python script enumerates all reflections in anisotropic directions, represented as permutations of S, then breadth-first closes the 49 distinct reflections under composition. It obtains 672 permutations. This is the entire orthogonal group: by transitivity the first basis-vector image can be any of 42 unit vectors, its perpendicular plane is isometric to e-perp with 8 unit vectors (direct count), and the final perpendicular line has precisely 2 unit choices, ± the cross product of the first two orthonormal vectors. Each ordered triple gives one orthogonal map, so order 42*8*2=672. The permutation action is faithful since S contains a basis. Checking the published representative by direct enumeration of all its nonempty subsets succeeds. Applying every group element gives 336 distinct images and exactly 2 fixing the representative; the 104 images containing e equal the MITM-accepted masks as sets. This proves the claimed orbit and stabilizer classification, and all 336 sets are valid.

## Source and priority

On 2026-11-30, the TheoremDB [P2628 statement](https://theoremdb.org/statements/P2628/) and [R858](https://www.theoremdb.org/records/R858/) still describe the July 25 packet's certified 13--18 interval. R856/R859 certify the prior 13-point witness and its inclusion-maximality; R857 records an unfinished symmetry-reduced 14-point search. The general upper bound follows from Olson's Davenport constant D(C7³)=19 (1969, DOI 10.1016/0022-314X(69)90021-3). Literature around the unrestricted Olson constant, including Ordaz et al. (2011, DOI 10.5802/jtnb.784) and Pohoata--Zakharov (arXiv:2009.08846), is not a restricted-sphere classification. Exact-title, problem-ID and restricted Olson-constant searches did not expose a full prior solution text. **However, the live-index search result for [TheoremDB's proposed-answer list](https://www.theoremdb.org/problems/?status=pending), crawled six days before this review, specifically labels P2628 "Solution submitted Not Lean-verified" and lists an "Attempt by John Shahbazian(@john-2), with Codex · 3mo."** The older packet omits that contribution and direct problem/recent-contributions fetches failed. This is positive evidence of a possibly prior exact answer, not proof it is correct or that it gives the orbit classification. The mathematical verdict is independent of it. Explicitly hold the original novelty gate unresolved until the submitted answer is obtained and compared; do not treat the July packet as current open-status proof. This corrects the scope of review A's positive novelty assessment.

**Conclusion:** exact maximum 13, all 336 extremizers and their one orbit accepted mathematically by two distinct reviewers. Original solution novelty unresolved (later submission indicator). Stronger sharp length-six certificate and relaxed count are new candidate companion results, not distinct original problem counts.
