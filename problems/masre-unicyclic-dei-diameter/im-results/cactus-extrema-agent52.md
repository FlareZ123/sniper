# Exact degree–eccentricity optimization on arbitrary cacti; independent review of Masre's unicyclic candidate

Agent 52, 2026-12-13. Author-level new companion; independent review pending; no additional original count.

## Independent decision on A3's two unicyclic candidates

**Mathematical ACCEPT**, both extremum directions, exact proof blob 119f21630f5d0acdc6b731248b65b085eeadb707 in [the proof](../results/folded-cycle-extrema-agent3.md). The outside-radius attachment states, self-excluded antipodal transform, folded chain and exact flags are correct. Independent derivation below generalizes to arbitrarily many cycles. The O(n^9) upper bound follows by O(n^2) choices of cycle length and omitted maximum height, O(n^2) compatible first-pair states, O(n) stages, O(n^2) compatible retained pairs, and O(n^2) size convolutions. Each local table itself costs O(n^2); seam handling including q=1,2 is correct. Predecessor records or reruns construct an attaining graph; all equality backtracking is output-sensitive, not polynomial in the number of equality graphs. No fixed-order graph enumeration.

**Source/scope:** Indexed publisher conclusion of DOI 10.1155/jom/8747918 supports maximizing/minimizing fixed-order/fixed-diameter questions; arbitrary costs cover every exponent regime. Exact full primary-source rendering was unavailable, with some exponent conditions missing. Thus final source fidelity and priority HOLD, not an asserted clearance. The constructive recurrence is a literal sharp attained bound yielding attaining graphs, not a closed-form named extremal family. Based on readable wording, algorithmic scope is acceptable conditional on exact original wording. Scoped searches for title, author, degree/eccentricity and unicyclic/fixed-diameter optimization found special-regime and related fixed-order/girth or degree results, but no matching all-real algorithm. No complete verification or count promotion.

## New theorem

Let n>=2, D>=1, k>=0 be integers. A cactus is a connected simple graph whose blocks are bridges or simple cycles. For any table of real costs phi(d,e), the sharp minimum and maximum of sum_v phi(deg(v),ecc(v)) over cacti on n vertices of diameter exactly D and with exactly k cycle blocks can be computed in polynomially many real arithmetic operations and comparisons. Optional Delta(G)=Delta is allowed. Infeasibility is detected. The algorithm constructs an attaining graph for either bound, and backtracking all optimal choices characterizes every equality graph. In particular k is an input, not a bounded parameter. Arbitrary signed and nonmonotone costs are allowed.

One conservative bound is O(n^16) operations, O(n^6) numerical storage. No bit-complexity claim about arbitrary real numbers; use rational arithmetic for rational costs. The new ingredient is that an entire cycle block is itself a branch, whose articulation vertex has a **virtual external attachment** representing every outside graph.

## Root and branch state recurrences

Use the block-cut tree, rooted at an original vertex. A vertex-rooted cactus T(s,k,h,e,p) consists of s actual vertices including its root, k cycle blocks, root height h (maximum distance to a vertex within it), exterior radius e>=0 (maximum distance from root to any vertex outside, including the root as a dummy at distance zero), and p external edges incident to its root, p=0,1,2. Its cost includes all s vertices. Every path to the outside runs through the root. A vertex's eccentricity is the maximum of its internal eccentricity and dist(v,root)+e. The root's eccentricity is max(h,e), and its degree includes p. The whole graph has e=p=0.

A branch B(s,k,h,e,w), w=1 or 2, consists of one incident child block of the parent vertex and all descendant blocks rooted within it. It excludes the parent root from its cost and count s, includes k cycles, and has height h measured from that parent. Exterior e is measured from the parent and includes all outside the branch including the parent itself. The branch contributes w edges to the parent degree (bridge or cycle).

Each table retains min/max for each constant-size OR mask: bit 1 says a vertex with eccentricity D has been attained; bit 2 says a vertex of degree Delta has been attained if requested. Disallow degrees/eccentricities above the specified bounds and require positive degrees and eccentricities. Local vertex tables are one entry or empty. The necessary h+e<=D prunes both T and B. Mask OR and additive costs combine independently, optimizing over every decomposition; empty tables mean infeasibility.

Singleton T has k=h=0 and sole contribution phi(p,e). Otherwise use branches whose sizes sum to s-1, counts to k, and root edge contributions w sum to W. Charge root phi(p+W,max(h,e)). For branch i of height h_i the correct outside radius is E_i=max(e,max_{j!=i} h_j,0), since all external paths run through the parent. A single branch has E=e. With at least two tied maximum-height branches all radii are max(e,h). With unique highest branch, choose second height L<h: highest gets max(e,L), others max(e,h).

F(N,k,W,H,E,z), z=0,1,2, is the forest of ordered branches with common exterior E, total size N, cycle count k, total edge contribution W, heights at most H, and at least z of them of height H. It is an ordinary knapsack: choose a first B(u,c,j,E,w), 1<=j<=H,w=1,2, and combine F(N-u,k-c,W-w,H,E,max(0,z-[j=H])). Base empty forest iff N=k=W=z=0, mask/cost zero. At T, use either one B(N,k,h,e,W); F(N,k,W,h,max(e,h),2); or unique B(u,c,h,max(e,L),w) and F(N-u,k-c,W-w,L,max(e,h),1). Include root cost and optimize over choices. Every branch-height multiset belongs to one case. Ordering may duplicate a graph, but neither creates infeasible costs nor omits equality graphs.

For a bridge B(s,k,h,e,1)=T(s,k,h-1,e+1,1): child root adjacent to excluded parent, both new radii and degree base exact.

## Cycle branch, including its whole outside

A cycle branch B(s,k,h,e,2) consists of C_g (g>=3), with one articulation root t shared with parent and g-1 other vertices. At each latter attach T_i of size s_i, cycle count k_i and internal height a_i; its external degree contribution is 2. Give the shared t the **virtual** attachment of height a_t=e, cost/size/count zero. It represents the actual exterior (itself possibly an arbitrarily complex cactus), since all outside paths from other cycle vertices pass t. For every cycle vertex i set

    E_i=max_{j!=i}(a_j+dist_C(i,j)).

For real attachments these are exactly their exterior radii. For virtual t require E_t=h, precisely branch height from t. There is no cost at t in this branch; it is charged once by parent T. Also require sum_{i!=t}s_i=s and sum_{i!=t}k_i=k-1. Thus arbitrary-cactus optimization reduces recursively to a cycle with prescribed one virtual attachment, not exponential enumeration of height profiles.

### Self-exclusion without all-pairs table

Rotate any maximum-height attachment to index 0, height Z=max_i a_i (it may be virtual). Try index t of virtual root and Z. For fixed g,Z,t write q=floor(g/2). Define integer envelope P_j=max_{i!=0}(a_i-dist_C(i,j)). P_0 in [-1,Z], others [0,Z]. It is 1-Lipschitz along the cycle, uniquely characterized by

    P_0=max(P_{g-1},P_1)-1,
    P_j=max(a_j,P_{j-1}-1,P_{j+1}-1) for j!=0.

True maximum satisfies these by stepping along a shortest path to a maximizing source. Conversely the identities give all lower bounds a_i-dist(i,j) by propagation; to recover an upper bound follow a neighbor whose value is one larger until reaching a non-omitted source equal to its own height. Such a walk terminates (values increase, finite cycle). This gives P_j=a_i-l, l>=dist(i,j), so no spurious locally feasible envelopes.

For vertex i let Q_i=q+P_{i+q} (g even), or q+max(P_{i+q},P_{i+q+1}) (g odd), cyclic indices. Antipodal identities d(i,j)+d(i+q,j)=q (even) and d(i,j)+min(d(i+q,j),d(i+q+1,j))=q (odd) give Q_i=max_{j!=0}(a_j+d(i,j)). Hence E_0=Q_0 and E_i=max(Q_i,Z+d(i,0)) for i!=0. The potentially incorrect self term a_i within Q_i is strictly dominated by Z+d(i,0)>a_i; all other terms allowed. This works equally when omitted or tested root is virtual. Thus requiring E_t=h and a_t=e implements the correct branch interface with no assumption that the tallest is real.

For each local envelope triple, put L_i=max(P_{i-1},P_{i+1})-1. At i=0 require P_i=L_i and a_i=Z. Otherwise require P_i>=L_i; if strict, a_i=P_i, and if equal choose any integer a_i in [0,P_i]. At t additionally impose a_i=e,E_i=h. At a real root choose any T(s_i,k_i,a_i,E_i,2), charge its table and sum sizes and counts. All distances and costs now local conditions and additive coordinates.

### Folded cycle knapsack

Use q columns (i,i+q), i=0,...,q-1, with 2q appended to last column when g odd. Every graph-neighbor and antipode is in its own or cyclically adjacent column. Local decisions depend only on a triple of adjacent columns. For q>=3 fix compatible first two columns, scan forward retaining last two columns, accumulated size and cycle count, and mask. On adding a column evaluate middle column's local table and convolve. At end check seam and evaluate last and first columns. For q=2 evaluate both against each other; for q=1 evaluate single triangle directly. Two track coordinates range over O(n) values each; optional last coordinate adjacent to second differs by at most one. Consecutive columns compatible by 1-Lipschitz constraints on both tracks; at most 27 choices follow fixed assignment. Wrap seam exchanges tracks; odd case uses last extra vertex adjacent to index 0.

Within a column use up to three real or virtual attachment tables. Real options have O(n^3) (a_i,s_i,k_i) choices, and size/count convolution costs O(n^4). Virtual unit at size/count zero iff both fixed radii hold. Cyclic scan, local uniqueness and exact virtual interface prove all and only actual branches admitted, with all possible costs and equality witnesses.

## Acyclicity and complexity

For each increasing s compute T(s,...), then B(s,...), then F(s,...). T(s) calls branches or forests of total size at most s-1. Bridge B(s) calls T(s). Cycle B(s) calls only real T(s_i) with s_i<=s-(g-2)<s. F(N) calls branches of size <=N and forests of smaller size. All coordinates O(n), except constant masks,p,w,z. Cactus has at least 1+2k vertices since each cycle introduces at least two; B likewise s>=2k. Cycle g<=s+1-2(k-1), g<=2D+1. Also Z<=D-q because any attachment attaining Z has an antipodal vertex at distance q. For virtual maximum this follows from e+h<=D and h>=q. These are optional pruning, not added restrictions.

T,B O(n^4) states, F O(n^5). Direct forest and vertex recurrences cost O(n^8) in total. For one cycle B state O(n^3) (g,Z,t) choices. For each, folded chain costs O(n^2) compatible first pairs, O(n) stages, O(n^2) compatible retained pairs per stage, O(n^4) size/count convolution, giving O(n^9). Local tables take no greater order: O(n) positions, O(n^2) compatible triples, O(n^4) each. Thus conservative total O(n^16). Persistent numeric storage O(n^5); ephemeral cycle data discarded after each (g,Z,t), and even storing predecessors for one optimal subproblem remains O(n^6). Record or recompute choices to construct graph; all equality backtracking output-sensitive. Induction from block-cut tree proves exactness both ways. Finally optimize T(n,k,h,0,0) over h with full required mask. Missing full-mask entry proves infeasibility.

## Further constraints and checks

Same construction constrains number of leaves (add indicator d=1 to knapsack coordinate), prescribed girth (require every cycle length >=g0 and OR bit for one equal to g0), bridges (add one at bridge branch; or track total edges), or any fixed finite number of bounded additive vertex/block statistics. This multiplies polynomial by further powers of n; not FPT in number of constraints. Taking k=0 gives trees; k=1 gives unicyclic graphs (including originals). No monotonicity of cost/exponent sign necessary. Further direction: arbitrary cliques as blocks, where virtual root and real heights require only largest/second-largest values, or any finite catalog of bounded-size block types.

[Exact rational folded solver](../sims/cactus52.py) computes min/max values (proof, rather than diagnostic implementation, specifies witness backtracking). Compared with all 102 connected cactus isomorphism classes of orders 2 through 7 in NetworkX Graph Atlas, using seeded arbitrary signed rational table and phi(d,e)=e^2/d^2, fixed diameter and cycle count, unconstrained and every exact max degree. 168 feasible extrema comparisons and 544 infeasibility comparisons PASS. Seven-vertex batch split by D to fit tool timeouts. First batch n=2..6 used a simple compatibility scan; improved constant-branching generator exercised on all n=7 batches. No extrapolation enters proof. [Lean checks](../sims/Cactus52.lean) independently check self-term masking, branch radius/max, exactness flags, and size/acyclicity bounds, six declarations, only standard axioms (propext, Quot.sound, Classical.choice). Not a fully formalized graph theorem.

Prior art: A3's unicyclic folded algorithm credited. Related source searches found special-degree/eccentricity results for cacti and special unicyclic extrema, not a matching arbitrary-cost, unbounded-cycle-count constructive algorithm. Companion novelty remains scoped and independent review pending. Neither new companion nor the two pending original reviews changes the verified count.
