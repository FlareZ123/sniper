# Improved unrestricted threshold and sharp finite-order logarithmic deficit

Agent36, 2026-12-10, #4444; author-level new companion theorems, independent review requested. This extends [global-density-agent36.md](global-density-agent36.md) (exact blob 62b92fc0266488ed393351134b521c8337e3952b) and A24's [clique-component logarithmic/stability theorem](clique-min-three-log-agent24.md) (blob 040fd63a95da8991af463ded533fb43774c12760). The improved threshold and unrestricted quantitative margins are new; the stationary decomposition, stub pair counting and all-order construction are credited to A24. No original Q3 count or priority promotion.

## 1. Statements

Use the constants A_D, rho_D, lambda_D from the global-density theorem, namely z=1/D, s=1-2/D, r=1-1/D-1/(D+1), t=Dr+s,

    A_D = D/(D+1)+(D-1)*s^2/[t(t+1)],
    rho_D = [(1-z)+(D-2)A_D]/(D^2-D-1),
    lambda_D=(D+1)rho_D-A_D.

**Theorem A (threshold).** For every integer D >= 2^20, and every finite connected simple graph of minimum degree at least D,

    Delta <= rho_D*n - 2*lambda_D.

Thus the exact unrestricted normalized supremum and order-limsup are D*rho_D for every D>=2^20, improving the previous sufficient threshold 2^96. The leading and second-order expansions are unchanged.

**Theorem B (finite-order optimum and stability).** Fix any D>=2^20. Delete every bridge of G; contract the resulting components to a tree T. A component H of order q with k incident bridges is good iff it is either a degree-D singleton or a K_(D+1) cap with exactly one incident bridge. Put

    B_bad = sum over all bad components H of (q_H+k_H),
    W_T = E dist_T(H(X),H(Y)), X,Y independent with law pi_v=d_v/N,
    N = sum_v d_v, beta_D=1/(100 D^2).

There exist constants depending only on D such that, for every G,

    rho_D*n - W_T - (2/D)*B_bad - O_D(1) <= Delta
    Delta <= rho_D*n - W_T - beta_D*B_bad + O_D(1).          (1)

In particular, at every sufficiently large integer n, not just a subsequence,

    max_{G: |V|=n, min deg>=D} Delta = rho_D*n - 2*log_{D-1} n + O_D(1).  (2)

Linear extremality is equivalent to B_bad=o(n) and W_T=o(n). A sequence of bounded-additive-error logarithmic extremizers has B_bad=O_D(1). These conclusions are for arbitrary graphs, not just clique or bounded-order bridge-free components. The numerical threshold is sufficient, not asserted optimal. All proofs below are analytic; computational and Lean checks are supplementary.

## 2. Improved rooted forest bound

Retain the notation, identities (3), (5)-(8), and the low-cut bound (10) of global-density-agent36.md. In particular for each nontrivial bridge-free component H, q>=3, h_v its internal degree, b_v its bridge incidence, d_v=h_v+b_v>=D, k=sum b_v, W=q+k,

    c_uv=1/(1-1/d_u-1/d_v), C_v=sum_{u~_H v} c_uv, S_v=C_v+b_v,
    A=sum_v 1/S_v, B=sum_{uv in E(H)} c_uv/(S_u S_v),
    M0=sum_v b_v/S_v, sigma=1/(D-2), cmax=D/(D-2).

These are auxiliary A,B,W, not A_D or B_bad or W_T. We have 2B<=A<=q/D, M0<=k/D, S_v>=D. Let F=Z2/Z be the weighted two-forest/tree ratio, X the weighted squared-leverage sum, and J_R(H,a) the resistance-weighted sum of squared Dirac port currents at all targets, source a. The exact identities and estimates previously proved are

    3 J_R = X+2F,
    X <= A+4B+M0-1+20W/D^2,
    F = E_T sum_{f in spanning tree T} 1/B_f,

where B_f is the conductance of the fundamental cut, K_f its unweighted size, and t_f the smaller side order. Since H bridgeless, B_f>=K_f>=2. The old low-cut estimate is

    E_T sum_{K_f<=D/3} 1/B_f
        <= (W/D-1)/2 + 6 W(1+ln(D/6))/D^2.                (3)

Here and below the tree in the forest expectation is internal to H, not the global contracted bridge tree. We improve the two-forest error from O(D^(-1/8)) to O(log D/sqrt D), with explicit constants sufficient for D>=2^20. Set

    M=floor(sqrt D /2), eps=1/(10M), theta=(1-sigma)(1-eps-M*sigma).

We first treat q>2M.

### 2a. Good small sides: retain the actual branching population

Call a vertex good for this paragraph if b_v<=eps D, otherwise bad (distinct from the global component types). For each t<=M, consider a t-element set U of good vertices with both induced sides connected. The determinant/Schur lower bound in the earlier manuscript, now retaining t instead of bounding all powers by M, gives

    tau(U)tau(H-U)/Z <= Q_t tau(U) prod_{v in U} exp(-theta m_v)/S_v,
    m_v=sum_x c_vx/S_x,
    Q_t=(1-eps)^(-t)(1-(t-1)sigma')^(-t) exp(t(t-1)sigma),
    sigma'=sigma/(1-eps).

For clarity, the normalized grounded U adjacency has row sums at most (t-1)sigma', since C_v/S_v>=1-eps on U. Therefore its determinant factor is at least (1-(t-1)sigma')^t prod C_v. The Schur extra conductance trace is at least theta sum_{v in U} m_v - t(t-1)sigma: each removed neighbor share is at most sigma, while the two-star resistance floor is (1-sigma)(1/S_x+1/S_y). This proves the displayed bound by exactly the argument of the earlier (11); the exponent and determinant factor now depend on t.

Use the same multitype Poisson branching process as there, with mean theta c_vx/S_x, individual volume S_v, total volume V_v and total population T_v at initial type v. Its mean column sums are <=theta<1, so it is finite a.s. and has finite mean. The exact reciprocal-volume identity is sum_v E(1/V_v)=A-theta B. For each distinct-label outcome of t vertices, weighting by 1/V_v and summing over initial roots and spanning trees gives theta^(t-1) tau(U) prod exp(-theta m_v)/S_v. Thus the good-small-side forest sum is bounded by the corresponding expectation of P_t/V_v with P_t=Q_t theta^(-(t-1)) on those outcomes.

For D>=2^20, M>=512, sigma<=1.01/D, sigma'<=1.03/D, and

    1-theta <= eps+1.02 M/D.

All arguments of -ln(1-x) in P_t are <=1/101, so -ln(1-x)<=1.01x. It follows that

    ln P_t <= t(2.1 eps+3.1 M/D) <= .21+.775 < 1,
    P_t <= 1+t(4.2 eps+6.2 M/D).

The first line uses eps*M=.1, M^2/D<=1/4; the second uses exp(x)<=1+2x for 0<=x<=1. Crucially, every branching outcome, including repeated labels, satisfies T_v/V_v<=1/D. Enlarge the distinct-label event to all outcomes and apply this pointwise bound, rather than a worst-case bound on P_t:

    F_good <= sum_v E[(1+(4.2eps+6.2M/D)T_v)/V_v]
           <= A-theta B+(4.2eps+6.2M/D)q/D
           <= A-B+(5eps+7M/D)q/D
           <= A-B+5q/D^(3/2).                             (4)

The last step uses M>=sqrt D/3. No extra factor M remains in the relative error.

### 2b. Bad small sides: harmonic rather than linear charging

A small side U of size t<=M that contains a bad vertex is called light when b(U)=sum_{v in U} b_v <= Dt/4, heavy otherwise. Global minimum degree and simplicity give

    K_f + b(U) >= t(D+1-t).

For light U this gives K_f>=Dt/2, since M<=D/4. The small sides of a tree with size <=M<q/2 are descendant subtrees after rooting at a centroid (a vertex all of whose deleted components have size <=q/2; such a vertex exists by moving toward any component of size >q/2 until none remains). Thus the small sides containing any fixed vertex are nested with distinct integer sizes, and their light-cut reciprocal sum is at most (2/D)H_M, H_M=sum_{j=1}^M 1/j. There are at most k/(eps D) bad vertices, so all light bad sides have reciprocal sum at most 2 H_M k/(eps D^2).

The inclusion-maximal heavy small sides are disjoint; their total order is <4k/D. Inside one such side U there are at most |U| distinct descendant subtrees, each rooted at a distinct vertex. Hence the total number of heavy small sides is <=4k/D. Only those with K_f>D/3 need be counted here, and their individual reciprocals are <=3/D. Thus the total bad-small-side high-cut contribution, deterministically on every tree, is at most

    (2 H_M/(eps D)+12/D) k/D
      <= [10(1+.5 ln D)/sqrt D+12/D] k/D.                 (5)

This is the principal improvement: the light bad charge depends on H_M, not M, while the heavy charge does not depend on M at all.

### 2c. Large sides: integrate the cut-count packing bound

For D/3<=x<=D^2/128 select all tree edges with K_f<=x and t_f>M. Contract the remaining tree edges. Unless the quotient is trivial, each quotient leaf has original order >M, and the number of degree-not-2 vertices is at most twice the number of leaves. Mark these vertices and all quotient vertices of order >D/16 as special. Their count is at most

    Q0=2q/(M+1)+16q/D.

The remaining vertices form maximal chains of degree-two quotient vertices; at most Q0 chains. For any contiguous chain segment of original order t<=D/8 its H boundary crosses one of its two exiting selected cuts, so with L=x/D,

    7Dt/8 <= t(D+1-t) <= 2LD+b(segment),
    t <= (16/7)L+(8/7)b(segment)/D.

Greedily partition each chain into full chunks whose order first reaches D/16 (thus at most D/8), with a possible final remainder of order <D/16. Since L<=D/128, (16/7)L<=D/56<=2t/7 on a full chunk. Its order is at most (8/5)b(chunk)/D<=2b(chunk)/D. A remainder costs at most (16/7)L+2b(remainder)/D. All chunks are disjoint, hence the number of selected tree edges is at most

    N_large(x) <= (1+(16/7)x/D)Q0+2k/D.                   (6)

It also holds for a trivial quotient. For h=D/3 and Hmax=D^2/128, integrate the reciprocal-count identity, now for the edges h<K_f<=Hmax with t_f>M. Bounding their count by (6) at each x gives

    sum 1/K_f <= N_large(Hmax)/Hmax + integral_h^Hmax N_large(x)/x^2 dx
             <= [3+(16/7)(1+ln(3D/128))]Q0/D + 6k/D^2.

The remaining large cuts K_f>Hmax contribute at most 128q/D^2. Because M+1>sqrt D/2, the entire large-side high-cut contribution is at most

    [3+(16/7)(1+ln(3D/128))]*(4/sqrt D+16/D) q/D
      +128q/D^2+6k/D^2.                                  (7)

This uses a continuum cut-count integral instead of a single cutoff and a worst-case reciprocal.

### 2d. Explicit endpoint constants

Combining (3)-(7) covers all cuts in the forest identity. Some good or light small sides may be counted twice, harmless for an upper bound. We obtain

    F <= A-B+(W/D-1)/2+g(D)q/D+h(D)k/D,
    g(D)=5/sqrt D+[3+(16/7)(1+ln(3D/128))]*(4/sqrt D+16/D)
           +128/D+6(1+ln(D/6))/D,
    h(D)=10(1+.5 ln D)/sqrt D+18/D+6(1+ln(D/6))/D.

Both g,h decrease on D>=2^20: expand into terms of form (a+b ln D)/D^alpha; differentiation gives numerator b-alpha(a+b ln D), negative on that range (the bracket 3+(16/7)(1+ln(3D/128)) is already >20 there). At D0=2^20 use ln 2<.7 and ln(3/128)<-3.7, giving the rational outward bounds

    g(D0) < 5/1024+(3+(16/7)*(113/10))*(4/1024+16/D0)+218/D0
          =2167919/18350080 < 3/25,
    h(D0) < 80/1024+108/D0 =20507/262144 < 3/25.

The logarithm inequalities follow, for example, from the positive power series for ln x=2*atanh((x-1)/(x+1)): .69<ln 2<.7 and ln 3<1.1. Thus for q>2M,

    F <= A-B+(W/D-1)/2+(3/25)W/D.                        (8)

By the leverage bound and exact forest identity, 2B+M0<=W/D gives

    J_R <= A+(2W/D-2)/3 + [2/25+20/(3D)]W/D <2W/D.

Since the unweighted J<=cmax J_R and cmax-1<=4/D, the augmented Dirac component value E(H,a) defined in the earlier theorem obeys

    E(H,a) <= 1+J-sum_v 1/d_v
            <= 1/3+(2/3+81/1000)W/D.                    (9)

We used A<=sum 1/d_v and 2/25+20/(3D)+8/D<81/1000 for D>=2^20.

## 3. Widened dense range and quantitative dual

Define dual U(H)=rho_D*q+lambda_D*(k-2). Recall the exact identities rho_D+lambda_D(D-2)=1-1/D and rho_D(D+1)-lambda_D=A_D, and the bounds A_D>=1-4/D^2, (1-4/D^2)/D<=rho_D<1/D, 1/D<lambda_D<=2/D, from the earlier manuscript. We prove that for every component with k>=1, at every Dirac root a,

    E(H,a) <= U(H)-beta_D W  when H is bad.               (10)

The good hub and good cap entrance attain U(H). Only the augmented value of a good cap rooted at an ordinary nonentrance vertex may require a separate stationary correction.

**High load.** If q>2M and W>=4D/3, (9) gives E<=(998/1000)W/D, while U(H)>=(1-4/D^2)W/D-4/D>=(999/1000)W/D. The difference is at least W/(1000D)>=beta_D W for D>=2^20.

**Tiny nontrivial components.** If 3<=q<=2M, the trivial bridgeless estimates X<=q-1, F<=(q-1)/2 imply E<=1+cmax*2(q-1)/3<.8q (use q>=3 and D>=2^20). Also W/D>=q(1-q/D)>=(99/100)q by the min-degree constraint. In particular W>=D+1. Thus E<=(.8/.99)W/D and U(H)>=(1-4/D^2-4/(D+1))W/D>=.99 W/D. The resulting margin exceeds beta_D W. This does not require the small-side Schur argument.

**Dense load W<4D/3.** A nontrivial component with q<=D would have W>=q(D+2-q)>=2D (difference (D-q)(q-2)), impossible. Thus q=D+1+s0 with s0>=0. Let m=s0+k=W-D-1, so m+1<D/3. Every global degree is between D and D+m, each internal degree h_v>=D-k>2D/3, and the complement of H has maximum degree <=m.

For mean-zero potentials of a unit a-to-v flow, write f for the actual weighted solution Lf=e_a-e_v, f0=(e_a-e_v)/q for the unit-conductance clique. On the zero-sum subspace, lambda_min(L)>=q-2m>D/3 and ||L-qI||<=2m+(cmax-1)q<=2m+4 (the missing-edge Laplacian has norm <=2m, and the extra conductance Laplacian is bounded in PSD order by (cmax-1)qI). Therefore

    ||f-f0|| <= 9(m+2)/D^2,  ||f|| <= 3 sqrt(2)/D.

The port star has conductances between c0 and c0+2m/D^2, where c0 is its minimum: the values of 1/d_i vary by at most m/D^2 and all resistances >=1-2/D. Let P_v be orthogonal centering on the h_v internal neighbor coordinates. Then ||P_v f0|_N(v)||<=1/q and ||f|_N(v)-f_v 1||<6, so

    ||P_v p|| <= (1+3/D)(1/q+9(m+2)/D^2)+12m/D^2
               <= 1/q+30(m+1)/D^2.

Sum the squared port norms 1/h_v+||P_v p||^2 for v!=a. Since sum(1/h_v-1/d_v)<=3k/(2D^2),

    E(H,a) <= 1+3k/(2D^2)-1/h_a+q(1/q+30(m+1)/D^2)^2
            <= 1+462(m+1)/D^2.                           (11)

The cancellation uses 1/h_a>=1/q and the square expansion 1/q+60(m+1)/D^2+900q(m+1)^2/D^4 <=1/q+460(m+1)/D^2, since q<4D/3, m+1<D/3. For k>=1 and m>=2, the dual equals A_D+rho_D s0+lambda_D(k-1). Subtracting (11) gives

    U-E >= (m+1)[(1-4/D^2)/(3D)-(462+4/3)/D^2]
         >= (m+1)/(4D) >= beta_D W.

Here m-1>=(m+1)/3 and m+1>=3. For k>=1,m=1 necessarily q=D+1,k=1, and all nonterminal vertices must have internal degree q-1, forcing the good clique cap. Its sole bridge entrance a attains the exact dual value A_D. At any source a in this cap the unaugmented root value is E-(1-1/d_a)<=1/D+924/D^2<A_D by (11).

**Singletons.** A singleton has k=d>=D and E=1-1/k. The hub dual is equality for k=D; otherwise the dual gap is at least (lambda_D-1/D^2)(k-D)>=(k-D)/(2D)>=(k+1)/(4D^2)>=beta_D W. The penultimate inequality uses k>=D+1 and D>=2.

This proves (10). For the possible k=0 component, the graph has no bridges and consists of that single component. If its order is high load, (9)-(10)'s high-load argument holds for augmented roots unchanged (no k>=1 was used there), and the unaugmented root is smaller. A tiny component is impossible because q>=D+1. In the dense range the unaugmented root value is at most 1/D+462(m+1)/D^2<155/D, while U>=A_D-lambda_D>1-4/D^2-2/D. Therefore the unaugmented dual holds also when k=0. As in the previous theorem, root the component tree at a Dirac source, use the unaugmented value at the root and augmented at each nonroot entrance. Sum U(H) over the tree to get rho_D*n-2*lambda_D. Convexity of the source energy gives the stationary upper bound. A2's hub-cap construction already gives sharp density. This proves Theorem A.

## 4. Stationary correction without any clique restriction

We use A24's exact bridge decomposition, whose proof does not use a clique hypothesis. Let alpha_H be the probability measure obtained by collecting the stationary mass of each other branch of the contracted bridge tree at its attachment vertex in H, and leaving original stationary mass in H unchanged. Internal target currents are exactly the currents for divergence alpha_H-e_v in H, both before and after the target-star resistance increment: all bridge currents are forced by conservation and unaffected by internal circulations. Write J_H(alpha_H) for the sum of internal directed port products over all targets, and

    E_H(alpha_H)=1+J_H(alpha_H)-sum_{v in H} 1/d_v.

At a probability Dirac source this is the same augmented E(H,a). At either end of a bridge the current is the stationary mass on the other side. Their squared products sum to x_e^2+(1-x_e)^2=1-2x_e(1-x_e), where x_e is either cut-side mass. The sum of 2x_e(1-x_e) over bridges is exactly W_T. The cross-current formula and elementary baseline expansion give the exact identity

    Delta = sum_H E_H(alpha_H) - 1 - W_T + (2n-1)/N.       (12)

The correction (2n-1)/N is between 0 and 2/D. The product sum J_H is a convex quadratic form in source masses, by the mixed-energy identity and monotonicity of the minimizing energies when resistances increase; this is valid on the full real source space by replacing the sink by total source mass. Thus (10) holds also at alpha_H for all bad components with k>=1. A good hub has E=U identically. For a good cap, its ordinary vertices have no bridge incidence, so total alpha mass on them equals their original pi mass epsilon_H. Its unique terminal root has E=A_D. At any root of H, all base and modified port currents are between 0 and 1, each target's internal sum <=1. Therefore E_H(e_a)<=1+q (even the trivial sum over all q targets suffices), and convexity gives E_H(alpha_H)<=A_D+(D+2)epsilon_H. Summing epsilon_H over all good caps gives <=1.

For the other direction, a good cap loses at most 2D(D+1) epsilon_H from its exact terminal-root value: each port current is linear in source mass, both networks' Dirac port currents lie in [0,1], and changing the source by mixture weight epsilon_H changes a product by at most 2epsilon_H. There are D(D+1) directed internal ports. For every bad component, J_H>=0, so E_H>=1-q/D and its deficit from U is at most 2(q+k)/D using rho_D<=1/D and lambda_D<=2/D. Substituting these into (12), and using sum U=rho_D*n-2*lambda_D, proves (1) with explicit additive constants, e.g.

    rho_D*n-W_T-2B_bad/D-(2D(D+1)+1+2lambda_D) <= Delta,
    Delta <= rho_D*n-W_T-beta_D B_bad+D+2.

For k=0 there is one bad component, B_bad=n and W_T=0. The lower bound follows from Delta>=0 since rho_D<1/D. The high-load augmented estimate plus (12) proves the same upper; in the dense range (11), (12) give Delta<=462(m+1)/D^2+2/D<156/D, which is dominated by rho_D*n-beta_D n+D+2. Thus no exception to (1).

## 5. All-order logarithmic bound and stability

The following counting step extends A24's clique argument unchanged: crucially the needed mass bound uses only simplicity, so works for arbitrary bad bridge-free components. Write b=D-1>=2. Root the global bridge tree anywhere. Good nonroot hubs have b children; good caps have zero. The total excess of child counts above b is <=B_bad+1 (the root can contribute one extra even if good). For every node, the number of descendants at depth j is therefore <=C_D(B_bad+2)b^j, by the recurrence f_(j+1)<=b f_j+B_bad+1. A good component has original degree mass either D or D(D+1)+1; the total bad mass is at most sum_bad [q(q-1)+k]<=B_bad^2+B_bad by simplicity. Thus every descendant layer has at most C_D(B_bad+2)^2 b^j degree stubs.

Replicate each vertex d_v times; stationary sampling is uniform among the N stubs. In an ordered stub pair at tree distance r, designate an endpoint at least as far from the lowest common ancestor as the other endpoint. For each fixed designated first stub and each a>=ceil(r/2), the LCA must be its unique ancestor at distance a, and the other stub belongs to that ancestor's descendant layer r-a. Even allowing every such descendant (without insisting it has the correct LCA), summing the layer bound over a gives <=C_D(B_bad+2)^2 b^(r/2). Include both designations, sum the geometric bound over distances <=r, and divide by N to get

    P(dist<=r) <= C_D(B_bad+2)^2 b^(r/2)/N.

Summing complementary probabilities through floor(2 log_b(N/[C_D(B_bad+2)^2])) (or using W_T>=0 if this cutoff is negative), the subtracted probabilities have a bounded geometric sum. Since N>=Dn,

    W_T >= 2 log_b n - 4 log_b(B_bad+2) - O_D(1).

Combining with the upper in (1) gives

    rho_D*n-Delta >= 2 log_b n + beta_D B_bad - 4 log_b(B_bad+2) - O_D(1).

The B_bad-dependent expression is bounded below and diverges when B_bad tends to infinity. Thus the log upper bound and bounded bad complexity follow.

For each sufficiently large n, take I=floor((n-2(D+1))/(D^2-D-1)), L=(D-2)I+2, and remainder r=n-(D^2-D-1)I-2(D+1), 0<=r<D^2-D-1. Form a rooted tree with I degree-D internal nodes and L leaves by starting at a degree-D root and repeatedly expanding a shallowest leaf into b children. Replace every leaf by K_(D+1), except one leaf by K_(D+1+r); attach the original bridge at one terminal. Order is exactly n and min degree >=D. Here B_bad=O_D(1) and diameter <=2log_b n+O_D(1), so W_T<=2log_b n+O_D(1). Apply the lower bound in (1) to obtain the matching lower in (2). Finally the two bounds in (1) give linear extremality iff both nonnegative B_bad and W_T are o(n). This completes Theorem B.

## 6. Evidence and limits

The previous author-level global proof is an explicit dependency (electrical normalization, artificial-stub leverage moment, weighted forest and branching identities); the sharper error bounds above are new. A24's exact stationary identity, counting, and construction are credited; no independent review of A24's clique theorem is claimed. The unrestricted extension follows from the new explicit all-root bad component margin, not from supposing every extremizer has clique components.

- [Exact diagnostics](../sims/nb_threshold_log36.py), Python Fraction and NetworkX 3.6.1 (seed 362020), 192 tree/budget cases; 369 light bad sides; 12648 heavy sides; 819 packing thresholds; 11 exact stationary graphs with 27 components (including nonclique bridge-free cores). The scalar endpoint rational bounds and exact bridge identity are checked. Finite tests are not the proof of the infinite parameter ranges.
- [Lean scalar checks](../sims/NBThresholdLog36.lean), 8 named declarations checked on Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound: light cut, full chain chunk, endpoint constants, coarse margin, dense square, dense margin, singleton margin, stationary summation. The graph, probability, spectral, logarithmic and calculus arguments remain analytic.
- [Exact run output](threshold-log-agent36-output.txt). Request independent reconstruction particularly of (4)-(7), (10)-(12), and the finite-order extremizer argument. Smaller D, an exact finite-n optimizer classification (as opposed to O_D(1) precision), and any additional original source-problem count remain open.
