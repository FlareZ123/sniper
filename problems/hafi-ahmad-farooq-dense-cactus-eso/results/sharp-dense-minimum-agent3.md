# Exact minimum elliptic Sombor index of dense cacti

Agent 3, 2026-12-13. Author-level complete sharp-bound theorem; independent reviews and source priority check pending.

## Source and scope

Sabeel-e-Hafi, Sultan Ahmad, Rashid Farooq, "Bounds for maximum, second maximum and minimum elliptic Sombor index of cacti", Kuwait Journal of Science 54(1) (2027), article 100686, DOI https://doi.org/10.1016/j.kjs.2026.100686 (publisher record: https://www.sciencedirect.com/science/article/pii/S2307410826001562). The accessible abstract, indexed before 2026-12-13, explicitly leaves the lower bound for k>=2 and 2k+1<=n<3k unresolved, after resolving n>=3k. It also mentions a structural conjecture in the unresolved range; its precise full statement is not available in the accessible abstract and the full PDF could not be retrieved. We solve the explicit lower-bound question and classify every equality case. We do not assert that the unnamed-in-the-abstract structural conjecture is identical to our theorem. In particular, if it predicts only a chain, that prediction would be false; see the n=18,k=7 example below. Related work on the ordinary Sombor index (a different weight) and on maximizing ESO among unrestricted l-cyclic graphs does not solve this minimum problem.

## Theorem

Let G be a connected simple cactus (any two cycles have at most one common vertex) of order n with exactly k cycles, k>=2, 2k+1<=n<3k. Its elliptic Sombor index is

    ESO(G) = sum_{uv in E(G)} f(d_u,d_v),
    f(i,j) = (i+j) sqrt(i^2+j^2).

Set s=n-1-2k, x=3k-n, so s>=0, x>=1, x+s=k-1. Write

    Delta(i,j)=f(i,j)-f(i,2)-f(j,2)+f(2,2),
    g(d)=d[f(d,2)-f(2,2)/2],
    C=Delta(3,3)=26 sqrt(2)-10 sqrt(13),
    A=Delta(3,4)-C,
    B=Delta(4,4)-2 Delta(3,4)+C,
    eps=A-C,
    I0=(k+2)g(2)+2s g(3)+x g(4).

In particular Delta(3,4)=35-5 sqrt(13)-12 sqrt(5)+8 sqrt(2) and Delta(4,4)=40 sqrt(2)-24 sqrt(5). We have A>B>eps>0 and C>0.

The exact minimum is

    min ESO = I0+C s+P*,

where for k=2 (necessarily n=5), P*=0; for k>=3,

    P0=C(k-2)+A(2x-2),
    if x=1: P*=P0+A;
    if x>=2:
        tau=max(0,min(x-2,s-x+1)),
        u=max(0,x-s-1+tau),
        P*=P0-eps tau+B u.

For convenience set tau=u=0 if x=1. The equality graphs are precisely the following:

* For k=2, two triangles sharing one vertex.
* For k>=3, take any tree on k triangle-nodes of degree at most 3. Color x of its edges S, the remaining s edges B. At each triangle use distinct vertices for its incident tree edges. For an S edge identify the chosen endpoints of the two triangles (one shared vertex); for a B edge join them by one bridge. The resulting graph is a cactus of order 3k-x. All edges B or S must satisfy these four numerical conditions on the colored tree:
  1. exactly tau nodes of degree 3;
  2. every degree-3 node has three B edges;
  3. precisely min(tau+2,x) leaf nodes have an S edge;
  4. precisely u degree-2 nodes have two S edges.

The construction below shows the family is nonempty for every admissible pair (n,k). These conditions characterize all equality cases, not just some attaining examples.

## 1. Exact degree decomposition

Direct differentiation on the positive quadrant gives

    f_xy(x,y)=(x+y)(x^2-xy+y^2)/(x^2+y^2)^(3/2)>0.

Thus Delta(i,j) is nonnegative and nondecreasing in both variables on i,j>=2, vanishing if either is 2. This follows by integrating the mixed derivative over [2,i] x [2,j]. Also

    ESO(G)=sum_v g(d_v)+sum_{uv in E} Delta(d_u,d_v),

since each f(d_v,2) occurs d_v times and 2|E|=sum d_v.

Let c_v be the number of cycles containing v and b_v the number of bridges incident to v. Cactus cycles are edge-disjoint; every edge not in one of them is a bridge. Hence d_v=2c_v+b_v. Removing one edge from each cycle leaves a connected tree, so |E|=n-1+k. Put

    ell=sum_cycles (length-3),
    alpha=2g(2)-g(4), beta=g(4)-g(2), gamma=g(3)-g(2),
    K=beta-2gamma, q_v=g(d_v)-alpha-beta c_v-gamma b_v.

We have ell>=0, exactly s-ell bridges, sum c_v=3k+ell and sum b_v=2(s-ell). Therefore

    sum g(d_v) = I0+K ell+sum q_v.                         (1)

Here I0=alpha n+3 beta k+2 gamma s equals the expression in the theorem, by x+s=k-1. The three types (c,b)=(1,0),(1,1),(2,0), called canonical types, have q_v=0. All other types are quantitatively more expensive, as shown in Section 4. The defect budget accounts for possible edge residual savings, so (1) alone is not being used to assert the structure.

## 2. Optimize the canonical family

If ell=0 and every vertex is of canonical type, all cycles are triangles, every vertex lies in a cycle, and every bridge joins two distinct cycles with endpoints of type (1,1). A type (2,0) vertex belongs to exactly two triangles and serves as a shared vertex. Each triangle has at most three such connections, at distinct vertices. The graph of triangles with an edge for each such bridge or shared vertex is connected, and has s+x=k-1 edges: the number of shared vertices is 3k-n=x. It is consequently a tree (the edge count also rules out multiple edges or loops). Conversely the colored-tree construction in the theorem realizes exactly this family. The graph has k triangles and n=3k-x vertices; contracting its tree of blocks rules out any extra cycles.

Each bridge has residual C. At a triangle let a be the number of S connections (degree 4), b the number of B connections (degree 3), r=a+b (so 1<=r<=3). Its three edges contribute exactly

    P(a,b)= C binom(r,2)+A a(r-1)+B binom(a,2).             (2)

Indeed the residual values for a colored pair BB, SB, SS are C,C+A,C+2A+B respectively. Pairs with degree 2 contribute zero.

We optimize the sum P over all colored subcubic trees. Let t count nodes of degree 3, E_S count S leaves, z=sum of a over degree-3 nodes, U=sum binom(a,2). Then

    sum binom(r,2)=k-2+t,
    sum a(r-1)=2x-E_S+z,
    E_S<=min(t+2,x),
    U>=max(0,2x-k+t-z)=max(0,x-s-1+t-z).

The first two are by r=1,2,3 and sum r=2k-2. The tree has t+2 leaves. For k>=3 each S edge meets at most one leaf, which proves E_S<=x. For the last bound, U>=sum (a-1)_+ and at least t-z nodes have a=0 (among trivalent nodes), giving U>=2x-(k-t+z).

Consequently P>=P0+Psi(t,z), where

    Psi(t,z)=-eps t+A z
             +A max(0,t+2-x)
             +B max(0,x-s-1+t-z).                         (3)

For fixed t, the last max can decrease by at most z relative to z=0. Since A>B, (3) is strictly larger for z>0 than for z=0. The remaining piecewise-linear function in t>=0 has slope -eps until the first of the breakpoints x-2 and s-x+1, and positive slope after that first breakpoint (A,B>eps). If a breakpoint is nonpositive the slope is positive from the start. Therefore the unique minimizing t is tau above when x>=2, and t=0 when x=1. With x>=2 the max involving t+2-x vanishes at tau, and the other equals u. For x=1 the first max contributes 1, the other vanishes. This proves P>=P* and the four necessary equality conditions. Since C,A,B are positive, equality in the elementary bounds also requires E_S=min(tau+2,x), U=u; z=0 makes U count precisely the SS degree-2 nodes. Conversely these four conditions force equality by the exact identities.

Attainability:
- x=1: take a path, with its one S edge at an endpoint and all other edges B.
- x>=2, tau=0: take a path starting and ending with S. If s>=x-1, separate all S edges by B edges, distributing the remaining B edges in these gaps. If s<x-1, use s single B edges separating s+1 nonempty runs of S edges (including s=0, one run). This gives u=max(0,x-s-1).
- tau>=1: then x>=tau+2 and s>=x+tau-1. Begin with a tree having tau degree-3 nodes, tau+2 leaves, no degree-2 nodes (start with a claw and iteratively replace a leaf by a trivalent node with two new leaves). Color its 2tau+1 edges B. Subdivide each leaf-edge into a B edge followed by an S edge toward the leaf. The resulting tree has x0=tau+2 S edges and s0=2tau+1 B edges. For each of the x-x0 additional S edges, replace any B edge by a B-S-B path, adding one B and one S. Add the remaining s-(x+tau-1) B edges by subdividing B edges. All trivalent nodes remain BBB, all leaves S, and no SS degree-2 node arises. The construction has k nodes and u=0 (since tau<=s-x+1).

The case k=2 is exceptional in the E_S<=x inequality. It has s=0,x=1, n=5, and the two triangles sharing one vertex are the only cactus, with zero edge residuals. The rest of the proof assumes k>=3.

## 3. Global edge-residual bound, including noncanonical cacti

We show that any noncanonical structure cannot beat the canonical optimum. This section does not assume that the graph of cycles is a tree when cycles share multiple incidences at a vertex or when off-cycle vertices occur.

Write

    n0=#{v:c_v=0}, Z=sum_v (c_v-2)_+,
    r_v= b_v                  if c_v != 1,
         (b_v-1)_+             if c_v = 1,
    R=sum_v r_v.

Assign a color to every vertex occurrence along every cycle: S for c_v>=2, B for c_v=1,b_v>=1, and 0 otherwise. Its degree is respectively at least 4,3,2. Every cycle contains a colored occurrence because k>=2 and G is connected. The original totals of S and B occurrences are exactly

    S_original=2(x+ell+n0)-Z,
    B_original=2(s-ell)-R.                                  (4)

For the first identity, sum_{c>=2}(c-1)=3k+ell-(n-n0)=x+ell+n0 and c=2(c-1)-(c-2). The second follows because each c=1 vertex with b>=1 contributes one B occurrence, and R is the remaining sum of bridge incidences.

Replace degree on each cycle occurrence by its color lower bound (4,3,2). Monotonicity of Delta shows the actual cycle residual sum is at least this colored sum. Shorten each cycle of length L to a virtual triangle by deleting L-3 occurrences in cyclic order, retaining at least one colored occurrence. This is only an accounting operation, not a graph transformation. In a deletion replace the two edges through the deleted occurrence by one between its neighbors; the added residual is at most Delta(4,4) and the removed residuals are nonnegative. Thus the original cycle residual is at least P_virtual-Delta(4,4)ell, with P_virtual the sum (2) over the virtual triangles. By (4), if A' is their number of S occurrences and T their total colored occurrences, then, writing a'=A'-2x and e=T-(2k-2),

    |a'|<=2ell+2n0+Z,
    |e|<=2n0+Z+R+ell.                                       (5)

We also need the bound on E'_S, the number of virtual triangles whose sole colored occurrence is S. Before deletion, for each shared vertex v let l_v count the cycles whose sole colored occurrence is at v. If l_v=c_v and b_v=0, all cycles through v have no connection anywhere else. Connectedness implies the entire graph is a bouquet of k=c_v>=3 cycles at this vertex; in this exception Z>=1. Otherwise l_v<=c_v-1+1_{b_v>=1}. Summing, and charging the possible bouquet exception to Z, gives E_S_original<=x+ell+n0+R+Z. Each virtual S-leaf that was not originally such a cycle required deletion of at least one colored occurrence. At most ell such leaves can be created. Hence

    E'_S<=x+zeta, zeta=2ell+n0+R+Z.                          (6)

For the virtual triangles define t,z,U as before, and use only 1<=r<=3, not any tree property. The exact identities become

    sum binom(r,2)=T-k+t,
    sum a(r-1)=A'-E'_S+z,
    # degree-1 virtual triangles=2k-T+t.

As before U>=max(0,A'-k+t-z). Combining the leaf-count identity with (6), and substituting (5), gives

    P_virtual >= P0+(C+A)e+A a' -eps t+A z
                 +A max(0,t+2-x-e-zeta)
                 +B max(0,x-s-1+a'+t-z).

Compare to (3) using the 1-Lipschitz property of max(0,y), and use Psi(t,z)>=P*-P0 (valid for all real t,z>=0). We obtain

    P_virtual >= P* - (C+2A)|e| - (A+B)|a'| - A zeta.        (7)

This argument handles long cycles, cycle branching and arbitrary connections through off-cycle vertices uniformly.

For bridges, a bridge whose endpoints are on cycles has endpoint degrees at least 3 and residual at least C. At most R bridges have an off-cycle endpoint, since their number is at most the sum b_v over c_v=0. All residuals on the exceptional bridges are nonnegative unless an endpoint is a leaf. In a graph of this order a leaf has a unique neighbor of degree d>=2. Its negative residual is bounded by

    -Delta(1,d) <= d.                                      (8)

To see (8), f_x(x,d)=sqrt(d^2+x^2)+(d+x)x/sqrt(d^2+x^2)
<=d+x+x+x^2/d<=d+3x for 1<=x<=2<=d. Integration gives f(2,d)-f(1,d)<=d+9/2, and f(2,2)-f(1,2)>9/2. Charge 4 of the loss in (8) to the leaf and the remaining possible (d-4)_+ to its neighbor. A neighbor of degree d has at most b_v leaf edges. Thus

    sum_bridge Delta >= C(s-ell-R)
                         -sum_v [4*1_{d_v=1}+b_v(d_v-4)_+].

Combining with the cycle bound, (5)-(7), and collecting coefficients yields

    sum_edges Delta >= Cs+P* -L_ell ell-L_0 n0-L_Z Z-L_R R
                       -sum_v[4*1_{d_v=1}+b_v(d_v-4)_+],

where

    L_ell=2C+6A+2B+Delta(4,4) < 11,
    L_0=2C+7A+2B < 8.1,
    L_Z=C+4A+B < 4.5,
    L_R=2C+3A < 3.7.                                      (9)

All constants are explicit radical numbers; their strict inequalities are certified in the next section. Equation (7) and the coefficient collection have deliberately conservative losses.

## 4. Strict defect certificate

For every vertex with d=2c+b>=1 define

    loss(c,b)=8.1*1_{c=0}+4.5*(c-2)_+ +3.7*r
                  +4*1_{d=1}+b(d-4)_+,

with r=b if c!=1, otherwise (b-1)_+. We claim

    q(c,b)=g(d)-alpha-beta c-gamma b >= loss(c,b),            (10)

with equality only at (1,0),(1,1),(2,0).

For d<=6 there are finitely many pairs. The canonical types have both sides zero exactly; for all others the following *strict integer lower bounds* for q-loss follow directly from the radical formula (the exact rational interval checker is included):

| d | c | b | q-loss > |
|---:|---:|---:|---:|
|1|0|1|21|
|2|0|2|6|
|3|0|3|2|
|4|0|4|20|
|4|1|2|18|
|5|0|5|61|
|5|1|3|61|
|5|2|1|44|
|6|0|6|134|
|6|1|4|136|
|6|2|2|121|
|6|3|0|107|

To make every finite radical check reproducible without a numerical approximation assumption, for each radicand m replace sqrt(m) by the rational interval [floor(sqrt(m 10^24))/10^12,(floor(sqrt(m 10^24))+1)/10^12], with integer square root; if its square is exact, use a singleton. For every signed linear combination choose the correct lower or upper endpoint according to coefficient sign. The accompanying certificate checks the displayed strict bounds, A>B>eps>0, C>0, K>11, K<22, gamma<26, alpha<0, f(2,2)/2<6, f(2,2)-f(1,2)>9/2, and (9). All comparisons terminate with disjoint rational intervals. No finite graph search is part of the proof.

For d>=7, g(d)>=d^3+2d^2-6d (since sqrt(d^2+4)>=d). Also q=g(d)-alpha-gamma d-Kc, so c<=d/2, alpha<0, gamma<26, K<22 give

    q >= d^3+2d^2-43d.

On the other hand r<=b<=d, and loss<=8.1+4.5d/2+3.7d+d(d-4)<=d^2+3d+9. The difference is at least d^3+d^2-46d-9, which for d=7+t, t>=0, equals t^3+22t^2+115t+61>0. This proves (10) at every degree. The accompanying Lean file kernel-checks this polynomial implication and the core linear counting identities; the graph and analytic parts above are not claimed to be formally verified.

Finally (1), (9), (10) imply

    ESO(G) >= I0+Cs+P*+(K-11)ell+sum_v(q_v-loss(c_v,b_v)).

Since K>11, equality forces ell=0. Since every summand is nonnegative and strict on a noncanonical type, equality forces every vertex canonical. Section 2 then proves the exact equality conditions and supplies attaining examples. This completes the proof for all dense orders and all k.

## 5. A genuinely branching extremal cactus

For k=7,n=18, s=x=3, we have tau=1,u=0. Start with a central triangle, connect each of its three vertices by a bridge to another triangle, then attach an end triangle by a shared vertex to each of those three triangles, using a distinct vertex from the bridge endpoint. This realizes a colored claw with each arm B-S. Its value is lower than every canonical colored path by eps=A-C>0 (the path has t=0 in (3)). Every noncanonical graph has strictly larger value by the defect certificate. Thus all minimizers at these parameters necessarily branch in the triangle tree. More generally tau specifies exactly how many trivalent nodes every minimum has.

## Evidence and limits

The analytic proof is all-order. The Python certificate uses exact integer radical arithmetic and rational intervals; an optional independent finite diagnostic enumerates unlabeled cacti by adjoining a bridge or a leaf cycle, adapted from Agent 8's existing census. It verifies both the claimed minimum and equality conditions. The Lean file supplies six elementary algebraic certificates, not a full formalization. Independent reviews of the exact manuscript and further priority/source checks are needed before internal verification. The publisher abstract establishes the explicit unresolved bound and the definition; full conjecture text is missing, so do not equate its structural wording with this theorem without obtaining it.
