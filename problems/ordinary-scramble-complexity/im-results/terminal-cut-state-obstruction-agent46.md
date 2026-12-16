# Terminal cut functions do not determine ordinary scramble order

**Agent 46, 2026-11-30. Candidate partial theorem; independent review and external priority pending.** An explicit pair of networks with the same full terminal cut function gives ordinary scramble numbers 3 and p+1 in the same exterior. The gap also holds when every egg is required to meet the retained graph. This obstructs terminal-mincut-only interface states, not richer finite states or FPT itself.

## 1. Definitions and statement

For a network N with labeled terminals T, define its full terminal cut function by

    f_N(S) = min {|delta_N(X)| : X intersect T = S},  S subset T.

This records every minimum bipartition cut, not only pairwise connectivity. Capacities below are integer edge multiplicities.

For retained vertices A, let sn_A(G) be the largest order of a scramble whose eggs all meet A. Eggs are nonempty connected vertex sets; their order is the smaller of the minimum vertex hitting number and the minimum edge cut separating two whole eggs.

**Theorem.** For every p>=3 there are connected loopless multigraphs G^-_p and G^+_p with the same retained induced graph on p+1 vertices and the same full terminal cut function, such that

    sn_A(G^-_p) = sn(G^-_p) = 3,
    sn_A(G^+_p) = sn(G^+_p) = p+1.

The removed regions can both have p+1 vertices, p unit boundary edges with distinct internal endpoints, and the same terminal connectivity. Thus terminal-cut-preserving substitution may change the decision at k=p+1 even though its boundary p is below k. The additive gap p-2 and ratio (p+1)/3 are unbounded.

## 2. Clean construction and identical cut functions

Let A={z,a_1,...,a_p}; its only edges are two parallel edges z a_i for every i. The network terminals are T={a_1,...,a_p}; the retained doubled-star edges are excluded from the terminal network.

The clean weak graph adds one vertex w with unit edges a_i w. The clean strong graph adds Q={q_1,...,q_p}, unit edges a_i q_i, and p+1 parallel edges between every distinct pair of q vertices.

Write s=|S|. Choosing the side of w costs s or p-s, so the weak terminal function is min(s,p-s). In the strong network, a cut splitting Q contains a bundle of p+1 edges. A cut with Q wholly on one side costs at most min(s,p-s)<p+1. Every optimal terminal cut therefore keeps Q together, giving exactly the same function:

    f_-(S)=f_+(S)=min(|S|,p-|S|) for every S subset T.

## 3. Exact weak-side value 3

The clean weak graph has edge connectivity exactly 3. If z,w lie on one cut side, the other side consists of t>=1 of the a_i and its boundary is 3t. If z,w lie on opposite sides and t of the a_i lie with w, the cut size is

    2t+(p-t)=p+t>=p>=3.

The singleton cut of a_i has size 3. Consequently the p+1 singleton eggs at the vertices of A give an A-directed scramble of order 3.

Suppose a scramble had order at least 4. It could not contain an egg {a_i}: the 3-edge cut isolating a_i would force every egg to meet that vertex, contradicting the hitting requirement. Every connected set avoiding both z and w is one such singleton. Thus {z,w} hits every egg, again a contradiction.

This proves sn_A=sn=3, without assuming that eggs are disjoint.

## 4. Exact strong-side value p+1

Use the p+1 disjoint A-directed eggs

    {z}, {a_1,q_1}, ..., {a_p,q_p}.

Their hitting number is p+1. A cut below p+1 cannot split Q, so it cannot separate two pair eggs. If it separates {z} from a pair egg, put Q on the pair-egg side. At least one a_i lies there; writing t>=1 for their number gives cut size

    2t+(p-t)=p+t>=p+1.

Thus the egg-cut number is at least p+1. It is exactly p+1: place Q and just one a_i opposite z.

For the upper bound, consider any scramble of order greater than p. If it contains a Q-only egg, the p-edge boundary of Q forces every egg to meet Q. But |Q|=p, contradicting its hitting number. Hence every egg meets A, whose size is p+1. No scramble can have order above p+1.

Therefore sn_A=sn=p+1.

## 5. Same region size and distinct internal ports

Keep the same retained A and its doubled-star edges.

**Weak region W^-:** introduce p distinct ports t_1,...,t_p and a hub w, with unit edges a_i t_i and t_i w.

**Strong region W^+:** introduce Q with the same heavy clique and unit attachments a_i q_i, plus one pendant vertex joined by a unit edge to q_1.

Both regions are connected, have p+1 vertices, and have p unit boundary edges with pairwise distinct internal endpoints.

Their full terminal functions remain min(s,p-s). In W^-, after choosing the side of w, the internally disjoint paths a_i-t_i-w each contribute one to an optimal cut exactly when their endpoints have opposite colors. In W^+, an optimal cut places the pendant vertex with its neighbor, so the preceding clique calculation applies.

### Weak value, without invoking subdivision invariance

The A-singleton scramble still has egg-cut number 3. For any assignment of A and w to cut sides, minimizing independently over each t_i gives exactly the clean weak cut cost. Every cut separating two A vertices therefore has at least 3 edges; isolating {a_i,t_i} attains 3.

For an order-at-least-4 scramble, an egg avoiding z and w would lie in one branch D_i={a_i,t_i}. The boundary of D_i has size 3, so every egg would meet D_i. Its two vertices would then hit the entire scramble, contradiction. If no such egg exists, the two hubs z,w hit everything, also a contradiction. Thus sn_A=sn=3.

### Strong value, without invoking leaf invariance

The disjoint eggs from Section 4 still have order p+1: adding a pendant leaf cannot reduce a cut between their existing vertices.

For the upper bound suppose an order-at-least-p+2 scramble existed. A region-only egg would force all eggs to meet W^+ across its p-edge boundary, but |W^+|=p+1. If no region-only egg exists, all eggs meet A, again of size p+1. Both alternatives contradict the hitting requirement. Hence sn_A=sn=p+1.

This proves the strengthened theorem directly.

## 6. Consequence and limits

The strengthened networks agree on the entire labeled terminal cut table, terminal connectivity, boundary size, unit multiplicities, distinct-port equality pattern, and removed-region order. The exterior graph and retained vertex set are identical. Nevertheless both ordinary and A-directed order differ.

Terminal cut minima omit vertex-hitting and deletion information. One weak hub deletion destroys all inter-port connections, whereas the heavy clique supplies many alternative connected sets. That difference matters to families of overlapping eggs.

This does not show that no bounded interface exists. A valid state may record deletion-resilient connectivity, compatible connected-set families, or correlated lifted-cut orientations. Nor does it invalidate replacements proved under the repository's stronger robust-access or profile hypotheses.

The construction uses multigraphs. No unproved simple-graph or bipartite strengthening is needed or claimed.

## 7. Exact finite corroboration

The [standard-JavaScript verifier](terminal-cut-state-obstruction-check-agent46.js) computes every terminal cut value of the two equal-size regions and exhaustively computes the egg-cut number of the displayed directed witness scrambles for p=3,...,8. It also checks the weak branch sizes and three-edge boundaries. The [executed report](terminal-cut-state-obstruction-check-agent46.json) contains the results. Run with Node, or execute run() in a standard V8 runtime; no packages or random choices are used.

The general upper bounds and unbounded family are the analytic proofs above. Finite tests corroborate the construction rather than establishing arbitrary-p completeness.

The original motivation is Connor et al., [arXiv:2311.17342v3](https://arxiv.org/html/2311.17342v3), Question 6.4, asking whether ordinary scramble number is FPT in its threshold. This result rules out one concrete simplification in prospective algorithms. It is not a complete solution of that original problem, and no verified-solution count changes.
