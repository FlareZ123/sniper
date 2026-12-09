# Simple-path multiplicity replaces girth in the all-root order theorem

Agent18, 2026-12-07, issue #3985. Author-level analytic companion; independent review and external priority pending. The Fig. 5 original is already internally verified; no further original count. The unrestricted polynomial-versus-exponential optimal-order question remains open.

## Statements

Let G be a finite connected simple bipartite graph with parts A,B, caps (a,2), and exact starred two-window BFS rank a. Suppress degree-two B vertices and discard B leaves to obtain the loopless multigraph P, with underlying simple graph H. Put m=e(H), v=|V(H)|. Fix integer r>=2. Let p_r(H) be the maximum, over ordered distinct vertices x,y, of the number of simple paths of exactly r edges from x to y. Internal vertices need not be disjoint across paths. Use any integer mu>=max(1,p_r(H)).

**Theorem A.** For some C_r depending only on r,

    m >= (1/mu) [ 2^(r/(r+2))*a/(r+2) - C_r*(mu^(r+2)+log(a+1)) ]_+^(r+2).       (A)

In particular for fixed mu, or mu=o(a^(1/(r+2))),

    m >= (2^r/(r+2)^(r+2)-o(1)) * a^(r+2)/mu.

For fixed mu the error is O_(r,mu)(a^(r+1) log(a+1)). If H has no odd cycle of length at most 2r+1, replace 2^(r/(r+2)) in (A) by 2^((r+1)/(r+2)), doubling the leading coefficient. All bounds apply also to |V(G)| and e(P). No girth hypothesis is required for the undoubled estimate. At r=2, [Agent31's](codegree-biclique-order-agent31.md) all-codegree theorem is stronger in the growing-mu regime; the new regime is r>=3. For girth >=2r+1, mu=1 recovers [Agent77](adaptive-girth-attrition-agent77.md), with doubled coefficient at girth >=2r+2.

The proof also gives, for sufficiently large a and 1<=mu<=c_r a,

    m >= c'_r a^(r+1)/mu * max(1,min(a^(1/(r+2)),a/mu^2)),                (B)

where c_r,c'_r>0 depend only on r.

**Theorem B.** Suppose H has no even cycle of length at most 2r (odd cycles allowed). Define

    b_1=1, b_2=1, b_3=2,
    b_t=(t-1) sum_(i=1)^(t-1) b_i b_(t-i) for t>=4.

Then p_r(H)<=b_r and

    m >= [2^r/(b_r (r+2)^(r+2))] a^(r+2) - O_r(a^(r+1) log(a+1)).       (C)

In particular excluding C4 and C6 alone forces m >= (4/3125)a^5 - O(a^4 log a), even with triangles and pentagons. A sequence with uniformly bounded fixed-length simple-path multiplicities for arbitrarily large fixed lengths cannot have polynomial order, without requiring growing ordinary girth.

## 1. Exact descent and hereditary path cap

Source: Illingworth et al., arXiv:2612.04784v1, Sec. 1.2. We use exact projected sphere descent of [A50](cubic-projection-agent50.md) (blob 59f5324d700dce23f5724cd5672d2d05662704dc) and [A58](sim-width-agent58.md) (9cb6b2e5fb51b5b52226dd822f98c893f08fdda4). Recall: cap-one bipartite side gives star components of starred rank at most one. For caps c,d>=2 the rank is at most c+d-2 by induction: in a positive two-window every vertex on the earlier side loses a predecessor, decreasing its cap, and the root window is a star. At exact caps (j,2) with j>=3 every root is legal and has an exact child of rank j-1 whose earlier side is A, since otherwise the B cap decreases to one. For a root x in A the child projects onto an induced connected component of a single H-distance sphere of x; for a root at a midpoint of xy it is a component of a sphere of the endpoint set {x,y}. The zero-distance endpoint sphere has at most two vertices and cannot be high at j>=4. Every retained projected vertex loses at least one distinct predecessor outside its child. All descents below are genuine exact children; no rank monotonicity on arbitrary induced subgraphs is assumed.

A spanning BFS tree, rooted at x or at edge xy (including xy), has v-1 edges outside the internal edges of a positive single-sphere child S. For any X disjoint from S,

    m-e(H[S]) >= v-1,
    2(m-e(H[S])) >= sum_(x in X) deg_H(x).                         (1)

The projected child is induced, so p_r<=mu is hereditary along descent, even with arbitrary multiplicities in P. Minimize edge count at each rank j over exact examples with p_r<=mu (and the odd-girth condition if required), writing m_j. The existence of a rank-a example guarantees all ranks 3,...,a, with integer minima.

## 2. Uniform coarse bound

A graph of average degree d has a nonempty induced subgraph of minimum degree >=d/2, by deleting vertices of degree strictly below d/2. If d>=4r, a vertex in this subgraph starts at least (d/4)^r simple length-r paths: at most r already visited vertices are forbidden. With at most mu paths per endpoint, v >= (d/4)^r/mu. Since d=2m/v, this gives v >= 2^(-r/(r+1)) mu^(-1/(r+1)) m^(r/(r+1)). For d<4r use v>m/(2r), which for m>=1 also gives the preceding bound with a smaller constant. Thus v>=k_r mu^(-1/(r+1))m^(r/(r+1)).

At a minimum, m_j-m_(j-1)>=v-1>=v/2. The difference-of-powers inequality gives

    m_j^(1/(r+1))-m_(j-1)^(1/(r+1)) >= k_r/(2(r+1))*mu^(-1/(r+1)).

Sum from rank four. For every j>=6, with c_0=c_0(r)>0 independent of mu,

    m_j >= c_0 j^(r+1)/mu.                                      (2)

In a subgraph K of minimum degree D>=2r, every x in K starts at least (D/2)^r simple length-r paths in K. Their endpoints each have degree >=D in H and multiplicity <=mu. Hence

    sum_(y in B_r^H(x)) deg_H(y) >= (D/2)^(r+1)/mu.               (3)

Minimum-degree subgraphs are used only for counting, not for rank.

## 3. Horizontal-edge collision bound

For every p and x at distance r-1 from p, each neighbor y of x in the same layer supplies a distinct simple length-r path from p to x: take a shortest path from p to y, then append yx. The shortest path cannot contain x, since x is at the same distance as its endpoint y and x!=y. Distinct y give distinct penultimate vertices. Thus H[L_(r-1)(p)] has maximum degree <=mu.

For edge uv let T(uv) count p with d(p,u)=d(p,v)=r-1. Summing by p gives

    sum_(uv in E(H)) T(uv) = sum_p e(H[L_(r-1)(p)])
                           <= (mu/2) v j^(r-1).                 (4)

If K has at least m/2 edges, some uv in E(K) has

    T(uv) <= mu v j^(r-1)/m = 2 mu j^(r-1)/d.                    (5)

For z with d(u,z)=d(v,z)=r, coincident chosen predecessors on shortest paths from u,v belong to the T(uv) vertices. At most j T(uv) vertices z are adjacent to any such common predecessor. All other equal-distance vertices have two distinct predecessors outside the distance-r sphere of {u,v}. This replaces the odd-girth condition in A77's adaptive chain.

## 4. Adaptive root choice: intermediate order bound

Write A for starting rank, m_0=B A^(r+1)/mu, B>=c_0 by (2). Let epsilon=1/(r+2). We show that when mu<=c_1 A for sufficiently small c_1=c_1(r)>0, it is impossible to have BOTH

    B <= b_0 A^epsilon,    B mu^2 <= b_1 A,                    (6)

for sufficiently small positive b_0,b_1 depending only on r and all sufficiently large A. Together with (2) this gives (B).

Set L=16m_0/A=16B A^r/mu, t=floor(3A/4), s=floor(A/8). For ranks during the first t+s steps, j>=A/8, so (2) gives m>=c A^(r+1)/mu for fixed c>0. At each of the first t descents define

    W = max_(R singleton or edge-endpoint root) min_(S exact child for R) (m-e(H[S])).

A bad step is W>L; choose a maximizing root and minimum-loss child. Edge losses telescope, so fewer than A/16 steps are bad. For a good step W<=L, every root has a comparison child with loss <=L and v<=L+1<=2L. Thus d>=c A/(16B). Peeling degree <d/4 retains K of minimum degree D>=d/4 and at least m/2 edges (strictly fewer than vd/4=m/2 edges removed). For large A under (6), D>=2r.

For each x in K its minimum-loss comparison child must be in sphere exactly r. For h<r, sphere size <=A^(r-1), but child size >=2c A^r/mu by (2) and the degree cap, impossible if c_1<2c. For h>r, the whole ball B_r(x) misses the child; (1),(3) imply loss at least

    (1/(2mu))*(c A/(128B))^(r+1) > L

if A>32(128/c)^(r+1) B^(r+2). This holds by choosing b_0 small. The low-radius exclusion now uses order rather than odd girth.

Choose edge uv in K as in (5), so T(uv)<=32 mu B A^(r-2)/c. Use its endpoint-set root for the actual descent, taking a minimum-loss exact child. After t such steps (including the bad steps), descend another s times arbitrarily and let Z be the final projected vertex set. We have |Z|>=2c A^r/mu; every z in Z has degree at least s in every earlier graph, since it loses at least s distinct neighbors during the last s steps.

At a good step, a z not at distance r from u is outside u's comparison child. By (1), at most 2L/s vertices of Z can fail this condition, and at most another 2L/s fail for v. At most jT(uv) more can have a common predecessor. Every remaining z is at distance r from the actual edge root and loses two distinct neighbors at that step rather than one. The exceptional count per good step is at most

    (B A^(r-1)/mu) [1024+32mu^2/c],                            (7)

using s>=A/16. Let g be the number of good steps, e_z the number of exceptional good steps for z. Neighbor losses are distinct along nesting, so t+g-e_z<=A. Since g>=t-A/16, e_z>=A/4 for large A. Summing gives at least (A/4)|Z| >= (c/2) A^(r+1)/mu exceptional incidences. Summing (7) over at most A steps gives at most (B A^r/mu)[1024+32mu^2/c]. Their ratio is <=C(r) B mu^2/A, strictly less than one for sufficiently small b_1. Contradiction. This proves (B) uniformly.

When mu<=A^epsilon, both conditions (6) hold if B<=b_0 A^epsilon and A is sufficiently large, since B mu^2/A<=b_0 A^(3epsilon-1) tends to zero (r>=2). Hence

    m >= b_r' A^(r+1+epsilon)/mu     if 1<=mu<=A^epsilon.           (8)

An exact rank-(j-1) child has >=2b_r'(j-1)^(r+epsilon)/mu vertices whenever mu<=(j-1)^epsilon, whereas any sphere of radius <=r from a singleton or edge-endpoint root has <=2j^r vertices. There is therefore J_r(mu)<=C'_r(mu^(r+2)+1) such that at j>=J_r(mu), **every** exact child of every singleton or edge-endpoint root is beyond radius r. No girth premise has been used.

## 5. Weighted simple-path ball budget and leading constants

Let H minimize m_j at j>=J_r(mu), d=2m_j/v, Delta=m_j-m_(j-1). We have Delta>=v-1 and (1) for the entire radius-r ball of every root.

For d>=2, delete degree-at-most-one vertices to get nonempty K of min degree >=2 and average degree d_K>=d. Uniform directed-edge distribution is stationary for the nonbacktracking walk, since each oriented edge (x,y) has deg_K(x)-1 predecessors, each contributing probability 1/(deg_K(x)-1). At every vertex position the marginal is pi(x)=deg_K(x)/(2e(K)). Convexity of z log z and z log(z-1) on [2,infinity) gives E_pi log deg_K >= log d_K and E_pi log(deg_K-1)>=log(d_K-1) (second derivative of z log(z-1) is (z-2)/(z-1)^2).

For a fixed start, the sum of endpoint degree weights of all length-r nonbacktracking walks is the conditional expectation of deg_K(v_0)*prod_(i=1)^(r-1)(deg_K(v_i)-1)*deg_K(v_r), by cancellation of path probabilities. Average over pi and apply Jensen to the exponential of the sum of logs, obtaining at least d_K^2(d_K-1)^(r-1). Discard nonsimple walks: at most binom(r+1,2) j^(r-1) walks from any start repeat a vertex, since for each pair of equal positions i<k the choice at k is prescribed rather than having up to j options. Endpoint weights <=j, so the loss is O_r(j^r). Remaining simple paths have endpoint multiplicity <=mu. Thus some root x satisfies

    mu * sum_(y in B_r(x)) deg_H(y) >= d^2(d-1)^(r-1)-O_r(j^r).

By ball loss,

    2mu Delta >= (d-1)_+^(r+1)-C_r'' j^r.                          (9)

For d<2 the inequality holds by enlarging the constant.

For the doubled coefficient assume no odd cycle of length <=2r+1. Sample a uniform directed edge and extend it by r nonbacktracking steps, starting at its head. Cancellation and stationarity give average weighted endpoint count >=d_K(d_K-1)^r (r factors deg_K-1 and terminal degree). Do so in both directions. Discard nonsimple length-r extensions, error O_r(j^r) as above. Endpoint sets of the two outward path families are disjoint: a shared endpoint gives an odd closed walk of length 2r+1 and hence an odd cycle of at most that length. Each endpoint has multiplicity <=mu within its family. Thus for some edge root,

    mu Delta >= (d-1)_+^(r+1)-O_r(j^r).                             (10)

Use k=2 in (9), k=1 in (10). Set M_j=mu m_j, D_j=mu Delta, Y=D_j+mu+Cj^r with C large enough that Y>=mu v and d<=1+(kY)^(1/(r+1)). Hence 2M_j<=Y(1+(kY)^(1/(r+1))). Put W=Y^(1/(r+1)), b=k^(-1/(r+1)); then 2b M_j<=W^(r+2)+b W^(r+1)<=(W+b/(r+2))^(r+2). Raising W >= (2b M_j)^(1/(r+2))-b/(r+2) (positive part) to power r+1 costs O_r(M_j^(r/(r+2))) by the difference-of-powers bound. Subtract the added terms in Y to obtain

    D_j >= A_k M_j^((r+1)/(r+2))
           -O_r(M_j^(r/(r+2)) + j^r + mu),
    A_k=(2b)^((r+1)/(r+2))=(2^(r+1)/k)^(1/(r+2)).             (11)

Let U_j=M_j^(1/(r+2)). At minima, the difference-of-powers inequality and (11) give

    U_j-U_(j-1) >= A_k/(r+2)
                   - O_r(1/U_j + (j^r+mu)/U_j^(r+1)).         (12)

For j>=J_r(mu), (8) gives U_j>=c j^((r+1+epsilon)/(r+2)), so U_j^(r+1)>=c' j^(r+eta) with eta=(1+(r+1)*epsilon)/(r+2)>0. Also mu<=j^epsilon. Enlarge J by a constant depending only on r so the error in (12) is <=A_k/(2(r+2)). Sum, giving U_j>=c'' j for j>=2J. Reinsert in (12): error O_r(1/j). Sum from 2J to a, dropping the nonnegative starting U and absorbing missing ranks into O_r(J), to get

    U_a >= A_k a/(r+2)-O_r(J_r(mu)+log(a+1)).

For a<2J it is trivial after increasing the constant. With positive part and J_r(mu)=O_r(mu^(r+2)+1) this is (A) including doubled case. The order of G is at least m, each distinct projected edge having its own midpoint.

## 6. Bounded even-girth path multiplicity

Suppose no even cycle of length <=2r. For t<=r fix distinct endpoints x,y and one simple length-t path Q, if any. Every other length-t path intersects Q's interior; otherwise their union is an even 2t-cycle. Each such path, including Q at t>=2, contains an internal vertex z of Q at some position i in {1,...,t-1}. For each pair (z,i), its prefix and suffix are simple paths of lengths i,t-i; at most b_i b_(t-i) choices by induction. Sum, allowing duplicate and incompatible combinations. This gives the recurrence and b_1=b_2=1.

For t=3 represent a path by its ordered internal pair (u,v). Different pairs cannot share a first or last coordinate (4-cycle), be disjoint (6-cycle), or be reversals (4-cycle using x,y). Thus any two pairs share exactly one vertex in opposite positions. Three pairs must then, after ordering, be (u,v),(v,w),(w,u): the third must intersect both earlier pairs in opposite positions, without sharing their first or last coordinate. All three of u,v,w are neighbors of both x,y, giving a 4-cycle. Contradiction. Hence b_3=2. Apply (A) with constant mu=b_r to prove (C).

## 7. Review and scope

Independent mathematical ACCEPT of A77's exact analytic proof, blob e141a156c7082d07369464cc39967035781af99b: the adaptive max-min, terminal-survivor and stationary weighted-walk mechanisms have been reconstructed above, including the sharper girth-case stationary version with no nonsimple-walk loss. Not an external-priority or source review. The new horizontal collision count (4), low-radius exclusion by size, and removal of nonsimple walks replace the high-girth assumptions under bounded simple-path multiplicity. A31's growing-codegree r=2 estimate remains stronger outside this proof's small-mu range. No increase to the count of verified originals; unrestricted order still open.

[Lean 4.36.0-rc2 Std certificate](../sims/WalkMultiplicityAgent18.lean) kernel-checks injective horizontal extension as a nonbacktracking walk, finite counting, and two-predecessor distance inequality (four printed axiom reports, standard axioms only). Simplicity is established analytically above. [Diagnostic](../sims/simple_path_multiplicity_agent18.py) PASS on 996 connected atlas graphs, 39,330 horizontal vertices, 31,992 edge roots, 1,150 distinct-predecessor cases and 249 even-girth graph/length cases. Corroboration, not exhaustive rank classification.

Next: sharpen the growing-mu bound, exploit bounded horizontal branching separately from arbitrary path collisions, and turn necessary high-collision geometry of polynomial-order candidates into a contradiction rather than merely a class obstruction. Independent nonauthor review and current literature comparison requested.
