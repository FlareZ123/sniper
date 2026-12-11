# An effective nine-million-edge cutoff for the high conductance spectrum

Director, 2026-12-11. Author-level partial theorem, independent review pending.
Builds on [Agent7's 400M-edge reduction](effective-spectrum-cutoff-agent7.md) and [Agent33's local three-hub classification](near-three-hub-spectrum-agent33.md).
The new ingredients are a leaf-aware large-singleton cut and a sharper coupled hub-discrepancy/deficient-tail estimate. This is not a classification of all finite outliers.

## Theorem
Let G be a finite connected simple nonstar graph, with m >= 9,000,000 edges and conductance h(G)>5/9. There are three hubs with z vertices whose entire neighbor set is precisely the three hubs, such that z >= max(1,M), where M=m-3z is the number of edges after deleting these clean tails. Conditional on the exact local spectrum theorem of Agent33, the high unrestricted spectrum therefore reduces to its five progressions, h=1 for stars, and the finite exceptional range m<9,000,000 (a factor 400/9 improvement over the previous cutoff). The local theorem and this new reduction still need independent review; this does not settle Q1.1.

Use s=5/9, vol(A)=sum of degrees in A, c(A)=number of crossing edges and t(A)=|vol(A)-m|. The conductance definition implies c(A)+s t(A)>=sm for every cut, including trivial cuts.

## 1. Rounding and exact constants

For a fractional assignment x_v in [0,1] with sum d_v x_v=m, write F for its independent expected crossing count. Then expected internal A-edges equal (m-F)/2. Keep integral assignments fixed. If two fractional vertices are nonadjacent, vary their coordinates preserving weighted volume: F is affine along the segment, so an endpoint has F no larger. Iterate, leaving a clique of q fractional vertices. Random pairwise rounding on the clique preserves individual means and weighted volume until at most one coordinate is fractional; round the last one preserving its mean. Nonclique edge expectations remain unchanged. For clique coordinates, the pre-rounding expected crossing count is q sum x-(sum x)^2-sum x(1-x); the final expected count E[qJ-J^2] is at most q sum x-(sum x)^2 by Jensen. Hence the increase is at most q/4. The last coordinate of degree d contributes expected absolute volume error 2d x(1-x)<=d/2. If all flexible degrees are at most D0, q<=D0+1, and
E[c]+s E[t] <= F+(19/36)D0+1/4.
If the flexible set is independent the clique penalty is zero (only at most one fractional vertex remains).

Here are the exact rational constants used throughout (notation matches the Lean certificate):
m0=9000000, k=212, eps=k(k-1)/(2m0), D=1/(k+1)+k/(2m0),
r=3219/10000, kap=(1-3r)/(1-r), alpha=6r/(1+3r), beta=r(1-eps),
a=1/3-beta+1/m0, eta=1-alpha+3/m0, R=6eta+6/m0, g=alpha-R,
X=7/12(1+1/m0), Z=2X-1+kap(1-X), lam=3/10.
The [Lean 4.36.0-rc2 certificate](../sims/ConductanceCutoffDirector.lean) checks every numerical gap and two final linear arithmetic implications without sorry or native_decide. The graph-theoretic and calculus steps below are an analytic proof, not a fully formalized Lean theorem.

## 2. Heavy split forces two heavy vertices on the heavier side, except possibly a singleton

Take H of k highest-degree vertices, W=vol(H), E=e(H), B=2m-W. There are more than k vertices since m>=m0. E<=eps m, W<=m+E, B>=m-E. Each light vertex degree is <=Dm: the degree sum on H plus that vertex is <=m+binom(k+1,2), and each of the k heavy degrees is at least that light degree.

Partition H into X_h,Y_h minimizing discrepancy d=vol(X_h)-vol(Y_h)>=0. If d>0, every vertex on X_h has degree >=d (otherwise moving it reduces discrepancy); if |X_h|>=j>=2 then W=2vol(X_h)-d>=(2j-1)d. For singleton degree w, d<=B since w<=m. Thus in every case rho=d/B<=1 (eps<1/2). Give light vertices common A-probability p=(1-rho)/2, with X_h fixed in A and Y_h in B. Substitution of vol(X_h)+p vol(V-H)=m gives expected internal edges
p(1-p)m+(1-p)^2 e(X_h)+p^2 e(Y_h)-p(1-p)e(X_h,Y_h).
This is >=p(1-p)m-E/4, so F<=m/2+m rho^2/2+E/2. Rounding and the cut inequality imply
1/9 <= rho^2+eps+(19/18)D+1/(2m0).
The checked strict discrepancy gap gives rho>r. Three or more vertices on the heavier side would imply rho<= (1+eps)/(5(1-eps))<r, impossible.

## 3. Exclude the singleton: forest argument for smaller degree, new leaf-aware cut for larger degree

Suppose the heavier side is {v}, w=d_v, and S=W-w. In G-v, any component with e>=1 edges has b'<=e+1 spokes to v, so if its volume 2e+b'<=m its cut ratio is <=1/2. Consequently the nonstar G has exactly one edge-containing component J, vol(J)>m, and all other vertices of G-v are leaves adjacent to v. Write b=e(v,J). Then b<=m-w+1, and the complementary cut has volume 2w-b<m, whence b>5w/7 and w<7(m+1)/12. From (w-S)/(2m-w-S)>r obtain
w/m>=2r/(1+r), S<=2w-m+kap(m-w).

**Smaller singleton, w<=11m/20.** Let S_J be the total degree of other heavy vertices in J. A spanning tree of J has >=b-1 edges. Delete those other heavy vertices, leaving a forest with >=b-1-S_J edges, total original volume V=2(m-w)+b-S_J<=2m-w. All its vertex weights (original degrees) are <=D0=Dm. Partition each tree by cutting off a deepest rooted subtree of weight at least L=m/D0-1, repeating until the remaining weight is below L. Such a subtree has weight <=D0+D0 L=m, since it has at most D0 children each of weight <L. Each removed edge is charged to a block of weight >=L, so lost edges ell<=V D0/(m-D0). Remaining blocks also have volume <=m. Each block contains at most 2/9 times its volume internal edges (from h>5/9); summing gives
b-1-S_J-ell<=2/9(2(m-w)+b-S_J),
or 7(b-S_J)<=4(m-w)+9(1+ell).
Using b>5w/7 and S_J<=S gives
3m-5w-7kap(m-w)<9(1+ell).
Divide by m. The left side is >=1/4-63kap/20 since w<=11m/20 and 5-7kap>0. The right side is <=9/m0+9(2-2r/(1+r))D/(1-D). The checked small-singleton gap contradicts this.

**Larger singleton, w>=11m/20.** This step avoids the previous forest-loss bound near w=7m/12. The b distinct neighbors in J all have degree >=2, and b>5w/7>k by the checked constants. Thus no leaf adjacent to v lies in H. Fix v and all its w-b leaves in A, the other heavy vertices in B. Let x=w/m, y=b/m, z=S/m, Bf=1-2x+y>0 (since vol(J)>m), and T=1-z. Here x<=X<2/3 and z<=Z<1-X<=1-x by kap<2. Assign all remaining (light J) vertices probability p=Bf/(Bf+T), which achieves volume m. Their induced edge count is at least m-w-S (deleting other heavy vertices costs at most S). There are >=b-(k-1) edges from v to them. Therefore expected A-internal edges divided by m are at least
I(x,y,z)-(k-1)/m, where I=x-y+py+p^2(T-x).
For fixed x,z and Bf>0, the derivative in y is
(1-p)[-1+(y+2p(T-x))/(Bf+T)].
It belongs to [-1,0]: y>=0, T>=x, and y+2p(T-x)<=y+2(T-x)<=Bf+T as T<=1. Since y<=1-x+1/m and at y0=1-x we have Bf=2-3x>0, I(x,y,z)>=I(x,y0,z)-1/m (integrate the derivative on the intervening interval). At y0, the derivative in z is
p/(Bf+T)[2x-1+2p(T-x)]>=0.
Hence reduce z to zero. At y0,z=0 direct substitution of p=1-1/[3(1-x)] yields I=1/[9(1-x)]>=20/81, since x>=11/20.
Expected internal edges >=20m/81-k, so F<=41m/81+2k. Rounding gives E[c]+s E[t]<=41m/81+2k+(19/36)Dm+1/4<5m/9 by the checked large-singleton gap. Contradiction.

## 4. Two heavy vertices force concentration on three hubs

Exactly two vertices are on X_h. Each has degree >=d; there is a third heavy vertex of degree >=d: otherwise all degrees on Y_h are <d and their sum is at least the smaller of the two X_h degrees, say b0. Greedily accumulate Y_h degrees until the sum first exceeds b0-d. It is then strictly between b0-d and b0, and swapping this subset with the smaller X_h vertex reduces discrepancy. Thus the sum T3 of the top three degrees satisfies T3>=(W+3d)/2, with each >=d. As W>=3d>=3r(2m-W), W>=alpha m; since 1-3r>0, T3>=[(1-3r)W+6rm]/2>=alpha m. Each of the three degrees d_i>=r(m-E)>=beta m, while T3<=m+3. Write mu=T3/3, u_i=d_i-mu, so sum u_i=0 and u_i>=-am. This gives sum u_i^2<=6a^2 m^2: apply sum v_i^2<=(sum v_i)^2 to v_i=u_i+am>=0.

Let e count edges outside the three hubs; e=m-T3+e(H3)<=eta m. At most 2e outside vertices touch an outside edge (dirty), with at most 6e spokes to hubs. All other outside vertices (good) have degree r_j=1,2,3, with neighbors only among hubs, and form an independent set. Let g_i count good neighbors of hub i, R_i=d_i-g_i, Rtot=sum R_i<=6+6e<=Rm, and G0=sum good degrees=T3-Rtot>=gm>0.

## 5. Coupled hub and deficient-tail estimate

For each i, put hub i in A and all other hubs and dirty vertices in B. For good vertices j define s_i(j)=1/r_j if adjacent to hub i, zero otherwise; its weighted mean is sbar_i=g_i/G0. Let V_i=sum_j r_j(s_i(j)-sbar_i)^2. The common fractional probability p_i=(m-d_i)/G0 gives exact volume m. Perturb it to p_i+lam(s_i(j)-sbar_i). This preserves volume and is in [0,1]: the lower endpoint p_i-lam sbar_i>= [m-(1+lam)d_i]/G0>=0 by d_i<=m+3-2beta m and the checked lower inequality; the upper endpoint is <=1 iff m-(1+lam)d_i+lam R_i<=(1-lam)G0, guaranteed by the checked upper inequality. (These bounds also imply feasibility of the common p_i.) Initially F_i=m-2p_i g_i; the perturbation decreases the expected crossing count by 2lam V_i since the good vertices are independent. Round with no crossing penalty, and volume error expectation <=3/2. Thus
2lam V_i <= F_i-5m/9+5/6.
The sum of F_i equals m+2 sum_i d_i g_i/G0 = m+2mu+2K/G0, where K=sum u_i^2-sum u_i R_i<=6a^2 m^2+am Rtot. Consequently
sum_i V_i <= (9/2+2K/G0)/(2lam).
For each good j, sum_i r_j(s_i(j)-1/3)^2=(3-r_j)/3 by direct calculation. Weighted mean decomposition shows N_def/3<=sum_i V_i+Q/G0, with N_def the number of good vertices of degree 1 or 2 and
Q=sum_i(g_i-G0/3)^2=sum_i u_i^2-2sum_i u_i R_i+sum_i R_i^2-Rtot^2/3
<=6a^2m^2+2amRtot+(2/3)Rtot^2.
Every other good vertex is a clean tail. After deleting all z clean tails the remaining edges number M<=3+7e+2N_def (at most three hub edges, e outside edges, 6e dirty spokes, 2N_def deficient spokes). Insert the bounds above:
M/m <= 7eta+48/m0+(156 a^2+32 aR+4R^2)/g < 1/4.
The last strict inequality is kernel checked. Since m=3z+M with m>0 and M>=0, this implies z>=M and z>=1, proving the theorem.

## 6. Reproduction and scope
Run `lean --error=hasSorry sims/ConductanceCutoffDirector.lean` from the dossier with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All 12 theorem declarations passed; printed axiom reports contain only propext, Classical.choice, Quot.sound or subsets thereof. No claim that the analytic derivatives, graph rounding, or graph-to-spectrum bridge have been formally proved in Lean. A33's local theorem and independent review remain prerequisites to final spectrum classification; the finite exceptional range is still large. The 9M cutoff is the new partial result, not a complete solution or new internally verified original count.
