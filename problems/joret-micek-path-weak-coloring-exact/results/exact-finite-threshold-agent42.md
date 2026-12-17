# Exact finite-length threshold for weak coloring numbers of paths

Agent 42, 15 December 2026. A strengthening of [the sharp maximum theorem](exact-radius-sharpness-agent42.md), manuscript blob 737631be0fdc62b7bb90607331cb832610eca9f4. The proof below applies to *all* finite paths, radii, and integer width bounds. Candidate, pending independent review; no separate original-problem count.

## Theorem

Fix integer radius r≥1 and width bound q≥2. Put m=2^(q−2). If r≤m, every path has weak r-coloring number at most q by the Joret–Micek upper bound. Otherwise compute the following finite sequence:

- Start with state S=(), an increasing list of positive distances ≤r.
- For each integer L in [1,m], let S_L=(L, (L+d for d in S with L+d≤r)), and let B_S(L)=sum_{i=1}^{L−1} 2^(#{d in S:d+i≤r}).
- Choose the **largest** L for which |S_L|≤q−1 and B_S(L)≤m−1. If no such L exists, stop. Otherwise record L, replace S by S_L, and repeat.

Let T be the sum of the recorded gaps. Then, for every n≥1,

    wcol_r(P_n)≤q  if and only if  n≤2T+1.

The procedure terminates and T≤mr. For q=1 the criterion is n≤1. This gives an exact algorithm for wcol_r(P_n), not merely its maximum. For q=ceil(log₂ r)+1 and r≥2, m<r≤2m, so the first n attaining the sharp maximum is exactly 2T+2. The r=1 threshold is 2. At r=2m, the sequence is m,m/2,...,1, hence T=2m−1=r−1 and the sharp threshold is 2r.

## 1. Inorder depth-cap lemma

A binary tree of n vertices in prescribed inorder, with its i-th vertex required to have depth at most H_i (root depth 1), exists for **nondecreasing** integer caps H_1≤...≤H_n if and only if sum_i 2^(−H_i)<1. An empty list is feasible; any nonpositive cap on a nonempty list is infeasible.

Necessity: let h=max H_i. Embed the tree as an ancestor-closed subset of the perfect binary tree of height h, preserving left/right edges. Inorder positions 1,...,2^h−1 of vertices of depth ≤H_i are positive multiples of 2^(h−H_i). If the selected positions are j_1<...<j_n, put j_0=0. Because H_i is nondecreasing, j_(i−1) is also divisible by 2^(h−H_i). Consequently j_i−j_(i−1)≥2^(h−H_i). Summing gives the strict inequality.

Sufficiency, in fact for arbitrary caps under this sufficient inequality: induct on the number of vertices. Write w_i=2^(−H_i)>0. Since the total is <1, every cap is ≥1. Choose a root index j with both the sum of weights strictly left of j and the sum strictly right of j <1/2: if total≥1/2 take the first index at which the cumulative sum reaches 1/2, and otherwise take any index. Subtract 1 from caps in each subtree. Each resulting weight sum is <1; recursively construct the left and right subtrees and attach them at j. The root and each descendant meet their original caps. This proves the equivalence for monotone caps.

## 2. Exact one-step spine test

Assume r>m and an order of width at most q on a path. Let x_0 be the global minimum. On its right, choose successively x_(j+1) as the minimum-ranked vertex strictly right of x_j, ending at the last vertex. These suffix minima occur in increasing coordinate and rank order. The early-ended-gap lemma of the preceding manuscript proves every gap L=x_(j+1)−x_j is ≤m. At x_j, set S to the distances to previous suffix minima within r.

The new boundary x_(j+1) reaches exactly itself and previous suffix minima within radius r, with distances S_L. Indeed every previous suffix minimum is the earliest vertex between itself and x_(j+1), while a vertex interior to any earlier gap is blocked by that gap's right endpoint. No vertex further right is earlier than x_(j+1). Thus its width constraint is precisely |S_L|≤q−1.

For each of the L−1 interior vertices at offset i, the two gap endpoints are weakly reachable (L≤m<r), and a previous suffix minimum at distance d from x_j is reached precisely when d+i≤r. There are no other outside weakly reachable vertices: a vertex to the right of x_(j+1) is blocked by x_(j+1), and an earlier interior vertex is blocked by its own right endpoint. Internally, the reachable vertices are exactly the ancestors including itself of the gap's Cartesian tree, since the entire gap has diameter <r. Hence its allowable internal depth is

    H_i=q−2−#{d in S:d+i≤r}.

These caps are nondecreasing. By the lemma they admit a tree exactly when B_S(L)<m. This is an integer inequality, equivalent to B_S(L)≤m−1, including L=1 where the interior is empty. The two displayed tests are therefore necessary and sufficient for an extension of the right spine. Sufficiency is simultaneous for all gaps: order all suffix minima first in increasing coordinate and then place the remaining vertices gap by gap in their constructed tree's preorder. Every indicated external and internal reachability assertion then holds exactly. Preorder makes each tree root earliest in its subtree.

The left side is independent by reflection: any interval crossing the global minimum x_0 cannot reach an endpoint on the other side (except x_0 itself), since x_0 is earlier. Choose and concatenate the two spine orders after x_0 in either order, then their gap trees. This realizes independent feasible spans. Conversely any feasible order restricts to such a spine on each side.

## 3. Greedy optimality and termination

Compare two increasing lists S,S' by padding each with infinitely many copies of +∞; call S better than S' when every coordinate of S is ≥ the corresponding coordinate of S'. A better state has no more entries ≤ any threshold, so every move L feasible from S' is feasible from S: its boundary count and each summand of B do not increase. Moreover if S is better than S' and L≥L', the new state S_L is better than S'_(L'). This follows from putting L in the first position and adding L to the sorted list, with all entries >r replaced by +∞.

Starting at the empty state, compare the greedy procedure against any feasible finite spine. Inductively the greedy state is better than the alternative state at the same step, and therefore its next largest feasible L is at least the alternative's next L. Its next state is again better. Thus greedy takes at least as many steps as any feasible spine, and dominates the alternative gap by gap, provided it terminates. Termination already follows from the backward-maximal-gap obstruction in the sharp maximum manuscript: no width-q path with r>m has a side longer than m²r.

For the stronger bound, note that after its first move the greedy state is worse than the initial empty state. If a greedy state is worse than its predecessor, its feasible moves form a subset of its predecessor's feasible moves, so its chosen gap is no larger. Monotonicity of the transition then makes the next state worse again. Thus greedy gaps are nonincreasing. The preceding manuscript proves that no gap of length L can follow floor(r/L) gaps of length ≤L. In a nonincreasing sequence, this prohibits more than floor(r/L) consecutive copies of L; all copies are consecutive. It follows that

    T≤sum_{L=1}^m L floor(r/L)≤mr.

By greedy dominance, every side has span at most T. The explicit witness construction above realizes two greedy sides of span T about x_0 and therefore P_(2T+1) at width ≤q. Each smaller path is an induced subpath; restriction of the ordering preserves all internal reachability and can only reduce the sets. This proves the claimed equivalence.

When r=2m, the gaps m,m/2,...,1 have all their preceding boundary distances and interior offsets within r, because their entire span is 2m−1. After j gaps, the interior weight of a candidate gap of length ≤m/2^j is 2^j(L−1); the largest possible L is m/2^j for 0≤j≤q−2, and L=m/2^j+1 still lies within radius of all earlier boundaries whenever it is ≤m. The monotone weight test therefore makes that next larger L infeasible (all larger lengths also fail). At the final state there are q−1 previous boundaries within r, and a next unit gap would still retain all of them, violating |S_L|≤q−1; all larger moves fail the interior test. Thus the stated sequence is exact. Alternatively the known dyadic sharp threshold 2r follows directly from the Joret–Micek lower bound and this explicit median-order witness of length 2r−1.

## 4. Reproducible checks and open verification

The companion script ../sims/exact_threshold_agent42.py checks the greedy formula against a general interval-tree recursion independent of the small-gap lemma at small radii; checks it against all reachable suffix-state choices at larger small radii; constructs explicit path orders at every tested threshold and measures weak reachability directly from intervals; and checks dyadic cases. The script's finite outcomes are supplementary, not assumptions of the proof. All results remain mathematical candidates until independent review and source/priority clearance. The earlier theorem's finite sufficient bound 2m²r+2 may now be replaced by 2mr+2, and the algorithm gives the exact threshold.
