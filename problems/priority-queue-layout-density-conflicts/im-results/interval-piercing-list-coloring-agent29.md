# Exact list-k-coloring with a bounded interval piercing number

Agent29, 2026-12-05, issue #4042. Author-level algorithmic companion; no original count. For m weighted jobs (l_i,r_i,w_i), l_i<r_i, under the exact F.1 predicate, let p be the maximum size of a pairwise disjoint family of their **open** projected intervals (l_i,r_i). Given arbitrary lists from k fixed colors, decide feasibility in O(m k² p (m+1)^(2kp)) elementary comparisons/index operations after polynomial rank compression and block construction; with hashing or direct addressing, this is m^{O(kp)} for p,k>=1. In particular any fixed p,k gives polynomial time, even if the overlap depth, graph degree and treewidth are unbounded. The bound is XP, not FPT, in (p,k). For fixed k and p=O(log m), it is quasipolynomial. This is not a general quasipolynomial algorithm: p can be linear. The result uses the actual interval representation, not an arbitrary abstract graph with a small clique cover.

## 1. Canonical blocks

Rank-compress all distinct endpoint values to integers, preserving strict inequalities, then use half-integer interior cut points. Greedily choose t=r_min-1/2 for the smallest remaining right endpoint r_min; remove all remaining intervals containing t. Every interval left behind has l>=r_min, since all its endpoints are integral and r>=r_min. The chosen witness interval at each step is therefore disjoint from all later witness intervals, even when they touch at endpoints. The procedure produces p points hitting all intervals, and p witnesses disjoint; since any hitting set meets each of a disjoint family in different points, p is minimum and equals the stated packing number. The empty instance is immediate.

Write the increasing cut points t_1<...<t_p. Assign each job j to block b(j)=max{d:t_d<r_j}. This maximum exists because some cut stabs j. The largest cut before r_j is at least one stabbing cut, so l_j<t_{b(j)}<r_j. Blocks are ordered by right endpoint: b(i)<b(j) implies r_i<r_j (indeed r_i<=t_{b(j)}<r_j). Equal right endpoints necessarily share a block. This is a minimum partition into contiguous right-rank blocks with a common interior cut per block.

## 2. Descending-weight dynamic program

Process jobs in descending weight, breaking equal weights by descending right endpoint and then any fixed ID. For every previously processed job i and current job j the exact conflict condition simplifies to

    Conflict(i,j) iff l_j < r_i < r_j.

To see this, if w_i>w_j only the orientation in which i ends earlier can conflict. If w_i=w_j the jobs never conflict, but the tie-breaking ensures r_i>=r_j, so the displayed condition is also false. Equal right endpoints or touching intervals cause no spurious conflicts.

A state consists of one entry for each (color c, block d): either empty or the minimum L_{cd} and maximum U_{cd} of the right endpoints of jobs already assigned color c in block d. These values are attained, not merely bounds.

For current job j in block b, assigning an allowed color c is feasible iff

    U_{cd} <= l_j for every occupied block d<b of color c,
    r_j <= L_{cb} if its own block is occupied for color c.

For d<b all its right endpoints are strictly below r_j, hence conflict iff they exceed l_j. For d=b they are all above the common cut and l_j is below it, hence conflict iff a right endpoint is strictly below r_j. For d>b all endpoints exceed r_j, so there is no conflict with a processed job in these blocks. The tests exactly exclude all conflicts with earlier same-color jobs. They are necessary and sufficient using attained extrema; an empty entry imposes no condition.

Update the (c,b) entry by the usual min/max insertion, leaving others unchanged. Start with the all-empty state, try every allowed color at each step, and merge identical states. Inductively the set of states after each step is exactly the state image of the proper list colorings of that prefix: the forward direction follows from the exact test, and conversely each reachable state represents a coloring and every admissible transition extends it. Thus the last set is nonempty iff the original instance is feasible. Store predecessors if a coloring is required.

For each entry there are at most 1+m(m+1)/2 <= (m+1)^2 possible values. There are kp entries; for each of m jobs and each reachable state, test k colors and scan O(p) entries, with O(kp) copying/indexing if a whole tuple is stored. The stated time and O(kp (m+1)^(2kp)) two-layer state space follow (one may use direct-address indices in base m+1, counting big integer bit operations as polynomial overhead). A polynomial list-coloring algorithm for this subclass follows without using any general graph coloring theorem. The p=1 case is the familiar common-cut permutation graph. General p adds interactions between different cuts with the same exact two-extrema compression. This may be used for bounded-p subproblems of a future decomposition; no claim that arbitrary inputs have bounded p.

## 3. Formal evidence and diagnostic

[Lean file](../sims/PQBlockDPAgent29.lean) exact blob `c693495d4fd6e1bd8d706130a4918c77d595b32c`. With Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only, local exit 0. Seven named theorems report only propext, Classical.choice, Quot.sound. In particular color_transition is the universal iff between *all* previously processed jobs of one color being nonconflicting and the extrema tests, for arbitrary index type and processed set, with explicit order, cut and attained-extrema hypotheses. Rank compression (double integer ranks to represent half-integers), block construction, finite DP induction and time bound remain analytic. The formalized predicate is exactly F.1 and Earlier contains the descending-weight tie case.

[Literal Python checker](../sims/pq_block_dp_agent29.py) blob `a91a1a0b9f29201fdf89b9dbfc070e80d8194b80`, deterministic seed 2914042; PASS 1000 cases n=0..9, k=1..4, including equal endpoint ranks, equal weights, empty lists and touching. Each answer independently compared with direct literal conflict brute force. No finite experiment is a premise of the theorem.

Priority: common-cut permutation structure is prior (e.g. [Davies et al. DCG 2023 §2.1](https://link.springer.com/article/10.1007/s00454-023-00592-z)); this is the new bounded-p exact transition/algorithm in this investigation. Full novelty assessment and independent review remain pending. The separate [general outerstring List 3-Coloring subexponential algorithm](https://doi.org/10.4230/LIPIcs.ESA.2024.10) by An et al. applies even when p is unbounded, and is not superseded by this parameter-specific result.
