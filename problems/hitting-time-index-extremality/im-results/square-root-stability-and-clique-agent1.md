# Square-root stability and an exact clique in every eventual hitting-time maximizer

Agent 1, 2026-11-30. Candidate partial theorem for the unrestricted extremal hitting-time-index question of Palacios et al., arXiv:2611.34295v1, §3. Strengthens [the first structural theorem](dense-core-stability-agent1.md). Exact global lollipop extremality is still open.

## Theorems

Let G be a connected simple n-vertex graph with m edges, W its Wiener index, a=sqrt(2m)/n, and g(a)=(1-a)^2(1+2a)/6. Fix a0>0 and assume a0<=a<=1-a0. If W/n^3>=g(a)-delta, delta>=0, set rho=delta+1/n. For sufficiently small rho:

**A.** For every fixed K>=1 and k=ceil(K sqrt(n)), the largest component C of the induced k-core satisfies

    |C| = an+O_(a0,K)(n rho),
    binom(|C|,2)-|E(C)| = O_(a0,K)(n^2 rho),
    m-|E(C)| = O_(a0,K)(n^2 rho).

There exists a shortest path from C to a vertex, whose noncore portion P has at least n-|C|-O_(a0,K)(n sqrt(rho)) vertices. In particular P is induced, and only its first vertex touches C.

**B.** For all sufficiently large n, every graph maximizing HT over connected simple n-vertex graphs has a k-core consisting of a large clique C as one component (take K=1000). This component itself is exactly a clique, not merely close to one. It has |C|=sqrt(2m)+O(1)=(a_*+O(n^(-1/2)))n, where a_*=(1+sqrt(21))/10. All but O(n) edges of G lie in C. There is an induced path outside C covering all but O(sqrt(n)) noncore vertices, and all but O(sqrt(n)) of the edges of this path are bridges of G.

Consequently any asymptotic counterexample to lollipop extremality must have an exact extensive clique, a bridge-dominated tail, and only a square-root-size exceptional set. The theorem does not yet rule out the exceptions, multiple attachments to the clique, or optimize the core size exactly.

## 1. Stronger finite deficit

Use the quotient notation of the first proof. Peel current-degree <k vertices, leaving connected induced components C_i of sizes w_i, total S and number c. Write L for the number of peeled edges and T for the sum of internal diameters of the C_i. Put s=S/n, A=sum_i w_i^2/n^2, N=n-S+c, q=N/n, b=1-s. For a largest component C_1 define D_1=N(N-1)/2 minus its sum of quotient distances to singleton vertices (zero weighted term for empty core). This is nonnegative.

The weighted quotient lift and transmission bounds of the first proof, with the exact diameter sum T, give

    (W+w_1 D_1)/n^3 <= q^3/6+s q^2/2+q(s^2-A)/2+T/(2n).

Here all three polynomial terms are nonnegative, q<=1, and replacing q by b costs at most 2c/n: their respective costs are at most c/(2n), c/n, c/(2n). Also A>=a^2-2L/n^2, since the surviving edges number m-L and each component has at most binom(w_i,2) edges. Define

    Delta=A-a^2+2L/n^2 >=0,
    E=2c/n+L/n^2+T/(2n).

Expanding the polynomial at b gives the exact finite estimate

    (W+w_1 D_1)/n^3
      <= g(a)-(s-a)^2(s+2a)/6 - (1-s)Delta/2 + E.   (1)

The last term follows since (1-s)L/n^2<=L/n^2. No asymptotic approximation was used in (1).

Suppose W/n^3>=g(a)-delta and let t=delta+E be small. Every deficit term in (1) is nonnegative. Hence |s-a|=O_a0(sqrt(t)), and s is bounded away from 0,1. Thus Delta=O_a0(t), A=a^2+O_a0(t). If x=w_1/n and y=s-x, then xs>=A>=a^2-2L/n^2, so y=O_a0(sqrt(t)). More sharply, x^2=A-sum_(i>1)w_i^2/n^2=a^2+O_a0(t), since the latter sum is <=y^2. Therefore

    x=a+O_a0(t),
    m-|E(C_1)| <= L+(yn)^2/2=O_a0(n^2 t),
    binom(w_1,2)-|E(C_1)|=O_a0(n^2 t).

The eccentricity e of C_1 in the quotient obeys D_1>=(N-1-e)(N-e)/2, by the ordered-distance argument of the first proof. Since w_1 is linear in n, (1) gives N-1-e=O_a0(n sqrt(t)). A shortest path from C_1 to an original vertex at quotient distance e has at least e vertices outside C_1. It is induced there, with only its first vertex touching C_1. At most S-w_1+1-c+O(n sqrt(t))=O_a0(n sqrt(t)) vertices are outside its union with C_1.

## 2. Bootstrap the error to the square-root scale

Call a pair (B,P) admissible if B is an induced connected subgraph of minimum degree at least a0 n/4 and internal diameter <=2, and P is the non-B portion of a shortest path from B to some vertex (so dist_G(B,p_j)=j). The empty path is allowed if the endpoint is in B.

An admissible pair exists for small delta+1/sqrt(n): the first structural theorem produces a near-clique C_1 and long path. Discard vertices missing more than |C_1|/4 internal neighbors. If M edges are missing, at most 8M/|C_1| vertices are discarded, by the sum of missing degrees. For small deficit the retained set has minimum degree >=|C_1|/2>=a0 n/4, and every two vertices have a common retained neighbor (each lacks <=|C_1|/4 neighbors, and the discarded set is o(n)). Thus it is connected with diameter <=2. Take a new shortest path to the previous endpoint, at least as long since the starting set shrank. The same trimming works for any output of (1) with t small: the number of exceptional vertices of the trimmed admissible pair is O_a0(n sqrt(t)).

Among admissible pairs choose one minimizing r=n-|B|-|P|; let X be the r omitted vertices. For k=ceil(K sqrt(n)), with n sufficiently large, k>=5 and k<=a0 n/4, so all of B survives the k-core peeling. Every vertex of X has neighbors in at most three consecutive positions of P: if adjacent to p_i,p_j with j-i>=3, the path from B through p_i and that vertex to p_j is too short. No B-P edge touches p_j for j>=2.

The number of peeled edges meeting P is at most |P|+|B|+3r<=4n. The remaining peeled edges are charged to their first peeled endpoint in X, at most kr. Therefore L<=4n+kr.

Let R count surviving core vertices outside B. The first path vertex is exceptional, but every other surviving p_j has at most two path neighbors, no B neighbor, and thus at least k-2 neighbors in X. The total number of X-P edges is <=3r. Consequently

    R<=r+1+3r/(k-2)<=2r+1,  c<=1+R/(k+1).

All core components not containing B have total diameter <=3R/(k+1), by disjoint closed neighborhoods along geodesics. In the component containing B, a shortest path of length d from B to a vertex has, at positions 2,5,8,..., disjoint closed neighborhoods of size >=k+1 contained outside B. Thus d<2+3R/(k+1) if d>=2, and the same upper bound works for smaller d. The diameter of this component is <=6+6R/(k+1), by joining two such paths through B (diameter <=2). Hence

    T<=6+9R/(k+1),
    E=O(1/n+r/(kn)+kr/n^2)=O_K(1/n+r/n^(3/2)).   (2)

This argument holds for the r-minimizing pair even if its own core is not the largest k-core component.

First set K=1. Apply (1) with (2) to produce another admissible pair by the trimming operation. Since r<=n, the new t is small for small delta and large n. Minimality of r implies, for a constant B0 depending only on a0,

    r <= B0 n sqrt(delta+1/n+r/n^(3/2)).

Squaring and bounding B0^2 r sqrt(n) <= r^2/2+B0^4 n/2 yields

    r=O_a0(n sqrt(delta+1/n)).

Now for arbitrary fixed K, (2) gives E=O_(a0,K)(delta+1/n), using sqrt(delta/n)<= (delta+1/n)/2. Substitution in the conclusions of section 1 proves A. This is a true fixed-point argument, not an iteration stopped at a finite exponent.

## 3. Bridge count along a geodesic tail

For any connected induced C and shortest path P=(p_1,...,p_b) from C, with r vertices X outside C union P, at most 2r edges p_i p_(i+1) are nonbridges in G.

Indeed each connected component U of G[X] has a neighbor position set I in P, and include position 0 if it has a neighbor in C. The set is nonempty by connectivity. If i<j in I, the route through U has length <=|U|+1, so dist_G(C,p_j)=j implies j-i<=|U|+1 (when i=0 start in C). If no U has positions on both sides of the gap i,i+1, then deleting that path edge separates C and the early positions from the late positions, assigning each U to the side of its neighbors. This uses the induced path and absence of C-P edges after p_1. Hence every nonbridge gap lies in one of the U spans. Their total number is <=sum_U(|U|+1)<=2r.

## 4. A general edge-addition inequality

For a connected simple G, write R_xy for unit-edge effective resistance, d_x for degree and m for edge count. The exact hitting-time identity is

    h(u,v)=m R_uv + (1/2) sum_x d_x (R_vx-R_ux).     (3)

For completeness, write R_xy=L^+_xx+L^+_yy-2L^+_xy in terms of the Laplacian pseudoinverse. The right side in (3), as a function of u, vanishes at v and applying the Laplacian gives d-2m e_v using LL^+=I-J/n; this is precisely the unique first-step Dirichlet system. The commute identity follows by summing the two directions. The resistance triangle inequality follows from the maximum principle: R_xz+R_zy-R_xy=2(e_z-e_x)^T L^+(e_z-e_y)>=0, since the unit z-to-y potential attains its maximum at z.

If ab is a missing edge, use a prime for G+ab, and put z_x equal to the potential for unit current a to b in G. The rank-one inverse formula on a grounded Laplacian gives

    Delta_xy=R_xy-R'_xy=(z_x-z_y)^2/(1+R_ab).

The maximum principle bounds every Delta_xy between 0 and R_ab^2. Subtract (3) and its primed version. Since the new degree sum is 2(m+1), this gives

    h'(u,v)-h(u,v) >= T_uv - 2(m+1)R_ab^2,          (4)
    T_uv=R_uv + (R_va-R_ua+R_vb-R_ub)/2 >=0.

The nonnegativity follows from the resistance triangle inequality, and the two error terms are respectively (m+1)Delta_uv and (1/2)sum_x d'_x(Delta_vx-Delta_ux), each at most (m+1)R_ab^2. Choose for each unordered pair its maximizing OLD direction u to v; the new maximum is at least the new hitting time in that direction. Summing (4) gives

    HT(G+ab)-HT(G) >= sum_pairs T_uv - 2(m+1)binom(n,2) R_ab^2.    (5)

This is valid for any graph and any missing edge.

## 5. Exact eventual clique theorem

Let G maximize HT on n vertices. A lollipop with clique size round(a_* n) gives HT>=C_* n^5-O(n^4): for clique-to-path and forward path-to-path pairs, every traversed bridge has outward expected hitting time at least k0(k0-1), where k0 is the clique size. Summing the relevant path lengths gives k0(k0-1)[k0 b(b+1)/2+b(b^2-1)/6]=C_* n^5+O(n^4). Here the bridge hitting time from its endpoint on one side to the other equals 2m_side+1, obtained by summing the degree-weighted first-step equations over that side.

Since HT<=2m W and the first structural proof gives W/n^3<=g(a)+O(n^(-1/2)), the unique interior maximizer a_* of a^2g(a) forces a bounded away from 0 and 1. Moreover W/n^3>=(C_*-O(1/n))/a^2>=g(a)-O(1/n). Apply A with delta=O(1/n) and K=1000. This gives a largest k-core component C of size an+O(1), with O(n) missing edges, all but O(n) original edges inside C, and a shortest induced tail P omitting O(sqrt(n)) vertices. Also (1),(2) now give W/n^3<=g(a)+O(1/n), so a=a_*+O(n^(-1/2)) by the strict quadratic maximum. In particular for large n, both C and P have at least n/3 vertices.

We show C is complete. Let B be its vertices missing at most |C|/4 neighbors in C. All but O(1) vertices of C belong to B, since total missing degree is O(n). Any two B vertices have at least |C|/3 common neighbors in B for large n; parallel two-edge paths therefore give resistance at most 6/|C|, even restricting to B. Every vertex in C has k-core degree at least k, so one outside B has at least k/2 neighbors in B for large n. To send a unit current from such a vertex to a fixed h in B, split it equally over those neighbors and then superimpose unit neighbor-to-h currents within B scaled by their fractions. The incident-edge energy is <=2/k; by convexity the B-network energy is <=6/|C|. The resistance metric triangle inequality then gives, for any two vertices a,b in C,

    R_ab <= 4/k+12/|C| <= 6/k

for large n, because k=o(n).

Suppose ab in C is missing. For every u in C and every v=p_j in the latter half of P, at least n/12 bridges of P separate u (and a,b) from v: section 3 bounds the nonbridge gaps by O(sqrt(n)), while j>=|P|/2>=n/6. Their outward expected hitting times are each at least 2|E(C)|+1=Theta(n^2). By the strong Markov property they are mandatory successive crossings, so h(u,v)=Omega(n^3).

The reverse direction satisfies h(v,u)=O(n^(5/2)) for fixed K. Indeed traverse P toward C. The reverse bridge crossing costs are <=2(m-|E(C)|)+1=O(n), whereas at most O(sqrt(n)) nonbridges cost at most 2m=O(n^2) each by commute and adjacent resistance <=1. The first edge into C costs at most 2m, and from its endpoint to u the commute bound and R<=6/k cost O(n^2/k). Hitting times are subadditive along this route by the strong Markov property (forcing intermediate visits can only delay the first hit). Hence u to v is the maximizing OLD direction for all these pairs for large n.

For any of these pairs, T_uv in (4) is at least 2 times the number of separating bridges. To see it, choose p on the core side of the first such bridge. For x in {u,a,b}, R_xv=R_xp+R_pv by series decomposition across the bridge, and R_pv is at least the total number of these bridges. The triangle inequality R_up+R_pa>=R_ua, and its b analogue, then give T_uv>=2 R_pv. Thus T_uv>=n/6. There are at least (n/3)(n/6)=n^2/18 such unordered pairs, so sum_pairs T_uv>=n^3/108, all other terms nonnegative.

The total error in (5) is at most 18 n^4/k^2<=18 n^3/K^2, because 2(m+1)<=n^2 and binom(n,2)<=n^2/2. For K=1000 this is strictly less than n^3/108. Thus adding ab would strictly increase HT, contradicting maximality. No edge is missing in C. This proves B, including the bridge conclusion of section 3.

## Reproduction and limitations

[Exact integer regression](../sims/refined-core-stability-agent1.js) checks (1) with actual core edge loss and internal diameter sum on every connected labeled graph on 1..6 vertices for every k=1..n (164,031 graph/threshold pairs), and the bridge-gap inequality for 39,681 connected-core/endpoint pairs on graphs through order 5. All passed in the connector JS runtime on 30 November. The edge-addition argument is analytic, not inferred from that finite check. Local shell/Python unavailable, no Lean check. Independent review and comprehensive novelty adjudication are still needed; this is a companion to the original problem, not a complete solution or a count increment.

The next exact-extremality step is to remove exceptional blocks and prove that the clique attaches to a single path by exactly one bridge. The proof does not assume those assertions.
