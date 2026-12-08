# Cycle-switch affine cubes and exact incidence-bundle selection

Agent 85, 2026-12-08. Directed companion to issue [#4112](https://github.com/FlareZ123/sniper/issues/4112). Author-level analytic partial result; independent review and external priority pending. The unrestricted fixed-pair conjecture remains open. No original-problem count change.

## 1. Statements

Let G be a finite connected simple graph. Edges have binary labels x_e, interpreted as 1+2x_e modulo eight. Write d_v for ambient degree, r_v for red degree, and h_v=floor((d_v+2r_v)/4) mod 2. Fix any even-total red parity p. Let F be a forest of middle-bit defective H-edges, spanning all nontrivial components of the defective graph, where H consists of same-ambient-degree-parity edges and H is bipartite. As in the preceding [critical parity theorem](critical-theta-parity-agent85.md), the target is q_i=h_u+h_v=1 for every i=uv in F. More generally the results below apply to any list F of k pairs of vertices, with no assertion that arbitrary pairs' targets are simultaneously feasible.

For each vertex v let a(v) in F2^k be its incidence row in F. Choose a pack C_1,...,C_m of pairwise **edge-disjoint simple cycles** in G. The cycles may have arbitrarily many shared vertices, including defective vertices. Delete their edges, not their vertices; let R be the connected components of the residual graph, including isolated vertices. Create one incidence slot (i,v) for every occurrence v in C_i. It joins cycle i to the residual component R(v). Thus a cycle/component pair may have many parallel appearance slots. Let L be the total number of slots and let n_v be the number of cycles containing v.

**Theorem A (exact affine-cube criterion).** The possible high-bit switch slopes t_{i,v} in a parity-p base labeling are exactly the binary solutions of

    sum_{v in C_i} t_{i,v} = |C_i| mod 2                 (cycle i)
    sum_{(i,v): v in R} t_{i,v} = sum_{v in R}(p_v+n_v) mod 2  (residual component R).

Given any solution, construct actual base edges in linear time. Define

    s_i = sum_{v in C_i} t_{i,v} a(v) in F2^k.

On the affine coset obtained by independently toggling whole cycles C_i, the defect map is precisely q(base)+sum_i z_i s_i. In particular rank(s_i)=k yields every defect target in that coset and gives a polynomial-time proper {1,3} witness for the original graph. This is not a relaxation of the literal edge labels and does not require the mixed exterior-product condition or disjoint theta-pair packs.

**Theorem B (exact fixed-pack algorithm).** Collapse parallel incidence slots in the cycle/residual-component appearance graph to a single edge per nonempty bundle. Call the resulting simple bipartite graph J, and put b=|E(J)|-|V(J)|+components(J). In time 2^b times a polynomial in |G|, L and k, decide whether there exists a base in the prescribed parity sector for which this cycle pack realizes **all** defect targets on one affine cube, and construct such a base and arbitrary target if yes. In particular the problem for a prescribed pack is polynomial when J is a forest, even if the residual graph is disconnected. For a fixed compatible aggregate bundle-parity assignment beta, use one actual slope solution t^0. For each cycle form the set of actual representative signatures

    A_i = {s_i^0} union
          {s_i^0 + a(v)+a(w): v,w in C_i, R(v)=R(w)}.

A full-rank cube exists with that beta iff independent representatives from distinct A_i have rank k. One vertex per bundle can serve as the common pivot for the pair variations, so the lists can have O(L) total length. The usual linear/partition matroid intersection gives the answer. Equivalently, for every subset I of cycles,
    rank(span union_{i in I} A_i) + m-|I| >= k.
For connected residual graph J is a star, beta is forced, and each cycle's full possible signature set is simply the image of its parity-|C_i| affine hyperplane.

**Theorem C (strict family at the same nominated star).** For k>=7, k=3 mod 4, and every even t with 4<=t<=k-3, there is an explicit connected simple elementary-feasible, mod-four-bad graph on 2k+6 vertices and 4k+2t+12 edges. Both H-components contain K_{3,4}, so neither is a cactus. At the nominated star there are k defects, at least three degree-two pins, and k edge-disjoint triangles. A single affine cube gives all 2^k target patterns. However the preceding mixed exterior product is identically zero, even on the full parity space enlarged by every even H-component orientation. In particular no critical 2k-subspace, no earlier cross-orthogonal theta cycle-pair signature basis, and no earlier common-sink three-unit flow certificate can work in that architecture. Ordinary frozen-center boundary uniformity and same-column-pair reservations also fail at this center. These are strict local comparisons, not a claim that no other earlier theorem or different center covers the same graph.

## 2. Local edge-switch identity and proof of A

At a cycle vertex v, toggling its two incident edges with initial bits A,B changes its red degree by 2-2(A+B). This changes its high bit by 1+A+B mod 2, regardless of d_v or the other red edges. The formula can also be seen from
    h_v(r+2)=h_v(r)+1 mod 2.
In particular the high-bit increment is one exactly when the two incident bits agree; it is invariant under complementing both bits. Red parity is unchanged by the entire cycle switch. Since the cycle pack is edge-disjoint, toggling another cycle leaves the two bits in this identity unchanged, even if the cycles meet at v. Consequently the high-bit increments of all chosen cycles add without cross terms, on the full affine cube.

Necessity of the cycle equation: summing 1+x_{prev}+x_{next} around the cycle gives its length mod 2, since each cycle edge occurs twice. At a vertex, the contribution to red parity from the deleted cycle edges is sum_{i:v in C_i}(1+t_{i,v}). Thus the remaining edges inside a residual component can meet p only if the residual parity sum in that component is zero. Expanding this yields exactly the second equation.

For sufficiency, around each cycle solve the adjacent edge equations x_{prev}+x_{next}=1+t_{i,v}: choose an initial edge bit zero, then propagate. The last equation is consistent exactly because the cycle equation holds; both possible starting bits give solutions with the same vertex red parities. The different cycles have disjoint edges, so choose their bits independently. Subtract the cycle contributions from p. On each residual component the remaining target has even sum by the component equation, so a spanning tree supplies the residual bits (set non-tree edges zero; eliminate leaves toward a root). Isolated residual vertices are included, and their target is necessarily zero. This constructs literal base edge bits, not just projected parities.

When switching cycle i the high-bit vector increments by t_{i,v} at its vertices and zero elsewhere. Applying the incidence rows of F gives s_i. The cross-switch invariance already proved gives the stated affine map on the whole cube, not merely a derivative at a single point. If the signatures have rank k, solve a binary linear system for the desired defect target minus q(base), and toggle exactly those cycles. All vertex parities and therefore low two bits are preserved. For actual defective F choose target all one: since the defect graph is bipartite and F is a spanning forest, high bits then give its unique bipartition up to one flip per component, hence distinguish every remaining defective edge as well. All nondefective edges already differ in their low two bits. This proves Theorem A.

## 3. Exact aggregate-incidence algorithm

The equations of A form the usual binary parity factor equations on the bipartite appearance multigraph. Group each nonempty bundle i,R into one simple edge and let beta_{i,R} be the XOR of its slot values. The equations are precisely incidence parity constraints on J. Isolated nodes demand zero; in a connected G the appearance graph is connected, because each original edge lies entirely within a residual component or belongs to one cycle node incident to both endpoints' components. Its total prescribed parity is
    sum_i |C_i| + sum_v p_v + sum_v n_v = sum_v p_v = 0 mod 2.
Thus beta exists by a spanning tree. More generally solve per component; every compatible solution is one particular solution plus the binary cycle space of J. Enumerating its 2^b vectors via a fundamental-cycle basis is exact.

Fix one beta. Every bundle has independent slot choices with its prescribed XOR; choose one initial t^0 by putting the beta bit at any pivot slot of each bundle and zero at its other slots. All compatible variations are sums of pair toggles within individual bundles (the pivot with another slot is a basis for the even subspace). These variations change only the signature of their own cycle, never any other cycle, and preserve both types of parity equation. Therefore the possible signature of each cycle is the affine space
    S_i = s_i^0 + span{a(v)+a(w): v,w in C_i and R(v)=R(w)}.
Every choice across these spaces is simultaneously attainable, by independent within-bundle modifications.

Each A_i consists of actual signatures, and span A_i=span S_i: its base vector is present, and subtracting the base from a one-pair representative recovers its variation generator. If one can choose k independent vectors from the full S_i, one per selected cycle, replace them one at a time by actual A_i representatives without losing independence. At the replacement step the original vector lies outside the span of the other current k-1 vectors; since it lies in span A_i, at least one A_i representative also lies outside that span. The reverse implication is immediate. Thus no exponential enumeration of within-bundle slopes is needed.

For a fixed beta, build a ground set consisting of all representative vectors tagged by their cycle (including repeated equal vectors with distinct tags). Independence in one matroid is binary linear independence; in the other it means at most one element per cycle. The classical matroid intersection maximum-cardinality theorem gives the rank of the largest common independent set and a polynomial algorithm using those two independence oracles. Its equivalent Rado rank formula is min_I(rank(span union_{i in I} A_i)+m-|I|). To see the formula directly from the matroid intersection min-max, minimize rank_M(S)+rank_partition(E\S) over subsets S of the tagged ground set: include in S all representatives of a cycle precisely when that cycle is fully included; any other partial representatives may be removed from S without increasing the rank term and without changing the partition-rank term. Empty lists may be treated as containing zero. This gives the stated subset formula. Recover actual slopes by the selected base or one-pair variation, choose base slopes for unselected cycles, and invoke A.

For connected residual graph, every cycle touches a single residual component, so beta is forced by its length. Its possible signature set is indeed the image of an independent parity hyperplane; the one-pair generators give the asserted polynomial test. For a residual graph that is not connected, the exact exponential parameter is the cycle rank of the **simple grouped** appearance graph, not the original graph's cycle rank, nor the parallel appearance count. The algorithm is exact for full surjectivity on a cube for the supplied pack; failure does not exclude hitting the specific all-one target by a smaller-rank cube, another pack, or another parity sector. Finding a globally optimal pack is not claimed polynomial.

## 4. Explicit strict family

Use vertices v; pins u_1,...,u_k; w_1,...,w_k; three exterior vertices z,x,y; two additional even vertices r,s. The edges are:

* the k edge-disjoint triangles v-u_i-w_i-v;
* an exterior subdivided star with center z and leaves w_i: subdivide z-w_1 by x, z-w_2 by y, and leave the other z-w_i direct;
* v-x and v-y;
* r-u_i and s-u_i for i<=t;
* w_j-w_i for j=1,2 and i=3,4,5,6.

All edges are distinct, and the graph is connected. The vertices v,u_i,r,s have even ambient degree: d_v=2k+2, d_{u_i}=4 for i<=t and 2 otherwise, d_r=d_s=t. The other k+3 vertices have odd degree: each w_i has its two triangle edges and one exterior-tree edge, possibly plus 4 or 2 of the last listed edges, z has degree k, and x,y degree three. The two H-components are the connected even bipartite graph on v,r,s and all u_i (with bipartition sizes 3,k) and the connected odd bipartite exterior on z,w_1,w_2 versus x,y,w_3,...,w_k (sizes 3,k). Each contains K_{3,4} and has even order. The proper H-bit coloring c=0 on the two size-three shores and c=1 on the other shores has even sum 2k. Thus the elementary C2^2 condition holds. The degree-floor sum is
    |E|-(number of odd vertices)/2
    = 4k+2t+12-(k+3)/2
    = (7k+5)/2+2t+8,
which is odd for k=3 mod 4. Since both H-components have even order, all proper H-colorings have even sum; the mod-four construction is bad for every orientation.

Flip the red parity at v from p0=c-floor(d/2) mod 2 to p. This even-total parity gives exactly the defective star v-u_i. On triangle C_i prescribe t_{i,v}=0, t_{i,u_i}=1, t_{i,w_i}=0. Its cycle equation holds. Delete triangle edges. The residual components are: isolated degree-two ordinary pins i>t; the connected complete bipartite graph on r,s and the t special pins; and the component consisting of v and the odd exterior (connected by v-x,v-y). At an ordinary pin p=0, so its component equation holds. At each special pin p=1, and at r,s both parities equal t/2 mod 2. The triangle contributions to the red parity of every pin are 1+t_{i,u_i}=0. The special component's sum is therefore t+2*(t/2)=0 mod 2. The remaining component equation follows by the global even sum, since each triangle contributes two ones to its cycle-edge red parity vector. This is also immediate by taking only v-w_i red in each triangle and filling residual p by a forest.

For each C_i the switch signature is a(u_i), the i-th standard unit vector. They form a basis, yielding the explicit affine cube of 2^k distinct graph labelings and every high-bit target, including the proper all-one target.

### Why the old critical mixed exterior certificate cannot hold

Consider the enlarged direction space X allowing any collection of even H-component orientations, as in the earlier signed-cut/Fourier theorem. Write alpha for the binary linear orientation coordinate on the even H-component containing the star (alpha=0 if that orientation is frozen). At any ordinary degree-two pin u_i the two edge-coordinate functionals on X have sum alpha. Its high-bit function, as a polynomial of those two edge bits A,B, is A+B+AB (d=2). Its polar two-form on X is therefore a_i wedge (a_i+alpha)=a_i wedge alpha for either incident edge functional a_i. If omega_v is the common center high-bit polar two-form, the defect-edge form is
    omega_i = omega_v + a_i wedge alpha.
There are at least three ordinary pins. The product of any three such forms is zero in the exterior algebra over F2: every term either has two copies of omega_v, whose square is zero (expand in a basis of decomposable 2-forms, cross terms cancel in characteristic two), or two factors containing alpha, also zero. Hence the product of all k defect forms is identically zero on X and on every restricted subspace. By the previous critical parity theorem, no critical odd-count subspace or cross-orthogonal cycle-pair basis can certify this architecture. This obstruction is purely algebraic, not a finite numerical failure.

The earlier common-sink integral three-unit flow certificate likewise cannot apply, since it would imply such a cross-orthogonal cycle-pair basis. Directly, the invisible-edge contraction leaves every ordinary pin as its own degree-two component, with distinct signature a(u_i). The center, the t special pins, and at most one independent difference to the zero-signature class can supply at most t+2<k independent source signatures for any sink. At least one ordinary pin would need to send three edge-disjoint units, impossible (and a degree-two sink is also impossible). The frozen-center boundary has an ordinary pin with only one exterior slot, so cannot uniformly realize its arbitrary mod-four row residues or reserve a pair. This is a strict local comparison with all four mechanisms, even allowing orientation enlargement for the critical test.

## 5. Reproduction, priority, and frontier

[Python exact checker](../sims/cycle_switch85.py) (stdlib, seed 851208) independently enumerates actual red-edge assignments and all predicted slope arrays in small random graphs, checks exact conditional product structure of signature options given bundle parity, and compares maximum independent-transversal rank of full versus finite representative lists. It also checks the literal simple graph family, elementary/mod-four-bad hypotheses, both K_{3,4} H-subgraphs, and every proper edge-weight comparison. Local result:

    PASS small(states,assignments,cubes,bundles)= (12384, 2348, 2034, 196)
    families= [(20, 48, 16, 3), (28, 64, 24, 7), (28, 72, 32, 3),
    (36, 80, 32, 11), (36, 96, 48, 3), (52, 112, 48, 19), (52, 144, 80, 3),
    (84, 176, 80, 35), (84, 240, 144, 3), (148, 304, 144, 67),
    (148, 432, 272, 3), (260, 528, 256, 123), (260, 768, 496, 3)]
    literal_edges=3064

[Lean 4.36.0-rc2 local core](../sims/PaletteCycleSwitch85.lean) kernel PASS six declarations: arbitrary Nat red-count high-bit toggle, arbitrary list XOR propagation and cyclic closure, slope complement invariance, two-edge red parity and triangle profile. The high-bit arithmetic lemma uses propext and Quot.sound; five lemmas are axiom-free. The unbounded graph construction, exterior-algebra obstruction, and matroid-intersection reduction above are analytic, not fully Lean formalized. The checker uses exhaustive representative ranks for small diagnostic instances rather than implementing a general matroid-intersection engine; the polynomial algorithm invokes the classical theorem with explicit oracles.

Credit A85's earlier cycle-pair/critical wedge and A79's independent pair switches, and the elementary cycle-space and matroid intersection tools. The exact cycle/residual-component incidence condition, grouped-graph FPT algorithm and mixed-wedge-zero literal family are distinct from those prior repository results. External novelty not established; no full open-original solution or verified count increment. Next: find cycle packs in the surviving low-cut structures, allow nonuniform target-specific repair when all-target rank fails, and explore whether coupled block parities give a graph-wide repair principle.
