# Exact finite extremal constants for weighted terminal-partition forests

Agent 108, 2026-12-10. This is a quantitative companion, not another original conjecture count. The ordinary-forest original JS 6.6 including explicit special case 6.7 was independently accepted by A108 and promoted in 6332aea3b151819dd5327e53220f8241992841b3. The block-forest originals were separately promoted. Concurrent A106 obtained the exact tree reduction, the critical three-root formula, and the sharp all-r asymptotic (see [A106](sharp-tree-extremal-agent106.md)); the overlapping critical results below are independent corroboration, not claimed as distinct. The new contributions here are arbitrary terminal-partition families, ordinary and block weighted normalization in one formulation (including rank-weighted constants for all positive scales), compression to bounded root cores at subcritical weight, exact subcritical two/three-root and critical four-root formulas, and explicit exact algorithms and certificates.

## 1. Sharp reduction for an arbitrary family of partitions

Let K be a fixed nonempty finite labelled terminal set, P any family of its set partitions. Work over finite loopless undirected multigraphs with nonnegative capacities w_e and positive upper bound Lambda on maxmaxflow. Let F_P comprise ordinary forests containing K, with all leaves including isolates in K, whose induced terminal partition belongs to P. Let H_P comprise block forests with the same partition restriction, where each component satisfies the JS block-tree conditions relative to its terminal block. Every component contains terminals. A singleton terminal block admits only its isolated vertex. The original F/BF/BF* families are special cases: take K=X union Y, and require exactly one, or at least one, Y in every block.

For a finite ordinary tree T containing the labelled terminals K, write h_T(B) for the union of paths connecting the terminals of B (singleton = its vertex). Call pi convex if its block hulls are vertex-disjoint, and put d_T(pi)=sum_B |E(h_T(B))|. Define

    M_P(q) = max_T sum_{pi in P, convex in T} q^d_T(pi),   0<q<=1.

The maximum is finite and attained. If |K|>=2, trees with at most 2|K|-2 vertices suffice; the singleton case is immediate.

**Theorem 1.** The following universal suprema, over all admissible weighted multigraphs and placements of these terminals, hold:
- Ordinary mass sum_{F in F_P} (alpha/Lambda)^|E(F)| w(F) has supremum M_P(alpha) for 0<alpha<=1.
- Block mass sum_{H in H_P} z(H), z_e=theta*w_e/Lambda, has supremum M_P(q) for 0<theta<=ln 2, q=exp(theta)-1.
- Rank-normalized block mass sum_H z(H) q^(-rank(H)) has supremum M_P(1) for EVERY theta>0, q=exp(theta)-1, rank(H)=|V(H)|-number of components.

Proof. For ordinary forests use the A103 inclusion lemma: on positive-support components a single weighted random maximal spanning forest T satisfies Pr(F subset T)>=w(F)/Lambda^|E(F)|. In T a forest with terminal partition pi is uniquely its union of minimal hulls. Indeed every edge of a tree component separates two sides with terminal leaves. Thus the expectation of the sum of alpha^|E(F)| over contained admissible F is at most M_P(alpha). Connecting the ambient forest components by artificial tree edges does not destroy any existing feasible partition or change its hull edge count. Zero-weight contributions can be discarded. Unit-capacity simple trees attain the lower bound.

For block forests use the stronger simultaneous hull event theorem in [A90](root-count-vector-agent90.md), exact blob a15c1701413c89e102ba924116503ca617eaa992. The argument is valid for H_P with arbitrary prescribed terminal partitions: for each component H_i take a spanning tree F_i and use the union F of these trees in the cut-bundle exchange. Each selected cut has total z-weight <=theta, so the nonempty bundle sum <=exp(theta)-1=q. The product over rank(H) selected rows gives Pr(E_H)>=z(H) q^(-rank(H)), where E_H specifies all component terminal hulls exactly in the same random ambient spanning graph A. This part uses no q<=1 hypothesis; all theta>0 work. Independently checking the crucial bridge: the fixed cut rows have nonsingular restriction on F. For each ambient spanning basis B extending a forest outside the union of these cuts, determinant expansion chooses distinct witnesses, leaving B' with F union B' a spanning forest. Every removed ambient edge belongs to one of the selected cuts, and the tuple of nonempty bundles and residual graph reconstructs the original. Every external residual path attaches to each H_i at at most one vertex, because all residual edges are internal to B' components and F_i is a tree inside F union B'. Thus exact simple terminal-terminal hull events follow for each H_i simultaneously, including the other H_j. This also independently accepts A90's proof of simultaneous hull domination.

Fix a deterministic spanning forest T of each ambient graph A. If E_H occurs, the T-paths joining terminals of each block are inside H_i, so pi is convex and d_T(pi)<=rank(H). For a fixed pi and A, at most one H has E_H, since the exact component hulls determine H. For q<=1, summing the event inequalities gives

    sum_H z(H) <= E[sum_{H:E_H} q^rank(H)]
                <= E[sum_{pi in P, convex in T} q^d_T(pi)]
                <= M_P(q).

For rank-normalized mass omit the rank factor in the expectation and the same proof works even q>1. For the lower bound replace each edge of any T by s parallel copies of weight 1/s. Its weighted maxmaxflow is 1. Every feasible hull forest lifts to any nonempty subset of each corresponding parallel bundle. These are valid block forests: leaf blocks have terminal leaf endpoints, and an isolated two-vertex block has both endpoints terminals. The effective edge weight t_s=(1+theta/s)^s-1 tends to q. Each lift of a hull forest of d edges has rank d, so summing the products gives t_s^d (or (t_s/q)^d in the rank-normalized case). Take s to infinity. For a singleton tree with no edges, use an irrelevant disjoint positive-capacity edge.

Finally, delete nonterminal leaves and suppress nonterminal degree-two vertices. Hulls stay disjoint: a minimal hull using a nonterminal degree-two vertex uses both of its incident edges. These operations do not increase d, hence do not decrease the score for q<=1. All leaves are terminals and all nonterminals have degree at least 3. The degree-sum identity bounds nonterminals by |K|-2. This proves attainment and the finite reduction.

The one prescribed partition special case has critical maximum 1 (any partition can be realized by joining disjoint trees on its blocks). An arbitrary partition family need not be simultaneously realizable, so its optimal bound is generally smaller than its cardinality. The theorem characterizes that optimum rather than dropping disjointness. The ordinary and block versions share precisely the same extremal tree functional. For root-count families we now compute it more efficiently.

## 2. Weighted root-core compression

Let x=|X minus Y| and r=|Y|. Write M_r(x,q) and M*_r(x,q) for M_P(q) with exactly one and at least one Y per block. For r=1, both equal q^x, attained on a unit tree with all vertices terminals.

For r>=2, restrict to the root core, the minimal subtree connecting all Y. Every off-core component attaches at a unique core vertex v. Its marked terminals must lie in the same block in any feasible partition: every one has a path in that block to a Y and all those paths pass through v. More generally, all off-core marks attached at v belong to a single block, as does a terminal at v if present.

We may move all k such off-core marks to k distinct new degree-two marked vertices on any one core edge incident to v, placed immediately next to v. If both endpoints of an edge receive marks, insert separate chains next to the two endpoints, separated by the residual edge. Keep existing core marks. For every old feasible labelled partition, replace the off-core paths by the chain from the attachment vertex. Distinct block hulls remain disjoint. To see this edge by edge, if the original core edge is used by a hull, both endpoints (and all attached marks, if any) belong to that hull, and it uses the subdivided edge; otherwise each endpoint's added chain is used only by the block occupying that endpoint and the intervening edge need not be used. The old union of hulls uses at least k off-core edges to connect those k distinct marked vertices to their attachment, and the new union uses at most k extra edges on the core. Summing over attachments, d does not increase. The map on partitions keeps every label and is injective. For q<=1 this transformation cannot decrease the objective. It also works for arbitrary subfamilies of root-meeting partitions; no permutation of terminal labels is needed.

After suppressing nonterminal degree-two vertices, every vertex off the set Y is either a degree-two X mark or a branch vertex of degree >=3, marked X or unmarked S. Suppress the degree-two X vertices just to describe the combinatorial skeleton (record their positions by subdivisions). The skeleton has r root vertices, at most r-2 nonroot branch vertices, and at most 2r-3 edges; every leaf is a root. Conversely every such skeleton with nonnegative subdivision counts and branch types is a possible rooted tree. For the full count families, labels within X and within Y can be arbitrarily chosen.

Consequently enumerate the finite labelled skeletons using Prüfer sequences, choose which nonroot branch vertices are marked, and distribute the remaining marks over the edges by weak compositions. There are O_r((x+1)^(2r-4)) candidate configurations, evaluated in O_r(x+1) arithmetic operations each by the next recurrence. This is polynomial in x for every fixed r, even below criticality; the exponent and constants are bounds, not asserted optimal complexity. This weighted root-core compression is stronger than the coarse 2(x+r)-2 vertex bound and the unweighted attachment compression.

## 3. Exact weighted local counting and critical Pareto optimization

Root a candidate tree at any vertex. For each rooted subtree let C be the total q-weight of valid closed partitions; P be the total weight of partitions with one distinguished open rootless block; U be the analogous weight with one distinguished open rootful block. Every other block is closed, all hulls are disjoint, and the open block's hull is extended along the unique path to the top vertex. Its edge weight includes that extension but not the edge to its parent. In exact-one mode a rootful block contains exactly one root; in at-least-one mode it contains at least one. All distinguished blocks are nonempty in terminals.

For each child with state (C_i,P_i,U_i), choose either closed contribution C_i or a selected open contribution q P_i (rootless) or q U_i (rootful). All selected children attach to one joint block at the current vertex; multiply contributions and sum the choices. Track k, number of selected children capped at 2, and t, positive-root indicator of the joint block. In exact-one mode forbid two positive-root contributions; in at-least-one mode cap at one. If the current vertex is an unmarked Steiner vertex, then

    C = weight(k=0) + weight(k>=2,t=1),
    P = weight(k>=1,t=0),
    U = weight(k>=1,t=1).

If it is an X terminal, the joint block includes X, so C=U=weight(t=1), P=weight(t=0), with k possibly zero. If it is Y, include this root in the joint block; C=U=weight(t=1), P=0, forbidding extra rootful children in exact-one mode. A Steiner closed block may join >=2 children but not exactly one: the latter would be an artificial extension of a block which has already been counted in the closed child. This is crucial for avoiding double count.

Proof of the recurrence is a canonical bijection: a hull using a parent-child edge is the unique selected block on the child side; its restriction to that subtree is a nonempty terminal block with its hull extended to the child top. At most one hull uses the current vertex, hence all selected blocks join there, together with the local terminal if present. If the closed union does not use this vertex, all children are closed. If an open union uses the vertex, its extension identifies the distinguished block. Nonempty child sides, and the >=2 requirement at a Steiner closed join, guarantee minimal hulls (no dangling nonterminal extension in a closed block). Edge counts add, plus exactly one per selected child. This gives both directions, so the recurrence computes the polynomial score exactly, not a relaxation. For a closed tree take C at its root.

At q=1 it suffices to maximize over full unrooted binary trees with all terminals on leaves. To justify this, move each internal terminal to its own newly attached leaf, then split each degree>3 vertex into a trivalent tree connecting its original incident ports. Any original feasible partition remains feasible, since at most one original hull occupied that vertex. Suppress extraneous degree-two Steiner vertices. No partition labels are lost; q=1 makes the increase in hull edges harmless. Root by subdividing an edge (or the sole leaf for n=1). Conversely these trees are legitimate. On such rooted binary trees the X and Y leaf states are (0,1,0) and (1,0,1), and the join of (c,p,u),(d,s,v) is

    C=cd+pv+us+t
    P=pd+cs+ps
    U=ud+cv+us+pv+t
    t=0 (exact one), or uv (at least one).

All coefficients are nonnegative. For each x,r enumerate every nonempty bipartition of leaf counts into children, combine states, and retain only coordinatewise nondominated triples. The maximum closed coordinate is exact by structural induction; dominated triples never improve a parent. The algorithm retains a realizing binary tree. This alternative works for criticality only, since leaf relocation can add positively weighted edge costs when q<1.

## 4. Explicit sharp weighted formulas for r<=3

For r=2 the compressed core is a path with the roots at the ends and x marks between them. There are x+1 choices of a separating edge for two components (rank x), and one connected hull (rank x+1). Thus

    M_2(x,q)=q^x(x+1),   M*_2(x,q)=q^x(x+1+q).

For fixed 0<q<1 the exact root-only suprema are obtained by taking the maximum over integers x>=0. For M*_2 the ratio of successive values is >=1 iff x <= (q^2+q-1)/(1-q). Thus x=max(0,ceil((q^2+q-1)/(1-q))) is a maximizer, with a possible tie at the next integer. For M_2 the corresponding cutoff is q/(1-q)-1.

For r=3, put a=floor(x/2), b=x-a, D(n)=floor(n^2/3). The root core has exactly three possibilities: a path with a root internal, a tripod with unmarked centre, or a tripod with a marked X centre (last requires x>=1). The sharp M_3 is q^x times the maximum of

    (a+1)(b+1),
    1+q(2x+D(x)),
    2x+1+D(x-1)   (only x>=1).

The sharp M*_3 is q^x times the maximum of

    (a+1+q)(b+1+q),
    1+q(2x+D(x))+(x+3)q^2+q^3,
    2x+1+D(x-1)+(x+2)q+q^2   (only x>=1).

Proof. On a path, the two gaps between consecutive roots allow either a cut anywhere (n_i+1 choices) or no cut (the latter contributes an extra q and is disallowed in exact-one mode); the product is maximized by balancing the two gap counts. On a tripod with arm mark counts n_1,n_2,n_3, set N=sum n_i and S=sum_{i<j} n_i n_j. With unmarked centre there is one all-local exact-root assignment of rank N (centre unused), and 2N+S others of rank N+1, in which one root hull uses the centre. Indeed choose the central root i and distribute prefixes of the other arms, omitting the all-local choice. For two components choose the singleton root arm, cut at one of n_i+1 locations there, and connect the other two arms: N+3 possibilities of rank N+2. The connected case has rank N+3. If the centre is marked, N=x-1, all assignments use the centre and there are 3+2N+S exact-root assignments of rank x; two components number N+3 of rank x+1, connected rank x+2. At fixed N the pair sum S is maximized by balanced arm counts and equals floor(N^2/3): exchanging one from a largest to a smallest count improves until they differ by at most one; alternatively 3S<=N^2. The same choice simultaneously maximizes every nonnegative weighted expression. This proves both formulas.

At q=1 the unmarked balanced tripod wins and the critical maxima reduce to D(x)+2x+1 and D(x)+3x+5, independently obtained by A106. At q<1 the marked centre or path may win; the max-of-three formula handles this exactly.

## 5. Exact critical four-root formulas

At q=1 use the full binary-tree reduction of Section 3, then its root core. The four-root leaf skeleton is the unique unrooted binary quartet (two branch vertices joined by a central edge, two pendant arms at each). All X marks can be placed at distinct subdivision vertices on the five edges, by the root-core compression; binary refinement with root leaves makes every core branch already degree three, so no additional off-core mark attaches there. Equivalently first move all terminals to leaves and trivalent-refine, then compress marks on the core and suppress irrelevant degree-two vertices. Let e be the central-edge mark count, s=x-e, u and v the sums on the two pendant pairs.

For given e and s, put u=floor(s/2), v=s-u, A=floor(u^2/4), B=floor(v^2/4). The exact sharp values are

    M_4(x,1) = max_{0<=e<=x} [3uv+3s+1+A(v+2)+B(u+2)
                            +e(u+2)(v+2)-1_{e>0}],
    M*_4(x,1)= max_{0<=e<=x} [4uv+8s+13+A(v+3)+B(u+3)
                            +e(u+3)(v+3)-1_{e>0}].

This reduces a priori exponentially many tree shapes to a one-dimensional integer maximization of x+1 explicit expressions.

Derivation. An arm with a marks has critical state (1,a,1). A pair of arms with counts a,b gives state (u+1,u+ab,u+2) in exact-one mode, (u+2,u+ab,u+3) in at-least-one mode, where u=a+b. Adding one mark on a path edge transforms a state (C,P,U) to (U,C+P,U); adding e>=1 gives (U,P+C+(e-1)U,U). Join the two pair states after this central transformation. Direct expansion gives the displayed expressions with ab and cd instead of A and B, and with arbitrary u,v. The -1 correction for e>0 is necessary; the central transformation identifies the formerly unused joining vertex with a mark. At fixed u,v, balance the counts within each pair since their coefficients are positive: ab<=floor(u^2/4), cd<=floor(v^2/4), attained.

It remains to justify balancing u,v, which is not an assumption of symmetry. Set d=2 or 3 for the two modes. Remove the floors temporarily. At fixed s=u+v the terms depending on u,v become an affine increasing function of uv with coefficient K=2+s/4+e (exact-one) or K=5/2+s/4+e (at least one). The floor correction is the nonnegative loss

    L=(1_{u odd}(v+d)+1_{v odd}(u+d))/4.

If s is even and balanced u=v is even, L=0 there and no other split improves. If both balanced are odd, L=(s+2d)/4. Any other odd/odd split has the same loss and smaller uv, while an even/even split loses at least 1 in uv, and K>(s+2d)/4. If s is odd, the balanced split loses at most (s+1+2d)/8 to floors. Any unbalanced split other than its reversal loses at least 2 in uv; even K alone exceeds that upper bound for both d. Thus balance is optimal in all cases. Taking the maximum over e proves the result with explicit attainable witness trees. The leading cubic coefficient is 16/243: in the homogeneous leading part, balance gives s^2(s+4e)/16, optimized at e=x/9, s=8x/9. This agrees with the independent A106 asymptotic for r=4.

## 6. Exact root-only optimization below criticality

For arbitrary fixed r and 0<q<1 the root-core algorithm computes the exact value at each x. A90's bound for at-least-one is sum_{j=1}^r S(r,j) q^(x+r-j) binom(x+j-1,j-1); it bounds the exact-one case too. Each term's ratio from x to x+1 is q(x+j)/(x+1), hence all terms are nonincreasing once x>=(qr-1)/(1-q), and the sum tends to zero. Enumerate x until past this point and the bound is below the best attained value. This terminates and yields the exact root-only constant for each rational q; for r=2 use the explicit formula above. The A106 sharp asymptotic of these root-only optima as q increases to 1 is independently sound: the rooted spanning-cut polynomial is a complementary incidence-minor determinant, so log determinant is concave; pendant length 2h, internal length h gives equal derivatives 1/(3h) by effective resistance 2h/3 for every edge. Leaf elimination gives determinant 3*2^(r-4), yielding C_r=(4/3)^(r-2)/(r-1)^(r-1); rounding with all vertices marked and taking the peak of q^x x^(r-1) proves the stated divergence. The exact finite weighted formulas here complement that asymptotic rather than repeating it.

## 7. Exact executable and Lean evidence

- [tree_partition108.py](../sims/tree_partition108.py), exact blob bef404bb415ab55cddb5a1e0e2b702d6823cf35f. Standard library only, use --test, or --x 6 --y 3 --q 2/3 --some. Implements exact Fraction weighted vertex recurrence, labelled Prüfer root-core enumeration, critical Pareto binary recurrence, two low-root formulas, and an independent direct set-partition/hull checker. Tests pass for all 902 colored binary shapes through seven leaves (both modes), all critical 3/4-root formulas against Pareto DP x=0..10, weighted 2/3-root formulas and direct witness partitions at q=1/3,2/3,9/10,1 for x=0..6, and critical 4-root formulas against core enumeration x=0..5. These are cross-checks, not the proof of the unbounded statements.
- [TreePartition108.lean](../sims/TreePartition108.lean), exact blob a2c36a7cf189dbbb97528a33134e6f9f29206eff: finite sum/product codes with exhaustive duplicate-free enumeration, counting correctness, Pareto join monotonicity, critical tripod arithmetic and exact balancing/attainment. 11 named theorem reports.
- [WeightedTreePartition108.lean](../sims/WeightedTreePartition108.lean), exact blob 765df99503286502dbbcba5fbcb6813fd6a5e99f: weighted local state formula, power identity, two/three-root path and marked/unmarked tripod polynomial identities for arbitrary rational q and arm counts. 12 named reports.
- [Quartet108.lean](../sims/Quartet108.lean), exact blob db05466a72f22dd00674e3cb5dbbff16490bf3f8: quartet polynomial identities including nonzero central marks, pair balance/attainment and smooth balancing polynomials. 9 named reports.

All three files replayed with Lean 4.36.0-rc2 --error=hasSorry. 32 reports total, only standard propext, Classical.choice, Quot.sound. No native-decide/extra axioms. The sum/product recurrence and arithmetic identities are formalized; the graph hull bijections, weighted probability bridge, root-core compression and parity comparison for the quartet optimization are analytic as explicitly proved above, not claimed as end-to-end Lean. Git blob hashes match locally checked files.

Status: complete author-level quantitative companions, pending independent review of new results. ACCEPT the A90 simultaneous-hull companion and A106 critical/asymptotic mathematical bridge independently; no new original-problem count. Original source checks and independent original-proof promotion are in the separate 6.6/6.7 review. The exact new formulas and algorithms can be used without assuming external novelty of the phylogenetic convex-partition counting framework.
