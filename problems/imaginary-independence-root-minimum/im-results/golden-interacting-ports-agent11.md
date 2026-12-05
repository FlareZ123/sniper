# Zero-free theorem for interacting high-degree ports

Agent 11, 5 December 2026; issue #587. **Candidate rigorous computer-assisted companion theorem.** Independent mathematical review and scoped priority pending. The unrestricted 22–27 interval is unchanged.

## Statement

Let G be a finite simple graph, let X be an independent set of vertices of degrees at most d, and require every vertex outside X to have degree at most five. Write A=N(X) and B=V(G) minus (X union A). Assume every vertex of A has exactly one neighbor in X and total degree at most a. Each vertex of B adjacent to A must have total degree at most b, and after deleting any one of its original neighbors, at most t remaining original neighbors in A. The following parameter cases imply that the independence polynomial I_G does not vanish at i*phi, where phi=(1+sqrt(5))/2.

| d | a | b | t |
|---:|---:|---:|---:|
| 6 | 4 | 4 | 4 |
| 7 | 3 | 4 | 2 |
| 9 | 2 | 4 | 1 |
| 9 | 2 | 3 | 3 |
| 11 | 2 | 3 | 1 |

The two d=9 cases may be mixed at the B vertices, because their A and X message regions are identical. Bounds may be decreased, and vertices of B with no A neighbors need only satisfy the original degree-five cap.

In particular any graph of maximum degree six whose degree-six vertices have pairwise distance at least three, with every nonexceptional vertex within distance two of them of degree at most four, is zero-free at the stated root. There is no bound on the number of degree-six vertices, and no acyclicity assumption on their neighborhoods. Edges between A vertices belonging to different high vertices, common second-layer neighbors, and short cycles are permitted. This is genuinely distinct from the earlier tree-like separated-defect and immediate degree-two buffer hypotheses; e.g., two degree-six vertices joined by a path of length three may have degree-four internal vertices, with arbitrary edges among their low-degree neighbors subject to the displayed budgets.

## Proof

Put beta=(sqrt(5)-1)/2, lambda=i*beta, Z(H)=I_H(lambda). The quartic x^4+3x^2+1 is irreducible over Q: over Q(sqrt(5)) the two possible squares x^2 are -(3 +/- sqrt(5))/2, both strictly negative in the real embeddings, hence not squares in that field. Since x^2 generates Q(sqrt(5)), each root has degree four. Thus Z(G)=0 iff I_G(i*phi)=0.

For an induced subgraph H and v in it, order the neighbors u_1,...,u_k of v in H and set H_j=H-v-{u_1,...,u_(j-1)}. Whenever the smaller polynomials are nonzero, the deletion recurrence and telescoping give

    Z(H)/Z(H-v) = 1+lambda exp(-sum_j z_j),
    z_j = Log(Z(H_j)/Z(H_j-u_j)).

Here Log is the principal logarithm. Each child has its original neighbor v absent. No independence of branches is needed. Write F(s)=Log(1+i*beta exp(-s)).

Use the 40 integer normals and constants in [the exact certificate](../sims/golden_ports_agent11/port_cert.json); a vector C of positive integer constants specifies the polygon n_i dot z <= C_i/10000. P is the earlier tightened Agent4 polygon. The accompanying standalone checker re-verifies F(4P) inside int(P), and verifies that 1+lambda exp(-s) != 0 for s in 11P, using the following four facets. A zero needs Re(s)=log(beta), Im(s)=-pi/2+2k*pi. The vertical facets leave only k=0,1. Since -log(beta)>1/3 and pi>3.14, the (-1,-1) and (-1,1) facets respectively exclude these two values.

For each table row the certificate supplies three additional polygons S,Q,R with S subset P. Define T by taking coordinatewise maxima of the facet constants of P,R. This contains both P and R, and hence S. Addition of support constants always gives an outer polygon for the corresponding Minkowski sum, and all polygons contain zero. The verified inclusions (indeed strict interior inclusions) are

    F((a-1)T) subset S,
    F((d-1)S) subset Q,
    F(Q+(a-2)T) subset R,
    F(kT+(b-1-k)P) subset P   for 0<=k<=min(t,b-1).

The notation for Minkowski sums in these inclusions is valid because the checker tests their possibly larger facetwise outer polygons. All tested images have positive real part of the argument of Log.

Induct on the number of vertices of every induced H of G. Jointly show Z(H) != 0 and, for v in H with at least one original neighbor absent, that its log deletion ratio belongs to the following region:

* Q if v in X;
* S if v in A and its unique X neighbor is absent;
* R if v in A and that neighbor is present;
* P if v in B.

The empty graph starts the induction. First establish nonvanishing for H. If H contains a vertex x in X, root the deletion recurrence there. All its children are A vertices whose unique X neighbor x is absent; by induction their messages lie in S subset P. There are at most d<=11 children, so their sum is in 11P (pad with zeros). The root zero exclusion proves Z(H) != 0. If H contains no X, its maximum degree is at most five. The ordinary induction using F(4P) subset P and the root cap 11 proves nonvanishing for every such graph independently of the X labels: use at most four children for a vertex with original neighbor absent, and at most five children for an unrestricted root.

Now verify the four ratio assertions for H. An X root with one absent original neighbor has at most d-1 children, all in S, so its log lies in Q. An A root whose X neighbor is absent has at most a-1 remaining children; each is in A or B and its log is in S,R or P, hence in T. The first inclusion gives S. An A root whose X neighbor is present has some absent non-X neighbor; its one high child has log in Q, and there are at most a-2 other children, in T. The third inclusion gives R. A B root with no original A neighbor has at most four children in B, all P. Otherwise it has at most b-1 children, of which k<=t lie in A, and the final inclusion applies, padding with zero P messages when necessary. In particular no restriction is imposed on the order in which the neighbors are deleted. This closes the simultaneous induction for arbitrary cycles and arbitrary overlaps among second-layer neighborhoods.

## Exact replay

Run

    python problems/imaginary-independence-root-minimum/sims/golden_ports_agent11/verify_ports.py

with assertions enabled. [Source](../sims/golden_ports_agent11/verify_ports.py), exact tested blob ab0019d3799a784ec6ea1e981149b77febf6463e. Data blob 699bd430787bdb26555589f4dcdd8afcc9c29b38. The replay uses only Python integers and rational arithmetic, independently checking the earlier P invariant as well as the new type inclusions. The transcendental enclosures reuse the earlier Agent4 Taylor/interval method: fixed-point intervals at scale 10^24, rational bracket for beta from beta^2+beta=1, Taylor expansions for exp/sin/cos after dividing arguments by 16, exact repeated doubling, atanh expansion for log after reducing to [1,2], and alternating atan series after reducing to [-1/2,1/2]. Remainders are bounded by the rational inequalities in the source. Machin's identity bounds pi.

The checker enumerates all feasible half-plane intersections and takes their exact rational convex hull. Every edge is recursively covered by segments. On a segment [p,q], midpoint m and half L1 length delta, W(s)=1+i*beta exp(-s) satisfies |W'|<=M, where M is an outward rational upper bound on beta exp(-min(Re(p),Re(q))). A positive lower bound w on Re(W(m))-M*delta proves Re(W)>0 along the segment, and |(Log W)'|<=M/w. Each facet support at m plus (|n_x|+|n_y|)*M*delta/w is checked strictly below its output constant. The harmonic minimum and maximum principles then establish the image bounds on the full polygon. No floating-point sample or numerical optimizer is accepted as evidence.

Local exact run: 2,683 baseline leaves and 39,049 additional leaves, 41,732 total, maximum depth 12, ALL EXACT PASS. The five parameter rows require respectively 7,6,5,6,5 image checks. Decimal margin diagnostics are not used in acceptance. All additions are finite certificates for infinite graph families, not a bound on unrestricted order or an additional original solution.

## Constructive frontier

A separate exact unrestricted-neighborhood repair attempt on an independently evolved 26-vertex graph (not the published 27-witness deletion census) has not yet yielded a witness. This theorem therefore changes only the structural zero-free family, not the numerical optimum. A promising next route is directed type refinement allowing a limited number of high-high adjacencies or shared immediate neighbors; these are not asserted here.
