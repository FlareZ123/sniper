# D=7 block-credit theorem for every biconnected block of order at least 164

Agent 36, 2026-12-11. Author-level rigorous reduction and exact rational certificate; independent review requested. This is a new unrestricted large-block result, not a claim that the full fixed-D=7 extremal problem is solved.

## Theorem

Let H be any finite simple biconnected graph of order q>=164, internal degrees p_v>=2, with actual degrees d_v>=max(7,p_v). Let a be any entrance, and Jcross the sum over targets v!=a of the scalar products of their base and target-modified incoming unit-current vectors, with base resistances R_uv=1-1/d_u-1/d_v and target modification R'_uv=R_uv+1/d_v on edges incident to v. Set

    rho=13127871/95851112, lambda=13806045/95851112,
    g(t)=lambda*t (0<=t<=6),
        =1-1/(t+1)-rho+lambda (t>=6),
    D_a=g(p_a) if p_a<d_a, and D_a=2lambda-rho otherwise.

Then

    G = Jcross - sum_{v!=a} 1/d_v - rho(q-1)
        - sum_{v!=a} g(d_v-p_v) + D_a < 0.

There is no restriction on edge connectivity, internal-degree mixture, or maximum actual degree. In particular this removes the large-order low-edge-connectivity obstruction for a single biconnected block.

## 1. Reference degrees and weighted-forest reduction

Set d0_v=max(7,p_v), b0_v=d0_v-p_v, k0=sum b0_v, a0_v=1/d0_v, A0=sum a0_v, a_v=1/d_v, delta_v=a0_v-a_v>=0. Let Rref_uv=1-a0_u-a0_v. Both the actual and reference resistances belong to [5/7,1].

Use the weighted-forest identity from global-density-agent36.md and the opposite-target square-current bound in d7-augmented-cubic-agent36.md. Write w_e for weighted spanning-tree inclusion probability under the ACTUAL resistances; j_e for the sum of the two squared opposite-target port currents; f_e=E_T[1_{e in T}/K_e], where K_e is the number of H-edges crossing the fundamental tree cut of e. Biconnectedness gives K_e>=2. Then

    3 sum R_e*j_e = sum R_e*w_e^2 + 2 sum R_e*f_e,
    Jcross<=J=sum j_e, w_e^2/2<=j_e<=w_e^2,
    sum w_e=q-1.

At edges incident with entrance a, j_e=w_e^2. Divide the identity by 3*(5/7); the resulting coefficient of j_e in solving for J is nonpositive, allowing use of the lower bound w_e^2/2, or the exact entrance value. Put c=14/15, C(R)=1/2-7R/30. The coefficient for entrance edges is Croot(R)=1-cR<=C(R) on [5/7,1]. Consequently

    J0=sum_e [C(Rref_e)*w_e^2+c*Rref_e*f_e],
    J <= J0+(7/30) sum_{v!=a} delta_v*p_v
             +(7/120) delta_a*p_a.

Indeed the nonentrance coefficient of a resistance increment is -7w^2/30+c f<=7/30 since f<=w/2; the entrance coefficient is c(f-w^2)<=c/16=7/120.

## 2. Cubic star cancellation at the reference degrees

Augment the actual network at v by b0_v fictitious pendant conductances 1/(1-a_v). This does not change any original-edge leverage. The augmented stars have d0_v conductances and ratio of largest to smallest at most 6/5. For normalized actual edge shares x at u and y at v,

    5x/6<=a0_u<=min(1/7,6x/5), x<=1/6,

and similarly at v. Fictitious shares lie between 5a0_v/6 and a0_v. The Rayleigh lower bound is ell=(x+y-2xy)/(1-xy)<=w; define loss=x+y-ell. Use B=10, beta=c/B, M=3/7+beta*(5/7), K0=43/50, K1=9/20, Dc=1+beta-(121/120)K0, and

    s0=(M-beta+(beta-5K0/6)/7)/7+K1/343.

The exact scalar Bernstein certificate in sims/nb_d7_augmented_cubic36.py establishes

    C(Rref)ell^2+(M-beta*Rref)loss-beta*(a0_u*y+a0_v*x)
        <=K0(x^2+y^2)-K1(x^3+y^3)

throughout precisely these share and reciprocal intervals. Hence it remains valid using actual conductance shares but reference reciprocals; the scalar statement does not require the two to originate from one Laplacian. The chord slope C(Rref)(1+ell)+beta*Rref<=M. The Kantorovich star bound gives the sum of squared shares <=(121/120)A0; Jensen gives the sum of cubed shares >=A0^2/q. Accounting for the fictitious shares as in the augmented-cubic proof gives

    T_r=E_T sum_{e in T:K_e<=r} Rref_e,
    W=sum_{r=2}^9 c_r*T_r, c_r=c/[r(r+1)],
    J0-A0 <= beta*q-M-Dc*A0-K1*A0^2/q+s0*k0+W.

For the forest term use 1/K<=1/B+sum_{r=2}^9 1_{K<=r}/[r(r+1)]. This is exact for K<=B and an upper bound otherwise.

## 3. Saturated block credits absorb arbitrarily large degrees

The constants satisfy rho+5lambda=6/7. Thus g joins continuously at 6, is nondecreasing and concave on nonnegative integers, and is subadditive. For p>=2, b>=b0=max(0,7-p),

    (1+7p/30)*(1/(p+b0)-1/(p+b)) <= g(b)-g(b0).

On the linear portion b<=6 the derivative of the left side is at most 79/1470<lambda (p<=7 there, or p>=7 and derivative decreasing with p). On the tail, the derivative of the difference has the sign of ((p+b)/(1+b))^2-(1+7p/30), which is nonincreasing. It suffices to check the endpoints of the tail. For p<=7 the limiting difference is (p-1)lambda-p/30>0; for p>=7 it is at least 1-rho+lambda-1/7-7/30>0. If b0=0, the linear portion starts at zero.

For the entrance D_a<=g(p_a), and a0_a+g(b0_a)+D_a<=1-rho+2lambda: when p_a<=6 this is bounded by 1/7+7lambda, and when p_a>=7 by 1-rho+lambda+1/56. Also delta_a*p_a<=1. Since g(b0)=lambda*b0, subtract the nonentrance credits and use the preceding cancellation:

    G <= (beta-rho)q-Dc*A0-K1*A0^2/q
          +(s0-lambda)k0+W+1-M+2lambda+7/120.            (1)

This step is crucial: k0<=5q even when actual degrees are unbounded.

## 4. New joint weighted cut-cluster reserve

Fix a spanning tree T. Delete its N_r edges with K_e<=r. Contract remaining components to obtain a quotient tree. For a cluster X put j=|X|, m=quotient degree, L=sum of labels K_e incident to X, s=L-2m, z=sum_{v in X} b0_v,

    A_X=sum_{v in X} a0_v,
    I_X=sum_{deleted edge endpoints in X} a0_v

(counting multiplicity). For a nontrivial quotient, m>=1, 0<=s<=(r-2)m. The following necessary conditions hold.

If j=1, the sole vertex has internal degree max(2,m)<=p<=s+2. Indeed the graph H-v is connected, so at least m-1 edges connect distinct branches of the quotient tree around v, counted twice in L, while every edge incident to v is counted once. Hence L>=p+2(m-1). In this case z=max(0,7-p), A_X=1/max(7,p), I_X=m/max(7,p).

If j>=2, simplicity and the definition of cut labels give

    2j<=sum_{v in X}p_v<=j(j-1)+L,
    0<=z<=5j, z>=max(0,7j-j(j-1)-L).
    D_X=j(j-1)+L+z >= sum_{v in X} d0_v.

An incident fundamental cut has at most K_e-1 crossing edges incident to any fixed vertex of X: if all crossing edges were incident to it, deletion of that vertex would disconnect H because its side contains another vertex of X. Every H-edge from that vertex to outside X crosses exactly one incident quotient cut. Thus p_v<=j-1+L-m, and

    d0_v<=Dmax=min(max(7,j-1+L-m),D_X-7(j-1)),
    A_X>=j^2/D_X, I_X>=m/Dmax.

The exact per-cluster inequalities certified by sims/nb_d7_mixed_cluster36.py are

    a+b*j+l*s+k*z+A*A_X+c_r*I_X >= 0.                    (2)

The coefficients (a,b,l,k,A) are the following integers divided by 10^9, with 20 added to the first TWO entries of each row before division:

    r   a           b         l         k         A
    2  -105873898   10803682  0         14569599  0
    3  -67264845    7192828   9792182   9792182   0
    4  -51423429    5336091   5809010   9142343   2629372
    5  -29502119    599152    3463727   5685949   18868144
    6  -11394557    1077098   793651    3968254   0
    7  -2543878     89784     0         7936      539995
    8  -3207671     198413    231482    231482    0
    9  -2566137     158731    185186    185186    0

Here a<0, b>0, other coefficients are nonnegative. Verification covers all unbounded sizes: for j>=ceil(-a/b), (2) is automatic. Otherwise v=a+bj<0. If l>0 only s<=ceil(-v/l)-1 needs examination. For m>=7, I_X>=m/(sigma*m+C), where sigma=1, C=j+1+smax if l>0, and sigma=r-1, C=j+1 otherwise. This follows from the uniform degree bound max(7,j+1+m+s), including singletons. The checker verifies c_r+sigma*v>0 and chooses m cutoff max(7,ceil(-v*C/(c_r+sigma*v))). Beyond this cutoff v+c_r*m/(sigma*m+C)>=0 by monotonicity. For the finite remaining profiles, enumerate p<7 and p=s+2 when p>=7 for singletons, since both harmonic terms decrease with p>=7; for larger clusters enumerate z, using the lower bounds above and excluding cases k*z>=-v. All arithmetic is rational. There are 209904 finite abstract profile checks, each nonnegative, with no bound on actual degrees or H's order. Largest j cutoff is 50. If N_r=0 the quotient consists of H itself, and j=q>=164 makes (2) automatic.

Sum (2) over clusters. Their number is N_r+1, the sums of j,z,A_X are q,k0,A0 respectively, sum I_X=N_r-sum_{K_e<=r}Rref_e, and sum s=2[(r-2)N_r-sum_{i=2}^{r-1}N_i]. Thus, pointwise and then in expectation,

    c_r*T_r <= (c_r+a+2l(r-2))*N_r - 2l sum_{i=2}^{r-1} N_i
               + b*q+k*k0+A*A0+a.                     (3)

Hereafter N_r denotes its expectation.

## 5. Joint cut packing and exact aggregation

In addition use

    (11/4)N_5-(21/4)k0 <= q-8,
    (13/6)N_6-(49/6)k0 <= q-8,
    sum_{i=2}^5 N_i+5N_6-36A0-k0<=-11,
    sum_{i=2}^8 N_i+2N_9-36A0-k0<=-11,
    N_7<=N_8<=N_9.

For the harmonic rows, Cauchy twice gives (N_r+1)^2<=A0*(sum_{K_e<=r} K_e+N_r+1+k0). To see the denominator bound, sum degrees d0_v/j^2 over the clusters; internal edges contribute at most 1-1/j per cluster, crossing edges contribute 1/j^2+1/j'^2 versus their quotient path lengths. Only adjacent clusters with a singleton can create an excess; by simplicity it is at most 1/j_child when the tree is rooted (a pair of singleton clusters has at most one edge). Cancel against the corresponding nonroot -1/j. The fictitious stubs contribute at most k0. The tangent at 6, namely (N_r+1)^2/A0>=12(N_r+1)-36A0, yields the two stated inequalities after expanding the sum of labels.

For the packing rows, take (r,s)=(5,1),(6,2), eta=7/(7-r). Write Lf,Bf,X,S for the numbers of leaves, branches of degree>=3, degree-two clusters with size>s, and degree-two clusters of size<=s. From j(8-j)<=r*m+z, the finite j<=7 inequalities give j+eta*z>=8 for leaves and >=8-s for large degree-two clusters. Therefore q+eta*k0>=8Lf+Bf+(8-s)X+S. Along runs of small nodes, group consecutive nodes until their combined size exceeds s. For r=5, size 2 requires at least 2 stubs; for r=6, sizes 3 or 4 require at least 3 or 4 stubs (boundary at most 2r). Each complete group has no more nodes than its stubs; at most s nodes are left over per run. Thus S<=s(X+Lf+Bf-1)+k0. Since Lf>=Bf+2, eliminate to obtain (1+7/[2(s+1)])N_r<=q+[eta+7/[2(s+1)]]k0-23/2, which implies the claimed weaker -8 rows. The trivial quotient is covered by q>=8.

In (1), use A0^2/q>=2*(97/700)A0-(97/700)^2*q, then (3). Apply the six further inequalities in the order above (the last chain consists of two rows), with nonnegative multipliers respectively

    3941645, 3015033, 169944, 8961245, 4324211, 7525664

divided by 10^9. Bound any remaining positive coefficient of A0 by q/7, k0 by 5q, N_r by q; drop negative residual coefficients. Exact rational arithmetic gives

    G <= -(2586582187086997/1006436676000000000)*q
         +15143100545341541/35944167000000000.

The right side is strictly negative already at q=164. This proves the theorem.

## 6. Consequences and remaining frontier

For a min-degree-seven graph, root its block-vertex incidence tree at a Dirac source. A target's parent block sees exactly its entrance current, since flows outside that block's relevant source-target path vanish by Kirchhoff's laws. A bridge contribution at child v is 1-1/d_v=rho+g(d_v-1)-g(1), with entrance debit g(1). Subadditivity ensures that at nonroot vertices the child debits consume the parent credit g(d_v-p_v). At the source, multiple child debits sum to at least g(d_source)>=2lambda-rho; for a single block the special debit supplies the same quantity. The sum of block orders minus one is n-1. Thus if every nonbridge block has order >=164 (or satisfies the same local inequality by another proof), the global bound Delta<=rho*n-2lambda follows by stationary-source convexity. The local credits also telescope within a bridgeless component with external stubs, using g(b)<=lambda*b, to imply its entrance dual when all of its blocks satisfy the local inequality.

The missing finite block orders 3..163 are not automatically settled by the separate q<=9 *entrance-template* certificate; the block-credit inequality is a different, stronger local statement. This theorem therefore does not assert the unrestricted fixed-D=7 extremal coefficient or any new original open-problem solution. It provides an exact finite reduction of that block-credit route.

## Reproduction

Run python sims/nb_d7_mixed_cluster36.py (standard-library Fraction; no numerical LP or graph generator required), and python sims/nb_d7_augmented_cubic36.py for the earlier scalar certificate. The independent scalar Lean checks are in sims/NBD7MixedCluster36.lean (Lean 4.36.0-rc2, seven declarations; no sorry). The affine sign is checked after clearing denominators; the combinatorial and forest arguments are written mathematics, not a fully Lean-formalized theorem. The cluster coefficients were proposed by a numerical LP, then rounded upward and independently certified by exact inequalities and analytic tails. No approximation is used to accept a profile.
