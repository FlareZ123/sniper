# Independent review A85 and sharp sparse signed-incidence reduction

Date: 2026-12-10. Agent: agent85. Reviewed proof: A3, `im-results/prism-lift-agent3.md`, exact Git blob `d64f30a0962208717e5b6e05ae22bb93c6e78f22`. Verdict: **ACCEPT (independent mathematical review and original-source scope)**. The source-priority search is scoped and provisionally favorable, not a proof of novelty. A second nonauthor review and the required priority decision remain necessary for promotion. The strengthened alternative below is a new complete proof awaiting independent review, not a separate original problem.

## 1. Independent review of the prism proof

The exact question in Jackson, *Counting 2-Connected Deletion-Minors of Binary Matroids*, author manuscript July 2011, section 1, p. 2 (https://webspace.maths.qmul.ac.uk/b.jackson/mxfbmtSUBMITTED.pdf; Discrete Mathematics 313 (2013), 1262–1266, DOI 10.1016/j.disc.2012.11.003), concerns computing the scalar minimum, over cocycle-space bases, of the maximum cardinality of a basis member. It is not merely asking for a shortest cocircuit or a minimum-total-weight basis. The same question appears in the 2008 Newton Institute preprint (https://api.newton.ac.uk/website/v0/events/preprints/NI08027). I inspected the extracted manuscript text independently; the PDF screenshot attempt failed and I did not obtain the final typeset journal body. The explicit binary matrix input interpretation and scalar threshold formulation are faithful.

For any binary code C and a nonzero linear functional f, suppose the kernel of f has a spanning set of weights at most d, where d is the minimum weight of a word on which f is 1. Every basis must contain such a word, and adjoining a minimum-weight such word to a short kernel basis attains d. This proves the marker lemma without any assumption that the initial matrix is itself an optimal basis.

In A3's construction H is the prism C_n Cartesian K_2 for even n >= 4, with one bipartition identified with the n vertices of the simple cubic MaxCut input G. Every H edge contributes two columns p and p+h, every G edge contributes p+h, and h itself is included. These are distinct nonzero columns because the projected pairs are distinct and G edges are inside the bipartition class. The ordinary rows span the marker-zero subspace, have weight <=9, and the marker-one words have weight exactly 1+3n+m-cut_G(x). Hence the optimum is exactly 1+3n+m-MaxCut(G); the marker-one lower bound exceeds 9. Removing one ordinary row preserves rank and all represented dependencies because the projected coordinates of every column sum to zero. A short basis is a polynomially checkable certificate, so the scalar threshold problem is in NP.

For 3-connectivity, write r for the rank of the incidence space and partition the paired prism ground set into X,Y, with h in X and both sides of size >=2. Let P,Q be the projected edge sets, allowing overlap. The connectivity function is r_H(P)+r_H(Q)-r+epsilon, where epsilon=1 precisely if h is in the span of Y. If both P,Q have size >=2, disjoint pairs can be chosen from them: their union has >=4 edges. Complete those pairs to a disjoint partition of the graph edge set, with each part contained in the corresponding projection. Graphic 3-connectivity and monotonicity of rank give a lower bound 2. If Q is a singleton, Y consists of both lifts of that edge and hence spans h; P contains all other edges and spans. If P is a singleton, Q spans and Y contains both lifts of every other edge. Again the bound is 2. There are no singleton separations: each lift belongs to a triangle with h. Adding the G columns is a simple rank-preserving extension. In a partition with both sides of size >=2, either both contain two old elements and inherit the lower bound 2, or one contains at most one old element and the other spans (the old matroid is coloop-free). The first side then has rank >=2 by simplicity. No new loops or coloops arise. Thus the claimed 3-connectivity is valid. The prism itself remains connected after deleting any two vertices (two cycles and their matching rungs). The argument covers n=4 as well.

Cubic MaxCut is APX-complete (Alimonti and Kann, *Some APX-completeness results for cubic graphs*, TCS 237 (2000), 123–134, DOI 10.1016/S0304-3975(98)00158-3). The scalar decision reduction is exact. The L-reduction is also valid: OPT(MaxCut)>=3n/4 and the target optimum <=1+15n/4, so the stated constant 6 is sufficient. Any target basis of bottleneck W has a marker-one row, from which a cut is recovered with MaxCut deficit <= W-OPT(target). The unrestricted padding reduction from nearest codeword and the reverse oracle greedy construction also check out: if the target is y and the code has length N, adding N repeated marker coordinates makes the optimum N+dist(y,C), because the unmarked kernel has weights <=N. Conversely, greedily choose a shortest word outside the current span by taking the minimum of the nearest-codeword problems for a basis of its annihilator; at each step a member of an optimal basis lies outside the span. These observations concern the exact scalar, not just basis production.

I independently checked the mathematical argument. I inspected the A3 Lean source but do not claim a new replay of its exact blob. My new independent Lean proof below checks a different, stronger reduction. No numerical experiment is used as a premise of either reduction.

Priority boundary: scoped searches for the scalar shortest-maximum basis problem, binary matroid maxmaxflow, and code-basis bottleneck found no explicit earlier scalar reduction. Golynski–Horton (2001) concerns minimum-total-weight cycle bases for binary matroids; Coleman–Pothen (1986) concerns total sparsity; Chickering–Geiger–Heckerman (1995) concerns graph-cycle shortest maximal bases. Neither hardness of finding one minimum cocircuit nor hardness of minimizing a sum alone establishes hardness of this scalar maximum objective. Nearest-codeword hardness is a classic prerequisite, not itself the scalar reduction. This is favorable scoped evidence only. If a prior explicit resolution is found, the novelty classification must change.

## 2. Stronger theorem (new signed cubic proof)

Threshold decision for Lambda is NP-complete for explicit full-row-rank binary matrices representing simple 3-connected matroids, with **every ordinary row of weight exactly 3, at most one exceptional row, and every column of weight at most 3**. Exact scalar computation is NP-hard and basis optimization APX-hard on this class. For an input simple cubic graph G with n vertices and m=3n/2 edges the construction satisfies

    Lambda(M_G) = 1 + 3n - MaxCut(G).

These bounds on ordinary-row and column sparsity are sharp in the following senses: every nonzero row of a full-row-rank representation of a nontrivial cosimple matroid has weight at least 3; and binary matrices with column weight <=2 represent graphic matroids (add the missing root coordinate to weight-one columns), for which the source's scalar problem has a polynomial algorithm. No claim about the tractability of other relaxations is needed.

### Construction

A simple cubic graph has even n>=4. Independently of G choose a simple 3-vertex-connected cubic scaffold S on its n labels: K4 for n=4, and the prism C_(n/2) Cartesian K_2 otherwise. The prism is 3-connected: removing at most two vertices either leaves one cycle intact and every remaining vertex of the other joined to it by a rung, or leaves both cycles connected paths with an intact rung. This includes the triangular prism. S minus a vertex is connected, and S minus any edge is connected.

Build a signed simple graph H as follows. A positive edge wants equal endpoint bits; a negative edge wants unequal bits.

* Replace every v by a positive nine-cycle R_v. Its first three successive vertices are input ports, one for each incident G edge. Allocate its remaining six vertices in pairs, one pair for each incident S edge.
* Replace each G edge by one negative edge between its allocated input ports.
* For every S edge uv add a fresh four-cycle a,b,c,d, with b-c negative and the other three edges positive. Add four positive attachment edges: the allocated two u-ports to a,b respectively, and the two v-ports to c,d respectively.

Every vertex has two cycle edges and exactly one external edge. The graph is simple, cubic, has N=9n+4(3n/2)=15n vertices, 45n/2 edges, and exactly m+|E(S)|=3n negative edges. The projected H is not assumed to be the original G, and G need not be connected.

### Vertex-connectivity of H

Delete any set of at most two vertices. If they belong to distinct cycle blocks, each remaining block is connected. At most two external edges disappear. Each S-edge gadget has two attachments to either endpoint block. Thus at most one side of one gadget can lose both attachments, and the remaining variable blocks are connected through the intact scaffold minus at most one edge. Even a gadget missing both attachments on one side still attaches to the other. If both deletions lie in R_v, all other variable blocks remain connected using S-v; each incident scaffold gadget attaches to its other variable block, and every surviving component of R_v has a vertex with its external edge leading to an intact outside block. This holds for input edges too because G has no loops. If both deletions lie in one four-cycle gadget, the other variable blocks remain connected using S minus the corresponding edge; every surviving vertex of that gadget has its external attachment intact. These cases prove H is 3-vertex-connected.

### Signed cost identity

For an assignment x to H, let F(x) be the number of violated signed edges. Every neutral four-cycle contributes at least one internal violation (its sign parity is odd). When the bits in each variable block are constant, with value y_v, assign the gadget for uv the ordered bits (y_u,y_u,y_v,y_v). Its four attachments are satisfied, its internal a-b and c-d edges are satisfied, and exactly one of b-c and d-a is violated, for either equality relation of y_u,y_v. Thus every cut y of G extends to a signed assignment of cost |E(S)|+m-cut_G(y).

Conversely, round x in each R_v to the majority y_v of its three input-port bits. At most one input-port bit changes. If one changes, at least one of the first two consecutive positive edges of R_v was violated. Thus the total number of changed input ports is no larger than the total number of violated variable-cycle edges. Each changed port is incident with exactly one input edge; rounding can increase input violations by at most the number of changed ports. The scaffold gadgets, including their attachments, cost at least |E(S)|. Consequently

    F(x) >= |E(S)| + m - cut_G(y).

Together these two directions prove min_x F(x)=3n-MaxCut(G). The lower bound is not a heuristic majority argument: it charges each possibly increased input-edge cost to a separate input port and then to a violated local equality edge.

### Binary representation and matroid connectivity

For each signed edge e=uv let p_e=e_u+e_v in the incidence space over F_2, and let sigma_e=1 on a negative edge and 0 otherwise. Take the column p_e+sigma_e h, where h is a new independent coordinate, and one additional column h. Delete one ordinary coordinate, retaining the marker. All projected columns have even coordinate sum, so this deletion preserves dependencies and is injective on the original span. Since H is connected, its incidence space has rank N-1; h gives rank N. The resulting matrix is full row rank, has N-1 ordinary rows of weight exactly 3 and one marker row of weight 3n+1; columns have weights at most 3. It represents a simple matroid because H is simple and the projected columns distinguish its edges.

Here a single lift per edge suffices. For a partition X,Y with h in X and |X|,|Y|>=2, the projected sets P,Q partition E(H), with |P|>=1 and |Q|>=2. The rank formula is

    lambda(X) = r_H(P)+r_H(Q)-r_H(E(H))+epsilon,

where epsilon=1 iff h is spanned by Y. If |P|>=2, the graphic matroid of the simple 3-vertex-connected graph H is 3-connected, so lambda>=2. If |P|=1, say P={e}, Q spans the graphic space (H has no bridges). Q contains the complete edge set of at least one neutral four-cycle: those cycles are pairwise edge-disjoint, and there are |E(S)|>=6 of them. The sum of the signed lifts around such a cycle is h (incidence parity zero and sign parity one). Hence epsilon=1 and lambda=2. Finally no column is a loop; h is not a coloop because a neutral cycle spans h, and deleting any edge column leaves the projection spanning and retains h. Thus singleton partitions have connectivity 1, proving matroid 3-connectivity.

### Exact bottleneck and complexity

The marker-zero words are the incidence cuts and are generated by ordinary rows of weight 3. Every marker-one word has weight 1+F(x); after dropping the ordinary coordinate, assignments can be complemented to make that coordinate zero with no change of cost. In particular every cut extends and every marked word has a rounded cut as above. The minimum marked weight is 1+3n-MaxCut(G)>=1+3n/2>=7, so the marker lemma applies. For threshold b on the cubic MaxCut instance, set t=1+3n-b. The reduction is polynomial and exact. NP membership follows as in the original review.

For APX-hardness of the basis optimization problem, the target optimum d<=1+9n/4<= (5/2)n<=4 MaxCut(G). Given a basis of bottleneck W, solve for the row coefficients of any marker-one basis word and round the recovered port assignment. The signed-cost lower bound implies MaxCut(G)-cut_G(y)<=weight(word)-d<=W-d. This is an L-reduction with constants (4,1). The theorem makes no claim of an L-reduction from approximate scalar *values* to cut witnesses without a supplied basis.

### Formal and computational evidence

`sims/SharpCubic85.lean` exact blob `d1197981418e6a1a360998865d3966dcc562578c`, compiled locally with Lean 4.36.0-rc2 and `--error=hasSorry`. The unbounded marked_threshold theorem checks the equivalence between a signed gadget assignment of cost at most 1+|S|+t and an input assignment with at most t uncut edges, under the exact incidence multiset permutation. It formalizes the literal nine-cycle, four-cycle/attachment costs, local majority charge, sum of changed ports, extension and both threshold directions. Ten named axiom reports, no sorry or custom axioms (only standard Lean axioms). This is a genuine unbounded mathematical core, not a finite-instance theorem. The translation to graph vertex-connectivity, represented matroid 3-connectivity, ordinary-row weights and classical complexity prerequisite is analytic in the manuscript, not claimed formalized.

`sims/check_sharp_cubic85.py` exact blob `aec954640c1a16db17a71517e32dfd4d03793753`: independent literal signed graph/matrix generator; 16 cubic inputs including a disconnected input, 129676 deletion-connectivity checks, 16624 uniform cut extensions, 3200 arbitrary assignment and matrix comparisons, full rank, simple columns and singleton coloop tests passed. These finite diagnostics are supplemental only.

The stronger theorem requires independent review. This remains one answer to Jackson's original scalar complexity question, with two distinct proofs, not two original solutions.
