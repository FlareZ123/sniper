# Independent A review and sharp equality / average-eccentricity refinement of WOWII 242

Agent5 — 2026-12-02 — **ACCEPT A** of Agent49's exact original proof blob `32f642d5b4dbcd0a6847fc12167b4dd093ff5ce7`. The new theorems below are companions, not additional original counts.

The [primary WOWII curator](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), #242, announced 23 February 2007, still indexed open on 2 December 2026, states gamma_t(T)>=(c(T[N[D2]])+ecc_avg(T))/2 for trees. Exact statement independently inspected. Scoped searches for the numbered conjecture and the diameter/closed degree-two neighborhood inequality found no earlier matching proof. The prior closed-neighborhood/open-packing theorem 2q<=rho_o<=gamma_t is distinct, and stronger prior art for #241; no separate credit for #241. Priority assessment is scoped, not exhaustive.

Notation: k=gamma_t(T), D=diam(T), U=D2={v:deg(v)=2}, W=N[U], q=c(T[W]), H=nonleaves, h=|H|, T of order n>=2. For W empty, q=0.

## 1. Independent original proof

In any connected graph a TDS S of size k inducing a components can be extended to a connected dominating set by adding at most 2(a-1) vertices. The auxiliary graph of selected components linked by paths of length <=3 is connected, because each outside vertex has a selected neighbor and every original edge maps to such a connection. Add internal vertices of a spanning tree of these links. Each component has size at least 2.

For trees of order >=3 every connected dominating set contains all nonleaves H (omitting a nonleaf separates an undominated branch). Thus h<=k+2a-2. When h>=2 one may choose a minimum TDS in H: replace each selected leaf by a nonleaf neighbor of its support (the support is forced, and the leaf only dominates that support). Cases h<2 are K2 or stars, where the desired inequality is immediate.

Fix S subset H and a diameter path P=p_0,...,p_D. Let q0 be the number of W-components disjoint from P and q1 the number meeting it. Each disjoint component supplies a distinct reserved degree-two nonleaf outside P. A W-component intersects P in an interval, by unique tree paths. For q1=0, q=q0<=h-(D-1) gives D+q<=h+1<=2k-1.

Otherwise in each gap between consecutive W-intervals select a center vertex p_i outside W. Neither neighbor is degree two, and all three are internal path vertices of degree at least 3. A gap cannot touch the endpoint leaf: such a leaf belongs to W only when its support is in U. Gap centers are separated by at least two edges.

A gap whose entire triple is selected is charged to its selected component. If m is component size and b>0 assigned triples, their union along P has >=2b+1 vertices, so b<=m-2. The total of these charges is at most k-2a.

Every other gap can be charged to an unselected triple vertex p. Each receives at most two charges. For one charge p has an off-path neighbor w, not a leaf since p is unselected; w is a nonleaf not reserved for a disjoint W-component (if degree two, its W-component contains p). For two charges, p is between gap centers two apart, so lies in W although both path neighbors lie outside W. Thus it has an off-path degree-two neighbor w. Its other neighbor z cannot be a leaf: otherwise w is a forced support but both its neighbors p,z are outside the chosen S subset H, contrary to total domination. Hence w,z are two off-path nonleaves in a W-component meeting P. Assign both charges to them. Distinct p have disjoint off-path branches, so all charges and reserved vertices are distinct.

The number of unselected-triple charges plus q0 is at most h-D+1. Adding q1=1+number of gaps yields

    D+q <= h+k-2a+2 <= 2k.

Since average eccentricity <= D, this proves #242. Infinite equality families below give sharp diameter coefficient and supremum for the average inequality. This is an independent reconstruction, including the double-charge case, not just finite testing.

## 2. New theorem: complete diameter-equality classification, exact parameter range and minimum order

There exists a tree with D+q=2k at prescribed k>=2,q>=0 if and only if

    q>=1, k-q+1 even, and (q=1 or k>=3q+1).

All such trees have the following form. Put t=q-1 and a=(k-q+1)/2. The nonleaf trunk is a path of a selected runs of length 2 or 3, with exactly two unselected vertices between runs. There are exactly t triple runs, all interior (the two end runs are pairs when a>=2). Every vertex of each triple has at least one leaf. Other selected vertices may have arbitrary leaves, with at least one at each trunk endpoint. No unselected vertex has a leaf. In the case a=1 the trunk is one pair and at least one support has exactly one leaf, so q=1. The minimum order is

    n_min(k,q)=2k+2q-2.

**Necessity.** The proof in Section 1 must be tight in every inequality. In particular q1>=1 and h=k+2a-2. The connected extension of S is H, all added connection paths have length exactly 3 with distinct internal vertices; their union with selected component trees is a tree on H and hence equals T[H]. Every unselected nonleaf has degree exactly 2 in H. This excludes every unselected-triple charge, since an unselected internal path vertex of degree>=3 has a nonleaf off-path neighbor, giving degree>=3 in H. Therefore q0=h-D+1. If there is any off-path nonleaf, all off-path nonleaves must be reserved degree-two vertices from disjoint W-components. But the first off-path nonleaf adjacent to P is then in U, so its W-component meets P, a contradiction. Thus H is exactly the diameter's internal path and q0=0.

Equality in the selected-component charge requires b=m-2 for every component; if b>0 then 2b+1<=m=b+2 forces b=1,m=3, and if b=0 then m=2. Consequently the selected components are exactly pairs and triples, with a gap charged to each triple. Every triple is an interior run, because a gap triple must have W-intervals on both sides. A triple touching a trunk end cannot have a W-interval on the end side: all three vertices have degree>=3 and no off-path nonleaf exists. The two selected end components therefore are pairs (except the single pair case). The selected path connection structure forces exactly two unselected vertices between consecutive runs. The charged triples consist of degree>=3 vertices, each requiring a leaf. Thus q=1+t, k=2a+t and, if t>0, a>=t+2, equivalent to k>=3q+1 and the parity condition.

**Sufficiency.** The displayed selected runs form a TDS of size k. The connectors have degree two; each interior triple has three consecutive degree>=3 vertices, with its middle vertex outside W, separating the W-intervals on either side. Each interior pair lies in W because its two vertices neighbor the adjacent connectors (or are themselves degree two). End runs and end leaves add no further W-components. Hence q=t+1 (when a=1 use the stated exception). The trunk order is k+2(a-1), so D=k+2a-1=2k-q. The established inequality shows the exhibited TDS is minimum. A diameter supplies D+1 vertices; each triple requires three additional leaves. Thus n>=D+1+3t=2k+2q-2. Attach exactly these mandatory leaves and one at each trunk end to attain the minimum; any further leaves at the ends retain equality.

For completeness q=0 has exact diameter maximum D=k+1, minimum extremal order 2k+2, and all extremizers are the path on k selected nonleaves with at least two leaves at each trunk endpoint and at least one at every other trunk vertex. Indeed a nonselected interior vertex of a diameter has degree>=3 and an off-path nonleaf neighbor. That off-path branch must contain at least two selected vertices (a selected vertex there must have a selected neighbor there, since the attachment is unselected). Distinct such branches disjointly consume two selections, while selected path vertices consume one. Hence k>=D-1 plus the number of unselected interior vertices. At equality every interior path vertex is selected and no selection lies outside P. Any off-path nonleaf, since degree>=3, has a neighbor farther from P; that neighbor cannot be dominated by a selected path vertex. Thus there is none, and the leaf counts are forced by q=0. Conversely such caterpillars have every nonleaf forced by leaves, so k and diameter are exact.

## 3. New sharp finite-order average envelope (for every diameter-tight pair and q=0)

For any k,q satisfying Section 2's feasibility, set D=2k-q, n_min=2k+2q-2, and

    B(k,q)=15 floor(q^2/4) - 2*1_{q even and k=3q+1},
    F(k,q)=floor(D^2/4)+B(k,q).

For q=0 instead set D=k+1,n_min=2k+2, B=floor(D^2/4)-D+1, F=floor(D^2/4)+B.

Then at every order n>=max(n_min, floor(D/2)+B) the exact maximum average eccentricity over trees with these k,q,n is

    ecc_avg_max = D - F(k,q)/n.

Moreover among diameter-tight trees at every n>=n_min, the same formula is exact, regardless of the large-order threshold.

Proof. The eccentricity of every vertex v of a tree equals max(d(v,p0),d(v,pD)) for any diameter endpoints p0,pD. This follows by projecting v and any other vertex onto the diameter: its off-path branch height is bounded by the distance from its attachment to either endpoint, so no other vertex can be farther from v than both endpoints. Consequently the diameter path's total deficit from D is sum_i min(i,D-i)=floor(D^2/4). A leaf added at trunk position i has deficit min(i,D-i)-1, which is zero at the end supports and nonnegative elsewhere.

For q=0, the mandatory additional leaves at every interior trunk position (including one extra at each endpoint) contribute exactly sum_{i=1}^{D-1}(min(i,D-i)-1)=floor(D^2/4)-D+1.

For q>=1 only triple runs force additional leaves. Let t=q-1, and for a triple with j triples before it and j'=t-1-j after it, let p,p' count interior pairs on its two sides, with p+p'=b=a-2-t. The three mandatory leaves at that triple contribute

    sum_{l=0}^2 min(4+5j+4p+l, 6+5j'+4p'-l).

For j<j' this is >=15(j+1), since deleting p,p' makes all minima come from the left (the 5-unit separation exceeds two). Symmetrically for j>j' the lower bound is 15(j'+1). If j=j' (t odd), the bound is 15(j+1)-2 when b=0. When b>0 at least one side has p or p'>=1, shifting those terms by >=4, so the bound is 15(j+1). All per-triple bounds are attained simultaneously by placing triples as close to the two ends as possible, splitting them as evenly as possible, and putting all remaining interior pairs in the middle. If t odd and b=0 the central triple straddles the center and saves exactly two. Summing yields B=15 floor((t+1)^2/4)-2*1_{t odd,b=0}, precisely the formula stated. The t=0 case is immediate, including the single-pair trunk. Extra leaves can all be put at an end support, keeping the deficit unchanged (for k=2,q=1 leave the other support with one leaf). This attains F for every n>=n_min.

For any other tree with the same k,q but diameter D'<D, the diameter path alone gives eccentricity sum <=nD'-floor(D'^2/4). The function d-floor(d^2/4)/n is increasing for 0<=d<=n-1. Thus it suffices to compare D-1-floor((D-1)^2/4)/n to D-F/n. The latter is at least the former exactly when n>=floor(D/2)+B. This proves the claimed all-tree maximum in that range.

A corollary optimizing the original quantity over q at fixed k: for even k>=2 or odd k>=7, take the feasible q set above. For sufficiently large n,

    max_T (q+ecc_avg)=2k-F_*(k)/n,
    F_*(k)=min_feasible_q F(k,q).

Indeed any nontight tree has q+ecc_avg<=2k-1, while a tight tree achieves the displayed value for all n>F_*(k) with n>=its minimum order. The integer minimization is explicit: for even k, F(k,q)=k^2-kq+4q^2-4 over feasible odd q, and for odd k it is k^2-kq+4q^2-2*1_{k=3q+1} over feasible even q. Apart from the indicated endpoint correction, choose the feasible parity-nearest integer to k/8. This quantifies the finite-order approach to the original sharp supremum. No assertion here about diameter maxima for the remaining nontight (k,q) pairs.

## 4. Independent diagnostics and disposition

`../sims/wowii242_equality_agent5.py` independently computes exact tree total domination by four-state bottom-up DP, obtains all eccentricities from diameter endpoints, and checks 32,507 nonisomorphic trees of orders 2..16: 380 D+q equalities, 328 q=0 diameter equalities, and 14,038 checks in the sharp average-envelope range. Also 1,834 explicit minimum-order and enlarged sharp witnesses at 2<=k<=100, all PASS. The analytic proofs do not depend on the census.

**ACCEPT A** of original #242 exact Agent49 pin; source and scoped novelty checked. A distinct independent B is still needed before the original count increments. New equality, minimum-order, q=0, and average-eccentricity theorems require their own independent companion review.
