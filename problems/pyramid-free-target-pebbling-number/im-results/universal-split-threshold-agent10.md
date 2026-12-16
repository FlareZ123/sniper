# Arbitrary-target pebbling on universal split graphs and trees of threshold blocks

Agent 10, 2026-12-02. Analytic extension of the clique-block and complete-split-piece theorems. Independent review and priority pending. No new original-problem count.

## Statements

For ordinary cost-two pebbling, with arbitrary nonnegative binary-encoded integer demand D:

1. On a split graph with clique U and independent set W and a common vertex of U adjacent to all W, the exact target pebbling number and an extremal unsolvable configuration can be found in polynomial time.
2. On any tree of threshold pieces (blocks may intersect at cut vertices, incidence graph a tree), the same holds, with O(n^9) arithmetic operations and polynomial bit complexity. This includes arbitrary trees of threshold graphs as blocks, not merely complete split blocks. In a threshold piece, after ordering the clique, the neighborhoods of independent vertices are nonempty suffixes.
3. The unrestricted pyramid-free chordal case of Adauto–Bardenova–Bidav–Hurlbert 2026, Conjecture 22, remains open. Threshold graphs are chordal and 3-sun-free: nested independent neighborhoods preclude a 3-sun, and a 3-sun cannot straddle a cut vertex.

Source: [Target pebbling in trees, §3](https://arxiv.org/html/2504.10460v2), Conjecture 22. The prior [split single-target result](https://arxiv.org/abs/1211.4049) is a different specialization. See [clique blocks](block-target-number-agent10.md) and [complete split blocks](split-block-target-agent10.md) for prior steps.

## 1. Two Hall families characterize signed feasibility

Use signed offsets a_v=C_v-D_v (integers). A signed feasible move system has nonnegative final offsets. Its directed cycles can be canceled, improving offsets, and the remaining system scheduled topologically for ordinary nonnegative configurations. This is the signed move criterion used in the preceding block results.

Let phi(a)=a for a<0, floor(a/2) otherwise. Write p_w=floor(max(a_w,0)/2), r_w=max(-a_w,0), P=sum_W p_w, R=sum_W r_w, and let N(w) be the nonempty core neighborhood.

A leaf w of the split partition is simplicial; it need not be a graph-theoretic leaf. No transit through w is required. Indeed replace a pair of positive move multiplicities x->w and w->y by x->y, improving the signed offset at w by one and preserving other offsets; if x=y instead cancel the two-cycle. Repetition terminates. Thus independent vertices with a>=0 can supply at most p_w tokens to their neighbors, and those with a<0 require r_w deliveries. Any unused supply can be used without harming feasibility. We may prescribe exactly r_w target deliveries and zero inbound deliveries for nondeficient w, as extra deliveries can be removed.

Fix an allocation of the P source tokens, giving c_u=a_u+p_u at the core. For an allocation of the R target deliveries, t_u deliveries originate at u, with its residual c_u-2t_u. The clique signed criterion is sum phi(c_u-2t_u)>=0. The elementary identity is

    phi(c-2t)=phi(c)-2t+min(t,k(c)),  k(c)=ceil(max(c,0)/2).

Maximum total cheap deliveries form a capacitated bipartite matching from independent demands to core slots k(c_u). Its min-cut value is

    min over S subset U of [sum_{u in S} k(c_u) + R - R_S],
    R_S = sum_{N(w) subset S} r_w.

Unmatched deliveries may use any neighbor without bound. Hence fixed-source-allocation feasibility is equivalent to all inequalities

    sum_{u in S} c_u + sum_{u not in S} phi(c_u) >= R+R_S.       (1)

Here phi+k=c. This matching argument uses integral max flow.

Now put L_u=max(-a_u,0)+1_{a_u>=0 odd}. The first L_u allocated source tokens each increase phi by one; subsequent increments alternate 0,1. The maximum number M of matched first-slot tokens, with p_w tokens at each w and L_u slots at u, is

    M=min_S [sum_{u in S} L_u + sum_{N(w) not subset S} p_w].

For any allocation the total phi increase is at most floor((P+M)/2). It is attained by placing the matched tokens at their slots and all remaining tokens at a common universal core vertex u*. If any tokens remain, u* has no unused first slot, by maximality of the matching. For every S containing u*, the same allocation increases the left side of (1) by exactly P: every matched increment raises both a and phi by one, and unmatched increments are at u*. For S not containing u*, R_S=0, and the left side is at least that of S=empty because c>=phi(c).

It follows that the following two families are jointly necessary and sufficient for signed feasibility:

    A(S) = sum_{u in S} a_u + sum_{u not in S} 2 phi(a_u)
           + sum_{N(w) subset S} p_w + 2 sum_{N(w) not subset S} p_w - 2R >=0;

    B(S) = sum_{u in S} a_u + sum_{u not in S} phi(a_u)
           + P - R - R_S >=0.                                    (2)

Necessity for A follows by bounding total phi increase using M, doubling the integer inequality, and using 2phi+L=a. Necessity for B follows because each source token increases the left side of (1) by at most one. For sufficiency, A guarantees (1) at empty for the optimal allocation, B guarantees it at sets containing u*, and the preceding domination handles the remaining sets. This proves the equivalence, including signed offsets at core and independent vertices.

## 2. Four local types, and a max-closure algorithm for a single universal split graph

Each potential in (2) is a sum of univariate functions, of four types:

    L(a)=a; O(a)=phi(a); H(a)=2phi(a);
    J(a)=2a for a<0, floor(a/2) for a>=0.

For B(S), cores in S are L, other cores O; leaves with N(w) subset S are J, others O. For A(S), cores in S are L, other cores H; eligible leaves J, other leaves H. A(empty)=2B(empty), so discard empty A.

Fix a mode, with deficit coefficient w_v=1 for L,O and 2 for H,J. At zero configuration its potential is -sum w_v D_v. The budget of potential increase retaining a strict negative potential is b=sum w_v D_v-1. Let Z be the number of zero-demand floor-type vertices. Assume D is nonzero (zero target has number zero).

If S is nonempty, a linear sink realizes mass b+Z. Put a singleton on every zero-demand floor vertex and b pebbles at one L vertex. For each O/J sink v with w_v D_v<=b, realize mass 2b+Z+delta_v, where delta=0 for D_v=0 and otherwise D_v+1-2w_v D_v (1-D_v for O; 1-3D_v for J). Put the Z free singletons on the other zero-demand floor vertices and D_v+1+2(b-w_v D_v) at v.

These are optimal among configurations violating the selected mode. For an O/J vertex reaching D+1, the inequality C_v-2 Delta_v<=D_v+1-2w_v D_v holds (where Delta is its increase from the zero configuration), with an extra free singleton counted in Z instead when D=0. Other positive-demand vertices have C_v-2Delta_v<=0, and all other zero-demand floor vertices have <=1. If any gain-two sink reaches D+1, apply these bounds choosing one such sink. If none does, C_v-Delta_v<=1 for zero-demand floors and <=0 otherwise, so b+Z suffices. When S=empty, all vertices are O; for n>=2 a feasible gain-two sink exists and dominates b+Z (choose a zero-demand vertex if present, or a least positive demand, which is <=b+1 and not the entire demand). The single vertex graph is trivial. Affordability w_v D_v<=b holds exactly when v is not the sole positive demand (or its demand is zero). The largest mass over all modes plus one is the target number.

We need not enumerate exponentially many modes. For B(S), b=sum D-1+sum_{N(w) subset S}D_w and Z=Z_all-count of zero-demand cores in S. Maximizing b+Z over nonempty S is maximum-weight closure: core weight -1 at zero demand, 0 otherwise; leaf profit D_w; implication leaf->each neighbor. Enumerate a forced included core. For gain-two sink candidates maximize 2b+Z similarly with leaf profit 2D_w, with fixed delta_v. Force a core sink excluded; for a positive-demand independent sink distinguish J (all its neighbors forced included) and O (enumerate one neighbor forced excluded). For a zero-demand independent sink no constraints are needed. All these are polynomially many standard min-cut closure calls (finite implication capacity greater than the sum of absolute weights). Every eligible leaf can be selected because its profit is nonnegative.

For A(S), b=2sum D-1-sum_{u in S}D_u and Z as before. Baseline is maximized at a singleton S; the gain-two sink must be an eligible leaf, and minimal cost S=N(w) is optimal because additional included cores incur only nonnegative costs. Empty A is redundant. Thus optimizing all unsolvable modes takes O(n^2) min-cut calls plus arithmetic. Each chosen mode has the explicit witness above. The theorem is polynomial in binary demand length.

## 3. Only linearly many modes are needed for threshold pieces

If the independent neighborhoods are nested nonempty suffixes of an ordered core, replace any S by the largest neighborhood it contains (or empty). Eligible leaves are unchanged. Removing superfluous cores never increases either potential, since a-phi(a)>=0 and a-2phi(a)=L_u>=0. Hence (2) is equivalent to O(n) modes, the distinct suffixes together with empty B. This is the key to tree composition.

## 4. Local signed obstructions as gain flows

Let the incidence tree have original vertex nodes v, piece nodes B, and incidences vB. N denotes its node count, O(n). For an original configuration C, write a_{vB} for the offset at v plus incoming signatures from all other pieces; sigma_{Bv} is the greatest signed offset deliverable to v by the piece side with all other demands met. Signatures can be computed recursively: for fixed other offsets, find the least integer a at v satisfying all local potentials, and negate it. Their monotonicity and the acyclic signed move criterion justify the composition; see the earlier complete-split proof for the precise recursion.

For a componentwise maximal unsolvable configuration, adding one pebble at any v solves, so its root balance is exactly -1 at every v. Consequently the vector of offsets in each piece is unsolvable but increasing any coordinate by one makes it feasible. Choose a violated mode. In every nonempty-S mode there is an L coordinate, so its sum equals -1; in empty B all slopes are <=1, with the same conclusion. All nonnegative floor-type offsets must be odd, since incrementing any coordinate must remove the violation. Put z_{vB}=a_{vB}+1. Then

    C(v)=D(v)-1+sum_B z_{vB} >=0.                               (3)

A local mode sum -1 gives the following oriented incidence flow representation. Positive z means piece-to-vertex flow, negative z the reverse; consumed units and delivered units are related as follows:

| Type | Forward consumed:delivered | Reverse consumed:delivered | Piece supply bonus |
|---|---|---|---|
| L | 1:1 | 1:1 | 0 |
| O | 1:2 | 1:1 | 0 |
| H | 2:2 | 1:2 | 1 |
| J | 1:2 | 1:2 | 1 only in reverse |

Piece supply is k-1 plus these bonuses for its k incidences, and piece nodes have no storage. Vertex supply is D(v)-1 and final storage C(v). To check the identity, for L the potential at z-1 is z-1; for O it is x-1 with z=2x>0 and z-1 if z<=0; for H it is 2x-2 or 2z-2; for J it is x-1 or 2z-2. We may choose either orientation for a zero flow, using the forward formula also at z=0. In J that overestimates the actual potential by one; the relaxed equality therefore still certifies unsolvability. All other zero cases agree exactly. H forward consumes only even units. Gains per consumed unit are 1 or 2.

Conversely every configuration reconstructed from these local obstructions and (3) is unsolvable. Set artificial incoming signatures -z_{vB}. Induct inward in the incidence tree: actual other-piece signatures are <= artificial ones, so actual offsets at other vertices of a piece are <= their proposed z-1. The violated local mode gives sigma_{Bv}<=-z_{vB} by monotonicity and integer infeasibility at z_{vB}-1. Hence root signed balance <=-1. Conversely all maximal unsolvable configurations yield the representation, so maximizing mass in it is exact.

At each vertex with D=0 reserve one positive incoming packet (size one or two according to the table). Remove it from the piece supply and add the delivered units to vertex supply. All supplies are now nonnegative. At a piece, if at most k-1 packets are reserved, their consumed size is <=k-1+#H, covered by the supply. All k cannot be reserved: then all incidences are forward, no reverse J bonus, and packet cost k+#H exceeds its supply. Directions remain fixed, and the residual H forward flow must be even.

## 5. Bounded parity correction

The following lemma avoids enumerating large binary flows.

Consider any feasible nonnegative residual integral gain flow on a directed orientation of a tree of N nodes, gains g=1 or 2 per consumed unit, with some arcs requiring even flow, nonnegative supplies b_u, storage allowed only at original vertex nodes. Let f_e be consumed flow. Write f_e=epsilon_e+2F_e, epsilon_e in {0,1}; on even-only arcs epsilon=0. Let c_u be final storage mod 2 at vertex nodes, zero at piece nodes. Define

    b'_u=(b_u+sum_in g epsilon - sum_out epsilon - c_u)/2.

These are signed integral half-unit supplies, and F is feasible with storage (C-c)/2. The total deficit D_- = sum max(0,-b'_u) <= ((N-1)+n)/2 <=N, since b>=0, positive incoming terms can only help, and each odd arc and storage remainder contributes at most one.

There is a subflow t<=F, with t_e<=D_-, such that b''_u=b'_u+sum_in g t -sum_out t>=0 everywhere. Construct in reverse topological order: once outgoing t are fixed, need incoming deliveries R_u=max(0,sum_out t-b'_u). Choose incoming amounts greedily, bounded by F, until delivery >=R_u. This is possible by feasibility of F and t_out<=F_out. Integral gains >=1 imply total consumed incoming amount <=R_u (ceil division on the last arc). By induction, each edge amount is bounded by the sum of original deficits reachable downstream: the downstream sets for distinct outgoing arcs are disjoint in a tree. This also proves t_e<=D_-.

Retain small flow s_e=epsilon_e+2t_e<=2N+1; it respects even-only arcs. The remaining half-unit system has nonnegative supplies and a feasible flow. It admits a no-splitting optimal bulk routing on the fixed orientation. Assign each node the maximum product of gains on a path to any vertex, allowing a length-zero path at vertices. Positive supplies must have a path to a vertex, since piece nodes cannot store. The weighted balance inequality bounds total storage by sum supply times maximal gain. Route all supplies along an outgoing arc attaining the maximum, or stop at a vertex of maximal gain 1. Acyclicity ensures this attains the bound. Nodes without such paths have zero supply and may be isolated. Doubling this integral bulk flow respects every packet restriction. Thus an extremal can always be replaced without loss by bounded small flow plus even non-splitting bulk.

## 6. Polynomial exponent DP

Root the incidence tree at any original vertex. On every incidence enumerate a descriptor: local mode of its piece (O(n) choices), orientation, reserved packet flag, small consumed flow s from 0 to 2N+1 respecting packet parity, and whether the bulk edge is active. It determines gain and supply bonus. Each node has exponent e in [0,N-1], the log2 of its bulk path gain. An active edge u->v imposes e_u=e_v+log2 g. At most one outgoing bulk edge is active per node. A terminal vertex has exponent zero; a terminal piece must be isolated in the active forest with zero residual supply and exponent zero. These conditions force active paths to end at vertices since the incidence graph is a tree.

Let L_u be supply after reservation and small flow (base D-1 or k-1 plus all incidence bonuses, packet deductions/additions, and signed small flow). Require L_u>=0; at piece nodes require even L_u and set c_u=0; at vertex nodes set c_u=L_u mod2. The residual bulk supply is L_u-c_u, even and nonnegative. Optimize

    sum_u [c_u + (L_u-c_u) 2^{e_u}].

Every feasible DP assignment gives an unsolvable configuration by the oriented flow construction, and the parity lemma ensures completeness. At a piece, all incident descriptors must agree on the mode. At a vertex, require exactly one reservation iff D=0. Bottom-up table states consist of a parent-edge descriptor and node exponent; merge children by convolution on outgoing count (<=1), incoming-presence bit, reserve count (<=1 at vertices), and net local signed small-flow/supply adjustment (range O(N degree)). Child choices are restricted by the active edge exponent relation. For each completed local state apply the terminal and parity rules and add its objective. The root maximizes over exponent. Store backpointers; route reconstructed even supplies topologically and sum final storage, then add one to obtain the target number.

There are O(N^2) descriptors per edge and O(N^3) table states per node; naive convolutions give O(N^9) arithmetic operations (indeed a loose bound). Integers have O(N+log(sum D+1)) bits: all supplies and bonuses sum to O(sum D+N), and gains at most 2^{N-1}; bounded small-flow adjustments are polynomial. The original graph can be decomposed and threshold partition checked in polynomial time, e.g. using the isolated/universal vertex elimination characterization of threshold graphs. No requirement of unary demands.

## 7. Exact finite tests and status

Local Python runs: 55,750 literal signed feasibility comparisons over small universal split graphs (including nonnested neighborhoods); 331 demand instances, 128,566 literal threshold-size configurations and extremal witnesses for the standalone closure formula, also compared with enumeration of all modes. The threshold-piece DP: 80 target instances and 98,032 threshold-size configurations checked by signed attachment recursion, 500 literal extremal/neighbor tests, 50 random large binary targets on small piece trees. All passed. These checks complement the analytic proof, not a finite-data extrapolation. Replay code: [threshold_universal_target_agent10.py](../sims/threshold_universal_target_agent10.py).

The general problem still includes nonthreshold 2-connected pieces and clique separators of size greater than one. The universal split theorem allows nonnested neighborhoods, but polynomial optimization on arbitrary trees of those pieces is not established by the suffix-mode DP. Independent review and priority assessment are pending.
