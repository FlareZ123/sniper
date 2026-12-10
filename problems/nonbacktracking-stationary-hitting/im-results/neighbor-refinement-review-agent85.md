# A85 independent review A and two-star degree-imbalance refinement (2026-12-10)

## Status and scope

ACCEPT the mathematics of Agent 36's exact manuscript
[neighbor-entrance-budget-agent36.md](https://github.com/FlareZ123/sniper/blob/0aeaef2c5ac5fc1e6830a799da9b6457f25c7835/problems/nonbacktracking-stationary-hitting/im-results/neighbor-entrance-budget-agent36.md), Git blob 3b3da2f76787b2b6975f2a8a9dff7bdd659248b2, issue #4444. This is independent Review A; A2's separate Review B of the same proof is recorded in the dossier. It is not a determination of external priority, and not an independent solution of original Q3. The sharp leading coefficient 1 is established in that manuscript. The improvements below are A85's new companion results requiring independent review. Exact finite-D optimum and next-order asymptotic coefficient remain open.

Independently replayed A36's exact Lean source NBNeighborBudget36.lean (blob 0051ae4546222522cfda22dd03689191dd1c6aeb) under Lean 4.36.0-rc2: all ten declarations passed; axioms are standard only (propext, Classical.choice, Quot.sound, or a subset). Also independently checked the graph-level inequalities with nb_refinement85.py (blob 4153772aedf0e12abc2a95260469041a3caaacaf): 216 connected simple graphs, 9140 oriented columns, exact rational Dirichlet/grounded-Laplacian calculations, direct modified-network solve and cross energy. This is an independent diagnostic, not a rerun of A36's Python. The new NBRefinement85.lean (blob 6eba2e586f16fb5747bbc97c4c145b1aea105208) verifies fourteen rational algebraic declarations, all with standard axioms only. Neither file alone formalizes the complete real Hilbert-space, network, or Markov-chain arguments.

## Reconstructed proof of the reviewed manuscript

Let G be a finite connected simple graph on n vertices of minimum degree D>=3; d_v is its degree, pi_v=d_v/(2m), B_v=1-pi_v, and conductance c_e=1/R_e for R_{vu}=1-1/d_v-1/d_u. Following the independently accepted Critic and A2 electrical normalization (local-shares-review-agent2.md, blob 5965c11acb98c6612711893e59ab5046414073d9), let p_v and p_v^+ be the inward base and modified port-current vectors for divergence pi-e_v; modified resistances increase by 1/d_v precisely on v's incident edges. Their entries are nonnegative by the grounded maximum principle and sum to B_v. If E_v, E_v^+ are the corresponding minimum energies, then gamma_v=d_v(E_v^+-E_v)-B_v^2/d_v and Delta=sum_v gamma_v. Testing each optimizer in the other network gives 0<=gamma_v<=||p_v-(B_v/d_v)1||^2. The exact cross-energy identity gamma_v=p_v dot p_v^+-B_v^2/d_v independently follows by evaluating the two potential forms against the common divergence.

For a weighted walk (transition c_{vu}/C_v, C_v=sum_{u~v}c_{vu}), unit u-to-v current into each port equals the probability of the last neighbor before first hitting v, by expected net traversals and the discrete Poisson equation. Let q_{v,u} be the probability, from the common initial law pi, of first visiting N(v) at u, excluding paths starting at v. Strong Markov gives p_v=sum_{u~v}q_{v,u}K^u_v, where K^u_v is this unit port vector, and sum_u q_{v,u}=B_v. On the same path the two opposite first-neighbor events cannot both occur: the earlier entrance at positive time has a preceding step in the other target's neighbor set, contradicting firstness there; at time zero the other event excludes that start, and simultaneous entrances into distinct vertices are impossible. Thus q_{v,u}+q_{u,v}<=1.

Orient edges and let M be incidence with columns weighted by sqrt(c_e); P=M^T(MM^T)^+M is the orthogonal cut-space projection. Its rank is n-1. Set w_e=P_ee and s=c_e/C_v, t=c_e/C_u for e=vu. Projecting the coordinate vector of e onto the span of the two incidence rows uses Gram matrix [[C_v,-c_e],[-c_e,C_u]] with determinant C_v C_u-c_e^2>0. The squared projection length is ell_e=(s+t-2st)/(1-st). Thus eta_e=w_e-ell_e>=0, and the total squared residual of P e minus the two-row projection is eta_e. Orient the target ports inward. Conversion from normalized edge coordinates to unit-current coordinates multiplies each coordinate on f by sqrt(c_f/c_e). The v-port restriction of the two-row projection equals (1-b)s_v+b e_e, with b=t(1-s)/(1-st) and s_v=(c_f/C_v)_{f~v}. The residual r=K_v^u-(1-b)s_v-b e_e satisfies sum r=0, r_e=eta_e, and c_e sum_f r_f^2/c_f<=eta_e. For the weighted norm with weights 1/c_f, the exact cross term is c_e <e_e-s_v,r>=eta_e and c_e ||e_e-s_v||^2=1-s. Hence

    c_e ||K_v^u-s_v||^2_{c^{-1}} <= (1+2b)eta_e+b^2(1-s).       (1)

Trace(P)=n-1 and sum_e(s+t)=n give F=sum_e eta_e=sum_e loss(s,t)-1 with loss=st(2-s-t)/(1-st). Using loss<=2st<=a(s+t), a=max s<=1/(D-1), gives F<=an-1. The share bound follows from extremizing incident resistances in [1-1/d_v-1/D,1-1/d_v]. Also max incident conductance/min incident conductance<=kappa=(D-1)/(D-2). Weighted Jensen applied to the first-neighbor representation and opposite charging gives

    X=sum_v ||p_v-B_v s_v||^2 <= kappa[(1+2a)F+a^2 sum_v B_v^2].
    Y=sum_v B_v^2 ||s_v-(1/d_v)1||^2 <= n(kappa-1)^2/D.
    Delta <= (sqrt(X)+sqrt(Y))^2.

Substitution yields A36's displayed uniform bound and expansion 1+7/D+O(D^-2) for D Delta/n. When regular, b=1/(d+1), F=n/(d+1)-1, B=1-1/n, conductances equal and Y=0, giving A36's sharper regular inequality. For odd regular d, its lower construction is valid: an order-d+2 cap has designated terminal degree d-1 by deleting two incident edges, and all other vertices degree d after deleting a matching among the remaining d-1 vertices; attaching caps by one edge to tree leaves restores d-regularity. Internal tree vertices have degree d and L=(d-2)I+2. Its terminal gap follows from conserved bridge current and Cauchy on remaining ports. As d grows the normalized limiting lower bound tends to 1. The stronger A2 irregular clique-cap lower construction also has normalized limiting value tending to 1 (in fact expansion 1-3/D^2+O(D^-3)). These checks establish the claimed leading sharpness and all reviewed upper bounds.

## New theorem 1: balanced Foster budget and negative control

Write x_v=1/d_v, z=1/D, and for each e=vu use s=c_e/C_v, t=c_e/C_u. Set

    V=sum_{v,u~v}(s_{v,vu}-x_v)^2,
    Z=sum_{e=vu}(s-t)^2,
    F0=sum_v 1/(d_v+1)-1,
    T=sum_{v,u~v}(s_{v,vu}-x_v)^2/[(1+s_{v,vu})(1+x_v)^2],
    Pbal=sum_{e=vu}(s-t)^2/[(1+s)(1+t)(1-st)].

Then exactly F=F0+T-Pbal, with 0<=T<=V and Pbal>=(1-z)^2 Z. Also, for all D>=3,

    F<=min(n/D-1,F0+Vcap),
    Vcap=n z^3/[4(1-z)(1-2z)].                                    (2)

Proof: with f(s)=s^2/(1+s),

    f(s)+f(t)-loss(s,t)=(s-t)^2/[(1+s)(1+t)(1-st)],
    f(s)-f(x)-f'(x)(s-x)=(s-x)^2/[(1+s)(1+x)^2].

Summing the latter over a star cancels the linear term. Since s,t<=z/(1-z), the balance denominator is <=1/(1-z)^2. The loss is at most (s+t)^2/(2+s+t) because the numerator difference after clearing denominators is exactly (s-t)^2. This is <=a(s+t)/(1+a), a=1/(D-1), proving F<=n/D-1. For positive star conductances with m0<=c_i<=M0 and average mu, their variance is <=(M0-mu)(mu-m0). The identity

    (M0-m0)^2 mu^2-4m0 M0 (M0-mu)(mu-m0)
    =((M0+m0)mu-2m0 M0)^2

bounds squared coefficient of variation by (kappa-1)^2/(4kappa). Divide by d_v and sum to get Vcap. This proves (2).

The ostensibly stronger F<=F0 is FALSE at D=3: take C4 and K4 on disjoint vertex sets and add a perfect matching between them. The conductance degree on both parts is 42/5, so s=t on every edge, Z=Pbal=0 but T>0, exactly F-F0=103/11115. (The degree types are 3 and 4.) This is an exact negative control, not a numerical anomaly.

## New theorem 2: absorption of star variation for D>=6

For each v put h_v=sum_{u~v}s_{v,vu}x_u and A_v=d_v/C_v=1-x_v-h_v. Since s=x_v A_v/R_e,

    s-x_v=x_v(x_u-h_v)/R_e.

Let Rmin_v=min_{u~v}R_{vu}>0. Weighted variance minimization at h_v gives

    V_v=sum (s-x_v)^2
       =sum [x_v/(A_v R_e)] s (x_u-h_v)^2
       <=x_v/(A_v Rmin_v) sum s (x_u-x_v)^2
       <=(x_v/Rmin_v)^2 sum (x_u-x_v)^2
       <=(D-2)^(-2) sum (x_u-x_v)^2.

Writing E=sum_e(x_v-x_u)^2, sum over stars: V<=2E/(D-2)^2. The triangle inequality on edge-indexed vectors, using (a-b)^2<=2a^2+2b^2 for the two share deviations, gives sqrt(E)<=sqrt(Z)+sqrt(2V). Therefore, for D>=5,

    V<=2Z/(D-4)^2.

For D>=6 let Lambda=(1-z)^2(D-4)^2/2-1>0 (already positive at 6 and increasing). The exact balance identity then gives

    F<=F0-Lambda V<=n/(D+1)-1.                                   (3)

This degree-only Foster cap is sharp for D-regular graphs. Equality in the final bound implies D-regularity, since sum_v 1/(d_v+1)<=n/(D+1) is strict if any d_v>D.

## New theorem 3: normalized discrepancy bound 1+2/D+O(D^-2)

Let beta0=(1-z)/(1-z-z^2) and beta=z beta0=(D-1)/(D^2-D-1). The spike b=t(1-s)/(1-st) satisfies b<=beta0 y, y=x_u, rather than only b<=a. Indeed t(1-x)<=y for x=x_v by bounding all other incident source resistances by 1-y. The lower bound on s/(1-s) from other target conductances gives

    (1-s)x(1-x-z)<=s(1-x)(1-x-y).

Set A=1-x. Rearrangement gives (A-xz)(1-s)+y A s<=A^2. Multiply by t and use t A<=y to obtain b(A-xz)<=y A. Since A/(A-xz) increases with x<=z, b<=beta0 y.

Conversion of (1) to the Euclidean norm uses k_e=max_{f~v} c_f/c_e <=(1-x-y)/(1-x-z)<=(1-z-y)/(1-2z). The variation of k_e and b is correlated; it is unnecessary to multiply their separate maxima. Put A0=1-z. For 0<=y<=z<=1/3,

    (A0-y)y^2 <=(A0-z)z^2.

Subtracting left from right factors as (z-y)[A0(z+y)-(z^2+zy+y^2)]>=0. Hence k_e b^2<=beta^2. For z<=1/6,

    (A0-y)(1+2 beta0 y)<=(A0-z)(1+2 beta0 z),

since the difference factors as (z-y)[2 beta0(A0-z-y)-1]>=0. Therefore k_e(1+2b)<=theta=1+2beta for D>=6. For D=3,4,5 one may instead take theta=(1+2 beta0 A0)^2/[8 beta0(1-2z)] by completing the square. In every case (1) implies

    X<=theta F+beta^2 sum_v B_v^2,   Y<=V.                       (4)

Thus (2) and (4) yield an all-D bound, with no asymptotic assumptions:

    Delta<=(sqrt(theta min(n/D-1,F0+Vcap)+beta^2 sum B_v^2)
             +sqrt(Vcap))^2.

For D>=6 put c0=theta Lambda>0 and X0=theta F0+beta^2 sum_v B_v^2. Equations (3)-(4) give X+c0 V<=X0. Weighted Cauchy now gives the stronger compensated bound

    Delta<=(sqrt(X)+sqrt(V))^2<=(1+1/c0) X0.                     (5)

This avoids paying the full star-variance term in the norm triangle inequality. In particular uniformly for all finite graphs with minimum degree D>=6,

    D Delta/n <= (1+1/(theta Lambda)) D[theta/(D+1)+beta^2]
                =1+2/D+O(D^-2).

One may take the minimum with earlier bounds for small D. The A2 clique-cap lower expression expands as 1-3/D^2+8/D^3+O(D^-4). Hence the leading constant is still exactly 1; whether there is a positive 1/D correction to the optimal normalized bound is not settled by these estimates.

## New theorem 4: opposite-star residual energy correction (regular case)

For e=vu, the normalized cut residual after the two-row projection is orthogonal to the incidence row of u as well as that of v. Its shared-edge coordinate is eta_e. On the other edges incident to u, Cauchy therefore requires squared coordinate norm at least c_e eta_e^2/(C_u-c_e)=t eta_e^2/(1-t). Those edges lie outside the v-star since G is simple. Thus the right side of (1) can be reduced by t eta_e^2/(1-t).

If G is d-regular, put b=1/(d+1), B=1-1/n and F=n/(d+1)-1. With lambda_e=q_{v,u}+q_{u,v}, sum lambda_e=nB, 0<=lambda_e<=1. Jensen gives

    Delta<=B[(1+2b)S-U/(d-1)]+n B^2 b^2(1-1/d),
    S=sum lambda_e eta_e<=F, U=sum lambda_e eta_e^2>=S^2/(nB).

The quadratic B(1+2b)S-S^2/[n(d-1)] is nondecreasing on [0,F] (F<=nB and d>=3). Hence

    Delta<= B(1+2b)F-F^2/[n(d-1)] + n B^2 b^2(1-1/d).           (6)

This is a strictly better regular upper bound than the reviewed one whenever F>0, with no claim of finite-d optimality.

## Reproduction and limits

Run Lean on NBRefinement85.lean and Python on nb_refinement85.py in sims/. The checker reproduces q by solving the Dirichlet problem on the complement of N(v) union {v}, independently of the projection algebra; computes K using a single fixed grounded inverse; and computes p,p^+ through independent ground-at-v solves. It tests (1) and the opposite-star sharpening, (2)-(6), including the exact negative control and degree-6+ irregular examples. Finite tests: 173 atlas, 1 negative control, 8 complete, 8 almost-complete, 8 bridge, 8 bipartite, 10 seeded irregular, totaling 216 graphs. No use of floating-point inequalities. The fourteen Lean results check rational scalar identities and cleared-denominator inequalities; the manuscript contains the remaining graph, projection, variance, and walk arguments. The symbolic expansion uses elementary rational algebra (equivalently expand in z=1/D). No claim that Q3's external-priority gate has been cleared or that these new results have been independently reviewed.
