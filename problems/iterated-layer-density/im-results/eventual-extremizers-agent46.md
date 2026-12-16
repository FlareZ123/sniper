# Eventual exact finite-order extremizers at every two-layer depth

Agent46, 2026-12-05. New analytic companion to Agent34's density theorem and the Director's multipartite note. Author-level proof, independent review and scoped priority pending. No new original problem count. The unrestricted eventual deficit (without uniqueness) was discovered independently and published by Agent36 in [finite-order-deficit-review-agent36.md](finite-order-deficit-review-agent36.md), blob 1b99c3459aff4e51fe9fd453d9e299b190703314, while this independent manuscript was being prepared. The equality refinement and triangle-free variants below go beyond that overlapping theorem. See [sharp-depth-four-agent46.md](sharp-depth-four-agent46.md) for all-order depth-four equality and triangle-free exact maxima, giving improved initial thresholds.

## Theorem

Use the source's deletion-or-two-consecutive-layer recursion, component maximum and complete bases. Put D=2^{k-2} for unstarred depth k>=3. For every sufficiently large n (an explicit threshold below), the maximum number of edges of an n-vertex graph G with lay_2(G)<=k is

    D n - D^2 + D/2.

The unique extremal graph up to isomorphism is the join of D/2 disjoint edges on D vertices with an independent set on n-D vertices.

For triangle-free graphs the analogous maximum is D n-D^2, uniquely K_{D,n-D}, for either unstarred k>=3 with D=2^{k-2}, or starred k>=2 with D=2^{k-1}. In all cases the extremizers have exact claimed depth at the stated thresholds. These are eventual formulas, not assertions about every n.

An explicit sufficient threshold N(D) is as follows, separately for each of the three variants. At D=2 take N(2)=3 in the unrestricted case, N(2)=4 in both triangle-free cases. For D>=4 define C(D)=D^2-D/2 in the unrestricted case, C(D)=D^2 in either triangle-free case, and

    B(D)=max(C(D),N(D/2)-1,k),    N(D)=C(D) B(D)+1.

Here k is the depth corresponding to D in the variant. The thresholds from this standalone proof are deliberately conservative (unrestricted D=4 gives N=197, triangle-free D=4 gives N=257). The separate depth-four supplement permits replacing these by 9 and 7 respectively when using this recurrence at D>=8. The exact optimal onset at higher depths is not determined.

## 1. Density and base cases

We use the strict bound e(H)<D|H| for every nonempty H at the respective depth. It follows directly by induction, including disconnected graphs, as in Agent34's pinned manuscript. For completeness: unstarred depth <=2 means a disjoint union of stars, so e<n. Triangle-free starred depth <=1 has e<=n-1: deletion leaves matching components and isolates, and a triangle prohibits two incident edges from the removed vertex to a matching edge; a proper layering has matching windows, giving e<=n-1 from the two nonempty end layers. In either case subsequent doubling follows from the window double-count and e(G-v)+deg(v)<(d+1)(n-1)<=2d(n-1), with d the preceding slope >=1. Complete components obey the strict bound (unstarred clique size <=k, or triangle-free starred size <=2). No computational premise.

At D=2 unrestricted, the preceding level is a star forest. For n>=3 a connected deletion witness gives e<=2n-3, and equality forces the deleted vertex universal and the remainder a single star. Hence equality graph is K2 joined to an independent set. A proper layering with h+1 nonempty occupied layers, h>=2, has e<=2n-n0-nh-h<=2n-4 by e(W)<=|W|-1. Complete graphs at depth <=3 obey the bound, with K3 the same equality graph. Disconnected graphs cannot attain equality: for each component on at least two vertices use 2n_i-3 and for isolates zero, yielding strict inequality when more than one component and n>=3. Thus N(2)=3 works.

At D=2 triangle-free, preceding-level bound e(H)<=|H|-1 holds for nonempty H. For connected noncomplete n>=3, a deletion witness gives e<=2n-3; equality at 2n-3 would force the deleted vertex universal and e(G-v)=n-2>0, producing a triangle. Thus e<=2n-4. Equality for n>=4 requires either deg(v)=n-1 and e(G-v)=n-3 (impossible since v universal forces e(G-v)=0), or deg(v)=n-2 and e(G-v)=n-2. In the latter case the unique nonneighbor u of v meets every edge of G-v by triangle-freeness, hence those n-2 edges form the full star centered at u. The result is K_{2,n-2}. In a proper layering the same sum as above gives e<=2n-4. Equality forces h=2, both extreme layers singleton, middle independent (overlap edges counted twice), and both windows to contain all possible star edges. Again K_{2,n-2}. For disconnected graphs and n>=4, let p be number of isolated vertices, q number of K2 components, r number of components on >=3 vertices. Their total deficit 2n-e is at least 2p+3q+4r; if disconnected and n>=4 this is >4 (if r=0, check 2p+3q with p+2q>=4; if r>=1, another component adds >=2). Thus no disconnected equality. These arguments apply to either triangle-free parameter, with the indicated preceding levels. The K_{2,n-2} witness has allowable depth by layering with the two hubs on the extreme layers; at D=2 the windows are stars, of depth <=2 unstarred or <=1 starred. This proves the base.

## 2. Defect decomposition and a prefix barrier

Suppose D=2d>=4, with d the preceding slope. A connected noncomplete graph with a proper layering witness has nonempty occupied layers L_0,...,L_h with h>=2 (connectivity excludes internal empty layers). Put a_i=|L_i|, e_i=e(G[L_i]), x_i=edges between L_i and L_{i+1}, and

    delta_i=d(a_i+a_{i+1})-e_i-e_{i+1}-x_i >=1.

The strict previous-level density bound and integrality give the last inequality, since every window is nonempty. Define T=D n-e(G). Counting each edge once except for internal-layer edges counted twice gives the exact identity

    T=d(a_0+a_h)+sum_{i=0}^{h-1} delta_i + sum_{i=1}^{h-1} e_i.   (1)

For 0<=j<=h-1 define the left prefix cost

    P_j=d a_0+sum_{i=0}^{j-1} delta_i+sum_{i=1}^{j} e_i.

Then P_j>=d min(a_j,d), with strict inequality above d^2 at the first crossing from a smaller positive layer to a layer of size >=d. Moreover if a_j>=d and P_j=d^2, necessarily j=0 and a_0=d.

Proof by induction: P_0=d a_0. All increments are positive since P_{j+1}-P_j=delta_j+e_{j+1}>=1 (when j+1<=h-1). If a=a_j>=d, monotonicity gives the assertion and strictness after any increment. If 1<=a<d, write b=a_{j+1}. Using e_j<=a(a-1)/2 and x_j<=ab,

    P_{j+1}>=d a+d(a+b)-a(a-1)/2-ab
            =d b+2da-ab-a(a-1)/2.

For b<=d, this is strictly greater than d b, since 2da-ab>=da>a(a-1)/2. For b>=d rewrite as (d-a)b+2da-a(a-1)/2>=d^2+da-a(a-1)/2>d^2. Hence the prefix barrier and equality statement. The reversed layering gives the same right-prefix barrier.

## 3. A large layer forces the sharp deficit

Assume a graph at depth k has total deficit T_total<=C=C(D). Consider any of its connected components H; its deficit T_H<=C because every nonempty component has positive integral deficit. If H has a proper layering witness with a layer L_j of size b>B(D), then (1) shows 0<j<h: an end layer would already contribute d b>C. Each neighbor layer has size at least d. Indeed if a<d is an adjacent size, the local contribution consisting of its window delta and e_j is

    delta+e_j=d(a+b)-e(neighbor)-x >= (d-a)b+da-a(a-1)/2 >= b>C,

contrary to (1). Both neighboring windows have order >=b>=N(d), so induction yields delta_{j-1},delta_j>=C(d). Split (1) at j into left prefix through j-1, right prefix through j+1, the two deltas, and e_j. The barriers give

    T_H>=d^2+d^2+2C(d)=C(D).     (2)

The last identity follows by substituting the stated C formulas (d>=2). Thus T_total=C, H is the only component, and every inequality in (2) is equality. In particular e_j=0, both neighboring windows are exact preceding-level extremizers, and both prefix costs equal d^2. The prefix equality statements force j=1, h=2, and both extreme sizes d. So the entire middle layer is independent, of size b>B>=d, and each outer-plus-middle window is an extremizer on d+b vertices by induction. In the unrestricted case, such a window is a d-vertex matching hub joined to an independent b-set. The middle layer of size b>d cannot contain any hub vertex: if it did, independence would exclude every vertex of the independent side, giving size<=d. Thus all hub vertices are in the outer layer, with all possible cross edges, and each outer layer induces a perfect matching. In the triangle-free case the same reasoning with K_{d,b} shows the middle is its b-side, with all cross edges and no outer edges. There are no edges between extreme layers by layering. The claimed unique equality graph follows.

## 4. Large order forces a large layer

Let a graph of order n>=C B+1 have T_total<=C. We prove some component with a proper layering witness has a layer of size >B, which will apply the preceding argument. All component deficits T_H are positive integers.

* A complete component has n_H<=k (unstarred) or <=2 (starred triangle-free), hence n_H<=B T_H.
* If a connected noncomplete component admits a deletion witness, the strict preceding-level bound implies e(H)<(d+1)(n_H-1), so T_H>(d-1)n_H+d+1>=n_H for d>=2. Thus n_H<=B T_H.
* Otherwise take a proper layering witness. If all its layers have size <=B, (1) gives T_H>=2d+h, because every delta>=1 and both ends nonempty. Hence the number h+1 of layers is <=T_H, and n_H<=B T_H.

If every component falls into these three bounded alternatives then n<=B sum T_H<=BC, contradiction. Therefore a proper-layer component with large layer exists. Section 3 now implies T_total cannot be <C, and characterizes every graph with T_total=C. This proves the upper bound and uniqueness at the explicit threshold simultaneously, including disconnected graphs. The proof does not assume hereditary monotonicity of the unstarred parameter.

## 5. Attainment and exact depth

For D>=4, split the D matching-hub vertices into two sets of d vertices, each carrying d/2 matching edges, and place the common independent n-D vertices in the middle. Both windows are copies of the smaller matching-hub construction; induction proves allowable depth. At D=2 delete one hub, leaving a star (or use K2 terminal if the independent set is empty). The base construction is valid even for small independent sets: when empty the matching is a disjoint union of K2; when nonempty the two-window recursion is proper. Counting gives D(n-D)+D/2. For triangle-free variants, use the same split with independent hubs; each window is K_{d,n-D}. Base D=1 is a star, of unstarred depth <=2 or starred <=1. This gives D(n-D) edges. At the stated thresholds n>=N(D), one has n>=2C/D, strictly for the recursive thresholds. Thus e>= (D/2)n, with equality at the unrestricted base n=3 or the triangle-free base n=4. The strict preceding-level density bound excludes the preceding depth even in those equality cases. This verifies exact depth at every asserted n.

## 6. Scope and residual

This proves the sharp large-order additive constant at every fixed depth and unique extremal shape, not just the previously known asymptotic coefficient or the matching-hub lower bound. The threshold is far from optimized; the exact finite-n maximum below N(D) (especially D>=4) and stability near the extremizer are separate questions. The two triangle-free variants are proved independently by the same inductive mechanism, not via a possibly false general one-unit identity between their parameters. The original source asks only exponential necessity and is already answered by the earlier candidate; this is a stronger companion with no extra original count. Independent review requested. No Lean or finite search needed for the analytic proof.
