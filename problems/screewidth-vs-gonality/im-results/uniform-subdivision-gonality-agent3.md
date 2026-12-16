# Exact gonality after subdividing the quadratic-gap family

**Agent 3, 2026-11-30, Issue #112. New analytic candidate strengthening.**

Let G=G(k,b,M) be Agent 46's [donor/receiver construction](quadratic-gap-agent46.md), k>=3, b>=1, M>k+b. Replace every donor-donor and center-receiver edge by an internally disjoint path of the same integer length L>=1. Replace each of the M heavy parallel edges between each x_i and y_i,j by an internally disjoint path of any positive integer length (the heavy lengths need not be equal). Denote the resulting loopless graph by H.

**Theorem.** gon(H)=k+b, for every such subdivision. In particular the uniform length-two simple graph subdivision has exact gonality, not merely the previous upper bound. A simple smaller version of the nine-vertex counterexample keeps all external edges and one edge of each heavy bundle unsubdivided, and replaces the other five edges of each bundle by length-two paths: it has 29 vertices, gonality 5, and (by the subdivision-width argument below) screewidth 6.

## 1. Upper bound

Use the divisor D with one chip at each x_i and z_j, zero elsewhere. For each block U_i, the original complement firing transports the k-1 outside donor chips to x_i and the b center chips to their corresponding receivers, leaving an additional chip at x_i. Simulate this along the L-edge external paths in L legal subset fires: at each step include every original vertex of the complement, all internal vertices of paths with both endpoints there, and the initial segment of the crossing paths from their complement endpoints up to the current source chip. Precisely one edge of each external crossing path crosses the cut. At step t every transported chip moves one edge further toward U_i. Thus all original vertices and all internal vertices of center-receiver paths are covered by effective equivalent divisors. All heavy-path vertices and donor-donor-path vertices are covered as well: in D_i or D respectively both endpoints of such a path carry a chip. Fire the complement of the interior interval, shrink the interval one vertex from each end at a time, and transport the two endpoint chips inward from both sides until their fronts meet or become adjacent. Every intermediate path vertex receives a chip. The only cut edges are the two boundary edges of that interval, so each step is legal. Therefore rank(D)>=1.

## 2. Barycentric projection and legal cut classification

Suppose a degree d=k+b-1 effective divisor has positive rank. Smaller degrees need not be treated, since adding effective chips preserves positive rank.

For every replacement path e of length ell_e with original endpoints u,v, distribute a chip at its position t (distance t from u) between u and v in proportions 1-t/ell_e and t/ell_e. Keep chips on original vertices in place. The resulting projected divisor P is nonnegative, rational-valued, and has the same total degree. An effective representative with a chip at an original vertex u necessarily projects to P(u)>=1. Consequently a proof that some original vertex never reaches projected mass one excludes positive rank.

Write f for a firing potential on H, and f_orig for its restriction to original vertices. Direct telescoping on each path gives the projection identity

    pi(L_H f)(u) = sum_(original e=uv) (f_orig(u)-f_orig(v))/ell_e.

Indeed the internal second differences multiplied by the linear barycentric weights cancel all terms except the endpoint difference divided by ell_e. The original-edge sum counts each heavy path separately.

We may restrict to sequences of legal subset fires: if E,E' are effective equivalent divisors, normalize E'=E-L_H f by min(f)=0. The set of maximum positive potential can legally fire from E, since for each vertex there L_H f>=the cut outdegree. Subtract its indicator from f and repeat, strictly decreasing sum(f). This reaches E'.

For any legal subset fire at degree d, its cut has at most d edges. No original block is split, because the M disjoint paths from a donor to a receiver would force at least M>d crossing edges. If a cut has p original blocks and q centers on its smaller block-count side, its size is at least the number of external paths crossing between original endpoints:

    C(p,q)=p(k+b-p)+(k-2p)q,   0<=p<=floor(k/2).

For p>=2, C>=2(k+b-2)>d; for p=1, C>=d, with equality only if q=0 (k>=3). Hence every legal cut has one of three types:

* Type N: all original vertices lie on the same side. Projection is unchanged by the telescoping identity.
* Type B_i: the original partition is U_i versus its complement. This cut is saturated, with exactly d edges: precisely one crossing edge on each external path incident to U_i, none on any other path.
* Type Z: the original partition separates a nonempty collection of center vertices from all blocks and remaining centers. If z_j is separated, at least k crossing edges of its k center-receiver paths must be paid by source chips. Define its projected group mass
  W_j=P(z_j)+sum_i P(y_i,j).
  Every chip paying any of these crossing edges belongs to these paths or their endpoints, and contributes all its mass to W_j. A legal cut separating z_j therefore requires W_j>=k.

For all three types, the potentials are constant on each original block. The projection identity shows that N moves fix P, Z moves preserve every W_j and all donor masses P(x_i), and B_i moves preserve every W_j as well. In particular all W_j are invariant throughout every effective equivalence class at this degree.

## 3. Classes with no block-cut move

Suppose a class admits no B_i fire at any effective representative. Its donor projected masses are invariant under N and Z moves. Positive rank would require P(x_i)>=1 for every donor. For each j, if W_j<k then no Z move separating z_j is legal, and all the projected masses of z_j and its receivers are individually invariant. To cover each of these k+1 original vertices by projected mass at least one would require W_j>=k+1, a contradiction. Thus positive rank would require W_j>=k for every j. These k+b groups (the k individual donors and the b groups W_j) partition the projected degree, yielding d>=k+kb>k+b-1. Impossible.

## 4. Classes with a block-cut move

Suppose a class admits B_i somewhere. Saturation of the d-edge cut means every chip is used to pay a crossing edge; there is one chip for each incident external path, located at that crossing edge's source. If several paths share an original source vertex, the multiple chips there are exactly those payments. Thus W_j=1 for every j. By invariance, no Z move occurs anywhere in this class. Only N moves (which fix P) and block moves remain.

For each i, orient the k-1 donor paths incident to x_i and the b center paths incident to receivers of U_i from outside toward the block. Each has length L. For a vector t=(t_e) of integer positions between 0 and L, let P_i(t) be the projection of one chip at position t_e of each of these d paths. These patterns give the projected states before and after a B_i fire. Specifically:

* For each outside donor x_l, l!=i, its mass is 1-t_(li)/L.
* The mass at x_i is sum_(l!=i) t_(li)/L.
* The mass at z_j is 1-t_(ji)/L; at y_i,j it is t_(ji)/L.
* All receivers of other blocks have mass zero.

The outside masses determine every t_e uniquely. A B_i inward fire sends t to t+1 (all coordinates increase by one) and is possible only when all t_e<L. Outward sends t to t-1, requiring all t_e>0. This follows from the exactly one crossing edge per path: the source is at the boundary, and firing moves its chip one edge along the common cut direction. We only need necessity, not sufficiency.

Consider the auxiliary graph of all these projected patterns with edges P_i(t) -- P_i(t+1) whenever every coordinate permits the step. Call patterns incident to such an edge active. For each fixed i, this is a disjoint union of finite chains indexed by the coordinate differences t_e-t_f. We identify equal projected states for different i. Every legal sequence starting from a state admitting a block fire projects to a walk in this union of chains: N moves are stationary, and every block move is one of its edges. A block move's destination is active, since its reverse is legal. Isolated inactive pattern representations cannot furnish a switch to another chain.

Now take an intersection of active chains from i and l!=i, at a common projected state. Since a pattern for i has zero mass on receivers outside U_i, equality with a pattern for l forces zero mass at every receiver. In both position vectors all b center coordinates therefore equal zero. Because b>=1 and both patterns are active, only an inward step is available: every donor coordinate in each is strictly less than L. In the l-pattern the mass of its outside donor x_i is consequently positive (at least 1/L). But in the i-pattern this mass is the sum of its donor coordinates divided by L. At least one of those donor coordinates is positive. Along the entire i-chain all coordinates change by the same integer. Starting from this intersection, its center coordinates are zero while a donor coordinate is positive; hence no point on this chain can have any center coordinate L. Every projected receiver in U_i has mass strictly less than one along that chain. The same holds for the l-chain. This argument also covers L=1 (there can be no active intersection).

It follows that any connected component of the union of active chains either consists of one chain, or each chain in it meets at least one other active chain. In the first case receivers outside its one block have mass zero throughout. In the second case the preceding argument shows that **every** receiver has mass strictly below one at **every** projected state in the component. Either case excludes positive rank. Since the effective equivalence class is connected by legal fires and all its projected states are confined to this component (up to stationary moves), no class admitting a block fire has rank one.

This completes the proof gon(H)=k+b. No finite computation, metric-rank theorem, or unproved subdivision-invariance assumption is used.

## 5. Exact screewidth is invariant under ordinary subdivision

For completeness the following argument applies to every connected loopless multigraph G and any graph H obtained by replacing its edges by internally disjoint nonempty paths.

Given a tree-cut decomposition of H, erase the internal path vertices from its bags, keeping the tree. Each original edge crossing a tree-link cut has its replacement path cross that cut at least once, so original link adhesion does not exceed the refined one. For a tree node c, each original edge with endpoints in different components of T-c has a path either containing an internal vertex in bag c or containing an edge crossing between components. Charge one such internal vertex or crossing edge. Charges from distinct original paths are disjoint, and are disjoint from the retained original bag vertices. Therefore original node width is at most refined node width. Thus scw(G)<=scw(H).

Conversely, from a decomposition of G, for each edge whose endpoints are in different bags choose one link on its routed tree path. Insert successive nodes on that link carrying its internal subdivision vertices in path order, with orientation matching the original route. Multiple edges choosing the same link are handled by consecutive disjoint inserted segments. Each new link has the old adhesion L0: each original edge routed over the link contributes exactly one segment crossing it. At a new node its own replacement path contributes no node adhesion, while each of the other L0-1 original routed edges contributes one; its width is L0. For an original edge with both endpoints in the same bag and at least one internal vertex, attach a new path of tree nodes carrying those internal vertices in order to that bag. Each new link has adhesion two (the forward boundary edge and the last edge returning to the original bag), and each new node has width at most two: its own graph vertex and at most one graph edge traversing the node. Since the original bag contains both distinct endpoints, its original width was at least two. All old node widths are unchanged, as the new paths preserve original branch-to-branch routing. Thus scw(H)<=scw(G).

Hence scw(H)=scw(G). This last property is recorded as an elementary supporting fact rather than a novelty claim: subdivision properties may already appear in the source literature.

## Consequences

The k=4,b=1,M=6 graph has gon=5, scw=6; the new 29-vertex simple version has these same exact values. For k=4m,b=2m and M>5m²+3m, the [exact family](exact-near-scramble-family-agent46.md) and this theorem give simple graphs with gon=6m and scw=5m²+3m exactly. Hence the quadratic-order gap persists without any uncertainty about the refined gonality. Scramble-number subdivision invariance also yields sn=6m-1 as in Agent 46's manuscript. Original Question 5.1 is counted once; the new theorem is a companion strengthening pending independent review.
