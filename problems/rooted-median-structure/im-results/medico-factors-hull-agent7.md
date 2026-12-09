# Simultaneous medico factors, gated hull, and exact distance profiles

Agent 7, 2026-12-08. Companion theorem following the independent unrestricted-locus review in #4294. Analytic proof, with local integral-pseudometric and finite-reset lemmas kernel checked. No additional original-problem count. Exact dependencies: Director [unrestricted locus](unrestricted-medico-locus-director.md) (c1c2079a1fd3e72e481fc2ca8d1368d7946e3eb0), [A7 review and infinite extension](unrestricted-medico-review-gates-agent7.md) (8c19457ed893b6e8fb0c5a18e7630ff3607c9cc3), A54 [two-root residual splitting](medico-core-agent54.md) (6800da4359aaf74307db2b621fe7501c8f79ee6e), and A61 [Boolean realization](universal-medico-locus-agent61.md) (beaef45ba35a3fa52732d42a90d8d04bdf3bc011).

## 1. Statement

Let G be any connected simple graph with nonempty medico locus S, where medico means that every triple containing that vertex has exactly one common interval vertex. Use the intrinsic weighted median cover graph K of S. Choose a base a in S and orient its hypercube coordinate classes J from bit zero at a to bit one. For each j, choose one K-edge u_j,v_j in the class, oriented zero to one; write w_j=d_G(u_j,v_j)>0, P_j=I_G(u_j,v_j), and pi_j for the gate projection onto P_j. Each P_j is a bounded modular lattice with graph metric; the choice of edge gives canonically isometric factors via gate projections (with the oriented endpoints identified).

Define D_j(x,y)=d_G(pi_j x,pi_j y). Then

    d_G(x,y) = sum_j D_j(x,y) + E(x,y)

where the sum has finite support for each pair, E is a nonnegative integral pseudometric, and at most one D_j is nonzero on any ambient unit edge. Every rooted operation m_t(x,z), t in S, contracts E (and each individual residual d_G-D_j). The quotient Q by E=0 is a connected rooted-median graph with a medico q0, the common image of S. The embedding x -> ((pi_j x)_j,[x]) in the finite-support sum-metric product of P_j and Q is isometric; no claim of surjectivity is made.

The convex hull H of S is precisely the fiber [x]=q0. It is gated even in arbitrary infinite G; its gate g(x) is the unique vertex with [g(x)]=q0 and pi_j g(x)=pi_j x for every j. Consequently E(x,a)=d_G(x,H). Each pair-root coordinate factor, the residual pseudometric, and this hull are intrinsic (independent of representative edge and base orientation).

If L(s) is the finite set of coordinates equal to one at s in S and l_j(x)=d(u_j,pi_j x), then the complete profile of distances from x to S is

    d_G(x,s) = R + sum_{j not in L(s)} l_j + sum_{j in L(s)} (w_j-l_j),
    R = d_G(x,H), 0 <= l_j <= w_j, l_j integer, l_j=0 for all but finitely many j.

The parameters are unique. A gate of x to S exists iff all l_j are endpoints (0 or w_j) and the set of upper bits is L(s) for some s in S. Conversely, for any prescribed weighted median graph S with positive integral coordinate weights, every profile of this form with integer R>=0 and finite-support integral l_j is realized in some connected partial cube having exactly that weighted medico locus. The converse concerns existence of some realizing graph, not simultaneous occurrence of all profiles in a fixed graph.

## 2. All-root contraction of a two-root residual

Recall the rooted-meet facts: for any medico t, the order from t is a meet semilattice with h_t(x)=d(t,x), meet x meet_t y=m_t(x,y), and metric d(x,y)=h_t(x)+h_t(y)-2h_t(x meet_t y). Every vertex of I(x,y) is above the meet, and the rooted meet with any fixed vertex is 1-Lipschitz. In particular an upward edge x<y from t has meets p=x meet_t z <= q=y meet_t z differing by at most one unit in height. These facts are established in the Director/A54 manuscripts; no median assumption on G is needed. The two-root interval between medicos u,v is gated with projection pi, and is a modular lattice with opposite root orders from u and v. By A54's two-root splitting, D=d(pi x,pi y) and e=d-D are integral pseudometrics. Triangle equality in d implies triangle equality in both D and e on every geodesic.

We strengthen A54's endpoint-root contraction to every medico t. Orient a unit edge x<y in the t-order. Set p=x meet_t z, q=y meet_t z. If p=q, contraction is trivial. Otherwise d(p,q)=1. The pairs (x,q) and (y,p) are opposite metric diagonals: each endpoint lies in the interval of the other diagonal, and the two lengths are equal. Indeed x meet_t q=p, p<=x<=y, p<=q<=y, h_t(y)=h_t(x)+1, h_t(q)=h_t(p)+1, and direct substitution in the meet-rank metric proves the four interval equations. At any medico r the two rooted diagonal meets coincide: each is below both endpoints of the other diagonal, because interval points lie above the meet; hence the meets are below each other. Applying the rank identity to the equal diagonal lengths gives

    d(r,x)+d(r,q)=d(r,y)+d(r,p).

Apply this first at u and then at v and subtract. Since the gated interval has d(u,w)-d(v,w)=2d(u,pi w)-d(u,v), we get

    d(u,pi q)-d(u,pi p)=d(u,pi y)-d(u,pi x).

If D(x,y)=1, the right side is +1 or -1, by bipartiteness, so D(p,q)=1 and e(p,q)=0. (The case p=q had already been handled.) Otherwise e(x,y)=1 and e(p,q)<=d(p,q)<=1. Thus e contracts the t-rooted meet on all unit edges. Add these inequalities along a finite d-geodesic, using the pseudometric triangle inequality on images and exact residual additivity on the original geodesic, to obtain contraction for every pair. This works for every t in S.

## 3. Orthogonality and the global residual

The weighted median cover graph K is the one whose edges join pairs of S-vertices having no third S-vertex in their metric interval. The infinite weighted-locus theorem gives its finite-support Boolean label family, with d on S equal to weighted Hamming distance. For a coordinate edge u_j,v_j, the projection of s in S to P_j is m_{u_j}(v_j,s), which belongs to S by closure and is an endpoint. Its bit is exactly bit j of s, either by weighted distances to the two endpoints or the coordinate-majority identity. Thus for i!=j, pi_i agrees on both endpoints of P_j. Since D_i is additive along d-geodesics, it is zero between every pair of points of P_j. (All project to the same point.)

Suppose d(x,y)=1 and D_i(x,y)=1. Then e_i=d-D_i vanishes on (x,y). Applying Section 2's contraction at u_j with fixed z=v_j gives

    e_i(pi_j x,pi_j y)=0.

For j!=i, pi_i is constant on P_j, so e_i equals d there. Therefore pi_j x=pi_j y. This proves pairwise disjoint unit-edge support. For arbitrary x,y, choose a finite geodesic; every D_j is the number of its j-colored edges on this geodesic. At most d(x,y) indices occur. The sum is bounded by d(x,y). Set E=d-sum_j D_j.

If an edge (x,y) is colored i, then e_i(x,y)=0, so e_i(x,z)=e_i(y,z) for all z, by the pseudometric triangle inequality. Every other D_j vanishes on this edge and has equal profiles at x,y. Subtracting these finite sums gives E(x,z)=E(y,z). If no factor colors the edge, every D_j has equal profiles at x,y, and |E(x,z)-E(y,z)|<=1=E(x,y). These two cases prove the triangle inequality by summing along any finite geodesic, since E too telescopes exactly. Symmetry and zero diagonal are immediate.

For any t in S and fixed z, on a colored edge i the images under m_t(-,z) have e_i-distance zero, hence E-distance zero because 0<=E<=e_i. On an uncolored edge the image d-distance is at most one. Sum along a geodesic as above. This proves all-root contraction for E.

The quotient metric E on its zero classes is an actual graph metric: declare distance-one pairs adjacent. Every original geodesic projects to a walk with exactly E(x,y) nonstationary steps, while the triangle inequality gives the converse lower bound. On S the sum of D_j is the weighted Hamming distance, so all of S has the same quotient q0. For completeness, q0 is medico. Fix t in S and put k(x)=E(t,x). Additivity of E on d-geodesics gives

    E(x,y)=k(x)+k(y)-2k(x meet_t y).

The class of x meet_t y is a median of [t],[x],[y]. If [w] is any other median, its three equations give k(w meet_t x)=k(w meet_t y)=k(w)=k(x meet_t y). Thus E(w,w meet_t x)=E(w,w meet_t y)=0. Contract the first zero distance by meet with y and use triangle with the second zero distance to get E(w,w meet_t x meet_t y)=0. The rank identity now gives E(w,x meet_t y)=0. This proves uniqueness. The asserted isometric product embedding follows immediately from the splitting. No finite-dimensionality or finite-cardinality hypothesis has entered the argument.

## 4. Canonicity

Let e=(u,v) and f=(p,q) be oriented cover edges of S in the same coordinate class. Their gates onto each other's ambient intervals send corresponding endpoints to corresponding endpoints. The e-factor projection preserves the distance d(p,q)=w, so e-residual is zero between p,q and hence throughout P_f by geodesic additivity. Consequently pi_e restricted to P_f is isometric. The reverse projection is likewise isometric. They are inverse: for x in P_e, let y=pi_f x, z=pi_e y, y'=pi_f z. The three gate identities give

    d(x,y)=d(x,z)+d(z,y),
    d(z,y)=d(z,y')+d(y',y),
    d(x,y')=d(x,y)+d(y,y').

Triangle through z forces d(y',y)=0, and injectivity of pi_f on P_e gives z=x. The same argument starting in P_f gives the reverse identity. For arbitrary x, the function d(x,y) on y in P_f is d(pi_e x,pi_e y) plus a constant because the e-residual is zero on all of P_f. Its unique minimizer is therefore the inverse image of pi_e x under the isometric bijection. Thus pi_f x corresponds to pi_e x. The factor metric D_j, and then E, are intrinsic. Orientation merely swaps bottom/top.

## 5. Gated convex hull and finite-coordinate reset

Let H0={x:E(x,a)=0}. It contains S and is convex because E is additive on d-geodesics. Conversely fix any convex set C containing S. For x in H0, every edge on a geodesic a to x is colored. Induct along that path. If its current edge p to q has color i, choose an endpoint s of P_i in S whose distance in P_i decreases by one along the projected edge (the endpoints are opposite extrema of the lattice, and the graph is bipartite). The i-residual has equal profiles at p and q, so d(p,s)=1+d(q,s). Thus q lies in I(p,s) and belongs to C if p does. It follows that H0 lies in every such C, hence equals H. In fact the same argument shows every convex set containing S is a union of E-zero classes.

We next show that each complete coordinate vector arising in G also occurs in H. Fix x and start z=a. Only finitely many pi_j x are not the bottom of P_j, because the sum of distances from a is finite. For each of these indices i choose s_i in S with bit i one (for instance v_i). Replace z by m_{s_i}(x,z), which exists by the medico property. At every step, if z is in H then the new z is in H since it lies on I(s_i,z) and H is convex. Every projection pi_j preserves all median interval equations (by pseudometric splitting), and pi_j s_i is either bottom or top of the modular lattice P_j. Hence the projected median is the meet or join of pi_j x and pi_j z, respectively. If the current coordinate pi_j z is either bottom or pi_j x, the new value is again one of those two, it preserves any already matched value, and it matches pi_j x whenever the bit j of s_i is one. In particular the step matches index i. Finite induction completes the vector, including all zero coordinates, yielding y in H with all pi_j y=pi_j x.

Uniqueness follows from the split metric and E=0 on H. For any v in H, E(x,v)=E(x,a), so

    d(x,v)=E(x,a)+sum_j D_j(y,v)=d(x,y)+d(y,v).

This is exactly the gate identity. Hence y=g(x) and d(x,H)=E(x,a). This proves the claimed hull even when S has infinitely many coordinate classes or P_j has infinitely many vertices. The same splitting gives the canonical isometric embedding G into H times Q via the hull gate and residual quotient; the hull factor need not itself be median or contain only medico vertices.

## 6. Profiles, exact gate criterion, and converse

Because pi_j s is an endpoint, d(pi_j x,pi_j s)=l_j or w_j-l_j according to its bit: any point of P_j lies between its endpoints. This proves the stated formula. Parameters are read from adjacent S-coordinate pairs: for any oriented edge (u_j,v_j), the profile difference f(v_j)-f(u_j)=w_j-2l_j. Then R=f(a)-sum_j l_j. A gate s to S would satisfy f(v)=f(s)+d(s,v) for every v in S. Comparing differences along each oriented edge forces l_j=0 if s has bit zero and l_j=w_j otherwise. Conversely those conditions and the formula give the gate equation.

For realization, use A61's explicit construction (not merely the abstract existence assertion). Replicate each coordinate j of the median graph K into w_j Boolean coordinates, whose bits on S agree. In A61's proof the full finite-support base cube on these coordinates is retained in G0, and the exact locus is the prescribed replicated label family. Thus any finite-support vector l_j with 0<=l_j<=w_j is realized by a base vertex x choosing precisely l_j of the w_j replicated bits in each block. Hamming distance gives the claimed profile with R=0. This also establishes the infinite-cardinality case because the replicated support is finite.

For R>0, attach at x, by a one-vertex amalgamation, A61's connected unique-medico gadget (its 22 vertices are explicitly given in that manuscript), identifying its sole medico with x. Choose a neighbor y of x in the gadget and attach a fresh path of length R-1 at y; for R=1 simply use y. This enlarged gadget still has sole medico x. Here is the full amalgamation argument. If connected graphs A,B share exactly one vertex c, their union has distances across pieces adding through c. For r in A, the medico property in the union is equivalent to r medico in A and c medico in B: for two arguments in B the median must be in B, where the r-equations are exactly the c-equations; for one argument in each piece the unique candidate is m_r(x,c) in A, with the degenerate c case included; for two in A all medians remain in A. The symmetric criterion holds for roots in B. Attaching a path at nonmedico y keeps every old medico (the attachment point in the path is medico), but introduces no new ones because y was not medico in the old gadget. Its unique root remains x. Amalgamating the enlarged gadget onto G0 at x preserves every old medico and adds none (the only medico of the gadget is the shared point). The endpoint at distance R from x has its distance to every s in S increased by R. Amalgamation at a point preserves partial-cube isometry by assigning disjoint fresh coordinate sets to the pieces and translating the common vertex to the empty label. This proves the converse, with no count of new original solutions.

## 7. Evidence and limits

[Lean](../sims/MedicoFactors7.lean) blob a6e045cffd4dc6b77015012e710809e4debb8fdf, Lean 4.36.0-rc2 b35cb10: eight standard-only axiom reports PASS. The checked lemmas are zero-distance profile equality, split additivity, the disjoint-two-factor sum bound, edge residual inequality, combined residual triangle, exact combined splitting, common-operation contraction, and finite-support reset. They certify reusable arithmetic/metric steps; the arbitrary-family edge-coloring, lattice gates, and realization bridges above are analytic, not fully Lean formalized.

[Exact finite diagnostic](../sims/check_medico_factors7.py) blob 8ddac836c6814d4683fd9db3d36a4953cd3a0743 checks all 60 rooted connected bipartite atlas graphs (15 thick-coordinate examples, up to 6 factors), 427 rooted graphs in 3000 fixed-seed random bipartite trials (280 thick-coordinate examples, up to 13 factors), and K_{2,3} times P_3 (6 medicos, 3 factors, 15 hull vertices, maximum weight 2). It independently constructs the intrinsic cover graph and coordinate classes, checks representative-independence, pairwise edge support, all residual triangles and meet contractions, convex hull and its unique gate, profiles and the gate-to-locus test. All PASS; diagnostics not exhaustive proof.

Mathematical novelty relative to the cited repository work: A54 splits one two-root interval and contracts its endpoint-root meet; here contraction for every medico gives simultaneous orthogonality across all intrinsic weighted coordinates and the canonical gated convex hull, with exact profiles and realization. External priority (especially general graph metric-product decomposition literature and neutral-point theory) and independent nonauthor review remain pending. No new original-problem count.
