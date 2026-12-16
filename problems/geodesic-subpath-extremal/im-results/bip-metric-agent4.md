# Exact BFS-prefix metric and continuation coverage: bipartite order 33

## Claim and status

Author-level analytic and exact-integer theorem: the canonical consecutive-layer bipartite graph uniquely maximizes gpn among connected bipartite graphs of order 33, with gpn=595557. This continues the previous Agent 4 order-34..37 and 38..42 certificates and earlier fixed-color theorems; together the author-level range is n>=33, plus exact small classification n<=14. No original P15 completion or independent review is claimed.

The new run retains safe upper bounds for every smaller order: for n31, the sole residual split (15,16) has U=289841 vs L=289354; for n32 the sole residual split (16,16) has U=423304 vs L=415118. These are not exact classifications.

## 1. Exact BFS prefix and metric-compatible endpoints

Fix a root v in a putative contender G, and let H be its induced prefix of BFS layers 0 through k. For bipartite G, H has edges only between successive layers; the root distance of every vertex in H equals its layer index l(u). All shortest v-u paths for u in H lie in H, and their number f(u) is obtained exactly by summing predecessor counts from the previous layer.

For distinct nonroot vertices u,w in H define u ~ w if and only if
```
dist_H(u,w) = l(u)+l(w).
```
This is a symmetric, irreflexive compatibility relation. The right-hand side is the length of a walk through v, hence dist_H never exceeds it. If the equality fails, no geodesic in G through v can contain u and w on opposite arms: the strict shortcut already exists in H. Even if equality holds, additional shortcuts outside H may exist, so retaining the pair is an upper bound. Compatible vertices necessarily have disjoint first-neighbor supports, since otherwise joining their root paths at a common first neighbor yields a strict shortcut.

Let L be the last layer of H, and P0 the nonroot vertices in earlier layers. Define
```
R0 = 1+sum_{u in P0} f(u)
J0 = R0+sum_{unordered compatible u,w in P0} f(u)*f(w)
q(z) = f(z)*(1+sum_{u in P0: u~z} f(u))     (z in L)
W = sum_{unordered compatible z,w in L} f(z)*f(w).
```
R0 is exact; J0 upper-bounds paths through v whose endpoints are earlier than L. For any actual completion, R(v) counts geodesics with endpoint v including singleton, J(v) counts all geodesics containing v. If T(w)=max(C*sum w+E*(sum w-min w)) is the prior nonnegative affine suffix envelope at L and P(x,y) is the prior disjoint two-arm product budget with remaining color masses (next color first), then
```
R(v) <= R0+T(f)
J(v) <= J0+T(q)+W*P(x,y).
```
For the last inequality, paths through v with one endpoint earlier than L can contribute only if that earlier endpoint is compatible with the L vertex of the other arm. The two paths on opposite arms reaching L must pass through compatible z,w. Such arms occupy disjoint allowed continuation regions: any outward vertex on the z arm contains z's first support and must be disjoint from w's first support, and vice versa. A vertex lying in both regions would contradict this. Thus P bounds the product of their suffix choices, including zero suffix length. The previous deletion lower bound J>=gap=K-M(own-1,opp) and all previous cut masks still hold.

## 2. Next-layer type relaxation using actual distances

For every nonempty predecessor mask U subset L, a possible next vertex has exact rooted weight f_U=sum_{z in U} f(z). It is compatible with an earlier endpoint u only if u~z for EVERY z in U: any strict shortcut to one predecessor can be extended by one edge to shorten the route through v to the new vertex. Hence a valid joint weight upper bound is
```
q_U = f_U * (1+sum_{nonroot u in H: u~z for all z in U} f(u)).
```
Two next-layer vertices of types U,V can be compatible only if every z in U is compatible with every w in V. Denote this symmetric type relation by U approx V. It has no self loops and implies disjoint predecessor sets; the disjoint first-support region argument applies to their later arms. The bound deliberately ignores any additional shortcuts through other new vertices.

Put R1=R0+sum f(z) and J1=J0+sum q(z)+W for the current full prefix. For b next-layer vertices, type multiplicities m_U summing to b, A=max(C+E) at the next suffix state, and P2 its subsequent two-arm product budget,
```
R <= R1+A*sum_U m_U*f_U
J <= J1+A*sum_U m_U*q_U
          + P2*sum_{unordered U approx V} m_U*m_V*f_U*f_V.
```
The compatibility graph is computed by exact bitset BFS on H. For any nonnegative linear weights and pair coefficient, the quadratic objective over integer multiplicities has a maximizer supported on a clique: two occupied nonadjacent types have zero mutual/self quadratic coefficients, so moving their combined mass to the better of the two types is nondecreasing. Repeat until occupied types are pairwise compatible. Enumerate these cliques and their multiplicities exactly.

For a required disjoint row pair in the transition, enumerate its possible witnesses and restrict every column to not contain both rows. Within each restriction the same clique optimization applies. Other transition masks may be relaxed at this stage. The separate maximum of J tests gap; for ratios num/den from {1/4,1/2,1,2,4}, maximize den*R+num*J by the same clique objective, subtract num*gap, then floor-divide by den to bound R. All arithmetic is exact, with nonnegative multipliers.

## 3. Mandatory continuation coverage when the root is not a cutvertex

The previous cutvertex partition certificate is independent of the current prefix. If its upper bound is <K for the root color, G-v must be connected. Compute connected components of H-v. If H-v has multiple components and any does not meet its last layer, no completion can connect that component to the others: every new edge from H must start at the last layer. Reject this prefix. If there are multiple components and no vertices remain, reject too.

If H-v has multiple components, every component must have at least one incident edge to the next layer in any completion with connected G-v. For exactly two components, let B1,B2 be their nonempty sets of last-layer vertices. Cover both sets in the next-layer type optimization. Every valid collection either has a mixed column meeting both, or has a pure column meeting B1 and another pure column meeting B2. Enumerate each possible designated mixed type, or each possible designated pair of pure types. Fix one vertex of each designated type; their mutual quadratic contribution is a constant and their interactions with all remaining types modify only linear weights. The remaining multiplicities still admit a clique maximizer by the preceding argument. This is a covering relaxation, not an assumption that all clique optima realize a graph. For >2 components the clique stage relaxes coverage, but exact transition enumeration below enforces coverage of all components. A single component imposes no extra restriction.

## 4. Exact prefix recursion and conservative cutoffs

Starting at every enumerated first-transition profile, construct H explicitly, then extend it by every feasible positive next-layer width and every multiset of nonempty predecessor masks. Column permutations preserve all possible graph completions. Enforce all current required incomplete, disjoint-row and disjoint-column flags and the necessary component coverage. Compute next f by exact predecessor summation and exact H adjacency. For each width first intersect the inherited root cap with the above metric-clique cap; reject only if the resulting maximum cannot beat an already retained upper bound, or if J cannot meet gap. Recursively maximize over children.

The exact recursion is only an additional upper bound. It stops at depth 10, 50000 visited extension nodes per first profile, width >8, or column-multiset count >20000. In each such case it retains the already proved upper bound for the unexamined branch (or width); no unexamined profile is discarded. Initial width >8 uses the prior upper bound. When all vertices have been included, the exact prefix is the whole graph and the computed compatibility count is exact; other cut masks still apply. The branch-and-bound incumbent is itself an upper bound from previously explored branches, so dropping a branch whose upper bound is no larger cannot change the final maximum upper bound. Returning zero for such a branch is safe inside that maximization.

The fixed-color induction, canonical exception and threshold-trial semantics are unchanged. Only a successful trial may reduce a smaller-order M. A failed trial is not a counterexample.

## 5. Reproduction

Run `python3 geodesic-bip-metric-agent4.py` from sims. It pins the three prior A34 C++ dependency blobs and fourth-layer output blob 8c085cad0d5650be5f911e284897de9687f3a903, reconstructs the seed bounds, compiles with assertions, and compares exact output. C++ source blob 1e4d6609e66e29f32fc63f045a43f91b5f888384, driver 1984374923e51a599d03e12a3b19ea3b9814b3b9, full sequential output 194e1c5cf8d50ed80738e0e5063ec588fed9a356. The original complete 15..33 run returned exit 0. In particular 33 PASS U=595557. All tested part sizes <=30 asserted, total order <=33, 64-bit adjacency masks and 128-bit path arithmetic.

A direct trial at n33 on the preceding fourth-layer seed produced endpoint caps (59290,63150) then (55755,50130), (48750,50130), (46608,47130), (40295,47130), (38769,33635), (21342,20622), with 16*21342+17*20622<1191081=2*595557-33. The full sequential run may use tighter smaller-order bounds. The mathematical bridge is analytic, not end-to-end Lean. Independent and scoped priority review remain pending.
