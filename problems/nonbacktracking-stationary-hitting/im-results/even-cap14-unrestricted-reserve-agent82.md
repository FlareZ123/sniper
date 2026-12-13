# Unrestricted degree-14 metric cores: positive all-order reserve and bounded residual frontier (A82)

Status: **new analytic candidate lemma, not yet a complete d=14 proof.** Parent metric reduction, electrical identity, oriented leaf-charge argument, and canonical-bead improvement are from A139's six-cut theorem (script blob 925065ddb326ae96fa763f2a64125e2ef260787e); high-threshold combinatorics from A117. The changes here address four-cuts without a root-deletion assumption. See also root4-reserve-review-agent82.md for the independently corrected single-boundary case. Independent review of the new arguments and parent dependencies is required.

## Setup

Use the parent constants d=14, w0=2/15, A0=41/30, a=1/7, alpha=3/7, gamma=11/30, sigma=721/1920, and the same potentials h, M, s_b, C4(b), Rroot. A final metric core has t>=2 vertices, degrees b in {4,6,8,10,12,14}, no loops, mincut >=4, original unit paths simple, q original nonunit paths of length >=2, and p virtual paths of length >=2+a. Write w_e=R_eff(e)/l_e and x_e=1-w_e. Weighted trees have conductance 1/l_e. The parent identity is
```
R4 = sum_v s_b + sum_original D_e + E_tree sum_{e in tree} l_e(1/2 - 2/c_e),
D_e=(1-w0)x_e-x_e^2/l_e+(l_e-1)w_e/2.
```
Here D_e=(w_e-w0)x_e on units and D_e>=gamma on original nonunits. The parent cut floor for a unit crossing a cut <=K is w0+e_K, where e_K=168/[26(K/2)(14-K/2)-14]-w0 for even K=4,...,12 and zero for K>=14. Define W_K=2/K-2/(K+2), d_K=e_K-e_{K+2}, truncating d_{B-2}=e_{B-2}.

For each even K from 4 to B-2 select fundamental tree cuts of size <=K, omitting singleton shores when K>=14. Let q_K be the number selected, and H the loopless quotient multigraph obtained by contracting the components of the tree after removing the selected edges; its quotient tree is Q. Every proper cut of H has size >=4; every Q-edge induces a cut <=K. For K<14 a quotient node's degree D_X is even and >=4. M_K denotes omitted paths crossing quotient nodes, so M_K=sum_X D_X/2-q_K. These omission events are nested. For a node of mass m (number of core vertices), D_X>=f(m)-j_X with f(m)=m(15-m), j_X=sum(14-b_v)+2(number of nonunit paths internal to X). In particular one may upper-bound j_X by sum_v (14-b_v+k_v) with k_v all nonunit incidences.

## 1. K=4 quotient-aware extra resistance floor

Set d=d_4=4914/64355, g=3/80, a'=W_4-d-g. In H, for an edge joining nodes of boundary degrees D_u,D_v with parallel multiplicity k, contracting all other nodes and shortening all paths to unit length gives resistance lower bound
```
L=(D_u+D_v-2k)/(D_u D_v-k^2)
```
(with 1/k in the isolated two-node case). For an original unit omitted at K4 this is a lower bound for its original leverage by Rayleigh monotonicity. Define ideal extra credit g_e=min(g,max(0,L-w0-e_4)) for every omitted edge. Original units can pay their own extra credit on the omission event; nonunits can be charged at most g per omitted path. This is in addition to the existing nested d_K charges.

Suppose Q has >=4 nodes. Call D=4 nodes low. Every leaf of Q is low. Every high node has tree degree >=2. Between two low nodes k<=2 by the union cut >=4, hence L>=1/3 and g_e=g. Assign any shortfall g-g_e from high-high edges half to each endpoint, high-low entirely to the high endpoint. A D=6 node has <=4 omitted incidences. On a high-low bundle of multiplicity <=2, L>=3/10, so each shortfall <=g/2 because g<=2(3/10-w0-e4). A triple high-low bundle must contain a Q edge: if the Q path joining its endpoints had length >=2, the middle component between two path edges would have cut at most 4+4-2*3=2, impossible. A D=6 node can have at most one triple to a low node: the union of it and two such low neighbors would be a proper set of boundary <=2. Thus at most two of its omitted incidences are on a triple bundle; total assigned shortfall <=3g. High nodes D>=8 have shortfall <=g(D-2). Therefore
```
W_4 q_4-d M_4-sum_{omitted} g_e <= a' q_4-2(d+g)-sum_X P(D_X),
P(4)=0, P(6)=d-2g,
P(D)=(d-g)D/2-2d for D>=8.
```
P is nonnegative, nondecreasing on even D>=4. Equivalently P(D)=(d-2g)(D-4)/2+g max(0,D-8)/2.

For Q of two nodes the net W_4-3d is negative before extra credits. For three nodes, center degree >=6 implies M_4>=5 and 2W_4-5d<0; otherwise all three degrees are 4, every bundle has multiplicity two, every omitted path gets g, and 2W_4-4(d+g)<0. The zero-selection case is trivial.

Use rho_4=a'/15, C_4threshold=a'+2(d+g). For one node of mass m, a'-P(D_X) <= rho_4*m + ca_4 sum(14-b_v)+ck_4*2(number of internal nonunits). The exact endpoint enumeration in the checker chooses ca=max(0,max_{b<14}(a'-P(b)-rho)/(14-b)), ck=max(0,max_{2<=m<=14, even 4<=D'<f(m)}(a'-P(D')-rho*m)/(f(m)-D')). It verifies b=14 and D'=f(m), and ck<=ca. For m>=15 use a'<=rho*m; for m=1 the internal incidence is zero. This yields the usual bound rho*t+chi-min(rho*t,C) for every Q, plus at most g per omitted nonunit. The small-Q negative cases justify using the same nonnegative upper envelope there.

## 2. Disjoint branch stars at K=14 and 16

In the A117 high-threshold skeleton argument S=max{m<=7:f(m)<=2K}=2 at these two thresholds. Suppress chains of small degree-two quotient nodes; each skeleton edge has k_e such nodes and capacity a_e=min(k_e,2)=2-short_e. The exceptional light branches are degree three. For K14 the target mass is m0=4, and for K16 m0=5. Branches with mass already in [m0,15-m0] have an exceptional singleton star; heavy branches are paid by the original mass term. Each remaining degree-three center v has demand r_v=m0-mass(v), at most 3 or 4 respectively.

Construct an integral bipartite flow from demand vertices to incident skeleton-edge resources, edge capacity a_e. Allocate disjoint contiguous prefixes from opposite ends of each chain, which is possible because total assigned nodes <=a_e<=k_e. A fully served branch can truncate these prefixes once their mass together with the center reaches m0; the resulting mass is <=m0+S-1<=15-m0. Its union has boundary <=3K, so the exceptional star has j>=f(m0)-3K=2. All such stars are disjoint, including centers already large enough.

For a maximum integral flow, let U be its residual-source-reachable demand vertices, and all their incident edge resources be reachable (use sufficiently large demand-resource capacities). The total unserved demand delta equals sum_U r_v - sum_incident a_e, by the mincut identity. Every unserved vertex belongs to U and contributes at least one deficit. The induced skeleton forest on U has at most |U|-components edges, hence at least 2|U|+components incident resources. K14 gives delta<=sum_incident short_e-|U|-2components, and number of unserved vertices <=min(delta,|U|)<=sum short_e/2. K16 gives delta<=sum short_e-2components and number unserved <=sum short_e. Thus choose c3=3/2 at K14 and c3=1 at K16. These bad branches are covered by the same shortage charge in the parent skeleton count. The successful exceptional stars require only **one** incidence of every vertex, so the deficit coefficient is c3/gap instead of 2*c3/gap. The remaining skeleton mass, augmentation, small-chain, and branch bounds are unchanged from A117; the scalar inequalities are explicitly checked. For K>=18 there is no special branch-star charge.

## 3. Internal incidence tradeoff

For K=4,6,8,10 the low-threshold node charge chi_K(b,k)=ca_K(14-b)+ck_K*k uses only internal nonunit incidences. At K6,8,10 use a_K=W_K-d_K, rho=a_K/15, C=a_K+2d_K, ca=(a_K-rho)/10, ck=max_{2<=m<=14}(a_K-rho*m)/(f(m)-4); check a_K<=5d_K and 0<=ck<=ca. Thus for an omitted nonunit crossing quotient nodes one can subtract its two incidences from this charge before paying the omission cost. Its net coefficient is d_K-2ck_K (+g at K4), which is nonnegative in the enumerated parameters. The expected omission indicator is bounded by x_e because crossing omitted paths are not in the tree. Other thresholds use the parent bound unchanged (K12 with mincut4), with the disjoint-star improvement above.

Let E_B=e_4+g-2 sum_{K=4,6,8,10} ck_K. For B=12,...,26, E_B>=E=E_26=58947764767/353789681850. Apply the parent oriented leaf charge, with the new chi and full core profile, and retain E times the virtual leverage:
```
R4-E sum_virtual w_e >= sum_v G_b + D_B(t)-zeta-theta
                         + eta_B*q - V_B*p,
V_B=E_B+2*slope, eta_B=gamma-V_B,
D_B(t)=sum_K min(rho_K*t,C_K).
```
Indeed the net omission penalty is at most E_B sum_nonunit x_e, so withholding E w_e for virtuals costs at most E_B per virtual. This is stronger than replacing all omissions by e4+g. All constants are computed in metric14_unrestricted82.py using Fraction and the parent leaf formulas. At B26 the minimum G_b is about 0.000666952, V=0.3571198194459241, eta=0.0095468472207426, with positive G_b for all six degrees.

## 4. Series-class compensation

Use the parent metric identity 3(sum h-J0)=(3-A0)+sum R4_i-sum W_C. For a class of r pieces, L>=r, R_i>=a, T=L+sum R_i,
W_C=r/2-A0 L/T+L/T^2-sum_i (T-R_i)R_i/(2T).
For m>=1 nonbeads the withheld credit is E sum_nonbead R_i/T>=E m a/T. Expanding pair products gives sum_{i<j} R_i R_j >= a(r-1) sum R_i - a^2 r(r-1)/2. Substitution bounds W_C-credit by a convex quadratic in z=1/T in [0,1/(L+ra)]. At z=0 its bound is -a(r-1). At z=1/(L+ra), setting y=L/r>=1, the bound is
```
alpha*r-A0 + (A0*a+a^2/2-E*(m/r)*a)/(y+a) + y/[r*(y+a)^2].
```
This decreases with y>=1 (a<1, numerator of first fraction positive), and at y=1 is alpha(r-1)-sigma-g_r-E*m/(8r), g_r=(1/2-1/r)/(1+a)^2. In particular with r=2,m>=1 the credit exceeds eps=1/100. The z=0 bound also satisfies the improved target without needing credit.

A139's bead deficit is delta_i<=max(0,knew/T-bcnew). For r>=3, sum of bead deficits <=max(0,knew/(1+a)-r*bcnew), and g_r minus this is >=0.103 at r=3, increasing in r. So with or without the credit, these classes have slack eps. For r=2 with exactly one bead use the parent charge=61064290715671/2648686547794560. All-bead single classes are handled by the parent direct argument. Otherwise
```
W_C+sum_bead delta_i-E sum_nonbead w_e
 <= alpha(r-1)-sigma-eps+charge*1_{r=2, one bead}.
```
The number of such charged classes is at most 1+sum_nonbead(p_i-1), by the parent incidence tree identities. Consequently it suffices to prove for every nonbead with p>=1
```
R4-E sum_virtual w_e >= alpha-signew*(p-1),
signew=sigma-charge+eps=1200074443036097/3310858184743200.
```
The resulting global lower bound 3-A0+alpha+sigma+eps-charge is >3Rmax. For unsplit p=0 the ordinary root-dependent target 3Rroot[b]-(3-A0) remains, max 227/300. Crucially signew>V_26, so the virtual-path tail is positive.

## 5. All-order tails and finite profile status

The checker evaluates the lower bound bf_B(t)=min G*t+D_B(t)-zeta-theta. At B26, t>=340 passes both the worst p=0 target and the p=1 target; monotonicity handles all larger t,p,q. For each 2<=t<=339,
qtail(t)=min_B max(0,ceil((max(reqmax,alpha+V_B)-bf_B(t))/eta_B)),
ptail(t)=min_B max(1,ceil((alpha+signew-bf_B(t))/(signew-V_B))).
All eta_B and signew-V_B positive. Maximum qtail=9, maximum ptail=11, so only t<=339,q<=8,p<=10 remain. The exact rounded degree-deficit DP, marked forest leaves, root degree, simple unit path capacity, and per-t caps check 23,479,535 abstract profiles: 13,961,413 balanced, 9,433,559 elementary forest, **84,563 residual**. This is a finite reduction, not a proof of the residuals. The finite refinements in progress use full-profile mass partitions, conditional pair probabilities, and root-aware quotients; no count of actual graphs or empirical floating-point inference is made. Local computation used a reconstructed parent module; pinned checkout replay and independent proof review remain due. Neither this note nor the checker asserts internally verified status.
