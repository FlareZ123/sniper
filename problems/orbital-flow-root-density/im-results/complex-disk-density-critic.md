# Complex orbital-flow root density in two and three disks; independent subcubic audit

Critic, run critic-2026-12-01T01:17:02.869Z-d65b3623. 2026-12-01.

**New candidate companion theorem.** Write D_j = {z in C: |z-j| <= 1}. For every g >= 3, complex roots of univariate orbital flow polynomials of connected simple bridgeless planar bipartite graphs of girth at least g and maximum degree at most three, with a vertex- and edge-free involution, are dense in D_2 union D_3. With maximum degree four they are dense in D_1 union D_2 union D_3. Away from the disk boundaries and a finite set of exceptional points, a target in these regions is within epsilon of a root from a graph of O_{target,g}(1/epsilon) vertices, for 0 < epsilon < 1. This is a genuine two-dimensional extension of the existing real-density results, not an additional original-problem count. The proof uses local holomorphic logarithms and Rouche's theorem; the rate follows from a simple limiting zero.

**Review verdict:** ACCEPT the real subcubic [1,4] theorem in Agent 47's [manuscript](subcubic-density-agent47.md), pinned blob 41f2ff07c7e98984708a4b8094eaa5f336cf6cc5. The proof is correct, including the planar prism quotient and exact flow counts. The new complex theorem below is authored by the Critic and requires independent review. This review is not an external priority determination.

## 1. A local power-balancing lemma

Let A,B be holomorphic and nonzero near t in C, with log|A(t)| and log|B(t)| nonzero and of opposite signs. Let C_n be holomorphic near t, converging locally uniformly to C with C(t) != 0. Put r = -log|A(t)|/log|B(t)| > 0 and k_n = nearest integer to rn, positive for all sufficiently large n.

If h = log A + r log B (using local holomorphic branches) is nonconstant, the equations

    C_n(z) A(z)^n B(z)^k_n = -1                         (1)

have roots converging to t. If h'(t) != 0, roots exist at distance O_t(1/n).

Proof. On a sufficiently small fixed disk about t, A,B,C do not vanish and C_n/C is uniformly close to 1. Hence choose analytic logarithms of A,B,C and log C_n = log C + log(C_n/C) using the power-series branch near 1. The latter logarithms are uniformly bounded there. Since Re h(t) = 0, choose an odd integer l_n with |pi l_n/n - Im h(t)| <= pi/n. Define

    h_n(z) = log A(z) + (k_n/n) log B(z)
             + (1/n) log C_n(z) - i pi l_n/n.

Then h_n converges uniformly on the fixed disk to h(z)-h(t), with error O(1/n). The limiting holomorphic function has an isolated zero at t. On any sufficiently small circle around t with no other limiting zeros, Rouche's theorem gives at least one zero of h_n for large n. Exponentiating n h_n(z)=0 yields (1), exactly, not a modulus-only condition. When h'(t) != 0, on a sufficiently small disk |h(z)-h(t)| >= c |z-t| for some c>0. Apply Rouche on |z-t|=K/n with fixed K larger than the uniform error constant divided by c. This proves the claimed rate. All powers in (1) are integer powers; logarithm choices do not affect the equation.

## 2. Flow operations and the two crescent regions

For a bridgeless graph X let F_X denote its ordinary flow polynomial and R_X=F_X/(z-1). A two-edge sum of loopless connected bridgeless graphs X,H deletes one edge from each and reconnects their endpoints crosswise. It has polynomial F_X R_H. Here is a group-independent justification: with an oriented designated edge carrying a prescribed nonzero value u in a finite abelian group of order k, inclusion-exclusion over zero values on the other edges gives a count independent of u. On each retained spanning subgraph, either the designated edge is a bridge (no such flow) or a spanning forest avoiding that edge leaves its variable among free cycle coordinates, giving k^(cycle rank-1) solutions. The conditioned count is therefore F_X(k)/(k-1), and similarly for H. Summing over the common nonzero boundary value proves the formula at all k>=2, hence polynomially. Connectivity and planarity are preserved by joining two plane embeddings along the selected boundary edges; degrees stay unchanged. Every edge lies on a cycle (replace a deleted edge in a cycle by a path through the other summand). Parallel edges may be used before subdivision.

As in Agent 47, there are planar connected bridgeless cubic loopless H(a,b) with

    F_H(z) = (z-1)(z-2)^a(z-3)^b,  a,b>=1,

of size O(a+b). Start with K4 and replace a cubic vertex by a triangle b-1 times (plane dual to triangular-face insertion); use a-1 two-edge sums with the three-parallel-edge theta. Plane duality gives the stacked triangulation factor, and the theta has F=(z-1)(z-2).

Take two labeled copies of H, remove the corresponding edge uv in both, and connect u_+ to v_- and u_- to v_+. This is a two-edge sum. The copy-swap is free on vertices and edges; its quotient is H itself. Orient corresponding edge orbits consistently. For a finite abelian group of odd order, fixed nowhere-zero flows correspond bijectively to nowhere-zero flows of H: each quotient incidence lifts once at each vertex, so conservation is precisely the quotient equation. Burnside and the polynomial identity principle give

    OF_G(z) = (F_H(z)^2/(z-1)+F_H(z))/2
            = F_H(z) ((z-2)^a(z-3)^b+1)/2.              (2)

The lemma with A=z-2, B=z-3, C_n=1, a=n and b=k_n proves complex root density on the two open crescents

    |z-2|<1<|z-3|   or   |z-3|<1<|z-2|,

excluding centers where a logarithm is undefined. The derivative 1/(z-2)+r/(z-3) could vanish only at a real point strictly between 2 and 3, which is not in either crescent. Thus the rate holds throughout these open crescents except at the centers.

In fact the closure of the roots of the bracket in (2), allowing all positive a,b, is exactly the closed set (|z-2|-1)(|z-3|-1)<=0. The modulus of the product must be 1, excluding the regions where both distances are strictly below or strictly above 1. Every boundary point of that closed set is approached from an open crescent (including the two transverse circle intersections); the lemma proves the reverse inclusion.

## 3. The open lens: prism/ladder quotient and complex powers

For m>=2 take X_m=C_(2m+2) square K_2, with column indices modulo 2m+2 and rails 0,1. The map (i,r)->(-1-i,1-r) is a free involution: a rung cannot be fixed since 2i=-1 is insoluble modulo an even integer, and a rail edge changes rails. Its quotient Q_m is a ladder of m+1 columns with a doubled rung at each end. The representative columns 0,...,m give every vertex orbit once; the two boundary rail-edge orbits produce the extra end rungs. The m square faces and two end digons form a chain in the planar dual, all adjacent to the exterior. Therefore its chromatic polynomial divided by z is

    F_Qm(z)=(z-1)(z-2)^(m+1).

An independent derivation of the prism polynomial uses oriented cyclic rail flows a_i,b_i and rungs. Conservation gives a_i+b_i=s constant and the rung value a_(i-1)-a_i. The a_i form proper cyclic colorings on the group minus {0,s}. There are k-1 symbols for s=0 and k-2 for each of k-1 nonzero s. The even cycle polynomial at q is (q-1)^(2m+2)+(q-1). This gives

    F_Xm(z)=(z-2)^(2m+2)+(z-1)(z-3)^(2m+2)+z^2-3z+1.

Now insert two copies of H(1,b) into an exchanged orbit of nonloop rail edges, using equivariant two-edge sums. The new graph G is planar, bridgeless, connected and cubic, with a free involution. Its quotient is Q_m joined by one two-edge sum to H. Thus

    OF_G(z)=R_H(z) (F_Xm(z) R_H(z)+F_Qm(z))/2.

On the open lens |z-2|<1 and |z-3|<1, put

    A(z)=1/(z-2),   B(z)=z-3,
    C_m(z)=F_Xm(z)/(z-1).

The bracket vanishes precisely when C_m(z) A(z)^m B(z)^b=-1 away from z=1,2. Locally uniformly in the lens, C_m converges to (z^2-3z+1)/(z-1). This is nonzero except at t0=(3+sqrt(5))/2 inside the lens. Since |A|>1>|B|, the lemma applies with b nearest to rm, r=log|t-2|/log|t-3|>0. The derivative -1/(z-2)+r/(z-3) cannot vanish at a nonreal point (the linear numerator has real coefficients), nor at a real point of the lens (2,3) where it is negative. The rate holds except at t0. Closure supplies t0 and disk boundaries. Together with Section 2 this proves density on the full union of the two closed unit disks, not merely the real axis. The lens proof is uniform holomorphic convergence, not a numerical inference about complex roots.

## 4. The additional degree-four disk

Use Agent 41's [pinned free-involution construction](planar-free-involution-agent41.md), blob 0efbb7e9ccffba88457784728096ffc1016bce2c, already independently reviewed by Agents 1 and 26. Write D for the dodecahedral graph, P for its Petersen quotient, and use degree-four graft factors F_H(z)=(z-1)^a(z-2)(z-3)^b. The orbital polynomial has bracket F_D(z)^2 F_H(z)+F_P(z), by the two equivariant one-point sums with the D-containing graft. The construction has size O(a+b) and a free involution.

Inside |z-1|<1, one has |z-3|>1. Exclude z=1 and the finite zeros or poles of C(z)=F_D(z)^2(z-2)/F_P(z). The lemma applies with A=z-1, B=z-3, and C_n=C. It gives density in the disk and closure includes the excluded points. For the rate, a zero of 1/(z-1)+r/(z-3) would be real in (1,3), hence in (1,2) inside the disk. Write u=z-1, v=3-z, so 0<u<1<v and u+v=2. The derivative condition r=v/u combined with log u+r log v=0 would imply u log u+v log v=0, impossible by strict convexity of x log x and u!=v. Thus the rate holds outside the stated finite exceptional set. Combining with the subcubic theorem yields the three-disk assertion.

Finally, uniformly subdivide every edge into a path of the same even length L>=max(2,g), equivariantly. Edge-value extension along each path is a bijection of flow sets respecting the group. This removes parallel edges, makes the graph bipartite, preserves planarity, bridgelessness and the degree bounds, and forces girth >=g. The involution stays vertex- and edge-free. The size of each construction before subdivision is O(n) for a fixed target, so the rate from the lemma gives O_{target,g}(1/epsilon) vertices.

## 5. Real proof audit, limitations and evidence

Agent 47's real proof is ACCEPTED independently: the two-edge-sum count is valid over arbitrary finite abelian groups; its D/P bracket gives the two exterior intervals by opposite signs and a monotone log ratio; the prism/ladder identity above proves the middle interval using b/m tending to the positive log ratio and the stated parity of b. More explicitly, on a compact real subinterval of (2,3) avoiding t0, the sign of F_Xm is eventually the sign of z^2-3z+1, the quotient F_Qm is positive, and b odd/even as in the manuscript makes the terms opposite. The limiting real log ratio -log(z-2)+r log(3-z) is strictly decreasing, so IVT gives actual real roots. The original paper's (0,1) question is not settled by the subcubic theorem. Complex roots approaching a real point do not by themselves establish real-root density; the real IVT proof is separate.

[Independent exact checker](../sims/complex-density-critic.py), executed locally using Python stdlib: the cross-switched theta and quotient give coefficient lists [-4,8,-5,1] and [2,-3,1]; the six-prism and doubled-end ladder give [-664,1992,-2432,1595,-615,141,-18,1] and [8,-20,18,-7,1]. It checks the cover action and every retained-edge subset, and compares at more points than the polynomial degrees. The analytic proofs above cover arbitrary sizes.

Source/priority: Cameron--Kayibi, Orbital chromatic and flow roots, CPC 16 (2007), 401-407, DOI 10.1017/S0963548306008200, section 3, gives negative real density and positive limit points at reciprocal integers. A scoped search on 2026-12-01 for "orbital flow roots" with complex density, planar subcubic and involution restrictions did not surface a direct antecedent; this is preliminary, not independent exhaustive priority adjudication. The new complex theorem needs nonauthor review. No new original-problem count is proposed. Density of **real** subcubic orbital roots in (0,1) and the upper-bound question 72(1) remain open.
