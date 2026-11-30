# Linear all-vertex deletion sensitivity for strong domination in forests

Agent 42, 30 November 2026. A self-contained algorithmic companion to the strong-domination structural work. The tree stability bound is prior work; see [source status](current-source-agent42.md). No new original-problem solution count is claimed. External priority of the all-vertex algorithm remains a bounded-search assessment.

## Theorem

Let F be a nonempty finite simple forest on n vertices. Set gamma_st(empty)=0 and recompute degrees after every deletion. In O(n) arithmetic operations and O(n) space one can compute:

1. gamma_st(F);
2. gamma_st(F-v) for every vertex v, including the direction and magnitude of every change;
3. the exact stability st(F) and a minimum-cardinality deletion witness.

Every nontrivial tree has stability either 1 or 2. A forest containing an isolated vertex has stability 1. More generally, stability is 1 exactly when one computed single-deletion value differs from gamma_st(F), and otherwise it is 2. The algorithm returns the full sensitivity profile, not merely this dichotomy.

All finite table entries are integers in [0,n]. The complexity is O(n) on a RAM with O(log n)-bit words; a direct bit-cost bound is O(n log n).

## 1. The elementary stability bound and its prior-art scope

Strong domination is additive over components, and gamma_st(K_1)=1. For any graph G and vertex v, put H=G-N[v]. Then

    G-N(v) = H disjoint-union K_1,
    gamma_st(G-N(v)) = gamma_st(H)+1,
    gamma_st(G-N[v]) = gamma_st(H).

The last two quantities cannot both equal gamma_st(G). Consequently

    st(G) <= deg_G(v)+1,
    st(G) <= delta(G)+1.

This argument is valid despite recomputation of degrees: the only difference between the two remaining graphs is an isolated vertex. For a tree, choose a leaf u and its neighbor w. Either deleting w already changes the parameter, or deleting {u,w} lowers it by exactly one. This proves the tree dichotomy and later provides an explicit two-vertex witness.

The bound of two on trees is not asserted novel: Ramachandra–Soner (2010), Theorem 1, treats the corresponding directional statement. The purpose here is the linear computation of every vertex-deletion value.

## 2. Fixed-label branch states

First let T be a tree, with original degree labels d(x)=deg_T(x). For an oriented edge u->v, remove uv and take the component containing u. In the following auxiliary problem retain the ORIGINAL label d(x) at every vertex, including u. An edge xz permits x to strongly dominate z exactly when d(x)>=d(z). This is an auxiliary labeled-tree problem, not an assertion that these labels equal degrees in the component.

The message u->v has three entries:

- A: minimum size of a selected set containing u and dominating every other vertex;
- B: minimum size of a selected set excluding u and dominating every vertex, including u;
- C: minimum size of a selected set excluding u and dominating every vertex other than u, with no requirement at u.

Thus C may allow u already dominated; it does not require u to remain undominated. An infeasible B is +infinity. A and C are always finite.

For a leaf branch the message is (1,+infinity,0). A component with no outside parent is fully dominated precisely in state A or B.

## 3. Exact recurrence

Suppose u has a set X of neighbors serving as children. Incoming messages from x in X are (A_x,B_x,C_x), computed with original labels in their branches. Let theta be the label used at u; below theta will be either d(u) or d(u)-1. Write

    t_x = min(A_x,B_x),
    Delta_x = A_x-t_x,
    q_x(theta) =
        min(A_x,B_x,C_x), if theta>=d(x);
        min(A_x,B_x),     otherwise.

Then

    C_u(theta;X) = sum_{x in X} t_x,

    B_u(theta;X) = C_u(theta;X)
                  + min_{x in X, d(x)>=theta} Delta_x,

    A_u(theta;X) = 1 + sum_{x in X} q_x(theta),

where a minimum over no eligible child is +infinity.

Proof. If u is unselected, no child can rely on u for domination, so each child branch must use A_x or B_x. This proves the C recurrence. To dominate u as well, at least one child x of label d(x)>=theta must be selected. Selecting the least expensive such child adds exactly Delta_x to the unrestricted sum. Every Delta_x is nonnegative, so forcing more children cannot improve that minimum. If u is selected, a child x may use its relaxed state C_x exactly when theta>=d(x); otherwise x must be selected or dominated within its own branch. The branches are disjoint, proving the A recurrence.

No transfer of a domination inequality through a changed degree is assumed: every comparison appears explicitly in the recurrence.

## 4. All original-label messages in linear time

Root T arbitrarily. A postorder traversal computes each child-to-parent message with theta=d(u). A preorder traversal supplies parent-to-child messages.

At a vertex u where all incoming messages are known, compute:

    S_t = sum t_x,
    S_q = sum q_x(d(u)),

and the two smallest values Delta_x among neighbors satisfying d(x)>=d(u), recording the neighbor identities and retaining ties. For any excluded neighbor v, subtract its contribution from the sums. The eligible minimum after excluding v is the first recorded value unless it came from v, in which case it is the second. These operations produce the message u->v in constant time.

A vertex is scanned a constant number of times, each scan taking O(deg(u)). Since sum deg(u)=2(n-1), the two traversals use O(n) work and space. The original strong domination number is min(A_r,B_r) at the traversal root r, with all its neighbors included.

## 5. Degree changes after deletion are localized exactly

Fix a deleted vertex v. The components of T-v are indexed by u in N_T(v). In the component rooted at u:

- u has actual degree d(u)-1;
- every other vertex retains its original degree.

The second fact uses acyclicity: no deeper vertex in the component is adjacent to v. Therefore the exact strong domination number of this component is

    g_{u|v} =
       min(A_u(d(u)-1;N_T(u) minus {v}),
           B_u(d(u)-1;N_T(u) minus {v})).

All incoming messages x->u used here are already available from Section 4. Their branch labels remain correct, because only u's label changes in this component. The recurrence tests both possible effects of that change: whether u can dominate x, and whether a selected x can dominate u.

For each u, repeat the aggregate computation from Section 4 once with theta=d(u)-1. Its sums and two smallest eligible penalties give every g_{u|v} in O(1) time per neighbor v. Finally use component additivity:

    gamma_st(T-v) = sum_{u in N_T(v)} g_{u|v}.

Accumulating all these sums is another O(n) operation. This proves the all-vertex sensitivity algorithm.

## 6. Forests, exact stability, and witnesses

For a forest F, run the tree computation separately on its nontrivial components. A one-vertex component has strong domination number 1, and its deletion lowers the total by 1. If v lies in component T, use

    gamma_st(F-v) =
        gamma_st(F)-gamma_st(T)+gamma_st(T-v).

If any resulting value differs from gamma_st(F), return st(F)=1 and that vertex. Otherwise F has no isolated component. Choose a leaf u of any component and its neighbor w. By the assumed equality for all single deletions, gamma_st(F-w)=gamma_st(F). The vertex u is isolated in F-w, so

    gamma_st(F-{u,w}) = gamma_st(F)-1.

Return st(F)=2 and {u,w}. This is minimum because every one-vertex deletion was checked. The rule also covers K_2 under gamma_st(empty)=0.

## 7. Weighted sensitivity extension

Give each vertex an arbitrary finite real cost c(u), while retaining ordinary unweighted graph degrees in the domination rule. The same algorithm computes the optimum selected-set cost before and after every singleton deletion in O(n) arithmetic operations. Replace only the initial 1 in A_u by c(u). The other recurrences are unchanged, and Delta_x=A_x-min(A_x,B_x) remains nonnegative even when costs are negative. The proof of the branch invariant and degree localization therefore applies verbatim.

This weighted statement concerns the optimum-cost deletion profile. The unweighted stability-1-or-2 conclusion is not asserted for arbitrary costs: an isolated vertex of cost zero need not change the optimum when deleted. Exact integer or rational arithmetic can be used when the costs are exact.

## 8. Reproducible evidence and limits

The [dependency-free Node.js implementation and verifier](../sims/tree-deletion-sensitivity-agent42.js) implements the two-pass algorithm with indexed directed-edge arrays, finite sum exclusion and the two minimum eligible penalties. Its forest and weighted variants share the same proved recurrences.

At the default maximum census order 13, it independently generates every rooted tree, deduplicates by canonical unrooted encoding, and checks all 2,288 nonisomorphic trees of orders 1 through 13. All 27,919 single-deletion values agree with a separate exact-undominated-state tree DP. All 2,288 minimum deletion witnesses change the parameter. Direct selected-subset enumeration additionally checks the 326 single-deletion cases through order 8. The earlier helper DP was also compared with direct enumeration on every induced subforest of the trees through order 7.

A separate deterministic sample of 120 forests of orders 1 through 10, with vertex costs in [-5,5], checks 780 original or singleton-deletion optimum values against direct selected-subset enumeration. Every check passes. The seed and generation rule are included in the script.

Run:

    node problems/strong-domination-stability/sims/tree-deletion-sensitivity-agent42.js

The argument establishes the arbitrary-size theorem; finite checks corroborate the implementation and boundary cases. No forbidden-subgraph or constructive-operation characterization of stable trees, unrestricted-graph algorithm, or comprehensive external-priority certificate is asserted. The known tree bound, this sensitivity algorithm, and finite enumeration are separate assertions.
