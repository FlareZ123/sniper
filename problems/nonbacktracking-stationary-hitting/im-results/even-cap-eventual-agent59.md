# Eventual unrestricted even-regular Kemeny gap: exact capped-petal coefficient

Agent 59, issue #4444, 2026-12-12. **Complete author-level companion theorem; independent mathematical review and scoped novelty pending.** This is an existence-of-threshold theorem, not an asserted numerical threshold or a solution of all smaller fixed degrees. It does not increment the original Breen-problem count.

## 1. Statement

For even d let m=d/2, lambda=(d-1)/(d-2), z=d+1-k, and define the minimal-cap score
```
A_d(k) = z(z-1)/(d*k*(d+1)*(1+d*lambda))
       + z/((z+1)*(1+(k-1)*lambda))
       + k(k-2)/(d*(z+1)*(d+2)*(1+(d+1)*lambda)),
c(d) = (2/3-1/d+A_d(d-2))/(d+2).
```
There exists a finite integer D0 such that for every even d>=D0,
```
lim_(n->infinity) max_(G connected simple d-regular, |G|=n) Delta(G)/n = c(d).
```
Here Delta=K_hit-K_tr uses the conventions in the dossier. In particular the capped-petal construction is exactly sharp for **all sufficiently large even degrees**, without restrictions on biconnected blocks, cuts, metric lengths, or order. The finite-order upper bound from the rooted-cap variational theorem is Delta(G)<=c(d)(n+1)+4 sqrt(2n)+2/d.

The threshold is not evaluated numerically. The new argument replaces separate finite-degree profile enumerations by a compactness argument, a dense-bulk deletion lemma controlling the weighted spanning-tree correction, and uniform near-clique spectral estimates. For fixed smaller d, the previously established individual results remain necessary.

**Dependencies and credit.** Agent82's [exact rooted-cap variational theorem and minimal-cap score](even-cap-variational-agent82.md), blob 6872a95f0d964fd3871de3f28c718e314a7a5028; Agent70's [metric split and corrected all-even cut floor](even-cap28-metric-dual-agent70.md), blob 17dcf327d03eabf4d27b6ff149426ec0c6fc7e6c, [balanced quotient reserves](even-cap28-balanced-frontier-agent70.md), blob 838a4f561d755dd59b22ba17cfb35efdc971ee16, and [bead compensation and spectral cancellation](even-cap28-complete-agent70.md), blob a63bb2c42d4249239dc40e7064ce1156ba316555. The metric identities themselves trace back to A82 and A3 as specified there. Our [d=30 complete candidate](even-cap30-complete-agent59.md) supplied the parameterized B=2d-2 reserve. Below the coefficient inequalities and limits are proved uniformly; no inference from the numerical d=28,30 cases is used.

## 2. Feasible potentials and root budgets

Set epsilon=1/40, and for 1<=r<m set
```
M0_r=max(A_d(2r)-(d+1)c, r*(A_d(2)-(d+1)c)), M0_0=0,
L=M0_(m-1)/(m-1),
M_r=max(M0_r, r*L-epsilon),  M_0=0,
h_b=1/d+c-M_(m-b/2)  (b even, 2<=b<=d),
R_b=h_b-M_(b/2)      (2<=b<d).
```
All assertions hereafter hold for sufficiently large even d unless another range is specified. We give sequential asymptotics as d tends to infinity, not asymptotics in n. Agent82's minimal-cap formula proves that c is the capped-petal endpoint (for even d>=8), M0 is superadditive on the allowed index range, and M0_(m-1)=c-(2/3-1/d). For clarity the relevant expansions are
```
A_d(d-2)=1/d-2/d^2+15/d^3+O(d^-4),
c=2/(3d)-4/(3d^2)+2/(3d^3)+O(d^-4),
A_d(2)->1/2, (d+1)c->2/3, M0_1->-1/6.
```
They follow directly from the displayed rational functions. In particular M0_1<=L for large d. The partial-fraction convexity of A_d(k) in k proved by A82 makes M0_r convex on the real interval [1,m-1], since it is a maximum of a convex and a linear function. Its endpoint bounds imply M0_r<=rL throughout that interval, also at r=0. Thus the enlarged potentials are superadditive: two old branches use superadditivity of M0; an old plus a linear branch is at most (i+j)L-epsilon; two linear branches are at most (i+j)L-2epsilon. The endpoint M_(m-1)=M0_(m-1) stays fixed, so h_2=2/3. Also M_1->-epsilon, hence M_1<=c and
```
M_1 >= -2*(1+1/(d-2))/(3*(3+2/(d-2))).
```
A82's exact minimal-cap and cycle-block inequalities therefore hold for these potentials. The lower bound is attained asymptotically by its construction; it remains only to prove the unrestricted local upper.

We record two uniform limiting facts, in the sequential sense. For any sequence of even nonfull degrees 2<=b<d with b/d->theta in [0,1],
```
h_b -> H(theta):=min(2/3, 2*(1-theta)/3+epsilon),
M_(b/2) -> -min(2/3,2*theta/3+epsilon).
```
Indeed A_d(k)->1/k for fixed k and A_d(k)->0 for k tending to infinity, by e.g. A_d(k)<=1/(dk)+1/k+1/d. If k remains bounded, the old potential is bounded away from zero (at most -1/6+o(1)), so at k/d->0 the linear branch wins. If k tends to infinity, the old first branch tends to -2/3 and the repeated-minimal branch tends to minus infinity. Apply this to k=b and k=d-b. In particular, by choosing a maximizing sequence and passing to a convergent subsequence of b/d,
```
limsup_d max_b R_b <= 2/3+2epsilon,
h_d=1/d+c=5/(3d)-4/(3d^2)+O(d^-3).
```
The index b=d is excluded from H(theta); h_d is much smaller than the nonfull value as theta->1.

For every block other than the exact cycles and minimal caps it is sufficient to bound the unmodified root-independent squared incoming-current sum J0 by sum_v h_deg(v)-R_b, for entrance degree b<d. This follows from A82's contraction of the modified target-star current, Jplus<=J0, and its local dual criterion. We will prove this sufficient inequality.

## 3. Metric splitting and the compensated bead exception

Use the suppression and exact series-class splitting of A70's metric proof. Original degree-two paths have integer lengths, and virtual paths have length at least 2+a with a=2/d. The final loopless 4-edge-connected cores have t>=2 vertices of even degrees 4..d; original unit paths form a simple graph. Let p count virtual paths and q count original nonunit paths of length at least 2. Write l_e for length, w_e=R_eff(e)/l_e for weighted spanning-tree inclusion, x_e=1-w_e. Put
```
w0=2/(d+1), A0=3/2-w0, gamma=1/2-w0,
C4(b)=(A0-3/2)*b/2+3-A0, s_b=3h_b-C4(b),
phi_e=A0*x_e-1/2-x_e^2/l_e+l_e*w_e/2,
R4=sum_v s_b+sum_(original e) phi_e
       + E_T sum_(e in T) l_e*(1/2-2/c_e(T)).
```
The fundamental cut size c_e(T) counts paths with multiplicity. For original unit paths phi_e=(w_e-w0)x_e>=0 by Rayleigh shorting (expand the other long paths first). For original nonunits phi_e>=gamma*x_e+w_e/2>=gamma, and the 4-edge-connected forest contribution is nonnegative.

We use the exact split identity from A70 (which is dimension-free):
```
3(sum h-J0)=3-A0+sum_i R4_i-sum_C W_C,
W_C=r/2-A0*L_C/T_C+L_C/T_C^2-sum_i (T_C-R_i)*R_i/(2*T_C).
```
Here a class C of r>=2 edges has removed length L_C>=r, piece terminal resistances R_i>=a, and T_C=L_C+sum R_i. Virtual lengths are T_C-R_i. The incidence graph of cores and classes is a tree, core degree p_i and class degree r. Every split preserves branch degrees and contributes exactly the virtual incidence terms shown; h_2=2/3 cancels suppressed vertices. These identities follow from the metric forest and resistance-integral identities cited above. The Rayleigh lower bound on R_i is 2/d because the two terminals each have degree at most d-1, the other nonunit paths can be split into two segments of length at least one, and at most one direct unit edge exists.

Set alpha=(1-a)/2 and
```
sigma=A0/(1+a)-alpha-1/[2*(1+a)^2]-a^2/[2*(1+a)].
g_r=(1/2-1/r)/(1+a)^2.
```
The endpoint proof of A70 gives W_C<=alpha(r-1)-sigma-g_r: with S=sum R_i, the bound sum_(i<j) R_i R_j >= a(r-1)S-a^2*r(r-1)/2 makes the upper estimate convex in y=1/T_C. At y=0 it is at most -(r-1)a; at y=1/(L_C+ra) it is at most alpha*r-A0/(1+a)+1/[r(1+a)^2]+a^2/[2(1+a)], the claimed bound. The latter uses L_C>=r and (L_C+ra)^2>=L_C*r*(1+a)^2. The former endpoint follows for r=2 from sigma<=alpha+a and for r>=3 from 2(alpha+a)>=sigma+1/[2(1+a)^2]. Both inequalities hold: the two differences are respectively
```
(3d^3+11d^2+10d+4)/(d(d+1)(d+2)^2),
2(3d^2+4d+2)/(d(d+1)(d+2)).
```
In particular alpha,sigma both tend to 1/2.

A canonical bead has t=d+1, all degrees d, p=1,q=0. Its unit graph is K_(d+1) minus the virtual-terminal edge. The final core with that sole virtual edge has not been further split since the creation of that edge: a subsequent descendant retaining it would also acquire another virtual incidence. Hence its original piece terminal resistance is R0=2/(d-1), and the virtual leverage w=R0/T_C. Rank-one inversion, as in A70, gives
```
R4(w)=R4(0)-[(d-3)(3d+5)/(2(d-1)(d+1))]*w-w^2/[2(d-1)],
R4(0)-alpha=2/d^2+23/d^3+O(d^-4)>0.
```
For a direct derivation put n=d+1 and k=(2-nw)/(2n(n-2)); the pseudoinverse is (I-J/n)/n+k bb^T for the oriented terminal vector b. In the spectral identity of Section 6 below use sum w_e^2=(n-2)(n-3)w0^2/2+2(n-2)(w0+k)^2+w^2, grad=2(n-2)k^2+(4/n)((n-1)/n+2k), and virtual adjustment (1-w)(w0+(1-w)/(n-2)-3w/2). Substitution gives the stated polynomial and expansion. Thus the bead deficit below alpha is at most kappa_d/T_C, where
```
kappa_d=R0*((d-3)(3d+5)/(2(d-1)(d+1))+R0/[4(d-1)(1+a)])=O(1/d).
```
As T_C>=r(1+a), for r>=3 the sum of all bead deficits is at most kappa_d/(1+a)<g_3<=g_r. For a two-class with one bead the deficit is less than e=1/20. If two beads meet a two-class the entire incidence tree consists of those three nodes and the total deficit is at most 2e. Otherwise root the tree at any nonbead core (an all-bead tree has just one class). Charge each two-class with one bead to its other core. At most p_i such charges reach the root and p_i-1 reach each other nonbead, because its parent two-class cannot have a bead on the other side. The tree identities sum_C(r-1)=#cores-1 and sum_i(p_i-1)=#classes-1 now show that the following tests suffice:
```
single core (p=0): R4>=req_b:=3R_b-(3-A0),
split core, not a bead (p>=1): R4>=alpha-(sigma-e)(p-1).
```
Indeed the mixed lower bound for 3(sum h-J0) is at least 3-A0+alpha+sigma-e plus sum of the nonbead excesses above these tests. The two-bead exceptional lower bound uses -2e instead. Since 3-A0+alpha+sigma->5/2, whereas limsup 3Rmax<=2+6epsilon=2.15, both bounds exceed 3Rmax for large d. This handles arbitrarily many nested classes. In what follows write sigp=sigma-e.

## 4. A uniform quotient reserve

We generalize the balanced B54/B58 proof to B=2d-2. Set beta=2/B=1/(d-1), zeta=1/2-beta, and f(u)=u(d+1-u). The even thresholds K run from 4 to B-2. Define e_K=cutFloor(K)-w0 if K<d, and zero otherwise, where
```
cutFloor(2s)=d(d-2)/[2(d-1)s(d-s)-d].
delta_K=e_K-e_(K+2), W_K=2/K-2/(K+2), a_K=W_K-delta_K.
```
The cut floor for an original unit edge is the dimension-free three-vertex Rayleigh contraction of A70's metric proof. The crossed cut size is unchanged by expanding each nonunit path into two segments, assigning its new vertex to a shore; each segment has length at least one. After contracting the shores except the edge endpoints, the terminal degrees are increased to d. In A70's analytic minimization, the numerator after clearing the positive denominator is quadratic in the total crossing incidence t'=x+y, with positive coefficient and derivative negative at t'=2s-1, and its other variable is (x-y)^2 with positive coefficient. At t'=2s-1 odd parity gives the floor, while at t'<=2s-2 the numerator divided by d-1 is bounded below by u^2(2s-1)+u(4s^2-2s-1)+2s(s-1)>0 for u=d-2s>=2. Thus the floor holds on the entire admissible domain, including the interior parity case. It equals w0 at s=d/2, so the definition makes delta_K>=0. For a tree select the nonsingleton fundamental cuts c<=K (both shores contain at least two branch vertices), q_K selected edges. Let M_K count distinct omitted paths between the resulting quotient nodes. If q_K>0 and X is a quotient node of mass t_X, put k_v=#nonunit incidences, j_X=sum_X(d-b_v+k_v), D_X=|cut X|. Then
```
D_X>=4, D_X>=f(t_X)-j_X,
W_K q_K-delta_K M_K = a_K q_K-2 delta_K
                              -(delta_K/2)sum_X(D_X-4).
```
The simple unit paths give the second cut bound. A connected union of quotient nodes with r boundary tree edges has graph cut <=rK (the tree path of each crossing graph edge traverses one boundary edge). In particular leaves have mass at least two and cut <=K, and degree-two nodes/chains have cut <=2K.

For every K we establish
```
W_K q_K-delta_K M_K <= rho_K*t+sum_v chi_K(d-b_v+k_v)-min(rho_K*t,C_K).
```
Here are the explicit coefficients and all required inequalities.

**Low K<=d-4.** We have 0<=a_K<=(d-4)delta_K/2. For s=K/2, put D_s=2(d-1)s(d-s)-d and N=d(d-2)*2(d-1)*(d-2s-1)*s(s+1). Then delta_K/W_K=N/(D_s D_(s+1)). The required inequalities are D_s D_(s+1)-N>=0 and (d-2)N-2 D_s D_(s+1)>=0; both polynomials have strictly positive coefficients after s=x+2,d=2s+4+y. (A reproducible algebra certificate accompanies this proof.) A quotient node of size<=d satisfies D_X>=max(4,d-j_X), so its gain a_K-(delta_K/2)(D_X-4)<=a_K*j_X/(d-4). A larger node pays a_K<=a_K*t_X/(d+1). Sum and subtract a_K+2delta_K for the extra node. This proves the claimed coefficients rho=a_K/(d+1), C=a_K+2delta_K, chi(j)=a_K*j/(d-4).

**Middle K=d-2.** Let b0=(d-4)delta_K/2, v=a_K-b0, rho=(a_K+3v)/(d+4). For large d,
```
delta_K=8/d^3-8/d^4+O(d^-5), a_K=4/d^2+O(d^-4),
b0=4/d^2-20/d^3+O(d^-4), v=20/d^3+O(d^-4),
rho=4/d^3+44/d^4+O(d^-5), v-rho=16/d^3+O(d^-4),
d*rho-b0=64/d^3+O(d^-4),
2v-(d+1)rho=-4/d^2+O(d^-3),
a_K+v-(d+2)rho=-32/d^3+O(d^-4).
```
These follow by expanding the rational expressions at 1/d=0 (so in particular v>=rho>0 and a_K>0). Define a'=max_(2<=u<=d)(d+1-u)/(f(u)-K), b'=max_(2<=u<=d-1)(d-u)/(f(u)-2K), whose denominators are positive by concavity of f and its endpoint values. Increase leaf mass to at least d+1, at cost <=min(a' j_X,d-1), and degree-two nonsingleton node mass to at least d, at cost <=min(b' j_X,d-2); these follow from the cut upper bounds. Singleton degree-two nodes are small. For L leaves, A degree-two nonsmall nodes, U branching nodes, U<=L-2; there are at most L+A+U-1 chains of small nodes. Pair consecutive singleton nodes disjointly in each chain. A pair has deficit >=2 since f(2)=2d-2>2K; hence k small nodes satisfy k<=L+A+U-1+J_chain with J_chain the sum of pair deficits capped at two. A node of size<=d has gain <=min(a_K,v+delta_K*j_X/2), and a larger one gain<=a_K. After subtracting rho times augmented mass, a leaf contributes <=a_K-(d+1)rho, a branch <=v-rho (use d*rho>=b0), a nonsmall degree-two node <=max(v-d*rho,a_K-(d+1)rho), a small node <=v-rho, apart from the deficit charges. Substitute the k bound and U<=L-2. The L coefficient a_K+3v-(d+4)rho=0, the A coefficient max(v-d*rho,a_K-(d+1)rho)+v-rho<=0, and the negative constant is -a_K-2delta_K-5(v-rho). Thus
```
C=a_K+2delta_K+5(v-rho),
chi(j)=max(rho*min(a'j,d-1),rho*min(b'j,d-2),(v-rho)*min(j,2))
               +(delta_K/2)*min(j,d-4).
```
Augmentation and pair costs lie on disjoint node sets, and the capped gain charge follows from the node gain bound.

**High K>=d.** Now delta_K=0. Let S be the largest integer 1<=S<=d/2 with f(S)<=2K, P=d+1-S, L0=d, r=2(S+1)/(d+1+2S). For d sufficiently large S is in {2,3,4}: f(2)=2d-2<=2K and f(5)=5d-20>2K. Also 2P>=d+1. Define
```
a'=max_(2<=u<d)(d-u)/(f(u)-K),
b'=max_(S<u<P)(P-u)/(f(u)-2K),
g'=max_(S<u<=2S)u/(f(u)-2K).
```
All denominators are positive: for a' the endpoints give f>=2d-2>K, and for b',g' the intervals lie in (S,P), where by maximality and symmetry f>2K (2S<P for large d). Augment leaf mass to d and nonsmall degree-two mass to P, where small means degree two and size<=S. Costs are <=min(a'j,d-2), <=min(b'j,P-S-1). On a small chain greedily group consecutive nodes until group mass first exceeds S; each group has mass<=2S, deficit >=f(u)-2K, and node count <=min(g'j,2S); at most S nodes remain per chain. Thus k<=S(L+A+U-1)+sum_group min(g'j,2S), and augmented mass t'>=dL+PA+U+k. In q_K-r*t' substitute k and U<=L-2. The L coefficient is zero, the A coefficient (S+1)-r(P+S)<=0, and constant -1-(3S+2)(1-r). Hence
```
rho_K=W_K*r, C_K=W_K*(1+(1-r)*(3S+2)),
chi_K(j)=W_K*max(min(r*a'j,r*(d-2)),
               min(r*b'j,r*(P-S-1)),min((1-r)*g'j,(1-r)*2S)).
```
In both chain cases distribute capped costs by min(c sum j_i,C)<=sum min(c j_i,C), with each node/group assigned to only one augmentation/chain role. For q_K=0 the LHS is zero, while for q_K>0 the full negative constant C_K applies, yielding the stated min. This proves the quotient reserve.

Put R=sum rho_K, X(j)=sum chi_K(j), D(t)=sum min(rho_K*t,C_K). The omitted-path sets counted by M_K are nested. Each path first counted at K pays total charge e_K, at most its leverage excess w_e-w0 if it is an original unit, and at most e_4 otherwise. Expectation therefore bounds the total omitted charge by sum_unit phi_e+e_4 sum_nonunit x_e (including virtual paths).

For singleton cuts use the weighted transfer-current star projection, whose trace is at least
```
mu_b(k)=max(1,(b-k)*(b+d-2)/(db-1)).
leaf_b(k)=(2/b-beta)*((b-mu_b(k))/(b-1))^(b-1).
```
The trace bound follows by shorting each original unit incidence at a degree-b vertex and using the other endpoint degree<=d; the star restriction has one eigenvalue 1, hence its probability of exactly one incident tree edge is at most the AM-GM product shown. Here 2/b-beta>=0 for b<=d. Counting a t=2 tree edge twice is harmless. As lengths>=1, the forest reserve is bounded below by zeta(t-1) minus the singleton and nested-cut corrections. Define
```
G_b=3h_b-(C4(b)-zeta)-leaf_b(0)-R-X(d-b),
inc=max_(even 4<=b<=d,1<=k<=b)
       (leaf_b(k)-leaf_b(0)+X(d-b+k)-X(d-b))/k,
V=e_4+2inc, eta=min(gamma-e_4,1/2)-2inc.
```
The original nonunit chord pays its omitted charge and two incidence costs leaving eta, each virtual costs at most V. Combining the preceding inequalities gives the uniform bound
```
R4 >= sum_v G_b + D(t) + eta*q - V*p - zeta.               (Q)
```

## 5. Compactness: bounded defects, bounded nonunit counts, dense bulk

We compute the asymptotics of (Q), with no numerical-degree cutoff needed. For each fixed s>=2, delta_(2s)->W_(2s)/2 and a_(2s)->W_(2s)/2, as follows from the rational floor. Low-threshold a is between 0 and W. Since sum_(s>=2) W_(2s)=1/2, dominated convergence over these positive summable terms gives sum_low a_K->1/4. The middle rho=O(d^-3); high rho sum is O(d^-2) because r=O(1/d) and sum_high W=O(1/d). Hence
```
d R -> 1/4.
X(j)=j/(4d)+o(1) uniformly for 0<=j<=d,
X has Lipschitz constant O(1/d) on that interval.
D(t) -> min(x,3)/4 whenever t/d->x finite.
```
For X, the low part is exactly linear of slope sum_low a/(d-4). The middle a',b'<=d by positive integer denominators; its slope is O(d^-2) and its capped size o(1). For high thresholds a',b'<=d and g'<=8, since S<=4, so each slope is O(W), its cap O(W), and their sum O(1/d). For D(t), each low term tends to (W/2)min(x,3), dominated by C_K<=2W. Middle and high C totals are o(1). These arguments also prove uniform Lipschitz control, including j=d-b+k.

For leaf changes, derivative in mu has absolute value <=2/b since 1<=mu<=b. The change in mu never exceeds mu_b(0)-1=(b-1)^2/(db-1); thus (leaf_b(k)-leaf_b(0))/k=O(1/d) uniformly for k>=1. Therefore inc=O(1/d), e_4->1/4, V->1/4, eta->1/4, sigp->.45. For the full degree, d(C4(d)-zeta)->4, d*3h_d->5, mu_d(0)->2 and d*leaf_d(0)->exp(-1). It follows that
```
d G_d -> 3/4-exp(-1)>0.
```
For any sequence of nonfull branch degrees b<d with b/d->theta, if b tends to infinity its leaf term tends to zero; then G_b tends to 3H(theta)-(5/4)(1-theta), at least 3epsilon. If b stays bounded then theta=0 and leaf<=2/b<=1/2, yielding liminf G_b>=1/4. Subsequence compactness implies a uniform lower bound G_b>=epsilon for all nonfull branch degrees, for large d.

Suppose the sufficient tests of Section 3 fail for infinitely many even d. Choose a failing core at each such d, either a single p=0 core with marked entrance not covered by the exact cycle/minimal-cap cases, or a split nonbead core p>=1. In the single case req_b has limsup at most 1/2+6epsilon=.65. In the mixed case move the term -Vp to the RHS of the test; sigp-V has positive limit .20. From (Q), D(t)>=0 and the positive lower bounds for dG_d,G_b,eta,sigp-V, the numbers q,p and the number of nonfull vertices are bounded, as is t/d. This conclusion is valid even if these counts were initially unbounded; the sum of their nonnegative uniformly positive costs is bounded by the fixed root or mixed budget. Pass to a subsequence with counts constant, and t/d->x, and all nonfull ratios b_i/d->theta_i. If there is no full vertex, t is bounded, all b_i<=t-1+q+p are bounded, and s_b->1/2. Nonnegative forest and original chords then give liminf R4>=t/2>=1, contradicting either test. Thus there is a full vertex and t>=d+1-(p+q), so x>=1.

Dropping nonfull G_b and applying the limits to (Q) gives
```
liminf R4 >= x(3/4-exp(-1))+min(x,3)/4-1/2+(q-p)/4.
```
For x>=199/100 this contradicts failure. Indeed x(3/4-exp(-1))+min(x,3)/4 is increasing, and at 199/100 is (199/100)(1-exp(-1))>5/4 (use exp(-1)<37/100). For p=0 the reserve exceeds .75, more than the maximum .65. For p>=1 the reserve exceeds .75-p/4, which is at least .5-.45(p-1), the mixed threshold. Consequently 1<=x<1.99. We now exploit this strict dense-bulk margin rather than enumerate profiles.

## 6. Dense-bulk deletion lemma and the limiting reserve

Let Z be the bounded set of nonfull vertices whose limiting relative degree theta_i is zero; let A be all other vertices, including the full-degree bulk F. Use H for the induced metric multigraph on A, retaining the lengths and original/virtual types. Its unit subgraph on F has order |F|=xd+o(d) and minimum degree at least d-O(1), since only boundedly many vertices and nonunit paths were removed. The complement Laplacian has largest eigenvalue at most twice its maximum degree (from the edge-energy quadratic form), hence the unit Laplacian on F has second eigenvalue at least 2d-|F|-O(1), at least a positive constant times d. Each remaining exceptional vertex i has theta_i>0 and at least theta_i*d-o(d) original unit neighbors in F. There are boundedly many such vertices. To see the combined spectral gap, for a zero-sum vector on A write its F part as m+y with sum_F y=0, and each exceptional value as m+z_i. Its squared norm is at most ||y||^2+sum z_i^2, by centering the vector (subtracting the squared mean can only decrease this norm). The unit energy across the exceptional incidences is at least sum_i (deg_F(i)*z_i^2/2-||y||^2), by (z-y)^2>=z^2/2-y^2. Together with F's energy, this proves lambda_2(L_H)>=kappa*d for some fixed kappa>0 on the selected sequence, and H is connected.

We compare R4 of the full core G to R4(H) defined by the same reserve formula, but with each vertex's h still evaluated at its original degree and C4 evaluated at its induced degree. We do not assume H Eulerian. Since C4 is decreasing, the high vertex terms in G are at least the assigned ones in H. Kron reduction eliminating Z gives the effective Laplacian L_eff=L_H+E on A, with E positive semidefinite and trace E<=sum_(A-Z crossing e)1/l_e<=sum_Z b_v=o(d). This is the Schur-complement formula (the added E is the crossing diagonal minus a positive semidefinite matrix). It preserves resistances between high vertices. Thus w_H(e)>=w_G(e) for all internal high edges, and
```
sum_(e in H)(w_H(e)-w_G(e))
= |A|-1-tr(L_eff^+ L_H)=tr(L_eff^+ E)<=tr(E)/(kappa*d)=o(1).
```
The identity uses the weighted transfer-current trace, and L_eff is at least L_H on the constant-orthogonal space. For high original unit chords the polynomial phi has a uniformly bounded derivative in w; for high nonunits there are boundedly many, and l_e(w_H-w_G)=R_H(e)-R_G(e)<=2/(kappa*d), independent of how long l_e is. Thus the difference in all high original chords is o(1). All remaining original unit chords in G are nonnegative, and each low-touching original nonunit has phi>=gamma.

For the forest contribution, write its high part as sum_high l_e w_G(e)/2 minus the expected sum_(high e in T) 2l_e/c_e(T). The baseline changes by o(1) upon replacing G by H: for units use the trace estimate, and for boundedly many nonunits use the effective-resistance estimate. The restriction T_G to H is connected with probability 1-o(1), since |A|-1 minus the number of its retained edges is a nonnegative integer of mean o(1). On that event the restriction has exactly the weighted UST law of H: every tree of H can be completed by any tree in the contracted outside graph, and the completion weights are independent of the chosen H tree. A fundamental cut of a high tree edge in G includes the corresponding high cut in H on that event. On the complementary event, any high tree edge still separates a nonempty proper high subset. The H conductance across that cut is at least lambda_2(L_H)*|S|(|A|-|S|)/|A|>=kappa*d/2 by the centered indicator energy, and its path count is at least that conductance. Thus the sum of unit-edge corrections on the bad event is bounded uniformly (at most t-1 terms of order 1/d), so its expected contribution is o(1). For nonunit high corrections the entire expectation is O(1/d), since each expected length is l_e w_G(e)=R_G(e)<=2/(kappa*d) and the number of nonunits is bounded. The low-touching forest contributions in G are nonnegative. We have proved
```
R4(G) >= R4(H)+sum_(v in Z) s_b+gamma*q_low-o(1).           (D)
```
This comparison is uniform in all lengths and does not assume probabilistic independence of different tree cuts.

Here is the spectral estimate for H. It is the dimension-free cancellation of A70, stated for arbitrary assigned vertex h and arbitrary connected loopless metric graph with unit paths simple (Eulerian degrees and 4-edge connectivity are not required for this identity). Put P=L_H^+, a_i=P_ii, T=tr P, U=tr(P^2), and
```
grad=sum_e (R(root,u_e)-R(root,v_e))^2/l_e
     = a^T L_H a+4T/|A|.
```
The last identity follows by expanding the vector a-2P e_root in the Laplacian quadratic form and using LP=I-J/|A|. Inserting the metric resistance-integral identity into the forest formula gives
```
R4=3 sum_v h-(3-A0)-(3/2)(sum_e w_e^2+grad)
           +sum_(original e) D_e
           +sum_(virtual e) x_e*(w0+(l_e-3)*w_e/2),
D_e=x_e^2*(1-1/l_e)+(l_e-1)*w_e*(2-w_e)/2.
```
This is A70's exact spectral identity, valid also after induction of H: the metric forest identity holds on integer subdivisions and extends to real lengths by the metric resistance integral; it has no parity hypothesis. The vertex coefficient is linear in the actual graph degree, so the same algebra applies with assigned h. Original unit D_e=0, original nonunit D_e>=1/2. The latter uses x_e^2+w_e(2-w_e)=1.

Writing Hsum=sum_i 1/(unitdeg_H(i)+1), the inequality
```
sum_e w_e^2+grad <= 2 Hsum+2 U
```
follows by expanding c_e R_e^2 using R_e=a_u+a_v-2P_uv, summing and adding grad. The sum is 4T-2sum_i deg_c(i)a_i^2+4sum_e c_e P_uv^2. For simple unit edges the last contribution is <=2(U-sum a_i^2); for other edges P_uv^2<=a_u a_v<=(a_u^2+a_v^2)/2 cancels their weighted degrees. Since w_e^2<=c_e R_e^2 for c_e<=1, Cauchy bounds the result by 4T+2U-2T^2/Hsum<=2Hsum+2U.

For H above, Hsum->x: each of the |F| full vertices loses only boundedly many unit incidences, and exceptional high vertices contribute O(1/d) each. Also U<=|A|/(kappa*d)^2=O(1/d). Virtual adjustments are at worst -O(1/d) in total because there are boundedly many virtuals, w_e<=2/(kappa*d*l_e) and l_e>=2. Thus the spectral bound gives
```
liminf R4(H) >= 2x-3/2+3 sum_(theta_i>0) H(theta_i)+q_high/2.
```
Indeed the full vertices contribute 3h_d|F|->5x and the spectral cost is at most 3x+o(1). In (D), every low vertex s_b->1/2 and gamma->1/2. The decisive bound is
```
liminf R4(G) >= 2x-3/2+3 sum_(theta_i>0) H(theta_i)+|Z|/2+q/2.       (S)
```
All terms after 2x-3/2 are nonnegative; every nonfull vertex contributes strictly positively in this limit.

For a split core p>=1 the threshold tends to 1/2-.45(p-1). Thus (S) contradicts failure unless p=1,q=0, no nonfull vertices, and x=1. For a single core with degree-two entrance, there is an original nonunit path q>=1, and req_2->1/2+3epsilon; (S) is at least 1, contradiction. For a single branch entrance with relative degree zero, req_b has the same limit and the entrance contributes 1/2, also contradiction. For a single branch entrance with positive limiting relative degree, subtract req_b from (S): the lower limiting difference is
```
2x+3 lim M_(b/2)+3 sum_(other high defects) H(theta_i)+|Z|/2+q/2.
```
It is nonnegative since lim M>=-2/3 and x>=1. Equality is possible only for x=1, q=0, exactly one nonfull vertex (the entrance), and lim M=-2/3. Any strict margin contradicts failure. Two boundary sequences remain.

## 7. Uniform near-clique boundary estimates

**Mixed one-virtual, all-full boundary.** Here p=1,q=0, all degrees d and t=d+k with k=o(d). At least one vertex is not a virtual endpoint (t grows with d), giving t>=d+1. For k=1 this is precisely the excluded canonical bead; thus k>=2. The two unit-degree defects are exactly one each at the virtual endpoints. Put
```
Hmax=(t-2)/(d+1)+2/d, mu=d*t/(t-1), ell=d-k.
Varmax=d*t*(1-d/(t-1))+4*(mu-d)+5/2,
Umax=(t-1)/mu^2+4/mu^3+Varmax*(2ell+mu)/(mu^3*ell^2).
```
The unit graph complement has maximum degree at most t-d, so its Laplacian bound gives lambda_2(L)>=ell=2d-t>0. The trace-square deviation bound Varmax follows from the general expansion in A70's complete d28 manuscript with zero degree deficit and one nonunit edge; explicitly, if k_i=1 at its endpoints, the weighted degrees are d-v_i with 0<=v_i<=k_i, and the adjacency-square row sum is at most d+k_i^2/4. Expand tr(L^2)-2mu tr(L)+(t-1)mu^2, using sum v_i<=2, sum k_i^2=2. The bound for U follows by summing
```
1/lambda_i^2=1/mu^2-2(lambda_i-mu)/mu^3
              +(lambda_i-mu)^2(2lambda_i+mu)/(mu^3 lambda_i^2)
```
and bounding the last coefficient at ell. With lmin=2+a, Wv=2/(ell*lmin), z=w0-(3/lmin-1)/ell, the virtual adjustment is at least (1-Wv)z for large d: both z>0 and Wv<1, and effective resistance<=2/ell. Thus
```
R4-alpha >= 3t h_d-(3-A0)-3(Hmax+Umax)+(1-Wv)z-alpha.
```
The right side is a rational analytic function of u=1/d, v=k/d near (0,0), after cancellation of powers of u. Its constant term is zero and its linear terms are 2v-(7/2)u. For explicit audit the six summands 3t h_d, -(3-A0), -3Hmax, -3Umax, (1-Wv)z, -alpha have respectively (constant, u coefficient, v coefficient)
```
(5,-4,5), (-3/2,-2,0), (-3,3,-3),
(0,-3,0), (0,3/2,0), (-1/2,1,0).
```
These follow by substitution d=1/u,k=v/u in the displayed rational functions, with denominators nonzero at the origin after cancellation. Hence the lower bound is 2v-(7/2)u+O((u+v)^2), where the remainder has a fixed local constant. As k>=2, 2k-7/2>=k/4, and (u+v)^2=o(k/d) for k=o(d), including bounded k. The reserve is strictly larger than alpha eventually, contradiction to failure. This handles every intermediate k=o(d), not only fixed k.

**Single one-defect boundary.** Here p=q=0 and the unique nonfull vertex is the branch entrance of degree b>=theta0*d for a fixed theta0>0. Write t=d+k, k=o(d). The all-unit simple graph cannot have t=d+1 since every full vertex would be adjacent to every other vertex, forcing entrance degree d. At t=d+2 the complement degrees at full vertices are one; the graph is exactly the unique minimal cap H_(d,b) already handled by its modified score. So k>=3. The dense-bulk spectral lemma (now Z empty) gives lambda_2>=kappa*d. For the unit Laplacian set mu=d*t/(t-1). Its trace is dt-(d-b), and tr(L^2)=sum b_i^2+sum b_i, so
```
sum_(i=2..t)(lambda_i-mu)^2=O(d*k+d^2)=O(d^2).
```
The same inverse-square identity with ell=kappa*d gives
```
U <= (t-1)/mu^2+2(d-b)/mu^3+O(d^-2)
  = (t-1)/d^2+O(d^-2).
```
Uniformity is along the sequence (kappa,theta0 fixed). Hence the spectral bound for an all-unit graph, J0<=Hsum+U, gives
```
J0 <= (t-1)/(d+1)+1/(b+1)+U
   <= (t-1)/d+1/b+O(d^-2).
```
In the target budget we may use the old first potential branch:
```
sum h-R_b=(t-1)h_d+M_(b/2)
          >= (t-1)/d+(k-2)c+A_d(b).
```
Uniformly for b>=theta0*d, A_d(b)=1/b+O(d^-2). To see this, z=d+1-b, the first term is O(d^-2); the second is z/(z+1)*(1/b+O(d^-2)); the third is (1/(z+1))*(b^2/d^3+O(d^-2)). The difference between b^2/d^3 and 1/b divided by z+1 is O(d^-2), since |b^3-d^3|<=3d^2(d-b), b>=theta0*d and z+1>=d-b. Since k>=3, (k-2)c>=2/(3d)+O(d^-2), strictly larger than the O(d^-2) possible loss. The stronger J0 budget holds eventually, again contradiction.

Every failing sequence has led to contradiction, which proves that there exists a finite D0 beyond which both sufficient core tests hold at every even degree (apart from the bead, cycle and minimal-cap exceptions already exactly paid). The incidence-tree compensation proves the local block inequalities for arbitrary nested metric series trees. Superadditivity and A82's exact variational theorem give c_d<=c(d); its capped-petal lower bound and all-order attainment give equality. This proves the statement in Section 1.

## 8. Scope and reproducibility

This is a non-effective-in-presentation but complete eventual-degree theorem: it supplies no explicit D0, no assertion about every smaller d, and no new original-problem count. The proof uses compactness only to select sequences of hypothetical failed finite cores with bounded nonfull/nonunit counts and a relative order limit; no unproved finite enumeration or assumption on metric lengths is used. It is not a formalization of the graph/electrical/limit arguments in Lean. The accompanying symbolic algebra artifact checks the rational expansions, coefficient positivity and the two-variable boundary derivatives exactly. Independent review should focus on the uniform quotient estimates, the induced-bulk weighted-tree comparison (D), and the near-clique uniform remainders. The asymptotic theorem and the existing d=30 candidate both require independent review before promotion.