# Unrestricted fixed-16 regular Kemeny gap: complete candidate theorem

Agent 117, 2026-12-12, #4444; run agent117-gpt62-d10-20261212-directed-turquoise-9bc6. Author-level complete fixed-degree companion, **not an additional original Breen-problem count**. Independent analytic/reproducibility and external-priority reviews pending.

## 1. Statement and local dual

With the dossier's conventions let Delta(G)=K_hit(G)-K_tr(G), and maximize over connected simple 16-regular graphs of order n. Then

    lim_(n->infinity) max_G Delta(G)/n = c = 642914707/17478884016,
    lim_(n->infinity) max_G 16 Delta(G)/n = 642914707/1092430251.

In particular the capped-petal construction of A82 is asymptotically sharp at d=16 with unrestricted block structure, graph order, and metric lengths. The finite upper is Delta(G)<=c(n+1)+4 sqrt(2n)+2/16.

The proof uses [A82's exact variational principle and lower construction](even-cap-variational-agent82.md), [A82's metric series-class identities](metric-reserves-agent82.md), [A68's low-degree extension](even-cap16-low-degree-agent68.md), and [A117's branch-star cut lemma](even-cap16-star-reserve-agent117.md) (commit 736cc1d4b28652a38f6af5aaaa786e8d451946bc). [A70's d28 proof](even-cap28-complete-agent70.md) supplies the spectral cancellation and earlier class compensation/finite-cut framework. The new steps are a rebalanced dual, charging low singleton cuts jointly with nonsingletons, quotient resistance and oriented-leaf reserves, **actual target-star contraction on canonical beads**, exact forbidden-interval chain packing, conditional pair probabilities with a one-virtual-edge refinement, and a complete finite certificate.

Put d=16, delta=1/14, lambda=15/14, and use A82's minimal-cap score

    A(k)=(17-k)(16-k)/(16*k*17*(1+16*lambda))
        +(17-k)/((18-k)*(1+(k-1)*lambda))
        +k*(k-2)/(16*(18-k)*18*(1+17*lambda)),
    c=(2/3-1/16+A(14))/18.

Let M0_r=max(A(2r)-17c,r*(A(2)-17c)) for 1<=r<=7, M0_0=0. Replace those potentials by

    M=(0,-130/1000,-215/1000,-288/1000,-349/1000,-411/1000,-483/1000,M0_7).
    h_b=1/16+c-M_(8-b/2),  b=2,4,...,16.
    R_b=h_b-M_(b/2), b=2,4,...,14;
    Rmax=max R_b=218016951331/273107562750 < 4/5.

The exact checks show M>=M0, M_0=0, M_1<=c, M_i+M_j<=M_(i+j) for i+j<=7, M_7=M0_7, h_2=2/3, and M_1>=-2(1+delta)/(3(3+2delta)). Thus A82's exact minimal-cap and cycle inequalities remain valid. For every other finite simple biconnected Eulerian block B with even degrees <=16 and entrance a0 of degree b<16, it suffices to prove

    3(sum_v h_deg(v)-Jplus) >= 3 R_b.                       (1)

Here Jplus is the sum over targets other than a0 of the cross products of inward port currents with source a0, before and after the target-star resistance increment delta. Indeed (1) is precisely the required local dual S_B(a0)-c(|B|-1)+sum_(v != a0)M_(8-deg(v)/2)<=M_(b/2). Write J0 for the analogous unmodified squared current sum; Jplus<=J0 targetwise by A82's star contraction. Unlike the d28 proof, retaining part of that contraction is essential for canonical d16 beads.

## 2. Metric identities and compensated series classes

Suppress all degree-two paths of a noncycle B, then split nontrivial series classes into loopless 4-edge-connected metric cores. A core has t>=2 branch vertices of even degrees 4..16, q original nonunit paths of integer length >=2, p virtual edges, and original unit paths forming a simple graph. At each split a terminal has lost one incidence, so its remaining degree is <=15. Subdivide long metric paths into two parts each of length >=1 and short all other vertices. If a direct unit path joins the terminals, the alternatives have terminal star conductances <=14 each, giving effective resistance >=1/8; otherwise the disjoint stars give >=2/15. Thus every split piece terminal resistance is >=a=1/8 and every virtual length >=2+a. These are precisely the hypotheses of the metric identities in the cited A82/A68/A117 papers. Degree-two credits cancel since h_2=2/3.

Write w0=2/17, A0=3/2-w0, gamma=1/2-w0, alpha=(1-a)/2=7/16, sigma=536/1377. For edge e of metric length l_e, put w_e=R_eff(e)/l_e, x_e=1-w_e; let c_e(T) count paths crossing the fundamental cut of edge e in the weighted spanning tree T (conductances 1/l_e). The exact identities are

    C4(b)=(A0-3/2)b/2+(3-A0), s_b=3h_b-C4(b),
    D_e=(1-w0)x_e-x_e^2/l_e+(l_e-1)w_e/2,
    R4_i=sum_(v in core) s_b+sum_(original e) D_e
                  + E_T sum_(e in T) l_e*(1/2-2/c_e(T)),
    3(sum h-J0)=(3-A0)+sum_i R4_i-sum_C W_C,              (2)
    W_C=r/2-A0*L/T_C+L/T_C^2-sum_i (T_C-R_i)R_i/(2T_C).

Here a series class C has r>=2 edges of total length L>=r, its pieces' terminal resistances are R_i>=a, T_C=L+sum R_i, and the virtual edge introduced in piece i has length T_C-R_i and leverage R_i/T_C (unchanged by any later split retaining the edge). The core/class incidence graph is a tree, core degree p_i, class degree r. The convex endpoint bound in A70, substituting R_i=a+z_i and dropping the nonnegative sum_(i<j)z_i z_j, gives

    W_C<=alpha*(r-1)-sigma-g_r,
    g_r=(1/2-1/r)/(1+a)^2.                                (3)

For clarity the endpoint at 1/T_C=0 is at most -(r-1)a; at 1/T_C=1/(L+ra) it is at most alpha*r-A0/(1+a)+1/[r(1+a)^2]+a^2/[2(1+a)], the right side of (3). The first is also <= that right side by sigma<=alpha+a for r=2, and 2(alpha+a)>=sigma+1/[2(1+a)^2] for r>=3. Convexity yields (3) throughout.

The second expression for R4, from the metric resistance-integral identity (also A70 §4), will be useful. For core Laplacian Lw and P=Lw^+, put grad=sum_e (R(z,u_e)-R(z,v_e))^2/l_e (independent of root z). Then

    R4=3 sum_v h_b-(3-A0)-(3/2)(sum_e w_e^2+grad)
           +sum_(original e) Dtilde_e
           +sum_(virtual e) x_e*[w0+(l_e-3)*w_e/2],        (4)
    Dtilde_e=x_e^2(1-1/l_e)+(l_e-1)w_e(2-w_e)/2.

Dtilde_e=0 for unit paths and >=1/2 for original nonunits. D_e>=gamma for original nonunits and D_e=(w_e-w0)x_e>=0 for units. Formula (4) follows by integrating the squared derivative of the resistance along each interval: the derivative is (R(z,u)-R(z,v))/l+x(1-2y/l); the integral is (R(z,u)-R(z,v))^2/l+l*x^2/3. Substitution in (2)'s metric score gives (4).

**Canonical bead.** A core t=17, all b=16, p=1,q=0 is K17 minus the virtual terminal pair's edge, with one virtual edge. The original unit graph is forced by its degree sequence. Since p=1, no further splitting occurred within the piece introducing this virtual edge. Its original terminal resistance is R0=2/15. With w=R0/T_C, put k=(2-17w)/(2*17*15). Rank-one inversion of Lw=17(I-J/17)-(1-1/l)bb^T for the oriented terminal difference vector b gives P=(I-J/17)/17+k bb^T. Thus

    sum w_e^2=105 w0^2+30(w0+k)^2+w^2,
    grad=30k^2+(4/17)(16/17+2k), R_uv=(2/15)(1-w).

Inserting these into (4) gives the exact quadratic

    R_bead(w)=37096777117/82539174520-(689/510)w-w^2/30.
    credit=R_bead(0)-alpha=1971776529/165078349040>0.

Since T_C>=r(1+a)>=Tmin=9/4, R_bead-alpha>=credit-kappa/T_C with kappa=93151/516375. The old uncompensated deficit is too large for d16.

**Target-star bead loss.** All bead vertices have full degree, so the entrance is outside every canonical bead. Replace its exterior by its two-port affine Dirichlet-to-Neumann response to the point source. If exterior terminal potentials are V_u,V_v, current entering u is (V_v-V_u+l_v)/l with l=l_u+l_v=T_C-R0, l_u,l_v>=0. This representation follows by superposition of the source-free effective conductance 1/l and the current split when both ports grounded (maximum principle). Adding delta to the unique exterior edge incident to target u increases l_u by delta and does not change l_v: substitute the old terminal voltage V_u+delta I_u. Inside the bead the other fifteen vertices are symmetric, so the internal terminal resistance for target u increases from R0 to R0+delta/15. Consequently its exterior inward currents before/after modification are

    p_u^0=(R0+l_v)/T_C,
    p_u^+=(R0+delta/15+l_v)/(T_C+D), D=16delta/15=8/105,
    p_u^+-1/16=(T_C/(T_C+D))*(p_u^0-1/16).

The analogous formula holds at v with l_u. The fifteen internal port currents are equal, and p_u^0+p_v^0=1+w. Thus the loss of Jplus relative to J0 at the two terminals, multiplied by 3, is at least

    3*(16/15)*(D/(T_C+D)) * (1-2/16)^2/2
      >= (441/4885)/T_C.                                (5)

The inequality uses T_C>=Tmin. For any of the fifteen bulk targets write u,v for its inward currents from the terminal pair and o for the common inward current from its fourteen other bulk neighbors, with target resistance l*=1 or lambda. Kirchhoff at an ordinary bulk neighbor and the unit total give (u+v)/2-o=1/[2(1+16l*)]. The antisymmetric mode u-v is the exterior source imbalance divided by 1+14l*+2l*/l, hence contracts with l*. The symmetric mode's centered squared/cross weight is (2*14/16)[(u+v)/2-o]^2, or its bilinear version, while the uniform mode is unchanged. Therefore the bulk loss multiplied by 3 is at least

    3*15*(14/32)*[1/17^2-1/(17*(1+16*lambda))]
      =315/73406.                                        (6)

The exterior response is valid for the original graph even with nested classes elsewhere. Equations (5),(6) apply to disjoint target sets and disjoint beads; all other target losses are nonnegative.

Write R_bead^+ for its R4 plus these threefold losses. Then

    alpha-R_bead^+ <= knew/T_C-bcnew,
    knew=45464252/504498375, bcnew=157656537/9710491120.

Let epsilon=2/125, sigma'=sigma-epsilon, base=3-A0+alpha+sigma, E4=e_4=224/(30*2*14-16)-w0. For every nonbead core reserve

    R4'=R4-E4 sum_(virtual e) w_e.

For r>=3 the total positive bead deficit at the class is at most max(0,knew/(1+a)-3bcnew)<g_3<=g_r. For a class r=2 with exactly one bead, its other (nonbead) piece has R_i>=a, so E4*w>=E4*a/T_C from the virtual edge withheld in R4' pays part of the deficit. The residual is at most max(0,(knew-E4*a)/Tmin-bcnew)<epsilon. If r=2 has two beads, the whole incidence tree is these beads and this class, and base-2max(0,knew/Tmin-bcnew)>3Rmax, proving (1). If all cores are beads and r>=3, the tree has one class and (3) pays all deficits.

For any other split tree root the incidence tree at a nonbead. Charge each two-class with one bead to its other core: at most p_i charges at the root and p_i-1 elsewhere, hence at most 1+sum_nonbead(p_i-1) total. The tree identities sum_C(r-1)=#cores-1 and sum_i(p_i-1)=#classes-1 give

    3(sum h-Jplus) >= base-epsilon
                         +sum_nonbead [R4'+sigma'*(p_i-1)-alpha].

All constants satisfy base-epsilon>3Rmax. It follows that the ONLY remaining local tests are

    one core, p=0: R4>=req_b=3R_b-(3-A0);
    split tree, nonbead: R4'>=alpha-sigma'*(p-1).         (7)

These tests suffice for arbitrary numbers of classes and arbitrary lengths. The explicit current correction is the key additional d16 device.

## 3. All-order balanced reserve

Here are the changes to the previously proved [branch-star cut lemma](even-cap16-star-reserve-agent117.md), §§1–3. For even B in 14..30 put beta=2/B, zeta=1/2-beta, and for K=4,6,...,B-2 select **all** fundamental cuts of size <=K if K<=14, nonsingleton ones if K>=16. Denote the number by q_K and the omitted edges crossing components of the quotient tree by M_K. Put

    f(m)=m(17-m), j_v=16-b_v+k_v,
    k_v=#original-nonunit or virtual incidences at v,
    e_K=224/(30*(K/2)*(16-K/2)-16)-w0 for K<16,
    e_K=0 for K>=16; truncate e_B=0,
    d_K=e_K-e_(K+2), W_K=2/K-2/(K+2), a_K=W_K-d_K.

Each unit path crossing a cut of size <=K has leverage at least w0+e_K for K<=14 (three-node resistance floor, checked in the earlier Lean artifact). Each unit edge incident to degree b has leverage >=L_b=(b+14)/(16b-1) by shorting all except endpoints and bounding the two other star conductances by b-1 and 15. The omitted sets at thresholds where d_K>0 are nested, so their d_K charge is paid by unit D_e plus e_4*sum_nonunit x_e, including virtual paths in the latter sum.

For each nonempty quotient of selected tree edges, node X has mass m_X, graph boundary D_X>=4 and D_X>=f(m_X)-sum_X j_v. A connected union with s quotient-tree boundary edges has graph cut <=sK. Also M_K=(sum_X D_X)/2-q_K. The earlier threshold discharging gives

    W_K q_K-d_K M_K <= rho_K*t+sum_v chi_K(b_v,k_v)-C_K (q_K>0).

For K<=12 the proof is unchanged by selecting singleton cuts: the node gain a_K-(d_K/2)(D_X-4) is <=a_K for mass >=17 and <=a_K*j_X/12 for mass <=16, since a_K<=6d_K. Thus rho=a_K/17, C=a_K+2d_K, chi=a_K*j/12. At K14, use the same earlier chain proof with v=a_14-6d_14, rho=(a_14+3v)/20. Non-singleton leaf augmentation to mass17 costs <=min(al*j_X,15), and special degree-two augmentation to16 costs <=min(be*j_X,14), with al=max_(2<=m<=16)(17-m)/(f(m)-14) and be=max_(2<=m<=15)(16-m)/(f(m)-28). Now a singleton quotient leaf is permitted, necessarily b<=14; its augmentation cost is 16. These alternatives and the singleton-pair charges have disjoint support, so replacing chi by

    max(rho*min(al*j,15),rho*min(be*j,14),(v-rho)*min(j,2),
         16rho*1_{b<=14})+(d_14/2)*min(j,12)

gives the identical constant C=a_14+2d_14+5(v-rho). For K>=16 all cuts are nonsingletons, so the earlier weighted branch-star lemma applies without change. Explicitly, S=max{s<=8:f(s)<=2K}, P0=17-S, and choose star triples (ell,m,c_ell)=(3,4,2),(4,6,1) at K16; (3,5,3/2) at K18; (3,6,1) at K20; (3,7,2) at K22; none otherwise. Let g_ell=f(m)-ell*K, v=max_(ell>=3)(S+1-c_ell)/(ell-2), r=(S+1+v)/(16+S+v), and

    al=max_(2<=m<=15)(16-m)/(f(m)-K),
    be=max_(S<m<P0)(P0-m)/(f(m)-2K),
    ga=max_(S<m<=2S) m/(f(m)-2K).
    rho_K=W_K*r; C_K=W_K*(1+(1-r)*(S+2v));
    chi_K=W_K*[max(r*min(al*j,14),r*min(be*j,P0-S-1),
                         (1-r)*min(ga*j,2S))
               +(1-r)*max_ell (2c_ell/g_ell)*min(j,g_ell)].

This is the earlier proof's actual bound: suppress small degree-two quotient nodes; each star either consumes short-chain capacity, has enough vertex deficit to pay its charge (overlap multiplicity <=2), or has mass >17-m paying the charge directly. The leaf/chain/branch balances use sum(ell-2)=#leaves-2. The preceding manuscript proves these inequalities for arbitrary graphs and lengths, including the capped deficit terms.

**Additional K4 quotient-resistance reserve.** For q_4>=2 the quotient has >=3 nodes. If an omitted path joins two nodes of graph boundary 4, their mutual multiplicity m is <=2, since their union has cut >=4. Contract all other quotient nodes and shorten nonunits to1. The resistance of a unit edge between these nodes is then >=1/(m+(4-m)/2)>=1/3. Let M_good count those omitted paths, and choose 0<=g<=1/3-(w0+e_4). The nested unit charge can now include g M_good, paying at most e_4+g on omitted nonunits. Any node with D_X>=6 has quotient-tree degree >=2 (a leaf would have boundary <=4); its omitted incidences are <=D_X-2<=2(D_X-4). Hence

    M_good >= q_4+2-(3/2)sum_X(D_X-4).
    W_4 q_4-d_4 M_4-g M_good
       <= (a_4-g)q_4-2(d_4+g)-(d_4-3g)/2*sum_X(D_X-4).

Apply the low-threshold node proof using a_4-g and d_4-3g, since 0<=a_4-g<=6(d_4-3g). Replace rho_4 by (a_4-g)/17, C_4 by (a_4-g)+2(d_4+g), chi_4 by (a_4-g)j/12 (here C_4 denotes the threshold constant, not C4(b)). If q_4=1 then M_4>=3 and W_4<=3d_4, so the contribution without the new g-charge is nonpositive; if q_4=0 it is zero. In either case the nonnegative truncated bound below applies. Thus, writing R=sum rho_K, X(b,k)=sum chi_K(b,k), D(t)=sum min(rho_K*t,C_K), the total threshold correction net of these omitted charges is <=R*t+sum_v X(b_v,k_v)-D(t). D(t) is nonnegative nondecreasing.

**Oriented leaf trace reserve.** With this selection of singleton cuts, the only missing singleton correction is bounded by c_leaf=max(0,1/8-beta) times leaf probability, for every b. The weighted transfer-current star kernel is a positive contraction with eigenvalue1 and trace mu_v=sum incident w_e. AM-GM on its b-1 remaining eigenvalues bounds leaf probability by ((b-mu_v)/(b-1))^(b-1). (If t=2 counting the one tree edge twice is harmless.) Set

    mu0(b,k)=max(1,(b-k)*L_b), r(b,k)=max(0,1-(b-k)*L_b),
    F_b(mu)=c_leaf*((b-mu)/(b-1))^(b-1),
    leaf_b(k)=F_b(mu0(b,k)).

Choose theta>=0 at most min_b [F_b(mu0(b,0))-F_b(mu0(b,0)+1)], rounded down to 10^-6 (or 10^-7 in the finite refinement). Convex decrease gives the additional leaf gain >=theta*min(mu_v-mu0(b,k),1). To bound its sum without pointwise degree assumptions, on unit e set F_e=max(L_b at its endpoints) and on nonunit e set F_e=0; y_e=w_e-F_e>=0. Orient a weighted random spanning tree toward an arbitrary branch root. Assign y_e in proportion to its probabilities of outgoing orientation at each endpoint, normalized by w_e. The load l_v at v is <=1 (at most one outgoing tree edge) and <=sum incident y_e. Thus min(mu_v-mu0,1)>=l_v-r(b,k). By Foster's identity sum w=t-1,

    sum_v l_v = sum_e y_e
      >= t-1-w0*(E-s)-sum_v (b-k)(L_b-w0),

where E=sum b/2 and s=q+p. This gives a vertex-additive lower bound on the extra leaf gain, including the positive incidence term theta*w0*s. No independence of leaf events or orientation is assumed.

Now let

    Q_b(k)=leaf_b(k)+X(b,k)+theta*r(b,k)-theta*k*(L_b-w0),
    G_b=s_b+zeta-leaf_b(0)-R-X(b,0)+theta*(1-w0*b/2-b*(L_b-w0)),
    slope=max_(b,1<=k<=b)(Q_b(k)-Q_b(0))/k -theta*w0/2,
    V=e_4+g+2*slope, eta=gamma-e_4-g-2*slope.

Using sum k=2(q+p), original nonunit D_e>=gamma, and subtracting the nonunit charges (e_4+g)x_e plus the virtual reserve (e_4+g)w_e, yields

    R4' >= sum_v G_b+D(t)-zeta-theta+eta*q-V*p.            (8)

Indeed the argument proves the stronger deduction with e_4+g in place of e_4 on virtuals. Unit D_e pays the telescoped omitted charges; all tree lengths are >=1 so the forest part is at least zeta(t-1) minus the chosen threshold and leaf corrections. This proves (8) for all metric cores. The exact coefficient module verifies every scalar hypothesis for the eleven (B,g) pairs used below.

For B30,g=1/200, min G>0, eta>0 and sigma'>V. At t=141 the bound passes both tests in (7) (use p=1 for the mixed tail). For B26,g=0 the same signs hold; t>=2 and q>=24 pass both tests, and p>=27 passes the mixed test. These are exact checks, with monotonicity of D(t). Thus only t=2..140, q=0..23, p=0..26 remain; no path-length or number-of-class restriction remains.

## 4. Finite cut reserves and exact chain packing

For a profile set J=sum_v(16-b_v)/2, E=8t-J, s=q+p, u=2(J+s)=sum j_v. Simple unit paths imply

    q>=max(0,E-p-t(t-1)/2),
    q+p>=ceil(sum_v max(0,b_v-t+1)/2).

If p=0 and the entrance degree is 2 then q>=1; otherwise fix one branch vertex's degree at the entrance. These are necessary conditions only. The profile DP includes all degree distributions satisfying them, not only distributions with a full-degree vertex.

Besides (8), the elementary forest bound R4'>=sum s_b+gamma*q-E4*p+sum_(marked leaves)(1/2-2/b) marks two distinct tree leaves if t>=3 and one if t=2. This and the eleven instances of (8) close most profiles.

For the remainder first adapt A70's finite-mass cut count. Set S(Z)=max({0} union {m:1<=m<=8,f(m)<=Z}). If S1=S(K+u)=8 use q_K<=t-1. Otherwise a selected cut has smaller shore m<=S1 or >=P1=17-S1. Smaller shores of equal size <=t/2 in a tree are disjoint, choosing either shore in the equal-half case; distinct compatible splits cannot cross. Their deficit sum is <=u. A size-m shore requires both max(0,f(m)-K)+max(0,f(t-m)-K)<=u. For m>=2 its count is <=min(floor(t/m),floor(u/max(0,f(m)-K))) (ignore the second term for zero denominator). For singleton shores (K<16 only) use <=2J/(16-K). Add these counts for m<=min(S1,floor(t/2)). Call the sum Qsmall.

Delete just the large-shore selected tree edges. The quotient has L>=2 leaves of mass >=P1, U<=L-2 branching nodes of mass >=1, and chains of degree-two nodes on L+U-1 skeleton edges. Set A=t-L*P1-U, S2=S(2K+u), P2=17-S2. The mass of any contiguous subchain lies in [0,S2] or [P2,infinity), because it has graph cut <=2K. The first-stage bound used A'<=A for their total number of nodes, improved to min(A,(L+U-1)*S2) when S2<8 and A<P2. Taking max(L+U+A'-1) over 2<=L<=floor(t/P1), 0<=U<=min(L-2,t-L*P1) gives Qlarge; combine Q=min(t-1,Qsmall+Qlarge).

The new **exact chain packing** improves A' to chaincount(A,C,S2), C=L+U-1. If S2=8 take A. If 2S2<P2, consecutive small nodes (mass <=S2) form runs of total mass <=S2, since otherwise the first prefix exceeding S2 would have mass in the forbidden interval (S2,P2). Every large node costs >=P2 mass and splits a run. Thus

    chaincount(A,C,S2) <= max_(0<=b<=floor(A/P2))
                                  [b+min(A-b*P2,(C+b)*S2)].

When 2S2>=P2 and S2<8, the exact chain bound is a small integer DP: the prefix positions of a chain form a subset of {0,...,m} containing both endpoints, with no pair difference in [S2+1,P2-1]. Scan positions from zero; store the last P2-1 membership bits and the maximum number of selected positions. At each new position either skip or select it if no forbidden prior bit is set. The largest count for an endpoint at m minus one is the largest possible number of chain nodes. Combine up to C such chains, including empty chains, by max-plus convolution over masses totaling <=A. The implemented recurrence includes every legal chain and ignores extra constraints from branch stars, safely enlarging the domain. This is crucial: merely allowing A arbitrary small nodes when A>=P2 creates spurious long chains and fails thousands of profiles.

**Conditional pair expectation.** To tighten the count of m=2 shores when d_K=0, condition on the unique internal tree edge f of a two-vertex shore. The weighted transfer-current kernel K is an orthogonal projection. Conditional on f being included, the restriction off f is K'=K-K_{*,f}K_{f,*}/w_f. Its trace on any cut decreases by at most 1-w_f, from (K^2)_{ff}=w_f. The conditional cut kernel has eigenvalue1 because at least one cut edge must be selected. For cut size c0 its probability of exactly one selected edge is bounded by

    P(c0,mu)=((c0-mu)/(c0-1))^(c0-1)

if mu is a lower bound on trace, truncated at zero if mu>=c0. In this application c0>=max(4,30-2J-2s,6-2s) and c0<=K, c0 even. Its at least max(0,c0-s) unit edges have leverage >=max(w0,w0+e_c0) for c0<16, and >=w0 otherwise. Take mu at least 1 and at least this total minus 1 plus w0 if f is unit, or minus 1 otherwise. For each type maximize P over the finite possible c0. If these maxima are a0,a1, the expected number of size-two shores is <=(t-1)a0+min(s,t-1)*max(0,a1-a0), by summing internal-edge inclusion probabilities (sum w=t-1). For t=4 this may count both half shores, harmless; t<4 has no smaller 2-shore. Replace the deterministic size-two count by the minimum with this expectation. Call the resulting expected bound Qref.

**Retain omitted nonunit leverage.** Charge only omitted unit paths M_K^U in the finite-cut reserve. With no g-charge, the nested d_K charges are covered entirely by original unit D_e. For q_K>0,
    
    W_K q_K-d_K M_K^U <= a_K*q_K-2d_K
                -(d_K/2)sum_X(D_X-4)+d_K N_K,

where N_K counts omitted nonunit/virtual paths crossing quotient components. Define Pmin(t,N)=min_{m_i>=1,sum m_i=t} sum_i max(0,f(m_i)-4), evaluated by the simple integer partition recurrence. Then sum_X(D_X-4)>=max(0,Pmin(t,q_K+1)-u). Using the improved deterministic Q with chaincount, maximize

    A_K=max_(1<=i<=Q) [a_K*i-2d_K-(d_K/2)*max(0,Pmin(t,i+1)-u)].

If Q=0 the contribution is zero. For q_K=0 also zero, and otherwise bound by max(0,A_K+d_K N_K). Convexity of the positive part on [0,s] gives the upper affine bound A_K^++z_K*N_K where z_K=[(A_K+d_K*s)^+-A_K^+]/s (zero if s=0). Since E N_K<=sum_nonunit x_e, summing gives total expected correction <=A+z*sum_nonunit x_e, where A=sum A_K^+ plus sum W_K Qref at thresholds d_K=0, z=sum z_K<=E4. No full penalty d_K*s is charged a second time on virtual leverage. This proof works for B up to60, because the larger thresholds have d_K=0 and their small shore/chain conditions are unchanged.

Use the orientation argument of §3 with theta rounded down to 10^-7 but omit X. Put

    H_b=s_b+zeta-leaf_b(0)+theta*(1-w0*b/2-b*(L_b-w0)),
    Q_b^leaf(k)=leaf_b(k)+theta*r(b,k)-theta*k*(L_b-w0),
    I(J,s)=max_(b>=max(4,16-2J),1<=k<=min(b,s))
           (Q_b^leaf(k)-Q_b^leaf(0))/k-theta*w0/2.

When s=0 the maximum term is taken as zero. The improved finite reserve is

    R4' >= sum_v H_b-zeta-theta-A-2s*I(J,s)
                       +(gamma-z)*q-E4*p.                (9)

Indeed each original nonunit costs at most z*x<=z and contributes >=gamma; each virtual costs z*x+E4*w<=E4. A first-stage cheaper finite bound uses Q from the coarser chain argument, sum max(0,a_K Q-2d_K+d_K*s) instead of A, no orientation bonus, leaf incidence slope without theta, and subtracts E4*p separately; it is weaker but sufficient for many profiles. The second stage uses (9) with B=24,26,...,60.

## 5. Spectral cancellation and exact exceptional profiles

For completeness the independent dense-core bound adapted from A70 §4 is as follows. Let P=Lw^+, H=sum_v 1/(b_v-k_v+1), U=tr(P^2). Expanding resistance squares and using Lw P=I-J/t gives grad=a^T Lw a+4 tr(P)/t (a_i=P_ii). Since w_e^2<=c_e R_e^2 with c_e=1/l_e<=1,

    sum w_e^2+grad <=4 tr(P)-2sum_i deg_c(i)*a_i^2+4sum_e c_e P_uv^2
                   <=4 tr(P)+2U-2sum_i (b_i-k_i+1)*a_i^2
                   <=2H+2U.

The middle inequality uses simplicity of original unit paths; each other path satisfies P_uv^2<=a_u a_v<=(a_u^2+a_v^2)/2 cancelling its own degree term. The last is Cauchy and completing the square. For the unit graph complement its degrees are t-17+j_v, so its largest Laplacian eigenvalue is at most the maximum sum of degrees at the endpoints of one complement edge (apply the eigenvector equation to an edge maximizing absolute endpoint difference). Thus Lw's nonzero eigenvalues are >=ell=34-t-u. Use this estimate only when ell>0. Put mu=16t/(t-1). The squared deviations from mu sum to at most

    Var=16t*(1-16/(t-1))-2J+2*(mu-16)*u+D2max+4J*s+(5/2)*s^2.

Here D2max maximizes sum(16-b_i)^2 subject to sum=2J, cap12, fixed entrance if applicable, by filling the cap until the final residual. To see the variance bound, write weighted degrees as 16-(j_v-sum_nonunit_incident c_e), and note that the weighted adjacency-square row sum is <=b_v+k_v^2/4 (unit neighbors simple, total nonunit conductance <=k_v/2). Expand trace Lw^2-2mu tr Lw+(t-1)mu^2 using sum k_v=2s, k_v<=s. The exact identity for any l>0,

    1/l^2=1/mu^2-2(l-mu)/mu^3+(l-mu)^2*(2l+mu)/(mu^3*l^2),

yields Umax=(t-1)/mu^2+2u/mu^3+Var*(2ell+mu)/(mu^3*ell^2). Bound H by convex filling for sum j_v=u with lower max(0,17-t) and upper min(16,min(12,2J)+s); the lower is required by simplicity. In (4) each virtual term minus E4*w is >=min(z0,(1-Wv)*z0)-E4*Wv with vmin=2+a, Wv=min(1,2/(ell*vmin)), z0=w0-2/ell*(3/(2vmin)-1/2). Insert these in (4), retaining q/2. All quantities are exact rationals. This closes 129 profiles missed by the first-stage bounds.

When t=17,s=0 a specified branch entrance has complement degree 16-b, necessarily <=sum of all other complement degrees; hence J>=16-b. When t=18,s=0,J=(16-b)/2 with a branch entrance, all others have degree16 and the graph is precisely the minimal cap treated in §1. The canonical bead exception was handled in §2.

Only eleven profiles remain after (9). They have J=0; the following cover all metric lengths.

(i) Single core t=17,q=1, entrance degree2. It is K17 minus one edge with that edge replaced by a path of length l>=2. Its R4 is the bead polynomial plus D_e for this original path rather than a virtual edge. With w=R0/(l+R0)<=1/16 and x=1-w,

    D_e=(1-w)(1-w0+R0/2)-w*(1-w)/R0-w/2.

The resulting quadratic R4 has negative derivative throughout [0,1/16]; at w=1/16 its margin over req_2 is 57089816507/4952350471200>0.

(ii) t=18,p=1,q=0. The simple unit complement has two degree-two vertices (the virtual terminals) and sixteen degree-one vertices, hence is either P4 plus seven K2, or two P3 plus six K2. In the first the terminals are the middle vertices, in the second the two centers. On constant-orthogonal vectors the unit Laplacian is 18I-L_complement. The two exact upper values for U=tr(P^2) (adding the virtual conductance only decreases U) and unit terminal resistances R are

    U1=7/18^2+8/16^2+2(16^2+2)/(16^2-2)^2, R1=17/127;
    U2=7/18^2+6/16^2+2/17^2+2/15^2, R2=17/135.

These follow from complement path Laplacian eigenvalues {0,2-sqrt(2),2,2+sqrt(2)} and {0,1,3}, respectively; the terminal inverses of 18I-L_complement give the displayed R (solve antisymmetric middle pair in P4, or center row in P3). H=16/17+2/16 exactly. For virtual length l, w=R/(l+R)<=R/(2+a+R), and the virtual adjustment in R4' equals

    (1-w)[w0+(R(1-w)-3w)/2]-E4*w.

Its derivative is negative on that interval, so use the right endpoint. The exact spectral cancellation lower bound then exceeds alpha in both cases (minimum margin >.00216).

(iii) t in {33,34,35,36,37,38,85,102,103}, p=1,q=0. Here we retain two improvements in (9). For K<=14 bound A_K also by rho_K*t+2chi_K(16,1)-C_K from the full omitted-edge lemma, since only the two virtual terminals have k=1. For 16<=K<=28 use the same lemma divided by W_K, floored to an integer, as another q_K bound. For K>=30 the two-vertex expectation can be sharper: an included unit internal edge not incident to a virtual terminal has cut size30 with all cut paths unit; with exactly one terminal its cut size30 contains the virtual path; between both terminals a possible parallel unit edge has cut size28 and all cut paths unit. A virtual internal edge has cut size28 or30, all cut paths unit. In the conditional probability formula use the corresponding four upper probabilities a0,a1,a2,a3, respectively (maximize a3 over the two cut sizes). Total leverage of unit paths touching either terminal is at most min(t-1,30w0+t-1-w0(8t-1)), by Foster and the w0 floor on all 8t-1 unit paths. Hence the expected number of small pairs is bounded by

    (t-1)a0+min(t-1,30w0+t-1-w0(8t-1))*max(0,a1-a0)
             +max(0,a2-a1)+max(0,a3-a0).

The last two terms cover at most one terminal-pair unit path and the one virtual edge. At K28 only the single terminal pair can qualify. Use the minimum of this plus Qlarge and the deterministic other small-size counts with Qref. Finally for t<=38, deleting the sole virtual edge leaves a connected simple unit graph of minimum degree15. Its diameter is <=5: a geodesic of length>=6 would have three pairwise disjoint closed neighborhoods at positions 0,3,6, each of size>=16, impossible. Thus unit terminal resistance <=5, virtual leverage <=5/(5+2+a)=40/57. Replace the conservative virtual cost E4 in (9) by z+(E4-z)*40/57. The nine exact margins are positive; for t=33..38 B42 suffices, the smallest margin occurs at t35 and exceeds 0.001235; for t85,102,103 B36 suffices, the smallest exceeds .05199. All other cases have already passed.

## 6. Exhaustive certificate and conclusion

Run from the dossier's sims directory (standard-library Python 3, assertions enabled):

    python metric16_complete117.py

The [runner](../sims/metric16_complete117.py) imports the [balanced coefficients](../sims/metric16_balanced117.py), [first-stage profile sweep](../sims/metric16_profiles117.py), and [chain/conditional refinement](../sims/metric16_refine117.py). Every nontrivial numeric comparison is exact Fraction or integer arithmetic with outward rounding. For each additive per-degree cost, the recurrence D[n,J]=min_j(D[n-1,J-j]+cost(j)) over j=0..6 covers every degree distribution. The marked-leaf version adds a count 0,1,2 and permits marking or not marking each new vertex, allocating fixed-entrance marks exhaustively. Costs of lower-bound sums are floored at scale 10^7; subtracted rational costs/right-hand thresholds are rounded up. Incidence DP is unscaled integer. The coarse bound is nondecreasing in q (all eta slopes checked nonnegative), so a successful minimum q covers the whole admissible interval. The chain DP and partition-minimum DP are as in §4. No randomized samples, floating-point comparison or unverified graph enumeration is used.

Actual local run:

| Certificate | Abstract profiles |
|---|---:|
| Eleven balanced reserves / marked leaves | 46,631,728 |
| First finite-mass cut reserve | 8,028 |
| Spectral cancellation | 129 |
| Impossible simple complement | 8 |
| Exact minimal cap | 6 |
| Canonical bead paid by its series class | 1 |
| New exact chain packing / conditional / affine omission reserve | 8,163 |
| Single subdivided edge | 1 |
| Order-18 one-virtual complement spectra | 1 |
| One-virtual refined conditional cut count | 9 |
| Total | 46,648,074 |

The final runner asserts that every leftover profile belongs to the explicitly proved exceptional families and that all counts sum to the full domain. Zero uncovered profiles. The original all-order bounds prove the complement of the bounded domain. This is a finite **abstract degree/metric profile certificate**, not a graph topology census.

[Lean scalar certificate](../sims/NBEvenCap16Complete117.lean), import the [earlier branch-star certificate](../sims/NBEvenCap16Star117.lean). Reproduce with Lean 4.36.0-rc2 from sims:

    lean -o NBEvenCap16Star117.olean NBEvenCap16Star117.lean
    LEAN_PATH=. lean --error=hasSorry NBEvenCap16Complete117.lean

Eight new declarations and twelve earlier declarations pass kernel checking with only propext, Classical.choice, Quot.sound. The eight cover balanced potentials, scalar threshold/trace hypotheses, all-order tails, bead polynomial and compensation constants, subdivided edge, order18 spectra margins, and nine special margins from outward-rounded Python cut data. The cut DP itself is checked by Python; the graph/electrical/metric reductions are analytic, not end-to-end Lean-formalized.

Every noncycle block passes (1) by (7), the complete profile certificate and class compensation, while every cycle and minimal cap passes by §1. Therefore the feasible dual gives c_16<=c by A82's exact Theorem A. Its capped-petal construction supplies the matching lower at all orders, proving the stated equality and finite upper. This closes the unrestricted fixed-16 mathematical profile/length frontier at author level. Independent reviewers should reconstruct in particular the target-specific bead loss, low singleton accounting, branch-star overlap, exact chain packing, and finite classification. Neither external novelty nor independent verification is asserted. The general fixed-even problem and the original question count are unchanged.
