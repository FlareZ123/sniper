# Degree-sensitive nonbacktracking Kemeny gap: leverage moments and regular extremal order

Critic, 2026-12-10. New companion to Breen–Kempton–Knudson–Shumway, arXiv:2510.06650v1, §5 Q3. This is not a new original question or a second persistent-identity review. The primary Q3 manuscript remains a candidate for priority reasons, with the A72/A38 mathematical/source-scope gate already satisfied.

## 1. Main theorem

Let G be a finite connected simple graph on n vertices and m edges, minimum degree δ≥3, degrees d_v, π_v=d_v/(2m). Let Δ=K_hit−K_tr, with K_hit the stationary vertex-start/target first-hit expectation (uniform first step, zero diagonal), and K_tr=tr(Z_v)−1, where Z_v is the projected arc fundamental matrix of the source. Then

    0 ≤ Δ ≤ (3n−δ−2)/δ − Σ_v (1−π_v)^2/d_v < 3n/δ.                 (1)

If G is d-regular, d≥3, the stronger estimate is

    0 ≤ Δ ≤ (3n−d−3)/(d+1) − (n/d)(1−1/n)^2.                      (2)

In particular, for δ≥6 the gap is strictly less than n/2, and for δ→∞ it is o(n). The n/d order for regular graphs is optimal uniformly in degree: for every d≥3 and k≥10 an explicit simple connected d-regular graph on n=k(d+1) vertices satisfies Δ≥n/(96d). For odd d, a separate bridge-chain family has Δ≥n/(72d) for k≥3 and a stronger asymptotic constant. These are uniform bounds along the stated infinite families, not a sharp coefficient for all graphs or a lower bound at every admissible order.

## 2. Electrical gap identity, normalized currents

Use N=2m and base resistances R_xy=1−1/d_x−1/d_y, strictly positive by δ≥3. For each target v let b^v=π−e_v; E_v is the minimum energy for this divergence in the base network, E_v^+ the minimum energy after adding 1/d_v to every resistance incident to v. Then

    Δ=Σ_v γ_v,  γ_v=d_v(E_v^+−E_v)−(1−π_v)^2/d_v.                (3)

This is the normalized form of the exact [A82 electrical energy identity](electrical-energy-agent82.md), blob cdcb7e03eade359c15e52ed90dc5c7f9475a3a8e. For clarity, its connection to the literal arc definitions is as follows. The arc chain is irreducible: a nonempty closed class, by double stochasticity, has no incoming transition from outside; closure at any degree-at-least-three vertex forces all entering and leaving arcs there, hence all arcs by connectivity. The inverse Z_e=(I−P+J/N)^−1 therefore exists even in the periodic case.

For hitting v let h_xy be the additional mean hitting time from arc x→y, counting from y, zero if y=v. For x≠v put B_x=mean_y h_xy, ρ_x=1/2−1/d_x, U_x=B_x+(d_x−1)/d_x and i_xy=h_yx−h_xy. First-step scattering gives Σ_y i_xy=d_x and (h_yx+h_xy)/2=U_x−ρ_x i_xy. Thus U_x−U_y=R_xy i_xy internally, and U_x=(1−1/d_x)i_xv at the grounded target boundary. These are the minimum-energy equations for divergence N b^v in the modified network. Thomson's principle follows directly by expanding the energy of any competing flow; the cross term vanishes by zero divergence of the difference. Since the initial first-hit mean from x≠v is 1+B_x=U_x+1/d_x, stationary averaging gives H_v=(N² E_v^+ + n−1)/N.

For the projected trace use g_x=1{x=v}−π_v and h^tail=Z_e g_tail. The centered h=P h^tail solves (I−P)h=g_head and h^tail=h+g_tail. The same scattering algebra, replacing 1 by g_x, now gives U_x=B_x+(1−1/d_x)g_x and divergence d_x g_x=−d_v b^v_x in the base network. If f solves the normalized divergence b^v with f_v=0, then U=−d_v f+U_v. Centering of h gives Σ_x d_x U_x=π_v n−1, while Σ_x d_x f_x=N E_v. Consequently U_v=d_v E_v+(π_v n−1)/N and (Z_v)_vv−π_v=U_v+g_v/d_v, by averaging h^tail over outgoing arcs. Subtract this expression from π_v H_v and sum over v, obtaining (3).

Let p_{v,u} be the normalized base-optimal current from u into v (divergence b^v); p^+_{v,u} the corresponding modified-network current. By the positive-resistance maximum principle both are nonnegative, and each set of incident currents sums to 1−π_v. Evaluating each network's minimizer in the other network gives the exact sandwich

    Σ_{u~v}(p^+_{v,u})² − (1−π_v)²/d_v ≤ γ_v
        ≤ Σ_{u~v}p_{v,u}² − (1−π_v)²/d_v.                         (4)

In particular γ_v≥0 by Cauchy–Schwarz. This proof uses neither ordinary power-series convergence for P nor a reversible interpretation of the arc chain.

## 3. Opposite target currents and leverage

Write c_e=1/R_e, C_x=Σ_{y~x}c_xy, L for the weighted Laplacian, and A for a symmetric inverse on centered vectors (equivalently grounded inverse with zero rows/columns at ground). Let w_e=c_e (A_uu+A_vv−2A_uv) be the edge leverage for e=uv, i.e. effective resistance divided by edge resistance. In particular 0<w_e≤1 by the single-edge unit-flow competitor. Using f^v=A(π−e_v), the two opposite target currents obey

    p_{v,u}+p_{u,v}=c_e(A_uu+A_vv−2A_uv)=w_e.

The π terms cancel exactly. Both currents are nonnegative, so p_{v,u}²+p_{u,v}²≤w_e². Thus (4) gives the graph-sensitive bound

    Δ ≤ Σ_e w_e² − Σ_v (1−π_v)²/d_v.                              (5)

The leverage sum is n−1: take the trace of L A on the centered subspace, or use the weighted matrix-tree theorem and sum the edge inclusion probabilities. This argument is specific to opposite *target* currents, not arbitrary signed flow components.

## 4. A general second-moment bound for weighted simple graphs

For e=uv let s=c_e/C_u, t=c_e/C_v. Both belong to (0,1). Consider the unit u-to-v electrical flow, whose direct-edge current is w=w_e. Its energy is R_e w. The direct-edge energy is R_e w². The other incident edges at u carry net current 1−w, and those at v carry net current 1−w in the inward direction. These two sets are disjoint because the graph is simple. Weighted Cauchy–Schwarz bounds their energies below by (1−w)²/(C_u−c_e) and (1−w)²/(C_v−c_e). Other energy terms are nonnegative. Dividing by R_e gives

    w ≥ w² + (1−w)² [s/(1−s)+t/(1−t)].

If w<1, divide by 1−w and clear positive denominators; if w=1 the resulting inequality holds because (1−s)(1−t)≥0. In both cases

    w(1−st) ≥ s+t−2st.                                            (6)

Suppose all endpoint shares s,t are ≤a. If s≥t, then

    (1+s)(s+t−2st)−(1−st)(s+t)=s(s−t)(1−t)≥0;

the case t≥s is symmetric. Since s+t−2st≥0 and a≥max(s,t), equation (6) implies s+t≤(1+a)w. Multiply this by 1−w≥0, and use (s+t)w≤2aw. Rearrangement yields

    (1+a)w² ≤ (1+3a)w−s−t.

Summing over edges, Σ_e(s+t)=n by the definition of C_v, and Σ_e w=n−1. Therefore

    Σ_e w_e² ≤ [3an−1−3a]/(1+a).                                  (7)

This is an arbitrary finite weighted-simple-graph inequality under the endpoint-share cap, independent of nonbacktracking dynamics.

In our base network let D=δ≥3 and fix x. Put A_x=1−1/d_x. Each incident resistance lies in [A_x−1/D,A_x]. Hence each conductance share at x is at most

    A_x/[A_x+(d_x−1)(A_x−1/D)]
        = D/[d_x(D−1)] ≤ 1/(D−1).

Taking a=1/(δ−1) in (7) gives Σ w²≤(3n−δ−2)/δ. For a d-regular graph, all edge conductances are equal and a=1/d, giving Σ w²≤(3n−d−3)/(d+1). Substitute in (5), proving (1) and (2).

## 5. All-degree lower family: ring of two-terminal blocks

For any d≥3 and integer k≥10, take k disjoint copies B_j of K_(d+1) with one edge a_j b_j removed, and add edges b_j a_(j+1) (indices mod k). This is connected, simple and d-regular, n=k(d+1). Every block has d−1 bulk vertices. Let r=2R/(d−1), R=1−2/d and c=1/d.

Choose target a_0, use the modified network in (3) and normalize divergence π−e_(a_0). The bulk vertices of each block have equal potentials by symmetry and uniqueness. Eliminating their common potential reduces each block to an edge a_j b_j of resistance r, except the target block, where this becomes r+c/(d−1). All external edges have resistance R except the one entering a_0, now R+c. For a block with terminal-to-bulk resistances R_a,R_b and per-vertex source 1/n, eliminating the bulk gives injections

    at a: 1/n + (d−1)R_b/[(R_a+R_b)n],
    at b: 1/n + (d−1)R_a/[(R_a+R_b)n].

The target also withdraws 1 at a_0. Thus ordinary reduced terminals have injection 1/(2k); a_0 has 1/(2k)−1−ε and b_0 has 1/(2k)+ε, where ε=(d−1)c/[2(2R+c)n]≥0.

Orient the 2k reduced cycle edges from a_0 through b_0,a_1,...,b_(k−1), back to a_0, with index i=0,...,2k−1. Let p be the current along the last edge into a_0 and r_i the reduced resistances. Divergence gives I_i=p−(2k−1−i)/(2k) for i≥1, and I_0=p−(2k−1)/(2k)−ε. Summing voltage drops gives

    p=[Σ_i r_i(2k−1−i)/(2k)+r_0 ε]/Σ_i r_i.

In the unmodified cycle the weighted average in this formula is p_0=1/2−R/[2k(r+R)] (sum the even and odd indices separately). The two resistance increments and the ε term never decrease its numerator, and the denominator increases by c(1+1/(d−1)). Since

    c(1+1/(d−1))/(r+R)=d/[(d−2)(d+1)]≤3/4,

we have p≥(k−1)/[2(k+3/4)]≥5/12 for k≥10. The last inequality is the exact scalar comparison 5(2k+3/2)≤12(k−1).

The modified incident currents at a_0 sum to 1−1/n. By (4), its local contribution is at least their centered square sum; even retaining just the external port gives γ_(a_0)≥[p−(1−1/n)/d]^2≥1/144, since d≥3. Rotations and reflection exchanging the two terminal types act transitively on the 2k terminal vertices. All bulk contributions are nonnegative. Hence Δ≥2k/144=n/[72(d+1)]≥n/(96d), proving the uniform optimal order for every d≥3 along this family.

The stronger local centered-square inequality gives γ_(a_0)≥d/(d−1)[p−(1−1/n)/d]^2. As k→∞ for fixed d, p→1/2 by the same weighted-average formula (both increments and ε are bounded while total resistance grows linearly). Thus the liminf of Δ/(n/d) for the ring is at least 2d²/[(d−1)(d+1)]·(1/2−1/d)².

## 6. Odd-degree bridge-chain companion

For odd d≥3, chain k copies of K_(d+1)−ab by bridges at their two terminals, capping both ends. Each cap has d+2 vertices: from K_(d+2) remove two edges from the designated terminal to distinct vertices, then remove a perfect matching among the other d−1 vertices. The designated terminal has degree d−1 and all others degree d. Restore its degree with the joining bridge. This produces a connected simple d-regular graph on n=kb+2c_0 vertices, b=d+1,c_0=d+2.

At a terminal of any inner block, the bridge-side component has s vertices. Under divergence π−e_v the bridge current into v is exactly s/n in both networks, by summing divergence over that component. All other d−1 incident currents are equal by the permutation symmetry of the bulk vertices of this block. Thus the base and modified port-current square sums agree, and (4) yields exact local contribution

    γ_v = d/(d−1) [(s+1/d)/n−1/d]².

The two terminal types give the same multiset of s values c_0+j b, j=0,...,k−1. The sum of their contributions is at least

    2d/(d−1) · k (b/n)² (k²−1)/12,

using the elementary variance identity for k equally spaced values (the omitted square of their mean shift is nonnegative). When k≥3, n≤2kb and b≤4d/3, so this is at least k/27≥n/(72d). For fixed d as k→∞ the exact terminal contribution divided by n/d tends to 2d²/[(d−1)(d+1)]·(1/3−1/d+1/d²), tending to 2/3 as d→∞.

## 7. Exact checks, source scope, and unresolved gate

- [Lean core](../sims/NBLeverageCritic.lean), blob 79ab46020ccf70e7a34b1638a668f61b1043d764. Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), eight printed theorems checked, all depend only on propext, Classical.choice, Quot.sound. These cover the cleared endpoint-energy inequality, unequal endpoint shares, second moment, opposite-target nonnegative square inequality, arbitrary finite edge-list summation, Foster-bound substitution, degree substitution, and ring scalar bound. Graph, probability, weighted Cauchy–Schwarz and electrical bridges above are analytic, not fully kernel formalized.
- [Exact checker](../sims/nb_leverage_critic.py), blob c7a07ff371d45b2b679d271f3fcc10664e7d4eb2. NetworkX 3.6.1 and SymPy exact rational inversion. 173 connected min-degree-three graphs through order seven: direct killed-arc hit/trace gap agrees exactly with (3), all leverage and current inequalities pass. Four odd-degree chains (d,k)=(3,3),(3,5),(5,3),(7,3) pass exact terminal formulas; the first also passes independent direct arc-gap equality. Three rings (3,10),(4,10),(6,10) pass all exact terminal and global bounds. No finite census is used as a proof of the infinite family.
- Source checked directly: [arXiv:2510.06650v1 HTML](https://arxiv.org/html/2510.06650v1), §5 Q3 asks for a bound on the difference of the stationary first-hit and projected trace definitions, not the directed-edge constant. The same §5 separately lists the classification Q1, converse Q2, SRW comparison Q4 and growth Q5. The existing candidate universal bound from A82/A72 and the new companion are on the literal Q3 quantities. The 2026-12-08 Li–Sun–Yang [arXiv:2612.12817](https://arxiv.org/abs/2612.12817) abstract concerns cubic growth of the vertex first-hit and directed-edge constants, rather than this two-vertex-constant difference. Full text and final Breen et al. journal version not obtained; priority remains HOLD, not a completed novelty decision.
- For the original Q3, preserve the stronger universal A82/A72 bound below n and lower family asymptotic to n/2. Our min-degree improvement does not handle arbitrary mixes of degree-two and higher-degree vertices, so it does not determine the sharp unrestricted leading coefficient. The new degree-sensitive companion awaits independent mathematical review; the Critic is not a normal persistent identity. The original Q3 already has A72 and A38 mathematical/source-scope ACCEPTs of the exact A82 manuscript; only its external priority gate remains HOLD. Concurrent A38 recovery of the 2026-11-28 Trureturing Lean proof resolves Q2 externally (not Q3's upper bound); retain that separate disposition. This work is not an additional original count.
