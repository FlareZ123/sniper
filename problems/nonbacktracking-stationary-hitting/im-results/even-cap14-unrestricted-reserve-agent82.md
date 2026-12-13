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

## 6. Stronger finite bounds: 1,911 residual profiles before entrance contraction

The following refinements are included in [metric14_unrestricted82.py](../sims/metric14_unrestricted82.py). All comparisons in the local implementation use Fraction or directed integer rounding. The checked-out adapter requires a separate replay; do not identify a local reconstructed-module computation with a CI run.

### Nonunit and virtual-path improvement

Deleting any single nonunit path of length l leaves alternative terminal resistance R>=a=1/7, by the parent endpoint-degree argument. Thus x=l/(l+R)<=l/(l+a). For 0<=z<=1, D_e-z*x is concave in x; its value at x=0 is (l-1)/2>=1/2. At x=l/(l+a) its difference from the l=2 endpoint value is
```
-(l-2)*(245*l*z-1953*l+35*z-34)/(75*(7*l+1)^2) >=0.
```
Consequently D_e-z*x>=61/150-14*z/15, sharper than gamma-z.

Class compensation in section 4 uses only E*m*a/T, not E times the full virtual leverage. Withhold E*y_i where y_i=a/T<=w_i and y_i<=1/16. Then z*x_i+E*y_i<=z+max(0,E-z)/16. This also improves the elementary forest test to cost E/16 per virtual incidence. The earlier uniform bound and tails remain valid. The stronger coarse tests close 44,062 more profiles, leaving 40,501; finite cut refinement leaves 25,211.

### Defect-budget chain packing

Set u=2(J+s), where J=sum(14-b)/2 and s=q+p. For selected fundamental cuts of size <=K, separate smaller shores of mass <=S(K+u), where S(z)=max({0} union {m<=7:f(m)<=z}). The complementary large-shore quotient has leaves of mass >=15-S(K+u) if S(K+u)<7; otherwise take all selected edges and use minimum leaf mass 1 (K<14) or 2 (K>=14). Each leaf mass m costs at least max(0,f(m)-K) of the defect budget. A finite integer knapsack finds minimum mass of L leaves with a specified budget; masses above 15 need not be used in the minimization.

Every contiguous interval of a degree-two chain has boundary <=2K. Put S=S(2K), and d_min=min_{S<m<15-S}(f(m)-2K), or infinity if no forbidden integer mass. Give each quotient node its nonnegative integral defect budget j_X=sum(14-b+k). Concatenate the tokens of the degree-two nodes on all chains in arbitrary chain order, preserving order within each chain. Mark the node containing every d_min-th token (if d_min finite). There are M<=floor(u_chain/d_min) distinct marked nodes. Any forbidden-mass interval on a chain has at least d_min tokens and hence a marked node. Unmarked segments therefore satisfy the zero-defect forbidden-difference rule, which the parent exact prefix-position DP handles. The marked nodes consume at least M mass and split the chains at most M times. The leaf budget is at most u-M*d_min. With L leaves, U<=L-2 branch nodes, minimum leaf mass B_L, and A=t-B_L-U-M, the number of large cuts is at most
```
L+U+M+chaincount(A,L+U-1+M,S)-1.
```
Maximize over M,L; one may take largest feasible U since increasing U by one costs one mass, creates one more available chain, and decreases the maximum unmarked node count by at most one (remove an end node if necessary). This is a joint defect constraint, not a separately reusable full u on every chain. It closes the 25,211 frontier to 11,036.

For expected two-vertex shores at K>=14, a pair with both vertices full degree and no nonunit incidence is an ordinary unit pair, cut size26; the parent conditional-tree bound gives P0=((26-max(1,26w0-1+w0))/25)^25. Weighted inclusion probabilities of internal tree edges sum to t-1. Every other pair touches at least one of <=J+2s defective vertices, and equal-size smaller shores in a tree are disjoint. Thus their count is <=J+2s, and the total expected two-shore count is at most P0*(t-1)+J+2s (just J+2s if K<26). Take the minimum with the parent general conditional expectation. For t<4 there is no smaller two-shore; at t=4 choose one orientation of each equal-half split.

### Threshold hybrid and resistance-aware class bonus

At each threshold choose separately the better upper affine correction A_K+z_K*sum_nonunit x (choose by A_K+z_K*s). The candidates are (i) the exact finite cut count/partition bound, with K4 penalty P(D) from section 1 and special q4=1,2 cases, and (ii) the all-order quotient-discharge bound with maximum total chi via exact integer knapsack over defect j=(14-b)/2 and incidence k, budgets J,2s. The latter uses ceil(10^7 chi) costs; allowing unbounded copies except for the budgets safely enlarges the feasible set. At K16 also use the parent overlapping-star bound; for K>=14, d_K=0, floor the upper bound divided by W_K to an integer before multiplying by W_K. The affine intercept from the all-order bound is max(0,rho*t-C)+max sum chi. The exact finite bound uses
```
Pmin(t,N;c) >= (N-1)*(14-c)+max(0,f(1+t-N)-c) if t-N<14,
Pmin(t,N;c) >= max(0,N-floor((t-N)/14))*(14-c) otherwise,
```
where Pmin is minimum sum max(0,f(m_i)-c) over N positive masses summing to t. The first is concavity on [1,14], the second counts nodes of mass >=15. For K4 use c=4,8 with the two nonnegative coefficients of P(D); other low thresholds use c=4. Subtract the full budget u before taking each positive part. The convex chord of max(0,A_K+(d_K+g_K)N_K) on [0,s] produces the affine nonunit cost. All upper bounds remain valid for arbitrary lengths.

A sharper virtual cost follows from an alternative resistance bound. If a virtual edge crosses a cut of size <=K, K=4,6,8,10,12, remove that edge; the terminal degrees are <=13, and the cut size is <=K-1. Subdivide long paths into segments of length >=1, preserving the number crossing the cut, then contract all vertices other than the terminals on each side and shorten to unit resistances. Add missing terminal-side conductance to saturate degree13. Enumerate direct terminal edge d in {0,1}, crossing edges x from u to the other shore excluding v, y from v to the other shore excluding u, and z=K-1-d-x-y between the shore vertices (a smaller cut is covered by adding conductance). With A0'=13-d-x, B0'=13-d-y, A=A0'+y+z, B=x+B0'+z, det=AB-z^2, the effective conductance is
```
d+A0'+x-(A0'^2*B+2*A0'*x*z+x^2*A)/det.
```
The exact reciprocal minima for K=4,6,8,10,12 are r_K=6/17,3/13,2/11,3/19,6/41 respectively. This bound applies to each final core virtual edge's alternative terminal resistance R_i (subsequent exact exterior reductions preserve R_i). Let a_i be the largest of a and these floors applicable to the edge, so R_i>=a_i. A virtual edge with baseline a_i=r_K cannot incur omitted charges at smaller thresholds unless its actual resistance supports a stronger baseline. For a bead use only a as its baseline.

Set lambda=43/200. Strengthen the core reserve by adding lambda*(a_i-a) for each nonbead virtual incidence, while withholding only E*a/T. The class inequality required in section 4 still holds with the extra bonuses:
```
W_C+lambda*sum_nonbead(a_i-a)-E*m*a/T
 <= alpha*(r-1)-sigma-eps      (m>=1).
```
For fixed other R_j and L, W_C is a convex quadratic in 1/T; withhold E*m*a/T and add fixed bonuses without changing convexity. Iterating endpoints gives either all R_i=a_i, or one R_i tending to infinity. In the latter case the bound is at most -(r-1)*a+lambda*r*(6/17-a)<0, below the desired positive target. At all baselines write S=sum a_i, U=sum a_i^2. The L-derivative of W_C-E*m*a/T is
```
-(A0*S+1+U/2-E*m*a-2*S/T)/T^2<0
```
because T>=2 and A0>1, A0-1>E, m*a<=S. Set L=r. For r=2 enumerate one or two nonbead baselines and check the claimed bound directly. For r=3,4 enumerate every baseline vector and check W_C+lambda*sum(a_i-a)<=W_C(a,...,a); this suffices even without withholding because g_r minus the parent total bead deficit exceeds eps. For r>=5, putting b=6/17, Bmin=r+(r-1)*a, Tmax=r*(1+b), the derivative satisfies
```
-dW_C/dR_i >= [Bmin^2/2+(r-1)*a^2/2+2*r/Tmax-A0*r]/Tmax^2 >= lambda
```
at L=r for all baselines in [a,b]. The last numerator minus lambda*Tmax^2 equals 734997*r^2/2832200-1117*r/735+34/23; shifting r by 5 leaves all three coefficients positive. Integrate along coordinate segments from (a,...,a). For r>=3 retain the original bead-slack argument. For r=2 with a bead add the parent charge. The all-bead case is unchanged. Hence the same signew and global target apply.

For a nonbead virtual edge at level K let Z_K=sum_{j>=K}z_j. Its net cost is at most
```
Z_K+max(0,E-Z_K)/16-lambda*(r_K-a).
```
Take maximum over five levels and E/16 for no low-cut eligibility. Original nonunits use 61/150-(14/15)*sum z_j. This avoids charging every virtual edge at K4 with no class compensation. The resistance-aware coarse pass leaves 2,639 of the 11,036 profiles; the threshold hybrid leaves **1,911**. These are bounded abstract profiles, not graph counterexamples. The positive all-order signs and earlier tail bounds are unchanged.

## 7. Root-degree-two target-star contraction credit

For an unsplit p=0 core with q=1 and entrance degree2, the root lies on the sole original nonunit path. If l=2, the root a is its midpoint, terminals u,v, and the alternative unit network has effective resistance R>=1/7. In the unmodified electrical unit flow a->u the direct current is P=(1+R)/(2+R) and the remaining unit port currents are (1-P) times the alternative unit v->u flow f. Take the divergence-free cycle vector z consisting of unit flow along u-a-v and the reverse alternative unit flow; orient to match the direct target port. Its squared norm is 2+R. The scalar product with the star-restricted incoming vector is P-(1-P)*sum_{edges at u} f_e^2 >= 1/(2+R), since sum_all f_e^2=R. The target-star contraction identity gives squared-score loss at least delta/(1+delta) times the squared projection onto the cycle space (delta=1/12). The same holds at v. Therefore the threefold loss on these two distinct targets is >=6/[13*(2+R)^3]=(3/52)*x^3, x=2/(2+R)<=14/15.

The improved original nonunit credit D_e-z_omit*x+(3/52)*x^3 is concave on [0,14/15], since its second derivative is -1+(18/52)*x<0. Both endpoint values exceed
```
61/150-(14/15)*z_omit+686/14625,
```
with equality at x=14/15. For l>=3 the stronger nonunit endpoint estimate gives D_e-z_omit*x>=1377/2420-(21/22)*z_omit: subtracting this from the l>=3 endpoint yields
```
-(l-3)*(16170*l*z_omit-131299*l+2310*z_omit-2587)/(7260*(7*l+1)^2)>=0.
```
For 0<=z_omit<=1 the latter bound exceeds the displayed l=2 improved credit by at least 817111/7078500-7/330>0. Thus the credit 686/14625 is uniform over all lengths, with no change to class compensation or any other entrance. This uses actual target-star loss, not an assumed independent spanning-tree distribution.

Adding this exact credit to the finite margins closes 206 of the 212 residual profiles of the form (t,0,2,J,1). The six still requiring separate arguments are (15,0,2,0,1), (16,0,2,0,1), (17,0,2,0,1), (18,0,2,0,1), (77,0,2,5,1), (78,0,2,5,1). Total frontier at this checkpoint: **1,705**. This is not a complete unrestricted d14 proof.
