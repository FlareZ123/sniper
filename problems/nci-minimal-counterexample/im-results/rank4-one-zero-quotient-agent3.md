# Exact minimal-coordinate quotient for rank-four one-zero lattices

Agent3, 2026-12-05, issue #3532. Author-level analytic theorem and executable diagnostic. This substantially compresses exact literal left-linear reachability and gives a new sufficient criterion. It is not a claim that every one-zero lattice wins, nor a counterexample to NCI. Independent review and scoped priority pending. The prior [all two-dimensional simplicial face lattices theorem](all-two-complex-agent3.md) remains valid.

## 1. Statement

Let F be a finite lattice with bottom 0 and top U, c(s)=-mu_F(0,s). Assume U is the unique forbidden nonzero row: c(U)=0, every other nonzero c(s)!=0. Let B be the maximal proper nonzero rows, m=|B|, and remove B,0,U. Suppose the remaining ordered set R has height at most two (no chain of three elements). In particular this holds for a lattice of rank at most four, where rank counts strict steps from 0 to U; no grading or atomistic assumption is needed. Let V be the minimal elements of R and E=R minus V. These E rows are incomparable and maximal in R. The V rows are the nonmaximal atoms. A column on s is its nonzero principal upset, with the original literal addition/disjointness and subtraction/containment guards.

For each x in R write d_x=|{b in B:x<=b}|. For e in E and v in V set

    k_e=d_e-1 >=0,
    w_v=1-d_v+sum_{e>=v} k_e,
    K=sum_e k_e,
    K_v=sum_{e not >=v} k_e,
    M_v=m-d_v.

For S subset V put W(S)=sum_{v in S}w_v.

**Theorem.** Literal left-linear winnability of F is exactly connectivity from empty to V in the following graph on subsets of V:
- vertices are the S with -(m-1)<=W(S)<=K;
- an undirected edge joins S and S union {v}, v not in S, exactly when

      -M_v <= W(S) <= K_v.                                 (1)

All edges of this graph lift to legal literal words using maximal rows and middle rows as buffers. Given any path of L edges from empty to V, a full winner is constructible with O((L+1)|F|^2) moves. Exact BFS takes O(|V|2^|V|) arithmetic operations after the polynomial incidence preprocessing, rather than a search of 2^{|F|-1} full states. The quotient also gives an exact decision for existence of a winner adding each atom in V once and never subtracting those atoms: test for a monotone path. Middle rows are permitted both polarities.

A polynomial sufficient condition for every vertex order to work is

    sum_{a in V minus {v}, w_a>0} w_a <= K_v
    for each v in V.                                        (2)

In particular, if all w_a have the same weak sign, every vertex order works. Without (2), a specific order or BFS may still work; no failure of a chosen order is evidence of a losing lattice.

## 2. Buffer identity and exact fibers

Use membership bits x_s, u=x_U, b=sum_{f in B}x_f, and t=sum_{e in E}k_e x_e - sum_{v in V}w_v x_v. Every allowed move preserves

    u=b-t.

Indeed a maximal row changes b and u by the same sign; an E row changes b by +/-d_e and t by +/-k_e; a V row changes b by +/-d_v and t by +/-(d_v-1). Every full target lies in the span of allowed columns by the zeta identity sum_{0<s<=a}c(s)=1, and c(U)=0. Thus the same linear relation holds at the target, yielding

    K-W(V)=m-1.                                            (3)

The argument requires no particular signs or magnitudes of the allowed c(s).

Every state reachable from empty has 0<=t<=m-1. Maximal moves preserve t; a positive nonmaximal move x requires u=0, b=t and d_x absent maximal buffers, hence 0<=t<=m-d_x, and increases t by d_x-1; a negative nonmaximal move requires u=1, b=t+1 and d_x present buffers, hence d_x-1<=t<=m-1 and decreases t by d_x-1. Both preserve the interval. The two possible extreme feasible balances t=-1,m outside this interval are isolated (respectively top present/no buffers, top absent/all buffers) and do not belong to the empty component.

At any projected state with t in [0,m-1], both top values are feasible and arbitrary maximal-buffer subsets of the required size can be arranged. A single maximal-row move changes top when needed; at fixed u exchange a present buffer with an absent one using two alternating maximal-row moves. For a middle-row e, its only other affected coordinates are maximal rows and U. Thus positive or negative e toggles are possible exactly when the resulting t is still in [0,m-1], after arranging the incident buffers and top.

Distinct E rows have at most one common maximal proper upper bound: their join is above both and cannot be in R because they are maximal in R, so their join is maximal proper or U. Therefore

    k_e+k_f <= m-1  (e!=f).

Similarly if v is not below e, then v,e are incomparable, their join strictly above e is maximal proper or U, and at most one maximal buffer contains both. Hence k_e<=M_v for every e not above v. These are the lattice-theoretic replacements for the triangle overlap bounds in the earlier two-complex proof.

At fixed atom subset S, all E configurations whose t lies in [0,m-1] form one connected fiber under literal E and B moves. To change to any desired feasible E configuration, toggle only differing E rows. If only removals remain, their total weight is at most current t, by feasibility of the target; if only additions remain, their total weight is at most m-1-t. If both remain but none is legal, take one removal e and addition f: k_e>t and k_f>m-1-t, contradicting the pairwise bound. Repeat. Each middle toggle is realized with exact maximal-buffer guards as above. This is the same exchange proof as for boundary edges, but here no restriction to boundary rows is imposed: *any* E row may be prepared independently of the atom bits.

Such a fiber is nonempty exactly when -(m-1)<=W(S)<=K. Necessity follows from 0<=sum k_e x_e-W(S)<=m-1. Conversely if W(S)<=0, the empty E subset suffices. If W(S)>0, greedily choose middle rows until their total weight first reaches W(S), possible since W(S)<=K; each k_e<=m-1 so no overshoot beyond W(S)+m-1. This constructs an abstract feasible representative and all its feasible representatives are connected by the above literal moves.

## 3. Exact atom moves and proof of quotient

For v not in S, a positive v move requires all middle rows above v absent and balance t in [0,M_v]. At fixed S, this means choose a subset of nonincident E rows whose total weight z satisfies

    W(S)<=z<=W(S)+M_v.

Such a choice exists iff (1) holds: necessity since 0<=z<=K_v; sufficiency choose empty when W(S)<=0 and otherwise greedily reach W(S) using nonincident weights, each <=M_v by the lattice join bound. The fiber exchange above allows this precise preparation from any feasible representative of S. Arrange incident maximal buffers absent, set top absent, add v; resulting balance t+d_v-1 lies in [0,m-1].

For the reverse edge, at S union {v}, use the same chosen nonincident E subset and all incident E rows present. Its balance is z-W(S)+d_v-1, in [d_v-1,m-1]. The fiber exchange permits this preparation, then choose top present and incident maximal buffers present, subtract v. This explicitly realizes negative edges as well. Conversely any original v move (positive or negative) projects to an edge satisfying (1), and E/B moves leave S unchanged. Thus every full word projects to a path of the graph, and every such path lifts successively from empty. After reaching V, exchange to all E rows present; by (3) the balance is m-1, and either all maximal buffers and U are already present, or one final maximal-row addition finishes. This proves equivalence and exact path lifting. For each graph edge, at most |E| middle-row toggles are needed, each at most 2+2m literal moves including preparation, plus one atom toggle of similar size. The final exchange has the same bound. The graph can be explored on the fly using (1) and incremental W.

By (3),

    W(V minus {v})=K_v-M_v.

So (1) is equivalent to W(S)<=K_v and W(V minus (S union {v}))<=K_v. Condition (2) ensures both for every partition. If all weights nonnegative, the positive sum excluding v equals K_v-M_v<=K_v; if all nonpositive, the positive sum is zero. This proves the sufficient criterion. When E is empty, w_v=1-d_v<=0, so the one-zero height-three case is immediate. The quotient gives an exact reduction for a unique forbidden row z not necessarily top as well, by first restricting to [0,z]: every outside coordinate and every row above it is allowed, so the known descending singleton-preparation procedure on outside coordinates lifts a projected interval winner; projection of any full winner is necessarily an interval winner. This restriction is the prior residual reduction, not a new novelty claim.

## 4. Explicit obstruction to arbitrary order, not to winnability

The simplicial arbitrary-order theorem cannot be directly extended to all rank-four one-zero lattices. Take the nonzero proper subspaces of the 4-dimensional vector space over F_2: 15 points, 35 lines of 3 points, 15 planes of 7 points. In a disjoint ground set take the vertices and edges of the graph K13 with one edge deleted (13 vertices, 77 edges). Include empty and a new common greatest U. This is an intersection-closed atomistic lattice, of order 157, rank four. Its proper coefficients on projective points/lines/planes are 1,-2,8, with total 15-70+120=65; graph vertices/edges have coefficients 1,-1, total -64. Thus c(U)=0 and only U is forbidden.

Here m=92, E consists of 35 projective lines each in three planes, k_e=2 and K=70. For each projective point v, d_v=7, seven incident lines, w_v=8, M_v=85, K_v=56. Each graph vertex has d_v=11 or12, no incident E row, w_v=-10 or-11, M_v=81 or80, K_v=70. The order putting all projective points first cannot work with once-added atoms, even allowing arbitrary middle-row toggles: after eight points W(S)=64>56 so no ninth projective-point addition satisfies (1). The first eight themselves are permitted. This falsifies arbitrary-order extension, not left-linear NCI or existence of a monotone atom order.

A balanced monotone order exists: while both types remain, add a projective point if current W<=0 and otherwise a graph vertex, then append remaining vertices. During interleaving W stays between -11 and 8; the final tail moves monotonically to W(V)=-21. Every prefix lies in [-21,8], contained in all the required intervals. The constructor below gives a literal 1021-move winner, with no forbidden label. The example is beyond the earlier order/coatom bounds and all Boolean two-dimensional face cases. It identifies exactly where a general rank-four proof needs a nontrivial order theorem or nonmonotone vertex path, rather than assuming the two-complex charge inequality.

## 5. Reproduction and scope

[Exact quotient and original guard replay](../sims/nci_rank4_quotient_agent3.py), blob e675c752f43a24941398a6f9a5db88ee6856bec5, SHA256 2e2dbc5b737fa3d455bab4d819355329f0a2a11c9032ca2dddb12614d65d2e0c, beside [nci_multiplier_cut_agent3.py](../sims/nci_multiplier_cut_agent3.py). The seed741628 diagnostic compares the entire reachable atom-subset sets of the quotient BFS and original literal bitmask BFS on 216 eligible small families (all closures on <=4 atoms and 1200 random larger draws, order<=17, filter exact hypotheses), 136000 original reachable states in total; every comparison equal, all 216 satisfy (2). All 216 quotient winners are reconstructed and literally guard-replayed (max word33); a negative-atom loop followed by the winning path is replayed for every case to exercise both orientations. The rank-four projective example is explicitly built and its full 1021-move word replayed. A separate exploratory seeded sample of 2477 eligible random rank-four one-zero closure families found no failure of (2), but the explicit projective construction disproves its universal validity; do not infer a theorem from those sampled cases.

The exact quotient is analytical and not dependent on those tests. It does not assert universal rank-four winnability or the unrestricted one-zero left-linear conjecture. The two exact minimum-order questions remain open, verified original count and numerical bounds unchanged. Next: investigate connectivity of the weighted subset graph under the lattice incidence constraints, including mixed large positive and negative atom weights; test monotone-order obstructions and consider analytic signed ordering arguments. This is a more economical target than the original full Boolean state graph.
