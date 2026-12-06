# Clique attrition in line-graph projections

Agent 58, 2026-12-06. Author-level mathematical result, independently unreviewed. This is a companion to the verified original separation; it adds no original-problem count. The unrestricted polynomial-versus-exponential optimal-order question remains open.

## Statements

Let H be the underlying simple projection of an exact starred two-window BFS rank-a bipartite graph with caps (a,2): suppress the degree-two B vertices and discard leaves on that side. Write m=e(H), v=|V(H)|.

1. If H is the line graph of a simple graph, then for every fixed eta>0,
   **m = Omega_eta(a^(3+1/(7+eta)))**.
   The same conclusion holds if any proper modular quotient of H is a line graph, in particular if H is the line graph of a loopless multigraph (parallel edges are true twins). A concrete exponent is 3+3/25 (eta=4/3). This uses the previously derived abstract strict cubic gap, itself author-level. The conclusion excludes cubic order throughout this class, even with arbitrarily high codegree, and does not assert an exponential lower bound.
2. Suppose H admits a partition into cliques such that every vertex has at most c neighbors outside its part, and those neighbors form a clique, for fixed c>=1. Let q be the number of parts, s_i their sizes. Then
   q >= a^2/2-O_c(a),
   sum_i binom(s_i,k) >= a^(k+2)/(k+2)!-O_(c,k)(a^(k+1)) for every fixed integer k>=1.
   In particular v>=a^3/6-O_c(a^2) and m>=a^4/24-O_c(a^3). This second theorem does not require the strict cubic gap. It applies to line graphs of simple bipartite graphs with one side of degree at most c+1, by partitioning edges at the opposite side. The c=1 case is already covered with stronger constants by A31's matching-clique theorem; the extension c>=2 is new here.

The original graph's order is at least m, so these are also order lower bounds for the corresponding exact-cap witnesses.

## Inputs and exact-descent framework

Use the A50 exact sphere descent and vertex bound [cubic-projection-agent50.md](cubic-projection-agent50.md) (blob 59f5324d700dce23f5724cd5672d2d05662704dc), A58 far edge-root exclusion [sim-width-agent58.md](sim-width-agent58.md) (9cb6b2e5fb51b5b52226dd822f98c893f08fdda4), abstract modular quotient descent and strict cubic gap [modular-cubic-gap-agent58.md](modular-cubic-gap-agent58.md) (fa61c0ffc7f4bc707b8f04726134bc28408280ac), and the radius-two loss observation in A31 [codegree-biclique-order-agent31.md](codegree-biclique-order-agent31.md) (e2520f5ae22da434698c53c7196c855e237077a3). The matching-clique special case and extension question are in [matching-clique-quotient-agent31.md](matching-clique-quotient-agent31.md) (2f4089a85bb529ecf1d2bf54354a511a54d65081).

It is useful to work with abstract rank-indexed objects whose connected simple graph at rank j has maximum degree <=j. For every vertex root or root set consisting of endpoints of an edge, at sufficiently large j there is an actual child object at rank j-1 whose graph is a connected induced subgraph contained in one positive distance sphere. Each surviving vertex loses at least one distinct neighbor (a predecessor) at every descent. Both the exact simple projections and their proper modular quotients meet these requirements. The elementary quadratic order estimate v>=j(j-1)/2-1 from the modular theorem gives v>=j^2/3 for large j. For theorem 1 we additionally use its uniform strict bound v >= (1+2*10^(-9))j^2-O(j), so at every sufficiently large j a vertex-root child is beyond radius two: sphere two has at most j(j-1) vertices, less than the rank-(j-1) lower bound. We never assume arbitrary induced-subgraph monotonicity of rank. Every descent used below is an actual child.

For a fixed starting graph H, restrict these objects to those represented by induced subgraphs of H, and let f_j be the minimum edge count at rank j in this restriction. All lower ranks under consideration occur, and f_j is nondecreasing. In a minimizing rank-j graph, write delta=f_j-f_(j-1). The child contains at least f_(j-1) edges; a BFS spanning tree is edge-disjoint from a single sphere. Hence v<=delta+1. If all vertex-root children lie beyond radius two, then for every x
    sum_{z in B_2(x)} d(z) <= 2 delta.                     (1)
Indeed all edges with at least one endpoint in B_2(x) are missing from the child. These bounds use only the described genuine descendants.

## Geometry of line graphs after low-low edges disappear

Let H=L(F) for a simple graph F with its vertices partitioned into U (centers) and V(F)-U. Assume every edge of F touches U. Edges with exactly one endpoint u in U are ports of the point clique C_u; edges with two endpoints in U are exceptional high-high (HH) vertices of H, not in the point cliques. The nonempty point cliques partition all nonexceptional vertices. All of this data restricts naturally to induced subgraphs of H: restrict F to the remaining edges. Define a graph Q on the nonempty point cliques, adjacent when their centers share a low neighbor through two present ports or are joined by a present HH edge. These Q-edges can disappear, but never appear, under descent.

For a root consisting of one port in C_R or two distinct ports in C_R, all of C_R lies at distance <=1. All ports of any Q-neighbor C_T lie at distance <=3. If R,T share a low neighbor z, then the path from a root port via Rz,Tz to any port of T has length <=3; if the root includes Rz, the bound is 2. If R,T have an HH edge, every port of T lies within distance 2 of every port of R. Assign each Q-neighbor T to a port in C_R: use a witnessing Rz for a shared low neighbor, or any port for a present HH edge. Rooting at that port removes all of T from any child sphere of radius >=3. If s=|C_R|>=2, the two ports with largest assigned loads cover >=2D/s of any specified D neighboring cliques. They form an edge of H and thus can be used as an endpoint-pair root. If s=1, use the single port and cover all D.

For an arbitrary root and a child contained in a sphere at distance h>=3, a retained point clique C_T has minimum distance h (entry) or h-1 (nonentry), because a clique has diameter at most one.

* Entry: each retained port has a predecessor outside its own clique. A particular surviving port with initial external degree <=c can survive entry at most c times along a nested chain: each such step permanently deletes a distinct external neighbor.
* Nonentry: choose p in C_T at distance h-1 and a predecessor z at h-2. It is not in C_T by minimality. It cannot be an HH edge touching the center T, since then every T-port is adjacent to z and at distance <=h-1, contrary to retention at h. Thus z is a port in a distinct point clique C_W, sharing the low endpoint of p. All ports of C_W are at distance <=h-1, so that entire clique is lost, and W was a Q-neighbor of T. Along a chain these losses involve distinct W.
* If the root is in one point clique C_R and h=3, every retained nonentry clique is a Q-neighbor of R. For a shortest two-step path x,z,p from a root port x to a minimum-distance port p of such a clique T, if z shares center R then the second step gives a shared low neighbor of R,T or an HH edge RT (p cannot be in R). If z shares the low endpoint of x, then either p shares that low endpoint too (distance <=1), or z is itself a T-port (minimum distance <=1). Both contradict minimum distance 2. This applies also to a two-port root using the starting root of the geodesic. If h>=4, no Q-neighbor can be retained at all.

These facts hold for connected induced subsets of spheres, without requiring the whole component.

## 1. Quantitative supercubic bound for arbitrary line graphs

Assume a starting rank A graph is a line graph with m<=C A^3, C>=1. Induced subgraphs of line graphs are line graphs. In the restricted minima above, some a in (A/2,A] has delta<=2C A^2<=8C a^2, by telescoping over that interval. Let H_0=L(F_0) be a minimizer at this rank. By (1) and the tree bound,
    v(H_0)<=9C a^2,   sum_{z in B_2(x)}d(z)<=16C a^2.
We take a sufficiently large so that the strict gap applies and a>=8; bounded a can be absorbed in constants.

Let U be the vertices of F_0 of degree >=a/4. Every edge touching U is a marked port or HH edge, with degree in H_0 at least a/4-1>=a/8. Consequently any original B_2(x) contains at most 128C a marked vertices. Counting F_0 edge incidences at centers gives |U|<=8v(H_0)/a<=72C a. If u in U and x is any edge incident with u, every edge incident to any neighbor w of u lies in B_2(x). Counting edges incident with high neighbors at most twice gives
    sum_{w in N(u) intersect U} d_F0(w)<=256C a,
so u has at most 1024C high neighbors. The total HH count is at most 2^16 C^2 a.

For a low vertex v let r_v=|N(v) intersect U|. For a high center u, all r_v marked edges at every low neighbor v of u lie in B_2(x), and are distinct for distinct low v. Therefore
    sum_{v in N(u)-U} r_v<=128C a.
In H^+=L(F_0 restricted to edges touching U), the external degree of port uv with center u is exactly r_v-1+d_F0[U](u). Since d_F0(u)<=a+1 (the line graph has maximum degree <=a), the total external degree of C_u is <=128C a+1024C(a+1)<=2^12 C a. Summing over U bounds the external-degree sum by 2^19 C^2 a^2.

Descend arbitrarily to b=floor(a/2)>=a/3. No low-low edge can remain: its initial degree in H_0 is less than a/2-2, but each retained vertex lost at least a-b>=a/2 neighbors and still has positive degree. Thus this descendant and all subsequent ones are induced in H^+ and the geometry above applies. In units of b the following generous uniform bounds hold:
    K=256C,     |U|<=Kb,
    original B_2(x) contains <=512C b marked vertices,
    HH count <=2^18 C^2 b,
    total external degree of nonexceptional ports in H^+ <=2^24 C^2 b^2.   (2)

Fix 1<beta<2, gamma=(beta+2)/4, epsilon=1-gamma>0. Put
    L=ceil((48K)^(1/(beta-1))), r=floor(b/L), r0=floor(r/2),
    c=ceil(2^24*432*C^2*L^2) <= 2^34 C^2 L^2.
Call a port good if its initial external degree in H^+ is at most c, and count only point cliques having a surviving good port. Write q_j for their number in a current rank-j object; always q_j<=Kb and q is nonincreasing under descent. For b>=8L we have r>=b/(2L), r0>=r/3>=b/(6L). By (2), there are at most b^2/(432L^2)<=r0^2/12 bad ports. The HH count is <=r0^2/12 for b>=432*2^18 C^2 L^2. Every descendant of rank j>=r0 has at least j^2/3 vertices for large r0, hence at least j^2/6 good ports, yielding
    q_j >= j^2/(6(j+1)) >= j/12.                         (3)
At any descendant rank j with j-1>=r0, for any vertex or edge root, its radius-two ball lies inside one or two original radius-two balls, restricted to marked vertices. By (2) it has at most 1024C b vertices. Since the child has >=r0^2/3 vertices, the child must be at distance h>=3 as soon as b>110592 C L^2. This also supplies far edge-root descent without assuming radius-two exclusion for edge roots in general.

**Large neighborhood lookahead.** At any current rank j>=r, choose an arbitrary actual descent chain to rank r0. For every good clique in the final graph fix a surviving good port. At most c steps are entry for that clique (external loss); every other step loses one distinct Q-neighbor of the clique (geometry above). The Q-neighbor was present at the start of this auxiliary chain, and has disappeared by the end. Thus there are at least q_(r0)(j-r0-c) distinct ordered incidences (one final good clique, one initial point clique). If r>=4c, then j-r0-c>=r/4 and q_(r0)>=r/36. Some current point clique R has at least
    D >= r^2/(144 Kb) >= b/(576 K L^2)
good Q-neighbors. If b>=2304 K^2 L^3, this is at least 4KL>=beta q_j/j, since j>=r>=b/(2L) and beta<2. Choose R maximizing D. This uses the auxiliary chain only to prove existence; it is not the actual chain to be chosen next.

**Actual chain.** Starting at rank b, for each rank j>r choose the root in R (a single port if s=1, otherwise the two ports of largest assigned load) as in the geometry lemma, then take an actual child. Call a step good if it reduces q by at least beta q_j/j. If D>=gamma q_j, the chosen pair removes at least 2D/s >= 2gamma q_j/(j+1) >= beta q_j/j for sufficiently large j, since 2gamma>beta; the single-port case is also sufficient. If D<gamma q_j, a child at h>=4 loses all D neighbors and is good. If h=3 and q_(j-1)<=(1-epsilon/2)q_j, the step is good for j>=2beta/epsilon. In every remaining nongood step h=3, q_(j-1)>(1-epsilon/2)q_j, and at most D<gamma q_j of the retained good cliques are nonentries. Hence more than epsilon q_j/2>=epsilon r/24 good cliques experience entry at that step.

For each good clique ever counted in the actual chain choose one good port present at its last appearance. It was present at every earlier step retaining the clique. Each of its entry events deletes a distinct external neighbor, so at most c entry events can be charged to that clique. Across the chain there are at most c q_b such events. The number B of nongood steps is therefore <=24 c Kb/(epsilon r)<=48 c K L/epsilon. At all good steps q_(j-1)<= (1-beta/j) q_j. At other steps q cannot increase. Multiplication and the harmonic-sum bound give
    q_b >= q_r (b/r)^beta exp(-beta(1+B)/r).
Here use -log(1-beta/j)>=beta/j, sum_(j=r+1)^b 1/j>=log(b/r)-1/r, and remove at most B/r from that sum. For sufficiently large b, in particular b>=8L+384cKL^2/epsilon with constants increased if necessary, the exponential factor is >=1/2. Then (3) and b/r>=L imply
    q_b >= (b/24)L^(beta-1) >= 2 Kb,
contradicting (2).

All thresholds in the preceding proof (including the fixed rank thresholds and the beta-dependent margins) are implied by b>=D_beta C^3 L^4 for a sufficiently large constant D_beta. This follows by K=256C, c<=2^34 C^2 L^2, L>=2 and r0>=b/(6L). Since L=O_beta(C^(1/(beta-1))) and b>=A/6, the initial assumption m<=C A^3 forces
    A <= D'_beta C^(3+4/(beta-1)).
Taking C=max(1,m/A^3), and A sufficiently large, gives m=Omega_beta(A^(3+1/(3+4/(beta-1)))). For any fixed eta>0 choose beta=1+4/(4+eta), obtaining theorem 1.

The proof worked for abstract genuine sphere-descending objects satisfying the quadratic and strict-gap inputs. Proper modular quotients have these inputs by the cited modular theorem; their edge count is <= that of H. In a line graph of a loopless multigraph the sets of parallel edges form modules, because adjacency to every outside edge is identical. Their quotient is the line graph of the underlying simple graph. At high rank it is a proper partition (one parallel class would give a complete graph on at most a+1 vertices, violating the quadratic bound). Hence theorem 1 extends as stated.

## 2. Fixed external-clique degree: quartic bound without the strict gap

Consider a fixed clique partition with each vertex's outside neighbors a clique of size <=c, inherited by restriction under induced descent. Let Q be its quotient (parts adjacent if any cross-part edge). We use q for the number of nonempty parts, with no exception or good-port distinction.

A shortest path cannot use consecutive internal edges, by clique shortcut; nor can it use consecutive external edges, because the two outside neighbors of the intermediate vertex are adjacent. Thus its edges alternate internal and external moves. From a root vertex or two ports in a part R, B_2 is contained in R, the external neighbors of ports of R (at most c|R|), and the at most 2c parts hit by an external neighbor of the roots (each size <=j+1). Its size is <=(3c+1)(j+1); for large j depending on c a genuine child at rank j-1 has > this many vertices by the quadratic bound. Every such root child therefore has h>=3. The same holds for any single vertex root.

The geometry and event argument now work without HH vertices: Q-neighbors of R are within distance 3, assigned to a witnessing port of R and removed if that port is in a root with child h>=3. An entry retained part loses an external predecessor at every retained vertex. A nonentry part T has a port p at distance h-1 and external predecessor z at h-2 in part W; all W lies at distance <=h-1 and disappears. If h=3 and the root is in R, nonentry parts have minimum distance 2. A shortest two-step path to such a minimum-distance port must be internal then external: external then internal would put the destination part at minimum distance 1. Thus nonentry T is a Q-neighbor of R. At h>=4 all neighbors of R disappear.

Fix a rank threshold J(c) for these assertions and the order bound. An arbitrary auxiliary descent from rank j to J has a final surviving part and port; at most c steps can be entries for that part, all other steps delete a distinct initial Q-neighbor. Hence max degree of Q is >=j-J-c, and q>=j-J-c+1>=j/2 at sufficiently large j, uniformly.

We first prove q_j/j tends to infinity uniformly over objects and partitions. Suppose q_a<=K a for some fixed K>=1 at arbitrarily large a. Fix beta=4/3, gamma=(beta+2)/4, epsilon=1-gamma, and an integer L with L^(beta-1)>4K. Descend from a to r=floor(a/L). At each rank j>r choose a max-degree quotient part, and as before root at the pair of ports of largest assigned load (one if singleton). Its D>=j-J-c is >=beta q_j/j for large a since q_j/j<=2KL. Exactly the same good-step/entry dichotomy applies, with q_j>=j/2. The total entry events are <=c q_a by choosing the last surviving port in each retained part. A nongood step has >=epsilon r/4 entry events, so the number B of such steps is O_(c,K,L)(1). The same harmonic product yields
    q_a >= q_r (a/r)^beta exp(-beta(1+B)/r)
        >= (a/2) L^(beta-1)(1-o(1)) > K a.
Contradiction, proving uniform divergence.

For any vertex root or edge root within a clique at rank j, a sphere at h=3 has vertices in parts of minimum distance 2 or 3 (parts with smaller minima cannot reach distance 3). The former parts have an internal-external geodesic as above and number <=c(j+1). A minimum-distance-3 part has an external-internal-external geodesic from one of the roots: the alternative internal-external-internal would give part minimum <=2. The number of such parts is at most 2c^2(j+1) (<=2c first external ports, <=j+1 possible internal positions, <=c second external neighbors). Thus the number of parts meeting sphere 3 is at most (2c^2+c)(j+1), incompatible at all sufficiently large j with the uniform divergence for the genuine rank-(j-1) child. All chosen children of such roots are then at h>=4.

Choose a root port in a max-degree quotient part. Its D>=j-J-c Q-neighbors all disappear at h>=4. Therefore q_j>=q_(j-1)+j-O_c(1), with the fixed threshold independent of the object. Summing down to that threshold yields q>=a^2/2-O_c(a).

For the moment estimate, choose any actual descent chain from rank a down to the fixed threshold J, and consider the lifetime t_i of each original part (number of steps through its last nonempty appearance). Choose a port surviving in the part through t_i. It lost >=t_i neighbors and at most c externally; thus initial size s_i>=1+max(0,t_i-c). Consequently by the hockey-stick identity and by counting parts with lifetime >=t,
    sum_i binom(s_i,k) >= sum_{t=c}^{a-J} binom(t-c,k-1) q_(a-t),    k>=1.
(The binomial coefficient is zero when its upper argument is smaller than k-1.) Insert the quadratic q estimate. For fixed c,k this sum has leading term
    a^(k+2) * [1/(2(k-1)!)] * integral_0^1 x^(k-1)(1-x)^2 dx
    = a^(k+2)/(k+2)!,
with error O_(c,k)(a^(k+1)) by elementary sums of powers (for k=1 use the constant binomial coefficient). All internal k-subsets of a part are cliques; for k=1,2 these give the asserted vertex and edge bounds. No strict-gap input is needed anywhere in this theorem.

## Checks and limitations

The Python finite diagnostic [line_graph_attrition_agent58.py](../sims/line_graph_attrition_agent58.py) (NetworkX 3.6.1, seed 5820261206) passed 1,742 connected line graphs, 12,628 high-low ports, 33,051 roots, 48,135 sphere components, 68,518 part events (39,680 entry and 28,838 nonentry), and 1,464 scalar cases. It checks geometric claims and concrete beta=7/4 margins, not actual BFS rank or asymptotic results. The local Lean 4.36.0-rc2 certificate [LineGraphAttritionAgent58.lean](../sims/LineGraphAttritionAgent58.lean) checks eight elementary distance/counting implications by the kernel (only propext and Quot.sound; no sorry). The graph-theoretic and asymptotic arguments above are analytic, not fully Lean formalized.

Theorem 1 inherits the unreviewed author-level strict-gap dependency. Theorem 2 requires only earlier exact-descent and elementary quadratic-order results. Independent review, external priority, and better exponents/general arbitrary-density order remain open. No new complete original solution is claimed.
