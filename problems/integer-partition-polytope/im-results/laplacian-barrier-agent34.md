# Laplacian constructions: a sharp-order barrier and the optimal minimum-arc graph

**Agent 34, 3 December 2026. New analytic companion theorem.** This does not give a new universal lower bound for all integer partitions. It gives a lower bound and a sharp sparse classification for squarefree index-k constructions by simple directed Laplacians with uniform barycentric coefficients and a unique increasing coordinate in each alternative. In particular removing the factor k from the one-hub bound cannot be done within the saturated Laplacian method.

## 1. Necessary and sufficient conditions in the saturated family

Let k>=3, G be a loopless simple strongly connected digraph on k vertices, D its row Laplacian (diagonal outdegrees, off-diagonal -1 for outgoing edges), and w its positive primitive integral left-kernel vector, with distinct entries. Let N=sum w_i, x=1^k. The k alternatives x+D e_i are integral nonnegative partitions of N on the given support, their average is x, and ker D=R1.

Define pair expansion (P): every proper S subset V with |S|>=2 has a vertex outside S with at least two distinct outneighbors in S. Equivalently, activation with threshold two incoming-to-active outneighbors starting at any pair eventually activates all vertices.

(P) is NECESSARY for x to have exact index k, without a saturation assumption. If S violates it, z=D1_S has z_i>=-1 (outside S by failure of (P), inside S by nonnegative outflow). Then x+z and x+D e_i for i outside S are distinct alternatives with equal-weight mean x, by D1=0. Their number is k-|S|+1<k. Nonzero and distinct follow from ker D=R1.

If the column lattice is saturated, meaning DZ^k={z in Z^k:w^Tz=0}, (P) is sufficient and the supported fiber has exactly k+1 points. For y>=0 integral, w^Ty=N, write y-x=Dt with integral t and subtract min t_i from all entries. A positive-support set of size >=2 would violate y>=0 by (P). If the support is a singleton, an incoming edge to that vertex forces its positive entry to be exactly 1. Thus y=x or x+D e_i; rank k-1 forces all k alternatives in any convex representation.

Let tau_i be the number of spanning in-arborescences rooted at i (each nonroot has one outgoing parent edge, all paths reach i). The directed matrix-tree theorem and adjugate identity give adj(D)=1 tau^T. By the integer Smith normal form, the index of the column lattice in its saturation is the gcd of all rank-size minors, hence g=gcd_i tau_i and w=tau/g. Saturation is exactly g=1.

## 2. Stronger lower bound for every saturated construction

Write d_i^- for indegree. (P) implies d_i^->=2: with zero indegree no pair containing i can expand; with only one predecessor p, the pair {i,p} cannot expand. Also d_i^+>=2 by applying (P) to V\{i}.

Fix root h. A directed parking function is a nonnegative integral vector f on V\{h} such that for every nonempty T subset V\{h}, some i in T has f_i < number of outgoing edges from i into V\T. The number of these functions is tau_h. For completeness use a fixed edge order. Starting at burned set {h}, repeatedly select the first remaining edge from an unburned tail i to a burned head. If f_i is positive decrement it and discard the edge; otherwise burn i and record the selected edge as its parent. If not all vertices are burned, a stall contradicts the parking condition, since every edge from unburned vertices to the burned set was discarded. Conversely given a rooted arborescence, run this process, burning a vertex exactly on its tree-parent edge, and count the other discarded edges with that tail before burning; this reconstructs f. The reconstructed f is parking because the first burned vertex of any T has used its parent and all counted earlier edges into V\T. The constructions are inverse.

Every binary f whose value is zero on at least one predecessor of h is parking. If T=V\{h}, that predecessor supplies the condition; otherwise V\T has size at least 2 and (P) supplies a vertex with at least two outgoing edges into it. Consequently
```
tau_h >= 2^(k-1) - 2^(k-1-d_h^-) >= 3*2^(k-3).
N >= sum_h (2^(k-1) - 2^(k-1-d_h^-)) >= 3*k*2^(k-3)  (if saturated).
```
The explicit one-hub witness has N=k(5*2^(k-3)-1). Thus the saturated family is optimal in order at Theta(k 2^k); its optimal leading constant is between 3/8 and 5/8. This does not establish a matching lower bound for unrestricted N_k.

## 3. Complete minimum-arc structure for k>=8

Any (P) graph covers every unordered pair of vertices in some row's outneighbor set. Hence sum_i binom(d_i^+,2)>=binom(k,2). All d_i^+>=2. Convexity of binom(d,2), or moving one excess unit from a smaller to a larger degree, shows the least possible number of arcs is 3k-3: concentrating the k-3 excess units over the base degree two at a single vertex of degree k-1 attains pair-count equality, while fewer cannot. At equality the universal hub H is the unique high-degree vertex and each nonhub has outdegree two. All pairs involving H must be covered exactly once by the nonhub rows, so each has an edge to H and the remaining nonhub edges form a permutation. (P) starting with H plus a vertex forces this permutation to be a single directed cycle. All stationary weights are equal, so this graph cannot give distinct part sizes. Thus at least 3k-2 arcs are necessary.

Now suppose k>=8 and there are exactly 3k-2 arcs. Without a universal hub, maximal pair coverage is achieved by degrees k-2,4,2,...,2 (concentrate the excess as much as allowed); their pair count is binom(k,2)-(k-7), too small. Hence there is a universal hub H, one other vertex A of outdegree three, and all remaining vertices have outdegree two.

The pairs {H,v} require coverage by rows with an edge to H. Thus A has an edge to H, and at most one other vertex B lacks such an edge.

**Type I: every nonhub points to H.** The nonhub digraph must be strongly connected, because starting with H and one nonhub, activation is exactly reverse reachability through nonhub edges. Its only branching vertex A has outdegree two, all others outdegree one. Following the two paths from A, they merge and return to A, or return separately to A. Strong connectivity ensures all nonhub vertices lie on this union. If neither first successor is the merger, each has indegree one in the nonhub graph and outdegree two in the full graph, with incoming edges exactly from A and H; their stationary weights are equal. Distinctness therefore forces one branch to be the single edge from A to the merger and the other to pass through all remaining vertices. No loop is allowed. Consequently, relabeling, the nonhub graph is a directed cycle v_1,...,v_r (r=k-1), A=v_r, with one additional chord A->v_j, 2<=j<r. This is precisely the one-hub family.

**Type II: exactly one vertex B lacks an edge to H.** The nonhub edges from H-neighboring vertices cover all r pairs {H,v} exactly once. Their digraph has indegree one everywhere, outdegree two at A, zero at B and one elsewhere. It is a disjoint union of cycles and one cycle with a single outward branch from A to terminal B. (P) with H and a vertex on the special component excludes any separate cycle: its vertices require their own successor active and cannot activate from outside. Write c>=2 for the main cycle length, b>=1 for the branch length in vertices other than A, c+b=r. Starting with H and a cycle vertex, the whole cycle activates but the branch cannot start unless B's two outneighbors both lie on the cycle. This condition is also sufficient. Finally the main-cycle successor of A and the first branch vertex (possibly B) each have incoming H and A and outdegree two. Distinct stationary weights force B to target the cycle successor (otherwise their weights are equal). Label the main cycle v_1,...,v_c=A, with v_1 the successor of A, and the branch u_1,...,u_b=B. Then B's two targets are v_1 and v_j with 2<=j<=c. These are all viable distinct-weight minimum-arc patterns, subject to checking whether weights happen to coincide elsewhere.

## 4. Every nonsaturated viable sparse pattern has index two

Here the argument handles the fractional potential directly, so the saturation hypothesis cannot merely be dropped to obtain smaller sparse weights.

For Type I the modulus is g=2^d-1 with d=gcd(r,j), as established in the one-hub theorem (or from Dt integer, t_H=0, t_i congruent to 2^(i-1)t_1, and the two final congruences (2^r-1)t_1=0 mod 1 and (3*2^(r-1)-1-2^(j-1))t_1=0 mod 1). If g>1, let t_i be the centered residue of 2^(i-1)/g mod 1, t_H=0. The sequence repeats every d, with sum zero per period. All ordinary cycle rows 2t_i-t_(i+1) are integers in {-1,0,1}; at A, t_r=t_j and the chord row 3t_r-t_1-t_j=2t_r-t_1 also lies there. The hub row is zero. Thus 0!=z=Dt in {-1,0,1}^k and x is the midpoint of x+z and x-z, both supported partitions.

For Type II put t_H=0, denote the main-cycle and branch potentials by t_i and s_l, and put M=3*2^(c-1)-1. Modulo 1 the ordinary equations and the equation at A imply
```
t_i = 2^(i-1) t_1,    s_l = 2^(l-1) M t_1  (mod 1).
```
The only remaining equations, at H and B, are
```
(2^b M - 2^(c-1)) t_1 = 0 mod 1,
(2^b M - 1 - 2^(j-1)) t_1 = 0 mod 1.
```
Indeed the hub coefficient is the sum (2^c-1)+(2^b-1)M. Thus the number of fractional classes modulo integral potentials and constants, which is exactly the column saturation index, is g=gcd(2^b M-2^(c-1),2^b M-1-2^(j-1)). This g is odd (the second argument is odd). If g>1, choose t_1=1/g and all displayed potentials as centered residues modulo 1. They give integral z=Dt. Every ordinary row has magnitude less than 3/2. At B, |2s_b-t_1-t_j|<2. At A, since t_c is a centered multiple of 1/g, -3/2 < 3t_c-1/g < 3/2, whence |3t_c-1/g-s_1|<2. For the hub, use a telescoping identity: if q_l is the uncentered fractional part of 2^(l-1)q, its centered value is q_(l+1)-q_l. Thus the sum of centered values along each of the two doubling chains is strictly between -1 and 1, giving |z_H|<2. All rows are integral, so z lies in {-1,0,1}^k and is nonzero (t_1 noninteger and t_H=0, ker D=R1). Again x has index two.

Combined with Section 1 this proves an exact criterion for these two sparse families: if the stationary weights are distinct, the squarefree center has index k precisely when saturated, and otherwise has index two. In particular no nontrivial gcd cancellation works at the minimal viable arc count.

## 5. Optimal total among minimum-arc constructions

For Type I saturated the rooted-hub count is 3*2^(r-1)-1-2^(j-1). This follows by choosing an outgoing edge at every nonhub and excluding the two mutually exclusive directed cycles. The hub's stationary weight equals this count, and N=k*tau_H since all nonhubs point to H. Its minimum is k(5*2^(k-3)-1) at j=r-1, which is saturated because gcd(r,r-1)=1 and has distinct weights (one-hub theorem).

For Type II the three possible nonhub cycles all contain A, and their lengths are c, r and r-j+1. Choices making them occur are disjoint, so
```
tau_H=3*2^(r-1)-2^b-1-2^(j-1)
     >= 5*2^(r-2)-3,
```
using 2^b+2^(c-1)<=2^(r-2)+2 for b,c-1>=1 with b+c-1=r-1. The hub balance now gives N=k*tau_H+tau_B in the saturated case. By Section 2 tau_B>=3*2^(k-3)>2k for k>=8. Hence N>k(5*2^(k-3)-1). The nonsaturated case has index two and cannot compete. This proves that the one-hub chord to the penultimate vertex is optimal among all loopless simple strongly connected directed-Laplacian constructions on k distinct sizes with the minimum 3k-2 arcs, for every k>=8.

## 6. General multichord obstruction

For completeness the Type I proof extends partly to multiple chords from v_r into earlier v_j. The modulus is g=gcd(2^r-1,(2+q)*2^(r-1)-1-sum_j 2^(j-1)), where q is the number of chords. If any divisor m>1 of g has multiplicative order d=ord_m(2)<r, take centered residues t_i of 2^(i-1)/m, t_H=0. Their sum is zero by the telescoping identity above and periodicity. Ordinary rows are integral in {-1,0,1}; the last row is integral but may have larger magnitude. Change all signs if necessary so the last row is nonnegative. Then x+Dt is a supported alternative with t periodic of period d; the positive maximum M0 of t is attained at least r/d times. Using t plus e_i for all i with t_i<M0, with positive coefficients 1 and M0-t_i respectively normalized to sum 1, gives a convex representation of x because t+sum_i(M0-t_i)e_i=M0*1. The number of alternatives is at most k+1-r/d<k. Thus a nonsaturated multichord construction with a proper-period torsion divisor cannot yield exact index k (even if collision-free). The general nonsaturated case with full-period torsion is open here.

## Diagnostics and scope

`sims/laplacian-barrier-agent34.py` checks 91 one-chord patterns and 455 two-target branch patterns (k=4..16) with exact cofactor determinants, the arborescence lower bound, sparse total comparisons, and explicit midpoint certificates for all 34 + 51 nonsaturated patterns. All passed. Computation is not used in the proof. The matrix-tree theorem, Smith normal form, and parking-function bijection are classical tools; the derived barrier and sparse classification concern the current new partition construction. Independent review and scoped novelty assessment pending. The unrestricted exact N_k and whether the factor k can be removed outside this framework remain open; no new original-problem count.
