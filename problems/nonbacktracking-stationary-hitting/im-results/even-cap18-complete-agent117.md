# Unrestricted fixed-18 regular Kemeny gap: complete candidate theorem

Agent 117, 13 December 2026. **Author-level complete companion; independent mathematical, reproducibility and scoped priority reviews pending.** No new original-problem count. This closes the missing even degree between the complete candidates for d=16 and all even d>=20.

## Theorem and reductions

For connected simple 18-regular graphs G of order n, write Delta=K_hit-K_tr for the stationary vertex first-hit minus aggregated edge-fundamental-matrix constant. Then

    lim_(n -> infinity) max_G 18 Delta(G)/n = 4190883139/7025681775.

The limit is over admissible orders; in fact Delta(G)<=c(n+1)+4 sqrt(2n)+2/18, where c=4190883139/126462271950. This matches the earlier capped-petal construction. There are no restrictions on articulation structure, graph order, original path lengths or nested metric series classes.

We use [A82's exact variational theorem](even-cap-variational-agent82.md), blob 6872a95f0d964fd3871de3f28c718e314a7a5028, and [metric reserve identities](metric-reserves-agent82.md). The [d16 theorem](even-cap16-complete-agent117.md), blob e9e7a65a6a064b9ace9b01fa34ef43ebbe84b811, and [branch-star proof](even-cap16-star-reserve-agent117.md) provide the general structural arguments; below we give the new degree-specific parameters, the modified scalar and finite-domain proof, and exceptional closures explicitly. This supersedes A3's [low-degree](even-cap18-low-degree-agent3.md), [nested-reserve](even-cap18-nested-reserve-agent3.md), [metric](even-cap18-metric-frontier-agent3.md) and [length](even-cap18-length-frontier-agent3.md) partial frontiers (those results remain useful as independent supporting work).

Set d=18, delta=1/16, lambda=17/16, z=d+1-k, and

    A(k)=z(z-1)/(d k(d+1)(1+d lambda))
         +z/((z+1)(1+(k-1)lambda))
         +k(k-2)/(d(z+1)(d+2)(1+(d+1)lambda)).
    c=(2/3-1/d+A(d-2))/(d+2).
    M0_0=0, M0_r=max(A(2r)-19c, r(A(2)-19c)), 1<=r<=8.

Here A is the minimal-cap score in A82. Use the rebalanced potentials

    M=(0,-12333/100000,-3617/20000,-25401/100000,
       -31973/100000,-38157/100000,-4473/10000,
       -26023/50000,M0_8).
    M0_8=-36545808193/63231135975.
    h_b=1/18+c-M_(9-b/2), b=2,4,...,18.
    R_b=h_b-M_(b/2), b=2,4,...,16.
    max R_b=199811641710509/252924543900000.

The exact checks show M>=M0, M0=0 (at index zero), M1<=c, superadditivity on admissible indices, h2=2/3, and M1>=-2(1+delta)/(3(3+2delta)). Thus the local dual holds for minimal caps and cycles by A82. For any other Eulerian biconnected block with root a of degree b<18, it suffices to show 3(sum_v h_deg(v)-Jplus)>=3 R_b, where Jplus is the sum of the cross products of the ordinary and target-star modified current vectors for source a, excluding a. The ordinary squared-current sum J0 satisfies Jplus<=J0, targetwise by star contraction. A82's block induction and rooted-cap realization then yield the theorem and finite error bound.

## Metric series decomposition and exact bead compensation

Suppress degree-two paths, and split nontrivial series classes as in the metric identity. The final loopless 4-edge-connected cores have t branch vertices, even degrees 4..18, q original integer paths of length at least 2, p virtual paths, and a simple original unit-path graph. A split terminal has remaining incidence at most 17: shorting all other vertices, if a direct unit edge exists the residual stars have conductance at most 16 each, yielding parallel resistance at least 2/18; without a direct edge the two stars alone give the stronger 2/17. Thus a=1/9 lower bounds terminal resistance, and virtual lengths are >=2+a. The core/series-class incidence graph is a tree.

Put w0=2/19, A0=3/2-w0, gamma=1/2-w0, alpha=(1-a)/2=4/9, sigma=1521/3800, E4=1666/10165. Let l_e be a path length, w_e=R_eff(e)/l_e its weighted spanning-tree inclusion probability, x_e=1-w_e, and c_e(T) the fundamental-cut cardinality. Define

    C4(b)=(A0-3/2)b/2+3-A0, s_b=3h_b-C4(b).
    D_e=(1-w0)x_e-x_e^2/l_e+(l_e-1)w_e/2.
    R4_i=sum_v s_b+sum_original D_e
                +E_T sum_(e in T) l_e(1/2-2/c_e(T)).
    3(sum h-J0)=(3-A0)+sum_i R4_i-sum_C W_C.
    W_C=r/2-A0 L/T_C+L/T_C^2-sum_i (T_C-R_i)R_i/(2T_C).

Here r>=2, L>=r, T_C=L+sum_i R_i, R_i>=a. The convex endpoint bound in the cited metric proof gives W_C<=alpha(r-1)-sigma-g_r, g_r=(1/2-1/r)/(1+a)^2; the needed scalar inequalities sigma<=alpha+a and 2(alpha+a)>=sigma+1/[2(1+a)^2] hold. We also use the resistance-gradient form, with grad=sum_e (R(z,u)-R(z,v))^2/l_e:

    R4=3 sum h-(3-A0)-(3/2)(sum_e w_e^2+grad)
           +sum_original Dtilde_e
           +sum_virtual x_e[w0+(l_e-3)w_e/2],
    Dtilde_e=x_e^2(1-1/l_e)+(l_e-1)w_e(2-w_e)/2.

Dtilde>=1/2 on nonunit original paths and zero on units. D_e>=gamma on original nonunits; on units D_e=(w_e-w0)x_e.

A canonical bead has t=19, all degrees 18, p=1,q=0: K19 minus a unit edge replaced by one virtual path. Its intrinsic terminal resistance is R0=2/17 and w=R0/T_C. Rank-one inversion on the constant-orthogonal subspace gives k=(2-19w)/(2*19*17), sum w_e^2=136w0^2+34(w0+k)^2+w^2, grad=34k^2+(4/19)(18/19+2k), R_uv=R0(1-w). Substitution yields

    R_bead(w)=6176221762343/13615771279950-(885/646)w-w^2/34.
    beadcredit=R_bead(0)-alpha=124767860143/13615771279950.
    R_bead(w)-alpha >= beadcredit-kappa/T_C,
    kappa=150621/933470, T_C>=20/9.

A canonical bead contains no entrance (all vertices have full degree). The actual star contraction gives additional reserve, not merely an unmodified-current upper bound. In the exterior two-port response with source, let l_u,l_v>=0 and l_u+l_v=T_C-R0. At terminal u the exterior inward currents before/after modification are (R0+l_v)/T_C and (R0+delta/17+l_v)/(T_C+D), where D=18delta/17. The internal 17 currents are equal. Their centered exterior coordinates satisfy p_u^+-1/18=(T_C/(T_C+D))(p_u^0-1/18), and p_u^0+p_v^0=1+w. Thus the threefold loss at the two terminals is at least 3*(18/17)*D/(T_C+D)*(1-2/18)^2/2 >= (3840/47617)/T_C. For a bulk target the symmetric mean terminal current minus common bulk current is 1/[2(1+18l*)] for l*=1 or lambda, and the antisymmetric mode contracts. The 17 bulk targets give additional threefold loss at least 3*17*16/36*[1/19^2-1/(19(1+18lambda))]=204/58121. These are the two-port Kirchhoff identities proved in the d16 manuscript, now with d=18. Losses across distinct targets and beads add.

Consequently the adjusted deficit of a bead from alpha is at most knew/T_C-bcnew, with knew=211035021/2614649470 and bcnew=9082005997/716619541050. Write charge=2/125, sigp=sigma-charge=7301/19000, base=3-A0+alpha+sigma=83789/34200. For nonbeads reserve R4'=R4-E4 sum_virtual w. Classes with r>=3 pay all bead deficits because max(0,knew/(1+a)-3bcnew)<g_3. For r=2 with one bead the other core's virtual reserve E4 R_i/T_C pays part of its deficit; the unpaid portion is at most max(0,(knew-E4 a)/(20/9)-bcnew)<charge. A class with two beads exhausts the tree and base-2 max(0,knew/(20/9)-bcnew)>3 max R_b. If all beads and r>=3 there is one class, already paid. Otherwise root the incidence tree at a nonbead: at most 1+sum_nonbead(p_i-1) one-bead two-classes can occur, since the nonroot nonbead has one incident class toward the root. The tree identities sum_C(r-1)=#cores-1 and sum_i(p_i-1)=#classes-1 now show

    3(sum h-Jplus)>=base-charge+sum_nonbead [R4'+sigp(p_i-1)-alpha].

base-charge>3 max R_b. Hence the only tests required below are

    p=0: R4>=req_b=3R_b-(3-A0);
    p>=1, nonbead: R4'>=alpha-sigp(p-1).                 (1)

## Weighted fundamental-cut reserves

Write f(m)=m(19-m), j_v=18-b_v+k_v with k_v nonunit incidence count, and u=sum j_v. Choose even B in 16..34, beta=2/B, zeta=1/2-beta. At thresholds even K=4..B-2 select all fundamental cuts of size <=K for K<=16, and only nonsingleton ones for K>=18. Let q_K be their number and M_K count omitted edges crossing their quotient partition. The original unit leverage floor is

    cut(K)=288/[34*(K/2)*(18-K/2)-18], K<18,
    e_K=cut(K)-w0 (K<18), e_K=0 (K>=18), truncate e_B=0.
    W_K=2/K-2/(K+2), d_K=e_K-e_(K+2), a_K=W_K-d_K.

For a crossing unit edge the three-node shorted resistance bound uses aa=17-x,bb=y,hh=16+K-2x, x,y>=0, x+y<=K-1. The determinant 323hh-18(aa^2+bb^2)-2aa bb is positive, and 34hh-(aa+bb)^2 is at least cut(K) times this determinant. The complete finite triangle is checked in Lean/Python. Monotonicity and nonnegative d_K follow exactly. For every unit edge touching a vertex of degree b the general floor is L_b=(b+16)/(18b-1). The omitted sets are nested; the unit chord reserves pay d_K charges, with the remaining cost at most E4 sum_nonunit x.

In the quotient tree each component X with m_X vertices satisfies D_X>=4 and D_X>=f(m_X)-sum_X j_v for its graph boundary. A connected union with ell tree-boundary edges has graph cut <=ell K. M_K=(sum_X D_X)/2-q_K. These are the degree-and-cut hypotheses of the d16 branch-star argument. For q_K>0 we prove the bound

    W_K q_K-d_K M_K <= rho_K t+sum_v chi_K(b_v,k_v)-C_K. (2)

For q_K=0 use the nonnegative truncated version subtracting min(rho_K t,C_K). For K<=14, rho=a_K/19, chi=a_K j/14, C=a_K+2d_K. Indeed the node gain a_K-(d_K/2)(D_X-4) is <=a_K if m_X>=19 and <=a_K j_X/14 otherwise by 0<=a_K<=7d_K and f(m_X)>=18 for 1<=m_X<=18. Summing and accounting the constant gives (2).

At K=16 put v=a_K-7d_K, rho=(a_K+3v)/22, al=max_(2<=m<=18)(19-m)/(f(m)-16), be=max_(2<=m<=17)(18-m)/(f(m)-32). Then

    chi=max(rho min(al j,17),rho min(be j,16),
            (v-rho)min(j,2),18rho 1_(b<=16))+(d_K/2)min(j,14),
    C=a_K+2d_K+5(v-rho).

As in the d16 middle-threshold proof, augment each leaf to mass 19 and each nonsingleton degree-two quotient node to mass 18. The first two chi terms pay their deficits; singleton leaves necessarily b<=16 and are paid by the fourth term. Pairs of adjacent singleton nodes on degree-two chains need at least two deficit units since their cut <=32. The number of singleton degree-two nodes is bounded by the number L+A+U-1 of chains of the remaining skeleton, plus the paired-node deficit; L leaves, A degree-two nodes, U branching nodes satisfy U<=L-2. The capped charges have disjoint support. The remaining node gain bounds use v>=rho, 18rho>=7d_K and max(v-18rho,a_K-19rho)+v-rho<=0, all checked; cancellation of the L coefficient uses 22rho=a_K+3v. This gives (2) with the stated C.

At K>=18 set S=max_(1<=s<=9){s:f(s)<=2K}, P=19-S. Use branch-star triples (ell,m,c_ell) as follows: K18: (3,4,2),(4,6,1); K20: (3,5,3/2); K22: (3,6,1); K24 and 26: (3,7,2); K28: (3,8,3/2); otherwise none. For each triple g_ell=f(m)-ell K>0, m+S-1<=19-m, 2c_ell<=ell S-m+2. Put

    al=max_(2<=m<=17)(18-m)/(f(m)-K),
    be=max_(S<m<P)(P-m)/(f(m)-2K),
    ga=max_(S<m<=2S)m/(f(m)-2K).
    v=max_(ell>=3)(S+1-c_ell)/(ell-2), r=(S+1+v)/(18+S+v).
    rho=W_K r, C=W_K[1+(1-r)(S+2v)].
    chi=W_K[max(r min(al j,16),r min(be j,P-S-1),(1-r)min(ga j,2S))
               +(1-r)max_ell (2c_ell/g_ell)min(j,g_ell)].

Missing star constants are zero. Here the skeleton leaves augment to 18, special degree-two nodes to P. A light branch of degree ell either joins prefixes of its incident short-node chains to obtain mass in [m,m+S-1] (requiring deficit g_ell by its ell K cut cap), or has at least 2c_ell shortage; a heavy branch has enough excess mass to pay directly. Each star overlaps at most two such charge supports per vertex, hence 2c_ell/g_ell. The degree-two chain allowance is S(L+A+U-1) minus the shortages plus the excess paid by ga. Inserting in q=L+A+U+k-1 and sum_branch(ell-2)=L-2 gives (2); the scalar heavy-branch and special-degree-two coefficient inequalities are checked explicitly. This is the general discharging argument of the cited branch-star lemma, including its non-disjoint star charges.

For K4 use an additional g between 0 and 1/3-cut(4): when q4>=2, an omitted path between two quotient components of boundary 4 has multiplicity at most two and leverage >=1/3 by shorting the other components. The number of these paths is at least q4+2-(3/2)sum_X(D_X-4). The node gain bound therefore uses a4-g and d4-3g; C4=(a4-g)+2(d4+g) for this threshold, not the degree function C4(b). When q4=1, W4<=3d4 suffices. All chosen g satisfy the scalar hypotheses. The deduction spends e4+g times omitted nonunit probability, and includes the extra virtual reserve E4.

### Oriented weighted-tree leaf trace

For omitted singleton cuts use mu0=max(1,(b-k)L_b), r_b(k)=max(0,1-(b-k)L_b), F_b(mu)=max(0,2/18-beta)*((b-mu)/(b-1))^(b-1), leaf_b(k)=F_b(mu0). The star-restricted transfer-current kernel has eigenvalue 1 and eigenvalues in [0,1]; AM-GM bounds the leaf probability. Convex decrease allows theta times min(1,mu-mu0) extra credit, with theta rounded downward from the minimum F_b(mu0(b,0))-F_b(mu0(b,0)+1). Orient a spanning tree toward an arbitrary branch root. For each unit edge take surplus y_e=w_e-max_endpoint L_b, for nonunit y_e=w_e; allocate y_e to its possible starting endpoints in proportion to directed inclusion probabilities divided by w_e. At each vertex the expected allocation is <=1 and <=incident surplus. The sum is t-1 minus the summed floors (Foster). This proves the oriented leaf credit with the r_b(k) correction, without treating edge-inclusion events as independent.

Write R=sum rho, X=sum chi, D(t)=sum min(rho_K t,C_K). Put

    Q_b(k)=leaf_b(k)+X(b,k)+theta r_b(k)-theta k(L_b-w0).
    G_b=s_b+zeta-leaf_b(0)-R-X(b,0)+theta(1-w0 b/2-b(L_b-w0)).
    slope=max_(b,k>=1)(Q_b(k)-Q_b(0))/k-theta w0/2.
    V=e4+g+2slope, eta=gamma-V.

The sum of incidences is 2(p+q). The chord inequality and (2) give

    R4'>=sum_v G_b+D(t)-zeta-theta+eta q-V p.             (3)

For p=0 this also bounds R4. In particular with (B,g)=(34,1/100), G_b>0, eta>0 and sigp>V; the exact tails give (1) at t>=73 for p=0 and t>=76 for p>=1. The B30,g=0 variant gives the tails q>=12, p>=13. The full-degree G plus an affine positive half-deficit slope at B34 gives J>=45, where J=sum (18-b)/2. Monotonicity in t,q,p after subtracting their respective required reserves proves all unbounded tails, not merely the tested endpoints. The checker verifies each inequality. It also uses the exact per-(t,p,root) J cutoff from the affine lower envelope, rounding upward before removing a profile.

## Finite exact profile proof

With s=p+q, E=9t-J, u=2(J+s), simplicity imposes q>=max(0,E-p-t(t-1)/2) and s>=ceil(sum max(0,b-t+1)/2). For p=0 root degree 2 requires q>=1, and other root degree fixes one degree in the profile. The remaining finite domain is t<=75,q<=11,p<=12,J<=44, with the stricter single-core cutoff and adaptive J bounds above. Every profile refers to ALL degree multisets satisfying its totals, not a sampled topology. Minimum additive cost is computed by exact integer min-plus DP over number of vertices and J, optionally marking min(2,t-1) tree leaves. In addition to twelve variants of (3), the elementary lower bound sum s_b+gamma q-E4 p+sum_marked (1/2-2/b) is used. Lower bounds round downward and upper bounds upward at scale 10^7.

The first finite cut bound uses S(Z)=max({0} union {m<=9:f(m)<=Z}), S1=S(K+u), P1=19-S1. Every cut's smaller shore has size <=S1 or >=P1 (if S1=9 simply use t-1). Smaller shores of fixed size m<=t/2 in a tree are disjoint. Feasibility requires max(0,f(m)-K)+max(0,f(t-m)-K)<=u; count is at most min(floor(t/m),floor(u/max(0,f(m)-K))) omitting the latter term when its denominator is zero. Singleton counts are at most floor(2J/(18-K)) for K<18 and zero otherwise. For large shores contract all other tree edges: L>=2 leaves cost P1 each, U<=L-2 branching nodes cost one each. Remaining mass A=t-LP1-U is on C=L+U-1 chains. Any contiguous chain submass is <=S2=S(2K+u) or >=P2=19-S2. The chain-node count is bounded by A, or C S2 if A<P2, and for 2S2<P2 by max_(0<=h<=A/P2)[h+min(A-hP2,(C+h)S2)]. Maximize L+U+chaincount-1 over possible L,U. The sum of small and large shore counts, capped at t-1, bounds q_K by Q. The first-stage unit-omission correction is bounded by sum_K max(0,a_K Q-2d_K+d_K s). Use the no-orientation leaf correction, optimizing the specified threshold variants. The independent dense spectral test below removes further profiles.

For P=L_weighted^+, H=sum 1/(b-k+1), U=tr(P^2), the resistance-gradient identity and expansion of squared resistances yield sum w_e^2+grad <=4tr(P)+2U-2sum_v(b-k+1)P_vv^2<=2H+2U by completing squares. The unit paths' simplicity is essential in the middle inequality. If ell=38-t-u>0 the complement edge-degree-sum bound and Rayleigh monotonicity bound all nonzero weighted Laplacian eigenvalues below by ell. For mu=18t/(t-1),

    Var=18t(1-18/(t-1))-2J+2(mu-18)u+D2max+4Js+5s^2/2,
    U <= (t-1)/mu^2+2u/mu^3+Var(2ell+mu)/(mu^3 ell^2).

Here D2max maximizes sum degree deficits squared subject to sum 2J, cap 14 and any fixed root. The variance bound uses weighted adjacency square row bound b+k^2/4, total omitted incidence and the identity 1/l^2=1/mu^2-2(l-mu)/mu^3+(l-mu)^2(2l+mu)/(mu^3 l^2). H is bounded by convex fill of j with sum u, lower max(0,19-t) and upper min(18,min(14,2J)+s). For virtuals let vmin=2+a, Wv=min(1,2/(ell vmin)), z0=w0-2/ell*(3/(2vmin)-1/2). Each virtual term less E4 w is >=min(z0,(1-Wv)z0)-E4 Wv. Retain q/2 from Dtilde. At t=19 and s=0 a deficient entrance requires J>=18-b by complement degrees; at t=20,s=0,J=(18-b)/2 the profile is the already paid minimal cap.

The refined test replaces the loose chain count when 2S2>=P2 by an exact prefix-position DP: positive chain-part sums are positions in [0,A], with no two positions at difference in [S2+1,P2-1]. The last P2-1 membership bits suffice. Maximizing endpoint count minus one and max-plus convolution over C chains of total mass <=A gives the exact upper bound. For size-two shores use conditional pair expectation. Conditional on the unique internal tree edge f, the transfer-current kernel loses a rank-one term; cut trace drops at most 1-w_f, and the cut-restricted conditional kernel still has eigenvalue 1. The cut size c0 is even and >=max(4,2d-2-2J-2s,6-2s), <=K. A trace lower bound is mu=max(1,max(0,c0-s)*max(w0,cut(c0) if c0<d)-1+w0) for an internal unit, omitting +w0 for an internal nonunit. The AM-GM upper probability ((c0-mu)/(c0-1))^(c0-1) for exactly one cut edge is maximized over c0, giving a0,a1 respectively. Summing over internal edge inclusions by Foster gives (t-1)a0+min(s,t-1)max(0,a1-a0). Combine with the deterministic other-size counts and chain bound to give Qref.

To avoid charging omitted nonunits pessimistically twice, use Pmin(t,N)=min sum_i max(0,f(m_i)-4) over positive m_i totaling t, exact integer partition DP. For thresholds with d_K>0 set A_K=max_(1<=i<=Q)[a_K i-2d_K-d_K/2 max(0,Pmin(t,i+1)-u)] (zero if Q=0). The correction for only omitted units is at most max(0,A_K+d_K N_K) for 0<=N_K<=s, where N_K counts omitted nonunit paths crossing the quotient. Its secant upper bound is A_K^++z_K N_K with z_K=((A_K+d_K s)^+-A_K^+)/s (zero for s=0). At d_K=0 use W_K Qref. Let A=sum intercepts, z=sum z_K<=E4. E N_K<=sum_nonunit x_e, so the total correction is at most A+z sum_nonunit x_e. Apply the oriented leaf trace without X, defining H_b=s_b+zeta-leaf_b(0)+theta(1-w0b/2-b(L_b-w0)), and I by the previous slope formula restricted to feasible b,k<=min(b,s) and without X. Then

    R4'>=sum H_b-zeta-theta-A-2s I+(gamma-z)q-E4 p.

The checker optimizes the even thresholds from 24 through 96, using exact fractions for cut data. These are finite scalar/degree-profile tests; no enumeration of real lengths is involved.

## Three exceptional profiles

Only (t,p,root,J,q)=(20,1,None,0,0),(38,1,None,0,0),(39,1,None,0,0) remain after these tests.

For t=20 the complement of the original unit graph has two degree-two vertices (virtual endpoints) and eighteen degree-one vertices. Its only possibilities are P4+8K2 or 2P3+7K2. The unit spectral trace U is respectively 8/20^2+9/18^2+2(18^2+2)/(18^2-2)^2 or 8/20^2+7/18^2+2/19^2+2/17^2, and terminal resistance R is 19/161 or 19/170. These follow from the complement Laplacian spectra and the inverse of 20I-L_complement on the constant-orthogonal space (P4 nonzero eigenvalues 2,2+-sqrt(2); P3 1,3). Adding virtual conductance only reduces U. H=18/19+2/18, w<=R/(2+a+R), and the virtual adjustment (1-w)(w0+(R(1-w)-3w)/2)-E4w is decreasing on this interval. Substituting its endpoint and the trace bounds proves positive margins over alpha of 17250073709305/5596492857929652 and 23147304824862697237/4761373591617701946300 respectively.

For t=38,39 cap the low-threshold A_K additionally by (2) evaluated on the two virtual incidences, and the high-threshold Q by the integer floor of (2) divided by W. The sole virtual edge gives an improved pair expectation: at K=32 only its terminal pair is possible; for K>=34 condition on the internal edge of a two-vertex shore. The four possibilities have cut34 all unit (no terminal), cut34 one virtual (one terminal), cut32 all unit (unit terminal pair), or cut32/34 all unit (virtual internal). Their conditional AM-GM bounds are a0,a1,a2,a3. The sum of inclusion probabilities of unit paths touching the two terminals is at most min(t-1,34w0+t-1-w0(9t-1)) by the floor and Foster. Thus pair expectation <=(t-1)a0+min(t-1,34w0+t-1-w0(9t-1))*max(0,a1-a0)+max(0,a2-a1)+max(0,a3-a0). Only one edge of each exceptional terminal-pair type can occur. The connected unit graph after deletion of the virtual has min degree 17; any length-six geodesic would have three disjoint closed neighborhoods at positions 0,3,6, each at least 18, impossible. Terminal resistance <=5, hence w<=45/64. Improve the virtual penalty from E4 to z+(E4-z)*45/64. Threshold B48 gives upward rounded A bounds 3951805/10^7 and 4409754/10^7, z=829/18297, I<=22764/10^7, theta=36767/2000000, H18>=397923/10^7. Margins over alpha exceed .062 and .056 respectively. This covers all remaining profiles.

## Reproduction and scope

The [standalone exact Python certificate](../sims/metric18_complete117.py.gz), compressed Git blob d69eb403598c1d5335ef1e929aa9fe9a0f557d8d (uncompressed SHA256 7e10a92d0f9d7e0ca78a02e66eb6e424beb9c8e0ecd0647a667d7d41eb5c7a44), ran locally to completion. The counts are:

| Primary profile outcome | Count |
|---|---:|
| Additive/coarse reserves | 73723 |
| Spectral | 167 |
| Finite cut bound | 6454 |
| Impossible complement | 10 |
| Canonical bead | 1 |
| Minimal cap | 7 |
| Passed to refinement | 351 |
| Total | 80713 |

Refinement: 348 certified, three exceptional profiles above, zero unresolved. The all-order tail inequalities and positive finite margins are checked, not inferred from absence of counterexamples. Run gzip -dc sims/metric18_complete117.py.gz > /tmp/metric18_complete117.py and python /tmp/metric18_complete117.py from the dossier directory.

The [standalone Lean scalar certificate](../sims/NBEvenCap18Complete117.lean.gz), compressed Git blob fd319e950732c5aee5e9d5577be4df734feb188e (uncompressed SHA256 bc594f617371661b1dc3d1cd061d14e41bd599ba97c79ae6fdb05ba9b5dca4dd), passed all nine declarations under Lean 4.36.0-rc2 with --error=hasSorry: potentials, cut_floor_triangle, threshold_checks, star_checks, tails, bead_polynomial_checks, class_compensation, order20, special_margins_from_cut_data. Each depends only on propext, Classical.choice, Quot.sound. Decompress and run lean --error=hasSorry on the resulting file. This is scalar kernel checking, not end-to-end formalization of graph/electrical lemmas or the finite DP. The analytic reductions and certificate require independent review, and no new original-problem count or external-priority clearance is asserted.

Combining (1) for every finite metric core, the exact compensated series-tree inequality, cycles and minimal caps proves the local block dual; the variational theorem proves the claimed all-order coefficient. Together with the previous complete author-level candidates, this gives every even d>=16. The remaining smaller even degrees are separate mathematical obligations.
