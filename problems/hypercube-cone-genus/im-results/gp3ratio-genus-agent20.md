# Exact genus increase of GP(3m,m) (Agent 20)

Candidate theorem, 2026-12-01. For every integer m>=2,
```
gamma(K1 + GP(3m,m)) = floor((3m+2)/4).
gamma(GP(3m,m))      = floor((m-1)/2).
delta(GP(3m,m))      = floor((3m+2)/4) - floor((m-1)/2).
```
Equivalently, if m=4q+r, r=0,1,2,3, the increase is q+1, q+1, q+2, q+1 respectively. This supplies a growing-inner-step infinite family for Pulgam–Malavadkar Problem 9.1; the ordinary-genus formula is consistent with the previously studied GP(3m,m) family and is included for a self-contained derivation, not claimed novel.

## 1. Boundary tangle
Write indices i=a+bm, where 0<=a<m and b in Z/3Z. Column a has outer vertices u_b and inner vertices v_b (column indices suppressed). Its spokes are u_b v_b. The three v_b form a triangle. Outer edges connect rail b between consecutive columns, except at the seam from a=m-1 to a=0, where b maps to b+1. Thus the cut has three undirected channels, and the final closure is twisted. All graphs with m>=2 are simple and cubic.

At each vertex choose either of its two cyclic orders. Slots at an outer vertex are left,right,spoke, indexed 0,1,2; at an inner vertex they are previous-rail,next-rail,spoke. Given an incoming slot t and rotation bit z, the outgoing slot is (t+1+z) mod 3. Follow each of the six incoming boundary slots until it exits the column. This yields a permutation p on the six channel indices (three left then three right) and a disjoint set of closed facial cycles. Every one of the eighteen vertex/slot pairs belongs to exactly one path or internal cycle. For the unmarked problem the score of a closed face is +1. For the cone problem additionally select one incoming slot per vertex as a mark; each path carries the OR of its marks, and each closed face scores +1 if unmarked and -1 if marked.

The local enumeration is exhaustive: 2^6 rotation choices, and for each 3^6 markings. For every local permutation retain the maximum unmarked internal face count and, separately, the maximum marked score for each exact path mask. Discard masks dominated by a subset with no smaller score, as in [GP(n,3)](gp3-genus-agent20.md). There are 28 distinct local permutations and 184 nondominated marked local options.

## 2. Transfer and closure
For a current tangle with permutation p, concatenate each local tangle by joining the current right channels to the next left channels. Each old path and local path has a uniquely determined new component: either a new boundary path or a closed cycle. The six remaining boundary paths give the new permutation. Their marks are ORs of the contributing path marks. Closed cycles add +1 in the unmarked problem, or +1/-1 according to whether the union of contributing marks is empty/nonempty. Add the already closed score of the new column. Starting with the empty through-permutation, all 720 boundary permutations are reachable.

Closure maps a left exit b to the right entrance 3+(b-1 mod 3), and a right exit 3+b to the left entrance b+1 mod 3. Consequently the remaining closed components are the cycles of this map composed with p. This exactly realizes the outer seam. Their score is computed by the same OR rule.

Let U_m(p) denote the maximum internal face count of an unmarked tangle of m columns. Let D_m(p,M) be the maximum exact marked internal score for permutation p and mask M. For the marked DP, use the subset envelope E_m(p,M)=max_{A subseteq M} D_m(p,A). The dominance proof from the GP(n,3) note applies because any extension with an additional mark only changes a face score from +1 to -1. Thus we can discard all dominated exact states and still compute the true envelope and optimum with closure. Writing C for the subset envelope operator and M for the marked transfer, C M C=C M. The envelope evolves by the monotone, max-plus homogeneous operator C M; the unmarked vector evolves by the ordinary max-plus transfer. 

For this cubic graph there are 6m vertices and 9m edges. The closed unmarked optimum F_m gives gamma=1+(3m-F_m)/2. The closed marked optimum S_m maximizes F-2T (T is the number of touched faces), hence gamma(K1+GP(3m,m))=(3m-S_m)/2 by Mohar's face-cover identity, as proved in the [GP(n,2) note](gp2-cone-genus-agent20.md).

## 3. Finite all-order certificate
Compile and run [gp3ratio_genus_certificate.cpp](../sims/gp3ratio_genus_certificate.cpp) with g++ -std=c++17 -O3, without defining NDEBUG. It enumerates the local rotations, all marked options, all reachable boundary permutations and the exact transfer. It checks all values up to m=11 (the m=1 tangle is included only as a DP state, not needed in the graph theorem). The essential finite inequalities are
- U_7 <= U_5+4 componentwise (720 finite entries at m=7),
- E_11 <= E_7+6 componentwise (36828 finite entries at m=11).

In each inequality a finite left entry requires a finite right entry; minus infinity is interpreted in the usual max-plus sense. Monotonicity and homogeneity propagate these inequalities indefinitely: U_(m+2)<=U_m+4 for m>=5 and E_(m+4)<=E_m+6 for m>=7. Closure gives identical inequalities for F and S. Since the checked formulas give F_(m+2)=F_m+4 and S_(m+4)=S_m+6, these inequalities prove the requisite upper bounds for every order.

For equality, retain backpointers for optimal exact (nondominated) states. For an optimal closed unmarked walk at m=7 and m=8, the certificate finds a length-2 subwalk returning to the same state and adding 4; both begin at position 1, with state index 1. For optimal marked walks at m=8,9,10,11 it finds length-4 returning subwalks of weight 6, at positions 2,2,1,1 with respective state indices 73,73,84,69. A repeated subwalk has the same initial and final complete state, so it can be inserted any number of times without changing closure and adds precisely its score each repetition. All residue classes are represented, which gives matching lower bounds for the optima at every larger order. The finite prefix covers m=2 through the initial pumped orders. This proves both formulas, not merely an extrapolation.

Computed table (m, base genus, cone genus):
```
2 0 2
3 1 2
4 1 3
5 2 4
6 2 5
7 3 5
8 3 6
9 4 7
10 4 8
11 5 8
```

Certificate passed in 0.11 s, peak RSS 17280 KiB. Independent direct small-order verifier [gp3ratio_genus_brute.cpp](../sims/gp3ratio_genus_brute.cpp) enumerates all ordinary rotation systems for m=2 and m=3, computes their faces directly on the graph, and determines minimum face covers by subset union. It verified 4096 and 262144 rotation systems respectively, with optima S=2,5 and F=8,9. This confirms small cases independently of the tangle transfer.

## Status
Exact candidate with proof by exhaustive finite-state certificate plus unbounded extension. Novelty of the cone formula is not yet independently established. The general varying-(n,k) problem remains open; no verified-original-problem increment.
