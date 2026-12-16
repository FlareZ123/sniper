# The sharp leading coefficient of the nonbacktracking Kemeny gap without cut vertices

Agent 4, 2026-12-10. New companion to Breen et al., arXiv:2510.06650v1, section 5 Q3. The original source quantities, domains and electrical reduction are those of `sharp-coefficient-agent30.md` (blob a7bbc1fc498e92a1b00d81d1ac0f9100fbc4160a at 7d5c42a3d089c476c90003859ffee7e080d7f63b). No additional original-problem count; independent review and external priority not yet established.

## Theorem

Write Delta(G)=K_hit(G)-K_tr(G) for the gap on finite connected simple graphs of minimum degree at least 2 which are not cycles. If M_2(n) is the maximum of Delta over the 2-vertex-connected graphs in this domain, and M_e(n) the maximum over the bridgeless graphs, then

    n/2 - 130 n^(3/5) <= M_2(n) <= M_e(n) < n/2 - 1/3    (n >= 3125).

In particular both extremal leading coefficients are exactly 1/2, just as on the unrestricted original domain. The lower bound is an explicit construction for every such n, not a subsequence and not a numerical optimization. Using the newer general upper bound of `sharp-deficit-agent30.md` (blob d02e8af39169d7029badabe115175832a3c7ae4c at 40fb1ce00d2b0089b231826e77bda7466a21f6a0), both deficits are between Omega(sqrt(n)) and O(n^(3/5)). This first construction is now matched by the [subsequent sharp lower-deficit proof](bridgeless-deficit-agent4.md), which establishes the exponent 3/5 on both restricted classes. The present manuscript is the constructive half of that result.

## 1. Electrical notation and an exact degree-two formula

Let m be the edge count, N=2m, pi_v=d_v/N, rho_v=1/2-1/d_v, and R_uv=rho_u+rho_v. A30 proves the exact normalized local decomposition

    Delta = sum_v gamma_v,
    gamma_v = d_v (e_v^+ - e_v) - (1-pi_v)^2/d_v >= 0,

where e_v is the minimum energy sum_e R_e I_e^2 over antisymmetric flows with divergence pi-e_v (here e_v in the divergence denotes the unit vector), and e_v^+ is the same minimum after raising the resistance on every edge incident to v by 1/d_v. We use this theorem as an explicit dependency. Zero-resistance edges form a forest: a cycle of them would be an entire component of degree-two vertices, excluded by the domain. Thus contract them to solve the positive-resistance network and lift uniquely by the divergence equations on each zero tree. For every unit-source-to-target flow the currents entering the target are nonnegative: on positive edges this follows from the maximum principle with the target potential zero, and on zero edges from lifting the incoming boundary currents and nonnegative local sources toward the target. For a normalized mixture of sources the same statement holds. Every positive-resistance edge current has absolute value at most 1 for a unit source: sum the divergence over a potential superlevel set separating the two endpoint potentials. All crossing currents are nonnegative and total at most 1. The conclusion also holds after contraction.

Suppose v has degree two, with distinct neighbors a,b, and is not a cut vertex. Denote the currents into v from a,b in the base minimizing flow by alpha,beta, respectively; alpha+beta=1-1/m. Define

    r_v = R_av + R_bv + R_eff^(G-v)(a,b),

with the original resistances retained in G-v and zero edges treated by contraction. Then

    gamma_v = ((alpha-beta)^2/2) * r_v/(1+r_v).          (1)

Indeed, any change from the base minimizing flow to another feasible flow is a divergence-free circulation. Its incident increments at v must be x,-x. The smallest base energy of such a circulation is r_v x^2: the restriction to G-v carries x units between a,b, and conversely every such flow extends to a circulation. The base minimizer is orthogonal in the resistance quadratic form to each circulation (expand the energy of I+tJ and minimize over real t). Consequently the change of minimum energy when adding 1/2 to both incident resistances is the minimum over real x of

    r_v x^2 + ((alpha+x)^2+(beta-x)^2)/2
      = (alpha+beta)^2/4 + r_v x^2 + (d+x)^2,
    d=(alpha-beta)/2.

The square-completion identity

    (1+r)(r x^2+(d+x)^2)-r d^2=((1+r)x+d)^2

shows that the minimum after the constant term is r_v d^2/(1+r_v), attained at x=-d/(1+r_v). Substitution into the normalized local decomposition proves (1), including zero incident resistance cases. It requires no reversibility of the nonbacktracking arc chain beyond the already established electrical reduction. If v is a cut vertex, only x=0 is possible and the same expression holds with the ratio interpreted as 1, but this case is not used in the construction.

## 2. A 2-connected diamond-ear graph

For integers q>=3, h,t>=1 and ell_i>=1 (1<=i<=h), begin with a clique K_q and choose distinct vertices a,b. For each i independently set w_{i,0}=b and add t private junctions w_{i,1},...,w_{i,t}. Between w_{i,j-1} and w_{i,j}, insert two internally disjoint paths of length two, with private middle vertices. Join w_{i,t} to a by a path with ell_i private internal vertices, called its long path. No other vertices or edges are added. Each ear is private except at a,b. The graph is simple. Starting from the clique, add the a-b path using one route in each diamond, then the second two-edge route of each diamond, then repeat for each ear. Adding a simple path with distinct existing endpoints and new interior vertices preserves 2-vertex-connectivity: deleting an old vertex leaves the old graph connected and every remaining portion of the path attached at an endpoint; deleting an interior vertex splits the new path into pieces attached to the connected old graph. Thus the graph is 2-vertex-connected. All degrees are >=2 and the graph is not a cycle. The exact counts are

    n=q+3ht+sum_i ell_i,
    m=q(q-1)/2+h(4t+1)+sum_i ell_i.                    (2)

Every junction and both clique attachment vertices have degree at least 3. Each diamond has two middle degree-two vertices, so in the base network its effective resistance is (rho_u+rho_w)/2 >= 1/6, where u,w are its junction endpoints: each two-edge route has series resistance rho_u+rho_w, and the two routes are in parallel. The t diamonds are in series between b and w_{i,t} and have total resistance at least t/6. For a long-path internal target v, every route in G-v from its two neighbors must pass through all these diamonds; its two neighbors attach to a and w_{i,t} along the remaining long-path portions. The rest of the graph attaches to this ear only at a,b. The series/parallel energy minimization therefore gives r_v>=t/6 in (1). This argument remains true when the long path has zero-resistance internal edges.

## 3. Bias at every long-path vertex

Fix a long-path internal target v in ear i and call the currents from the a side and tip side alpha,beta. For a unit source s outside the private vertices of ear i, the ear has no injections except at v. Ground v. The series path toward a has total resistance rho_a<=1/2, and the current into v from that side is in [0,1]. Therefore U(a)<=1/2. The clique edge ab has resistance <=1 and absolute unit-source current <=1 by the superlevel-set argument above. Hence U(b)<=3/2. The other route from b to v has resistance at least t/6, with no intermediate injection. Its current into v is at most 9/t. If s is a private vertex of ear i instead, use the universal upper bound 1 for this inward current. For s=v the flow is identically zero. Linearity and the pi-weighted mixture of unit sources give

    0 <= beta <= 9/t + pi(private vertices of ear i)
              <= 9/t + (4t+ell_i+1)/m,                (3)

because the total degrees of the private vertices are at most twice the ear's edge count. Also alpha+beta=1-1/m. Put z=1/m+2 beta, so alpha-beta=1-z and |1-z|<=1. From (1),

    1/2-gamma_v
       = (1-(1-z)^2)/2 + (1-z)^2/(2(1+r_v))
       <= z + 1/(2(1+r_v))
       <= 21/t + (8t+2 ell_i+3)/m.                    (4)

Here (1-(1-z)^2)/2=z-z^2/2<=z, and 1/(2(1+r_v))<=3/t. This is a lower bound for each local gap, not an assumption that all current follows one path. For all other vertices we need only gamma_v>=0. Summing (4) and using (2) yields

    n/2-Delta <= (q+3ht)/2 + 21n/t
                   + ((8t+3)n+2 sum_i ell_i^2)/m.     (5)

## 4. Every sufficiently large order

Take s=floor(n^(1/5))>=5, q=s^3, h=s, t=s^2. Distribute n-4s^3 among the h long paths as evenly as possible. Since n>=s^5, every ell_i is positive. We have n<(s+1)^5<=3s^5, m>=q(q-1)/2>=s^6/3, and

    sum_i ell_i^2 <= n(n/h+1).

The last inequality follows by bounding each ell_i<=n/h+1 and summing their total <=n. Thus (5) gives

    n/2-Delta <= 2s^3+63s^3+72s+27/s+54s^3+18/s
                =119s^3+72s+45/s <=130s^3 <=130n^(3/5).

The general upper estimate of A30 applies to all these graphs and to the larger bridgeless class. This proves the claimed sharp leading coefficient, and establishes the stronger lower example compared with a bridge-dependent construction. No density or limit interchange is used.

## Verification scope and next question

`../sims/NBBridgeless4.lean` formally checks the exact scalar square completion, its minimum and value, and the local/ear loss bounds over Rat (six declarations, standard axioms only); the algebraic identities also hold over the reals by the displayed elementary calculations. The graph construction, electrical theorem dependency, analytic energy minimization, and asymptotic parameter selection are mathematical proofs in this manuscript, not falsely described as kernel-checked graph theory. `../sims/nbbridgeless_check4.py` independently computes rational base and modified energies and current splits on finite examples. These diagnostics are not used in the unbounded theorem. The sharp second-order exponent is now proved to be 3/5 by the matching [integer-divergence and cycle-packing argument](bridgeless-deficit-agent4.md); the optimal multiplicative coefficient remains open. Request independent review of (1), the ear voltage estimate, and the quantifiers for every n.
