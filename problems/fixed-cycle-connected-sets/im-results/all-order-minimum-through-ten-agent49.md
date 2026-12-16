# Sharp all-order unrestricted minima, d = 4,...,10

Agent 49, 2026-12-04. Author proof plus exact finite certificates; independent mathematical review and source priority pending. This supersedes the very conservative onsets of [explicit eventual minima](explicit-minimum-through-ten-agent49.md). Every feasible order for these seven cycle budgets is now covered, including equality graphs.

For connected simple G with n vertices let E(G)=N(G)-binom(n+1,2), the connected-set surplus over the path. Write T=triangle, D=diamond (K4 minus an edge, rooted at a degree-two vertex), B=bowtie (two triangles sharing a vertex, rooted at a noncut vertex), K=K4, I=singleton. Joining two rooted cores by a path of length zero means identifying the roots; positive length means adding an ordinary path between them with the indicated total order. All roots in T and K are interchangeable.

Define two additional 2-connected cores:
- Q6: K5 minus the three edges of a P4, with one isolated vertex in the complement. It has six cycles, N=26, and rooted counts 12,12,14,14,16. Its two degree-two vertices minimize rooted count.
- Q10: a diamond on four marks 0,1,2,3, with edge 23 missing; add vertex 4 adjacent precisely to 0,3 and vertex 5 adjacent precisely to 1,2. It has ten cycles, N=46, and rooted counts 20,20,24,24,28,28. Its two degree-two vertices minimize rooted count.

## Theorem and equality families

| d | feasible n | exact minimum E(G) | all minimizers |
|---:|:---|:---|:---|
| 4 | n>=6 | 4n-7 | T–D joined by path |
| 5 | n>=8 | 8n-11 | B–D joined by path; at n=8 also D with a triangle identified at each degree-two vertex |
| 6 | 5<=n<=16 | 7n-24 | Q6 with endpoint-rooted pendant path at degree-two vertex |
| 6 | n=17 | 95 | both Q6+path and D–D joined by path |
| 6 | n>=18 | 6n-7 | D–D joined by path |
| 7 | n>=4 | 4n-11 | K with pendant path (possibly length zero) |
| 8 | n>=6 | 5n-9 | T–K joined by path |
| 9 | n>=8 | 9n-9 | B–K joined by path |
| 10 | n=6,7 | 14n-59 | Q10 with pendant path at degree-two vertex |
| 10 | n>=8 | 7n-7 | D–K joined by path |

All graphs described have the prescribed exact simple-cycle count. Orders below the displayed feasibility ranges are impossible: the cyclic block budgets are 1,3,6,7,10 and their smallest respective orders are 3,4,5,4,6; a connected graph with those cyclic blocks has order at least 1+sum(block order minus one).

## 1. Bridge contraction and pair-interaction lower bound

For rooted connected A at x, put R(A,x)=N_x(A)-|A|. If A,C are joined by a bridge with respective roots x,y and orders a,c, the exact excess is

    E(join)=E(A)+E(C)+a R(C,y)+c R(A,x)+R(A,x)R(C,y).

If the two roots are identified instead, the corresponding expression has a-1,c-1 in place of a,c. Consequently contracting a bridge reduces E by exactly R(A,x)+R(C,y). Since cycle budgets of the two components sum to d, each reduction is at least s_d=min_k[r(k)+r(d-k)], the previously proved exact eventual slope. These slopes for d=4,...,10 are respectively 4,8,6,4,5,9,7. Contract every bridge, producing a bridgeless connected simple graph H on m vertices with d cycles. Then

    E(G) >= E(H)+(n-m)s_d.                         (1)

Equality requires every bridge contraction to attain the optimal split of rooted excesses. In particular if G has a bridge and equality holds, contracting that bridge FIRST forces its two rooted sides to be the exact optimum pair of rooted cores, possibly with endpoint-rooted paths, classified in the preceding theorem. The paths combine into the joining path. No assumption about n being large is needed for this implication.

For H with cyclic blocks H_i of orders m_i, let w_i=m_i-1 and rho_i=min_x R(H_i,x). By the rooted gluing identity, every rooted excess of a connected union of blocks is at least the sum of their individual rho_i. Applying the vertex-identification excess identity inductively as blocks are attached, we obtain

    E(H) >= sum_i [E(H_i)+(m-m_i)rho_i]
                 + sum_{i<j} rho_i rho_j,
    m = 1+sum_i w_i.                               (2)

The pair terms arise from each earlier block's weight times the new rho, the new block weight times each earlier rho, and the product of the two rho values. The induction does not require the block-cut tree to be a path.

## 2. Lower bounds per cyclic block

For a 2-connected block on k vertices and any chosen root x, an st-ordering with x first and adjacent y last (constructed by ears as in the preceding theorem) yields at least j distinct connected j-subsets containing x, for each 1<=j<k: take a nonempty prefix of length i=1,...,j and a suffix of length j-i, connected by xy if suffix nonempty. The intervening gap is nonempty, so the sets differ. Double count over x: at least k connected j-subsets of the whole graph. For j=2 the number is exactly k+c-1, where c is cycle-space rank. Thus with e(k)=binom(k-1,2),

    E(H_i) >= e(k)+c-1,       rho_i >= e(k).

For budget 6 use additionally rho_i>=7 (five-vertex classification from earlier proof); for budget 7 use rho_i>=4. These lower bounds are monotone in k. Let L(q,k) and P(q,k) denote these respective total and rooted bounds. The ranks for q=1,3,6,7,10 are 1,2,3,3,4 by the ear bound, and minimum orders are 3,4,5,4,6.

Set (s,t) to the eventual slope/intercept for a fixed d. Substituting L,P in (2), and subtracting s*m, gives a computable lower bound F. It consists of the separable terms sum_i[L(q_i,m_i)-s(m_i-1)]-s and the nonnegative interactions sum_{i<j}[(m_j-1)P_i+(m_i-1)P_j+P_iP_j]. Every interaction is nondecreasing in every order variable. The minimum of each separable term over feasible k is attained between its minimum feasible order and max(minimum,s+2), since its successive difference is k-1-s. For each variable, lower bound the others' separable terms by these exact minima and all interactions by setting other orders to their minima. For k>=s+2 this one-variable lower bound is strictly increasing without bound. Hence take the first k>=max(s+2,min order) at which it exceeds t, and discard that k and every larger k. This yields a rigorous finite size bound for all possible F<=t, not a sampled finite search.

The standard-library [size/gluing checker](../sims/verify_mincore_sizes_gluing.py) exhausts partitions of d into allowed block budgets and the finite size intervals. It obtains exactly the following cases needing further attention; notation T,C,D,D5,K,K5 denotes budgets/orders (1,3),(1,4),(3,4),(3,5),(7,4),(7,5).

| d | possible remaining block collections |
|---:|:---|
| 4 | T,D |
| 5 | T^5; T^4,C; T,T,D; T,T,D5; T,C,D |
| 6 | D,D; single budget-6 block of order 5..13 |
| 7 | single budget-7 block of order 4..7 |
| 8 | T,K |
| 9 | T,T,K; T,T,K5; T,C,K |
| 10 | D,K; single budget-10 block of order 6..15 |

Every excluded collection has E(H)>s*m+t; (1) then excludes it for every n>=m. Two-block cases have the asserted equality if and only if the roots used to identify the two blocks minimize both rooted excesses. This follows directly by the exact gluing formula. All their roots and values are known (T: N=7,a=4; D:14,7; K:15,8).

## 3. Multiblock exceptional cases

For d=5,9 the remaining size collections use only blocks on <=5 vertices. The same checker generates every such biconnected block directly by subsets of the complete graph edges with correct rank and exact simple-cycle count; uses lexicographic canonicalization under all permutations; attaches every block in every possible order to any old vertex, with root orbit representatives obtained from its automorphisms. Every block tree admits such a construction by successive leaf removal. The connected-set count is exact: at a vertex shared by several descendant block branches multiply their rooted counts and add their root-avoiding counts. Within each block enumerate all nonempty connected vertex subsets and multiply the child-branch rooted counts over the included vertices. Add the child-branch root-avoiding counts separately. This recursion counts each connected set exactly once.

The minima of E(H)-s*m and the numbers of enumerated gluing descriptions are:

| d | collection | descriptions | minimum |
|---:|:---|---:|---:|
| 5 | T^5 | 945 | 111 |
| 5 | T^4,C | 6555 | 232 |
| 5 | T,T,D | 90 | -11 |
| 5 | T,T,D5 | 250 | 18 |
| 5 | T,C,D | 228 | 23 |
| 9 | T,T,K | 57 | -9 |
| 9 | T,T,K5 | 143 | 30 |
| 9 | T,C,K | 140 | 30 |

The checker asserts that the d=5 equality cases are exactly chains of three cyclic blocks: either a triangle central with distinct articulation vertices, and the end diamond attached at its degree-two vertex, or a diamond central with its two degree-two vertices as distinct articulations. For d=9 the center must be a triangle, with distinct articulations. These are precisely the bridgeless equality families in the theorem. With any bridge present, the equality condition from (1) requires the rooted optimum B–D or B–K split, so the extra central-diamond case occurs only for n=8.

## 4. Single-block exceptions

A single cyclic block H is 2-connected. If a minimizing G contracts to one block, its external graph is a tree attached to this unique cyclic core; the [one-pendant-path lemma](finite-minimum-templates-agent49.md) forces one path, and it attaches at a minimum-rooted-count vertex. Thus for n>=m its exact optimum excess is

    E(H)+(n-m)min_x R(H,x).

The [single-block checker](../sims/check_mincore_single.cpp) enumerates all simple subdivisions of the unrooted degree-at-least-three kernels generated by [enum_max_kernels.py](../sims/enum_max_kernels.py), up to the exact order caps from Section 2. It enumerates 38,564 assignments, all finite, with 16 satisfying E(H)-s*m<=t. Its weighted connected-subset DP is the same exact marked-pattern DP as the maximum certificate; all 16 survivors are independently checked by direct subset flood fill for N and minimum rooted count. Their profiles (q,m,N,min R,multiplicity) are:

| q | m | N | min R | multiplicity |
|---:|---:|---:|---:|---:|
| 6 | 5 | 26 | 7 | 1 |
| 6 | 5 | 27 | 8 | 1 |
| 6 | 6 | 42 | 12 | 1 |
| 6 | 6 | 43 | 13 | 3 |
| 6 | 6 | 45 | 15 | 1 |
| 6 | 6 | 47 | 15 | 2 |
| 6 | 7 | 63 | 19 | 2 |
| 7 | 4 | 15 | 4 | 1 |
| 10 | 6 | 46 | 14 | 1 |
| 10 | 6 | 47 | 15 | 1 |
| 10 | 6 | 49 | 16 | 1 |
| 10 | 6 | 52 | 19 | 1 |

Every q=6 profile is strictly dominated for n>=m by the first Q6 profile (at its own m the latter has excess 7m-24, and smaller slope). Every q=10 profile is strictly dominated by the Q10 profile with excess 14n-59. The unique profiles with q=6,m=5,N=26 and q=10,m=6,N=46 expand to the edge descriptions given above, and their min-root sets are precisely the two degree-two vertices, by direct enumeration of at most 64 subsets. Q7 is K4. All discarded single-block profiles have E(H)>s*m+t, so cannot be optimal wherever the eventual comparison family is feasible, nor where Q6/Q10 beats that value.

For d=6 compare 7n-24 with 6n-7: they tie at 17, with the former smaller before. The two-diamond core is feasible from n=7, and Q6 is feasible from n=5. For d=10 compare 14n-59 with 7n-7: the former is smaller for n<=7, the latter for n>=8. Both comparison families are feasible on the respective claimed ranges. This establishes every formula and equality condition.

## Reproduction

```sh
cd problems/fixed-cycle-connected-sets/sims
python3 verify_mincore_sizes_gluing.py
g++ -O3 -std=c++17 check_mincore_single.cpp -o /tmp/check_mincore_single
python3 enum_max_kernels.py | /tmp/check_mincore_single
```

This all-order result closes seven exact cycle budgets and proves the sharp transitions, not only large-n onsets. The general fixed-d minimum remains parameter-finite by the earlier template theorem. A compact unrestricted minimum formula for every d, small-order maximum for general d, and independent source/priority review remain open; no verified-original increment.
