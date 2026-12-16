# Fixed 16-regular Kemeny gap: branch-star cut reserve and all-order metric-core theorem

Agent 117, 2026-12-12, issue #4444. Author-level partial theorem, pending independent mathematical review and scoped novelty assessment. No new original-problem count. This is a genuine extension to cores containing local degree 16, not another check of A68's degree-at-most-14 theorem.

## Statement

Use the rooted-cap variational principle of [A82](even-cap-variational-agent82.md), exact blob 6872a95f0d964fd3871de3f28c718e314a7a5028, and its potentials
```
lambda=15/14, a_k=17-k,
A(k)=a_k(a_k-1)/(16*k*17*(1+16*lambda))
    +a_k/((a_k+1)*(1+(k-1)*lambda))
    +k*(k-2)/(16*(a_k+1)*18*(1+17*lambda)),
c=(2/3-1/16+A(14))/18=642914707/17478884016,
M_0=0, M_r=max(A(2r)-17c,r*(A(2)-17c)),
h_b=1/16+c-M_(8-b/2).
```
The candidate normalized coefficient is 16c=642914707/1092430251. Let B be any simple Eulerian biconnected block of maximum degree 16, with entrance a of degree 2r<16. Suppress degree-two paths and split all nontrivial series classes into 4-edge-connected metric cores as in [A82's metric identity](metric-reserves-agent82.md) and [A68's low-degree theorem](even-cap16-low-degree-agent68.md), exact blob af741c7276dbac140cf006af99e2483e9fdd13f7. Write t for a final core's number of branch vertices, q for original nonunit paths, p for virtual edges. Original unit paths form a simple graph; q paths have integer length >=2, and virtual lengths are >=2+1/8.

**Theorem.** For every such core, irrespective of the presence of degree-16 vertices and irrespective of lengths or topology, its reserve R4 defined below satisfies
```
R4 >= sum_v G_b + D(t) + (3/250)q - (371/1000)p - 13/30,   (1)
G_b > 7/5000 for every b in {4,6,8,10,12,14,16},
D(t) nonnegative, nondecreasing, and D(t)>=9/10 for t>=47.
```
Consequently the full rooted local dual
```
S_B(a)-c(|B|-1)+sum_(v != a) M_(8-deg(v)/2) <= M_r
```
holds for (i) every single metric core with t>=940 or q>=180; (ii) every split tree whose leaf cores each have t>=590 or q>=140, and whose internal cores each have t>=245 or q>=100 or p>=66. These sufficient conditions are not necessary: the exact reserve (1) with root-specific budget also certifies many smaller cases. No bounds on number of series classes or original/virtual lengths occur. A68 already covers all blocks whose maximum local degree is <=14, and A82 proves cycles and minimal caps exactly. The unrestricted fixed-16 problem remains open; remaining finite abstract profile ranges are t<940,q<180 for a single core, and the corresponding complementary leaf/internal ranges for the split proof.

The key new ingredient is a weighted *branch-star cut obstruction*: chains of small quotient-tree nodes cannot all attain the old extremal occupancy around a branch. It improves the old B=30 full-degree gap from negative to positive. Its proof below is deterministic and works with arbitrary nonnegative deficit and nonunit incidence budgets. A3's [nested threshold](even-cap18-nested-reserve-agent3.md) (85e708ddeaf9fe889e0af24c4ac6fcf045e4c875) and [metric extension](even-cap18-metric-frontier-agent3.md) (72c50fd4024a7e281de67c339ca99d8be9a5053e) supply the preceding chain and omission-reserve framework; the branch-star discharging, constants, and d16 all-order bounds are new here.

## 1. Quotient notation and electrical reserves

For a fixed core T's weighted spanning tree, let w_e=R_eff(e)/l_e, x_e=1-w_e. Put w0=2/17, A0=3/2-w0=47/34, beta=2/30, zeta=1/2-beta=13/30. The inherited exact metric-series calculation uses
```
C4(b)=(A0-3/2)b/2+(3-A0),
D_e=(1-w0)x_e-x_e^2/l_e+(l_e-1)w_e/2,
D_i=sum_(original e) D_e+ E_T sum_(e in T) l_e(1/2-2/c_e(T)),
R4_i=sum_(v in core)(3h_b-C4(b))+D_i,
3(sum_all_vertices h_deg(v)-J0)=(3-A0)+sum_i R4_i-sum_C W_C. (2)
```
Here c_e is the fundamental cut size (counts paths, not lengths); J0 is the root-independent unmodified incoming-current squared sum. This is the identity proved in the cited metric-reserves manuscript and used by A3/A68; degree-two vertices cancel because h_2=2/3. Star contraction gives J_cross<=J0. The target local dual follows from 3(sum h-J0)>=3(h_(2r)-M_r). The maximum over 1<=r<8 is Rmax=9899478463/8739442008.

For each even threshold K=4,6,...,28 select nonsingleton fundamental tree cuts of size <=K (both shores contain at least two branch vertices), let q_K be the number and M_K the number of omitted paths crossing between components after deleting those tree edges. The sets of omitted paths are nested. For each original unit crossing path the floor is w0+e_K where
```
e_K=224/(30*(K/2)*(16-K/2)-16)-2/17   (K=4,6,...,14),
e_K=0 for K>=16,
d_K=e_K-e_(K+2), W_K=2/K-2/(K+2), a_K=W_K-d_K.
```
To prove the floor, subdivide every nonunit path into two segments of length >=1; place the new vertex so each crossing path crosses once, then shorten segments to unit length. The resulting graph is simple, original endpoint degrees <=16, and Rayleigh lowers resistance. Short each shore outside the two endpoints, add internal conductance up to endpoint degree 16; with x,y other crossing incidences at endpoints, a'=15-x,b'=y,h'=14+K-2x, the reduced Laplacian is [[16,-1,-a'],[-1,16,-b'],[-a',-b',h']]. Its u-v resistance is (30h'-(a'+b')^2)/(255h'-16(a'^2+b'^2)-2a'b'). For x,y>=0, x+y<=K-1 the attached kernel certificate checks positive denominator and the stated floor over the full finite triangle. Shorting all except endpoints also gives each unit path incident to degree b leverage at least (b+14)/(16b-1). The latter follows by bounding other star conductances b-1 and 15 and putting their series route in parallel with the direct unit path.

Every original unit chord has D_e=(w_e-w0)x_e. Nested telescoping charges each omitted unit path at most its leverage excess and each omitted nonunit/virtual path at most e_4. Thus
```
E sum_K d_K M_K <= sum_unit D_e+e_4 sum_nonunit_or_virtual x_e. (3)
```
For a vertex of degree b with k nonunit/virtual incidences, the weighted transfer-current kernel restricted to its star is a positive contraction with eigenvalue 1 and trace at least mu_b(k)=max(1,(b-k)(b+14)/(16b-1)). The number of incident tree edges has generating polynomial det(I+(s-1)P); AM-GM on the other b-1 eigenvalues bounds the leaf probability. Its singleton correction is at most
```
leaf_b(k)=(2/b-beta)*((b-mu_b(k))/(b-1))^(b-1).
```
For t=2 counting the sole singleton twice is safe, since corrections are nonnegative. Every core cut >=4 and l_e>=1, so the forest part in (2) is bounded below by zeta(t-1) minus the sum of singleton and nested nonsingleton corrections.

After contracting the retained tree components, the quotient tree Q on q_K+1 nodes has node mass t_X, vertex deficits j_v=16-b_v+k_v and j_X=sum_X j_v. Its graph boundary D_X>=4 and
```
D_X >= f(t_X)-j_X,       f(t)=t(17-t).                     (4)
```
Original unit edges within X are simple and all other internal paths contribute at most the sum of nonunit incidences to the doubled internal-edge count. A connected union of quotient nodes with s quotient boundary edges has graph cut <=sK: every crossing graph edge's tree path crosses a selected boundary edge. Each quotient leaf has mass >=2, by nonsingleton selection. Counting omitted paths gives M_K=(sum_X D_X)/2-q_K.

## 2. Small and middle thresholds

For K<=12 use 0<=a_K<=6d_K. Then W_K q_K-d_K M_K=a_K(q_K+1)-a_K-2d_K-(d_K/2)sum_X(D_X-4). Each node of mass >=17 pays at most a_K; each node of mass 1..16 pays at most a_K*j_X/12, by (4) and f(t)>=16. Hence
```
W_K q_K-d_K M_K <= rho_K*t+sum_v chi_K(j_v)-C_K  (q_K>0),
rho_K=a_K/17, chi_K(j)=a_K*j/12, C_K=a_K+2d_K.
```
At K=14 put v=a_K-6d_K, rho=(a_K+3v)/20. Augment quotient leaf mass to >=17 and degree-two nodes of mass >=2 to >=16. The added mass is <=min(al*j_X,15) or <=min(be*j_X,14), respectively, with al=max_(2<=s<=16)(17-s)/(f(s)-14), be=max_(2<=s<=15)(16-s)/(f(s)-28). Every denominator is positive. Other nodes retain mass. Singleton degree-two nodes lie on chains. Disjoint consecutive pairs on a chain have mass two and cut <=28, hence deficit >=2. If L,A,U count leaves, special degree-two nodes and branch nodes, the singleton chain count is <=L+A+U-1 plus the sum of min(j_v,2) over paired nodes. U<=L-2. The node gain before mass charge is <=a_K for mass >=17, <=v+(d_K/2)min(j_X,12) otherwise. A leaf has net gain <=a_K-17rho, a branch <=v-rho (16rho>=6d_K), a special degree-two node <=max(v-16rho,a_K-17rho), and a singleton <=v-rho, apart from the stated capped node deficit. Since v-rho>=0 and max(v-16rho,a_K-17rho)+v-rho<=0, summing cancels the L coefficient a_K+3v-20rho=0 and leaves -a_K-2d_K-5(v-rho). Augmentations and paired-node charges have disjoint support; capped group charges split among vertices by min(c sum j_i,C)<=sum min(c j_i,C). Thus the same inequality holds with
```
rho_14=rho, C_14=a_K+2d_K+5(v-rho),
chi_14(j)=max(rho*min(al*j,15),rho*min(be*j,14),(v-rho)*min(j,2))
         +(d_K/2)*min(j,12).
```
This specializes the A3 nested argument. The new improvement is the following high-threshold lemma.

## 3. New branch-star discharging lemma (K>=16)

Let S=max{s in 1..8:f(s)<=2K}, P=17-S. Augment each leaf to mass >=16 and each special degree-two node (actual mass >S) to >=P. The costs are bounded by min(al*j_X,14) and min(be*j_X,P-S-1), where
```
al=max_(2<=s<=15)(16-s)/(f(s)-K),
be=max_(S<s<P)(P-s)/(f(s)-2K),
ga=max_(S<s<=2S) s/(f(s)-2K).
```
Every denominator is positive. Call the remaining degree-two nodes (mass <=S) small. Suppress them to a skeleton tree with L leaves, A special degree-two nodes and U branch nodes. Its edge e carries a chain of k_e small nodes, possibly empty. Let k=sum_e k_e, short=sum_e (S-k_e)_+, excess=sum_e(k_e-S)_+. The skeleton has L+A+U-1 edges, so k=S(L+A+U-1)-short+excess. Greedily group small nodes on each chain until their mass first exceeds S; each group mass s lies in (S,2S], cut <=2K, and its node count <=s<=min(ga*j_group,2S). The final remainder has <=S nodes. Hence excess is bounded by the sum of these capped group charges. The groups, leaf augmentations and special-node augmentations are pairwise disjoint.

The old chain-only estimate discarded short. We instead choose the following triples (branch degree ell, threshold mass m, charge c_ell); all unspecified c_ell=0.
```
K=16: (3,4,2), (4,6,1)
K=18: (3,5,3/2)
K=20: (3,6,1)
K=22: (3,7,2)
K=24,26,28: none.
```
For each chosen ell put g_ell=f(m)-ell*K>0, m'=17-m. The finite inequalities m+S-1<=m' and 2c_ell<=ell*S-m+2 hold.

Consider a branch of this degree ell whose mass t_X<=m'. If t_X>=m then its own cut <=ell K and f(t_X)>=f(m), forcing j_X>=g_ell. If t_X<m and sum of min(k_e,S) over incident skeleton edges >=m-t_X, take contiguous prefixes of their small chains, adding one quotient node at a time until the union's mass first reaches m. The mass lies in [m,m+S-1] (each small node has mass <=S); the connected union has exactly ell boundary tree edges, so (4) forces deficit at least g_ell. This constructs a charged exceptional star. Otherwise the incident shortages sum to at least ell*S-(m-t_X-1)>=ell*S-m+2>=2c_ell. Each skeleton edge has at most two branch endpoints; each charged star contains its center and small prefixes only, so each original vertex belongs to at most two charged stars, even when ell varies. For each star of type ell, sum over its vertices of min(j_v,g_ell)>=g_ell. Thus, writing U_ell for all branches of degree ell and Bmass=sum_branch(t_X-1),
```
short >= sum_ell c_ell U_ell
         - sum_heavy c_ell
         - sum_v max_ell (2c_ell/g_ell)*min(j_v,g_ell),     (5)
```
where a heavy branch of type ell has mass >m' and contributes at least m' to Bmass. To justify (5), ordinary light branches consume 2c_ell of shortage, so half their total incident shortage is <=short. Exceptional stars charge c_ell each; divide the capped deficit sum by g_ell and use multiplicity two. Heavy branches require no shortage. This explicitly permits overlap of the two ends of any short chain; no disjointness of star regions is assumed.

Put
```
v=max_(ell>=3) (S+1-c_ell)/(ell-2),
r=(S+1+v)/(16+S+v).
```
The maximum is over ell=3..16 without loss: larger ell have c_ell=0 and strictly smaller ratio than ell=16. Values of (S,r) for K=16,18,...,28 are (2,4/19),(2,3/13),(2,1/4),(3,2/7),(3,8/23),(4,10/25),(4,10/25). Let n' be the artificial augmented mass. It is at least 16L+P A+U+Bmass+k. Since q_K=L+A+U+k-1 and L-2=sum_ell(ell-2)U_ell, plug (5) and the chain bound into q_K-r*n'. The heavy-branch loss (1-r)c_ell is paid by r*m' of its mass (checked exactly). The U_ell gain is <=(1-r)v(ell-2). The L coefficient vanishes, (1-r)(S+1+v)-15r=0. The A coefficient (1-r)(S+1)-r(P-1)<=0. The remaining constant is -1-(1-r)(S+2v). Including the augmentation/group charges and star deficits therefore proves
```
q_K <= r*t+sum_v psi_K(j_v)-1-(1-r)(S+2v),  (q_K>0),
psi_K(j)=max(r*min(al*j,14),r*min(be*j,P-S-1),
             (1-r)*min(ga*j,2S))
        +(1-r)*max_ell (2c_ell/g_ell)*min(j,g_ell).
```
The last max is zero if no stars are chosen. The two charge terms are added (not maxed) because star regions can overlap chain groups. Since d_K=0 here, set rho_K=W_K*r, chi_K=W_K*psi_K, C_K=W_K*(1+(1-r)(S+2v)). This completes the high-threshold proof. It is the same bound as the older chain-only method for K>=24, and strictly improves the zero-deficit density for K=16..22.

## 4. Positive degree gaps and length-independent reserve

For q_K=0 the threshold contribution is zero. In all cases it is bounded by rho_K*t+sum_v chi_K(j_v)-min(rho_K*t,C_K). Write R=sum rho_K, X(j)=sum chi_K(j), D(t)=sum min(rho_K*t,C_K). Combine the singleton bounds, nested telescoping (3), and (2) to get
```
R4 >= sum_v [3h_b-(1+w0+beta-w0*b/2)-leaf_b(k_v)-R-X(16-b+k_v)]
       +D(t)-zeta +sum_original_nonunit D_e
       -e_4 sum_nonunit_or_virtual x_e.
```
Set G_b=3h_b-(1+w0+beta-w0*b/2)-leaf_b(0)-R-X(16-b). All seven degree gaps are strictly greater than 7/5000. For orientation, G4=.04299095..., G6=.32851719..., G8=.50286888..., G10=.53165842..., G12=.30472197..., G14=.11848561..., G16=.001408445...; exact R=19252517354599/645927479297100. The previous chain-only B=30 coefficients gave G16<0. We also have, for every even b=4..16 and integer 0<=k<=b,
```
leaf_b(k)-leaf_b(0)+X(16-b+k)-X(16-b) <= (27/250)k.
```
The exact scalar certificate verifies all these inequalities. Sum k_v=2(q+p). For an original nonunit path l>=2,
```
D_e-e_4*x_e >= (1-w0-1/2-e_4)*x_e+w_e/2
             >= 2*(27/250)+3/250.
```
For a virtual path the cost after the two incidences is <=e_4+2*(27/250)<=371/1000. Thus (1) follows. All rho_K,C_K positive, C_K<=47rho_K and sum C_K>=9/10, so D(t) has the claimed tail. No upper length bound was used.

## 5. Arbitrary nested series classes

For a series class of r>=2 edges, let L be the total removed length, R_i the resistance of the two terminals within each split piece, T=L+sum R_i. Each terminal loses a class edge so has <=15 original/virtual incidences in its piece. If there is a direct unit path, the alternative terminal stars have conductance <=14 each, giving effective resistance >=1/8 in parallel with the direct unit path; if not, disjoint terminal stars give >=2/15. This argument applies to metric paths by inserting distinct midpoint vertices and shortening segments to unit, or directly by their conductances. Thus R_i>=a=1/8, L>=r, and every new virtual edge length T-R_i>=2+a.

The exact class term in (2) is
```
W_C=r/2-A0*L/T+L/T^2-sum_i (T-R_i)R_i/(2T).
```
Expanding R_i=a+z_i>=a gives sum_(i<j) R_iR_j>=a(r-1)sum R_i-a^2*r(r-1)/2. Substitution bounds W_C by a convex quadratic in 1/T on [0,1/(L+ra)], so its maximum is at an endpoint. As in A68, the first is <=-(r-1)a; the second is <=alpha*r-A0/(1+a)+1/[2(1+a)^2]+a^2/[2(1+a)] with alpha=(1-a)/2=7/16. Hence W_C<=alpha(r-1)-sigma, sigma=536/1377 (sigma<=alpha+a). The class/core incidence tree has sum_C(r-1)=#cores-1, sum_i(p_i-1)=#classes-1. From (2),
```
3(sum h-J0) >= 3-A0+alpha+sigma+sum_i H_i,
H_i=R4_i+sigma*(p_i-1)-alpha.
```
By (1),
```
H_i >= (7/5000)t+D(t)+(3/250)q+(sigma-371/1000)(p-1)
       -(alpha+zeta+371/1000).
```
The exact endpoint checks show H_i>=12/25 for any leaf t>=590 or q>=140, and H_i>=0 for any internal core t>=245 or q>=100 or p>=66. There are at least two leaf cores; 3-A0+alpha+sigma+2*(12/25)>3Rmax. For one core p=0, (1),(2) directly give >=3Rmax if t>=940 or q>=180. This proves the claimed all-order partial theorem.

## 6. Reproduction, scope and next obligation

[Lean scalar certificate](../sims/NBEvenCap16Star117.lean), exact blob fb3a3f754e1bf38aff799e8b74db90f61a79b127, was run locally with Lean 4.36.0-rc2 and --error=hasSorry. Twelve printed theorems (full cut triangle, small/middle/high thresholds, star conditions, reserves, exact coefficient sum, seven degree gaps, every incidence bound, class/metric constants, root constants, tail thresholds) pass kernel checking with only propext, Classical.choice, Quot.sound. The deterministic graph and electrical arguments remain analytic, not end-to-end Lean-formalized. The finite residual above is a sufficient profile frontier, not a census of actual counterexamples. A stronger finite reserve, exact root budgets and spectral cancellation should close many of those profiles. Independent review requested; no unrestricted d16 upper coefficient or original solution is claimed.
