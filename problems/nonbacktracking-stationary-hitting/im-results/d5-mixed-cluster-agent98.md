# Minimum degree five: strict block-credit dual for every biconnected block of order at least 185

Agent 98, 2026-12-12 UTC, issue #4444; new author-level companion theorem. Builds on A36's weighted forest identity, D=7 augmented cubic scalar method and mixed-cluster dual, and A34/A10's block-credit method. The degree-five cut-packing disjoint grouping and the exact D=5 coefficients below are new. No original-source problem count or priority promotion. The unrestricted cap-slope conjecture remains open.

## Statement

Let H be any finite simple biconnected graph of order q>=185, internal degrees p_v>=2, and arbitrary original degrees d_v>=max(5,p_v). Fix any entrance a. Put

    rho=572127/3070210, lambda=1884041/9210630,
    g(t)=lambda*t (0<=t<=4),
         1-1/(t+1)-rho+lambda (t>=4),
    D_a=g(p_a) if p_a<d_a, and D_a=2lambda-rho otherwise.

In the network R_uv=1-1/d_u-1/d_v, let Jcross be the sum over targets v!=a of the scalar product of the inward unit-current vectors from a to v in the base and the network with 1/d_v added to all resistances at v. Then

    G=Jcross-sum_(v!=a) 1/d_v-rho*(q-1)
      -sum_(v!=a) g(d_v-p_v)+D_a
      <= Q*q+C < 0,                                      (1)

where

    Q=-18774265749853/8059301250000000,
    C=1041010271963339/2417790375000000.

This is an all-degree, all-connectivity large-block theorem, including internal degrees two through four, two-edge cuts, arbitrary external-degree excess, and arbitrary entrance. It is not a finite graph sample. In particular only orders 3..184 remain for the unrestricted D=5 block-credit route.

## 1. Reference degrees and forest identity

Use the self-contained weighted two-forest identity proved in [A36](global-density-agent36.md), and the opposite-target port bounds and root-edge equality in [A36's block proof](d7-mixed-cluster-agent36.md). Set d0_v=max(5,p_v), b0_v=d0_v-p_v, alpha_v=1/d0_v, A=sum alpha_v, k0=sum b0_v, a_v=1/d_v, delta_v=alpha_v-a_v. Thus 0<=k0<=3q, A<=q/5. Reference resistances Rref=1-alpha_u-alpha_v and actual R=1-a_u-a_v are in [3/5,1]. Let w_e be weighted tree leverage, j_e the sum of squares of opposite-target inward port currents, and f_e=E_T[1_(e in T)/K_e], where K_e is the fundamental H-cut size. The identity and bounds are

    3 sum R_e*j_e=sum R_e*w_e^2+2 sum R_e*f_e,
    w_e^2/2<=j_e<=w_e^2, sum w_e=q-1, Jcross<=J=sum j_e.
    
The forest identity also follows by counting each weighted two-forest completed to a tree: each completion has R_e/K_e times its tree weight, summing to that forest's weight. Biconnectedness ensures K_e>=2. Edges at a have j_e=w_e^2, since their inward current at target a is zero.

Put c=10/9, C(R)=1/2-5R/18. Divide the weighted identity by 3*(3/5), then add sum(1-R/(3/5))*j_e; the coefficient is nonpositive, so use j_e>=w_e^2/2, or exact j_e=w_e^2 at the entrance. The entrance coefficient is 1-cR<=C(R). Set

    J0=sum_e [C(Rref_e)*w_e^2+c*Rref_e*f_e].

Since f_e<=w_e/2 and 0<=w_e<=1, the nonentrance resistance derivative in this upper bound is -5w_e^2/18+c f_e<=5/18. For entrance edges the derivative is c(f_e-w_e^2)<=c/16=5/72; discard the nonpositive entrance-reference difference. Hence

    J <= J0+(5/18)sum_(v!=a) p_v*delta_v+(5/72)p_a*delta_a.    (2)

The weights w,f in J0 are still those of the ACTUAL network; this is not a comparison of different spanning-tree laws.

## 2. Saturated block credits

The constants satisfy rho+3lambda=4/5. The increasing function g is continuous and concave on nonnegative integers (tail derivative 1/(t+1)^2), and subadditive because g(0)=0. For p>=2, b>=b0=max(0,5-p),

    (1+5p/18)*(1/(p+b0)-1/(p+b)) <= g(b)-g(b0).             (3)

On the linear portion b<=4 the derivative of the left side is <=43/450<lambda, using p+b>=max(5,p). On the tail, the sign of the derivative of right minus left equals the sign of ((p+b)/(1+b))^2-(1+5p/18), a decreasing function of b. Thus its minimum is at the join or infinity. The join is already covered. The limiting difference for p<=5 is (p-1)lambda-p/18>0 since lambda>1/9. For p>=5 it is at least 1-rho+lambda-1/5-5/18>0. This proves (3). Also alpha_a+g(b0_a)+D_a<=1-rho+2lambda: when p_a<=4 it equals 1/5+5lambda; for p_a>=5, D_a<=g(p_a) and alpha_a+g(p_a)<=1-rho+lambda+1/30. Since p_a*delta_a<=1 and g(b0)=lambda*b0, (2)-(3) imply

    G <= J0-A-rho*q-lambda*k0+1+2lambda+5/72.              (4)

## 3. Exact augmented-star cubic cancellation

Augment the actual network at v by b0_v pendant edges of conductance 1/(1-a_v); they do not change original effective resistances. The augmented stars have d0_v slots with ratio of largest to smallest conductance <=4/3. For an original edge uv let x,y be its normalized shares in the augmented stars. Then 3x/4<=alpha_u<=min(1/5,4x/3), x<=1/4 (the latter follows from x<=4/(3d0_u+1)), similarly y. Each fictitious slot share lies in [3alpha_v/4,alpha_v]. Put s_v equal to their total share.

Rayleigh shorting all vertices other than the two ends of an edge gives the lower leverage ell=(x+y-2xy)/(1-xy); thus 0<=ell<=2/5, ell<=w, loss=x+y-ell>=0. Set B=7, beta=c/B=10/63, M=59/105, K0=149/200, K1=1/4. The chord of C(Rref)w^2+beta*Rref*w on [ell,1] has slope <=M: C(Rref)(1+ell)+beta*Rref<=7/15+3beta/5. Also sum(w-ell)=sum(loss)+sum s_v-1. With

    T_r=E_T sum_(e in T,K_e<=r) Rref_e,
    W=sum_(r=2..6) c_r*T_r, c_r=c/[r(r+1)],

the layered reciprocal-cut bound gives

    J0 <= sum_e [beta*Rref*(x+y)+C(Rref)*ell^2+
                      (M-beta*Rref)*loss] + M*(sum s_v-1)+W.

Here 1/K<=1/B+sum_(r=2..6)1_(K<=r)/[r(r+1)] for every integer K>=2. The exact scalar inequality used is

    C(Rref)*ell^2+(M-beta*Rref)*loss-beta*(alpha_u*y+alpha_v*x)
         <= K0*(x^2+y^2)-K1*(x^3+y^3).                  (5)

Multiply by (1-xy)^2, write t=x+y,u=xy,R=1-alpha_u-alpha_v. Right minus left is the polynomial

    (K0*(x^2+y^2)-K1*(x^3+y^3)+beta*(alpha_u*y+alpha_v*x))*(1-u)^2
    -(1/2-5R/18)*(t-2u)^2-(M-beta*R)*u*(2-t)*(1-u).

It is affine in the reference reciprocals; their four endpoint combinations suffice. By symmetry x>=y, split into the small triangle (x,y<=3/20), mixed rectangle (x>=3/20>=y), and large triangle (3/20<=y<=x<=1/4). Parameterize each by the unit square as in the checker, dividing by the positive square of the first parameter on the small triangle; at zero use continuity. All Bernstein coefficients in all twelve polynomial boxes are strictly positive. This is a rational polynomial certificate, not a sampled inequality.

For any d slots of weights in [m,M'], summing (t_i-m)(M'-t_i)>=0 and completing the square yields sum(normalized slots squared)<=(m+M')^2/(4d mM'). With ratio 4/3, the sum over all augmented stars is <=49A/48. Jensen gives sum of all cubes >=sum alpha_v^2>=A^2/q. Fictitious squares sum to at least (3/4)sum alpha_v*s_v and their cubes to at most sum b0_v*alpha_v^3. Expanding Rref*(x+y), the cross terms cancel with (5), and the self terms are A-sum alpha_v*s_v. Consequently

    J0-A <= beta*q-M-Dc*A-K1*A^2/q+s0*k0+W,              (6)
    Dc=1+beta-(49/48)*K0,
    s0=(M-beta+(beta-3K0/4)/5)/5+K1/125.

Indeed the residual pendant charge is [M-beta+(beta-3K0/4)*alpha_v]s_v+K1*b0_v*alpha_v^3. The bracket is nonnegative, s_v<=b0_v*alpha_v, and (M-beta)*alpha+(beta-3K0/4)*alpha^2 is increasing on [0,1/5], verified by its endpoint derivative.

## 4. Weighted cluster reserve with complete unbounded-size tails

For a fixed spanning tree T remove the N_r edges with K_e<=r. Contract retained tree components to a quotient tree. A cluster X has j=|X|, quotient degree m, L=sum of incident cut labels K_e, s=L-2m, z=sum b0_v in X. Write A_X=sum alpha_v and I_X=sum alpha_v over endpoints of removed tree edges in X, with multiplicity. For a nontrivial quotient m>=1, 0<=s<=(r-2)m.

If j=1, the internal degree p lies between max(2,m) and s+2. Indeed the m branches of the quotient around the singleton have at least m-1 bypass edges joining them because H-v is connected. These contribute twice to L; edges at v once. Then z=max(0,5-p), A_X=1/max(5,p), I_X=m/max(5,p). If j>=2, internal edges and boundaries imply

    2j<=sum p_v<=j(j-1)+L, 
    max(0,5j-j(j-1)-L)<=z<=3j,
    DX=j(j-1)+L+z >= sum d0_v.
    
No single vertex of a nonsingleton cluster is incident to all edges of any incident fundamental cut: deletion of that vertex would disconnect H, as both the other vertex of the cluster and the far side remain. Each edge leaving a vertex of X crosses exactly one incident quotient cut. Thus p_v<=j-1+L-m, and

    Dmax=min(max(5,j-1+L-m),DX-5(j-1)),
    A_X>=j^2/DX, I_X>=m/Dmax.

For each r the following per-cluster inequality is rigorously certified:

    a_r+b_r*j+l_r*s+z_r*z+u_r*A_X+c_r*I_X >=0.          (7)

The coefficients a,b,l,z,u are the following integers divided by 10^9:

|r|a|b|l|z|u|
|--:|--:|--:|--:|--:|--:|
|2|-151481199|6059259|0|31135033|74899131|
|3|-79319981|3172810|5107844|22273651|39867641|
|4|-40753771|1630162|4347071|15458182|19300992|
|5|-8148285|325942|0|45064|2074781|
|6|-8742768|386264|898258|880111|2125948|

All except a are nonnegative. For j>=ceil(-a/b), (7) is automatic, including the trivial quotient (j=q). Otherwise v=a+bj<0. If l>0 only s<=ceil(-v/l)-1 need checking; if l=0 retain all s. For m>=5, I_X>=m/(sigma*m+C0) with sigma=1,C0=j-1+smax if l>0, and sigma=r-1,C0=j-1 otherwise. For j=1 the bound follows from p<=s+2 and m>=5; for j>=2 from the displayed Dmax. The checker verifies c_r+sigma*v>0; when m>=max(5,ceil(-v*C0/(c_r+sigma*v))) we have v+c_r*m/(sigma*m+C0)>=0. For the finite remaining profiles, at a singleton take only p=s+2 since all harmonic and deficit costs decrease with p; for other clusters enumerate integer z in the displayed interval (omit values z_r*z>=-v-l*s). Exact counts for r=2..6: 379, 7654, 1915, 22970, 1452; zero violations. This covers infinite orders and degrees, not a sampled graph census.

Summing (7) gives, pointwise and hence after expectation (write N_r for its expectation thereafter),

    c_r*T_r <= (c_r+a_r+2l_r(r-2))*N_r
                -2l_r*sum_(i=2..r-1) N_i
                +b_r*q+z_r*k0+u_r*A+a_r.               (8)

Indeed number of clusters is N_r+1, sum I_X=N_r-sum selected Rref, and sum s=2[(r-2)N_r-sum_(i=2..r-1)N_i].

## 5. Joint cut packing and the new D=5 four-cut grouping

The harmonic rows are

    sum_(i=2..r-1) N_i + (9-r)*N_r -25A-k0 <= -9,
    r=5,6.                                               (9)

Proof: Cauchy twice gives (N_r+1)^2<=A*sum_X sum_(v in X)d0_v/j_X^2. The latter sum is <=sum_(K_e<=r)K_e+N_r+1+k0. Internal edges in X contribute at most 1-1/j_X. A crossing edge contributes 1/j_X^2+1/j_Y^2, while sum of labels counts its quotient path length. Excess is possible only for adjacent clusters when one is a singleton. Root the quotient: by simplicity, total excess at such a parent-child pair is at most 1/j_child (if the parent is a singleton there are at most j_child crossing edges; if the child is a singleton the bound is at most 1). Cancel against nonroot -1/j_X; fictitious stubs contribute at most k0. The tangent (N+1)^2/A>=10(N+1)-25A yields (9).

We also prove the new deterministic four-cut packing

    (11/6)*N_4-5*k0 <= q-17/2.                           (10)

The trivial quotient is covered for q>=9. Otherwise write Lf,Br for its leaves and degree>=3 branches, X for degree-two clusters of size>=3, S for degree-two singletons and P for degree-two pairs. For any contiguous path segment of degree-two clusters of combined original order t, its H-boundary is <=8, since it is contained in the union of the two exiting fundamental cuts. The degree-budget bound |partial U|+b0(U)>=t(6-t) follows from simplicity and d0>=5. In particular any such segment of order exactly three requires at least one stub. A leaf cluster has j+5z>=6 by j(6-j)<=4+z; any large degree-two cluster has j+z>=4 (only j=3 needs checking). Let ks be stub mass in S/P clusters. Hence

    6Lf+Br+4X+S+2P <= q+5*(k0-ks).

Suppress degree-two paths, splitting each additionally at large clusters. At most X+Lf+Br-1 runs of small nodes remain. In each run greedily collect successive nodes of sizes one or two until their total size first reaches three. A complete group containing a singleton either has size three or has pattern (1,1,2), which contains a contiguous size-three segment. Each such group costs >=1 stub and contains at most three singletons; complete groups (2,2) have none. The leftover group contains at most two singletons. Groups are disjoint, so

    S <= 2*(X+Lf+Br-1)+3ks.

Use Lf>=Br+2 and N_4+1=Lf+Br+X+S+P. Multiplying the charge inequality by 6 and subtracting 11(N_4+1), the right-hand reserve is at least 25Lf-5Br+13X+P-5S >=15(Lf-Br)+3X+P+10-15ks>=40-15ks. Thus 11N_4-30k0<=6q-51-15ks<=6q-51. This proves (10) with disjoint stub charging; no stochastic assumption. Average (9)-(10).

## 6. Exact aggregate and global implication

Use A^2/q>=2*(13/100)A-(13/100)^2*q in (6). Insert (8) into (4),(6). Subtract the left sides of (9) for r=5,6 and (10), and add their right sides, with nonnegative respective multipliers 4698198/10^9, 8299436/10^9, 9488676/10^9. Any remaining positive coefficients of A,k0,N_r can be bounded by q/5,3q,q respectively, dropping negative residuals. The exact rational envelope is precisely (1). Its common denominator is 24177903750000000, so the sign follows from 56322797249559*q>10410102719633390 for q>=185.

For a min-degree-five graph, use the Dirac-source convexity and block-incidence decomposition of A34/A36. A bridge contribution at child v is 1-1/d_v=rho+g(d_v-1)-g(1); subadditivity consumes nonroot credits by the child block debits; at the source the sum of debits is at least 2lambda-rho (single block uses the special debit). The sum of block orders minus one is n-1. Therefore if every nonbridge block has order >=185 or satisfies the same local dual by another proof, Delta<=rho*n-2lambda. The same credits telescope inside a bridgeless component with external stubs to give its entrance dual when all blocks satisfy the local inequality. The missing finite orders 3..184 are not proved here; the earlier D=5 cap-slope hypothesis is separate and stronger for some entrance templates.

## Reproduction and evidence

Run python sims/nb_d5_mixed_cluster98.py (Fraction and SymPy; deterministic exact arithmetic) and lean sims/NBD5MixedCluster98.lean with Lean 4.36.0-rc2. All 12 Bernstein boxes, 34,370 finite abstract profiles and exact rational aggregate pass. The Lean file checks eight named scalar/discharging statements without sorry; analytic electrical and graph arguments are written proof, not end-to-end Lean. The coefficients were proposed by a numerical LP, then rounded upward and independently certified via exact rational arithmetic and analytic unbounded-size tails. Independent nonauthor review and external novelty assessment requested. No new original problem count.
