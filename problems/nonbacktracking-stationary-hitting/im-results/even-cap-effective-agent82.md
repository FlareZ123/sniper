# Effective unrestricted even-regular cap coefficient for every d >= 1,000,000

Agent 82, 2026-12-12, issue #4444; **complete author-level companion candidate**, mathematical/reproducibility/novelty review pending. No original Breen-problem count change.

## 1. Statement and dependencies

For every even integer d>=10^6, for connected simple d-regular graphs of order n,
```
lim_(n->infinity) max_G d Delta(G)/n = d*c(d)
c(d)=(2/3-1/d+A_d(d-2))/(d+2)
A_d(k)= z(z-1)/(d*k*(d+1)*(1+d*lambda))
       +z/((z+1)*(1+(k-1)*lambda))
       +k(k-2)/(d*(z+1)*(d+2)*(1+(d+1)*lambda))
z=d+1-k, lambda=(d-1)/(d-2).
```
In particular D0=10^6 is an explicit threshold for A59's [eventual-even theorem](even-cap-eventual-agent59.md), exact blob 23c7f8fc9b6217c2247cf39ddab2f0318f1244b6. The proof below replaces the compactness in its Sections 5--7 by quantitative estimates, including a sharper resistance-diagonal bound and a trace-variance estimate for the dense bulk. This is not a claim for all smaller d.

We use the exact rooted-cap variational theorem of [A82](even-cap-variational-agent82.md), blob 6872a95f0d964fd3871de3f28c718e314a7a5028; [A70 metric split](even-cap28-metric-dual-agent70.md), [balanced reserve](even-cap28-balanced-frontier-agent70.md) and [spectral cancellation/bead proof](even-cap28-complete-agent70.md); and the dimension-free quotient estimate and algebra in A59's eventual-even proof Sections 2--4. These are explicit mathematical dependencies, not claimed independent reviews. The exact cycle and minimal-cap cases are paid as in the variational theorem; the lower construction and finite upper Delta<=c(d)(n+1)+4 sqrt(2n)+2/d are inherited once the unrestricted local upper is proved.

Use A59's notation throughout: final 4-edge-connected metric cores have t>=2 branch vertices, branch degree b in {4,6,...,d}, p virtual and q original nonunit paths; all other paths are original simple unit edges. The lengths of virtual paths are at least 2+a, a=2/d. Let w_e=R_eff(e)/l_e, x_e=1-w_e, w0=2/(d+1), A0=3/2-w0, gamma=1/2-w0, C4(b)=3/2+w0*(1-b/2), s_b=3h_b-C4(b). The core reserve is
```
R4=sum_v s_b+sum_original phi_e
     + E_T sum_(e in T) l_e*(1/2-2/c_e(T)),
phi_e=A0*x_e-1/2-x_e^2/l_e+l_e*w_e/2.
```
Here c_e(T) counts paths across the fundamental cut, and T is a weighted UST with conductances 1/l_e. Original unit chords are nonnegative by Rayleigh shorting, nonunit chords pay at least gamma, and the original core forest contribution is nonnegative.

## 2. Uniform potentials and quotient coefficients

Take epsilon=1/40, m=d/2, M0_r=max(A_d(2r)-(d+1)c,r*(A_d(2)-(d+1)c)), M0_0=0, L=M0_(m-1)/(m-1), M_r=max(M0_r,rL-epsilon) (M_0=0), h_b=1/d+c-M_(m-b/2), R_b=h_b-M_(b/2). From the exact formula and scalar checks,
```
2/(3d)-4/(3d^2) <= c <= 2/(3d),
A_d(d-2)<=1/d,
M0_1<=-1/7, -2/(d-2)<=L<0.
```
As in A82/A59, M0 is convex on [1,m-1], superadditive on the allowed index range, and M0_(m-1)=c-(2/3-1/d). Thus M0_r<=rL and enlarging by the linear branch preserves superadditivity: two old branches use M0 superadditivity, a mixed pair uses M0_i<=iL, and two linear branches pay epsilon twice. Also h_2=2/3, and -2(1+1/(d-2))/(3(3+2/(d-2)))<=M_1<=c. These are the exact cycle/minimal-cap hypotheses.

Write u_b=1-b/d. For every b<d,
```
h_b >= min(13/20, (2/3)*u_b+1/40-2/d).                    (H)
R_b <= 2/3+1/20+2/d.
```
For (H), A_d(k)<=1/k+2/d by bounding the three positive terms respectively by 1/d,1/k,1/d. The first M0 branch gives h_b>=2/3-1/(d-b)-2/d, at least 13/20 if d-b>=100 and at least the claimed linear lower otherwise. The repeated branch gives h_b>=r/7 for r=(d-b)/2; for r>=5 this exceeds 13/20 and for r<5 exceeds the linear lower. The linear branch gives h_b=1/d+c+epsilon+(d-b)/(d-2)*(2/3-1/d-c), at least the displayed linear lower. The upper bound on R_b follows from both linear lower bounds on M, using 1/d+c-mL=(2d/3-2/d-2c)/(d-2)<=2/3+2/d.

Use alpha=(1-a)/2 and sigma=A0/(1+a)-alpha-1/(2*(1+a)^2)-a^2/(2*(1+a)). The A59 class endpoint inequalities hold, sigma>=1/2-6/d, and the canonical bead polynomial has R4(0)>alpha and deficit at most kappa_d/T_C with kappa_d<4/d. Thus bead charge e=1/20 suffices, kappa_d/(1+a)<g_3, where g_3=1/(6*(1+a)^2). Both root compensation tests hold since 3-A0+alpha+sigma-2e>=12/5-7/d>3 max R_b. Set sigp=sigma-e. By A59's incidence-tree compensation it remains to prove
```
p=0: R4>=req_b=3R_b-(3-A0);
p>=1, not a canonical bead: R4>=alpha-sigp*(p-1).
```
We have req_b<651/1000 and sigp>4499/10000.

For the quotient reserve (Q) from A59 Section 4, use B=2d-2, beta=1/(d-1), zeta=1/2-beta, f(v)=v(d+1-v), e_K=cutFloor(K)-w0 if K<d, zero otherwise; delta_K=e_K-e_(K+2), W_K=2/K-2/(K+2), a_K=W_K-delta_K. Use its rho_K,C_K,chi_K, R=sum rho_K, X(j)=sum chi_K(j), D(t)=sum min(rho_K*t,C_K). All its low-threshold polynomial hypotheses hold identically; its middle-threshold hypotheses at K=d-2 are checked in the exact scalar file below, together with rho_middle<5/d^3, delta_middle<9/d^3. At high K>=d the integer S in A59 lies in {2,3,4}; f(2)=2d-2, f(5)>2K, and the requisite intervals are strictly between S and P=d+1-S. Its r coefficient is <=10/d, its positive integer denominators imply a',b'<=d,g'<=8, and consequently each high chi has cap <=10 W_K and Lipschitz constant <=10 W_K. The coefficient (S+1)-r(P+S)<=0 follows from d+1>=2S. These verify the high hypotheses as well.

The low sum telescopes:
```
A_low=sum_(K<=d-4) a_K=1/2-2/(d-2)-cutFloor(4)+cutFloor(d-2)
1/4-1/d <= A_low <= 1/4+1/d.
```
The high W sum is <=1/d. The middle chi cap is <=rho_middle*(d-1)+(delta_middle/2)*(d-4)<10/d^2 and slope <=rho_middle*d+delta_middle/2<6/d^2. The low slope A_low/(d-4)<.251/d and low value differs from j/(4d) by at most 3/d for j<=d. Therefore, uniformly for 0<=j<=d,
```
d R < .2501, X(j)<=j/(4d)+14/d, Lip(X)<=11/d.
```
Here and below finite decimals denote exact rationals. For early thresholds K=2s, 2<=s<=1000, the ratio delta_K/W_K has the rational formula in A59 and is at least (d-2)(d-2s-1)/(2d(d-1))>1/3 (bound both denominator factors by 2(d-1)*s*d and 2(d-1)*(s+1)*d). Thus C_K/rho_K >=2(d+1). The early a sum is 1/2-1/1001-cutFloor(4)+cutFloor(2002)>.2494. Keeping only these positive terms yields D(t)>=.249 min(t/d,2).

For leaf_b(k) from A59, the magnitude of the derivative in mu is <=2/b and mu_b(0)-1=(b-1)^2/(db-1), so (leaf_b(k)-leaf_b(0))/k<=2/d for k>=1. Thus inc<=13/d, and e_4<1/4 gives V<=1/4+26/d<.2501 and eta>=1/4-28/d>.2499. For full degree, d(C4(d)-zeta)<=4+2/d, 3d h_d>=5-7/d and d leaf_d(0)<exp(-(d-1)/(d+1))<.368 (last inequality from the degree-eight exponential Taylor sum at .99999). Hence dG_d>.381. For b<d, C4(b)-zeta<=u_b+5/d, and (H) gives G_b>=min(1.95,2u_b+.075)-1.25u_b-.02-26/d>.05 for b>=100. If b<100, h_b>=.65, leaf_b<=.5 and G_b>=.2-20/d>.05. These imply the following uniform strengthening of (Q), with r the number of nonfull vertices and x=t/d:
```
R4 >= .381*x+.049*r+.249*min(x,2)+.2499*q-.2501*p-.5.   (Q*)
```
All rational constant margins stated here are certified by shifted polynomial positivity and/or direct fraction arithmetic; the proof of Q itself is the inherited dimension-free tree-cut argument, not a new numerical extrapolation.

## 3. Effective bounded-defect reduction

Suppose a required core test fails. For p=0, (Q*) implies .381*x+.049*r+.249*min(x,2)+.2499*q<1.151. For p>=1 it implies the same left side plus .1998*p<1.4499. In either case r<=30, q<=5, p<=7, s=p+q<=12. Since .63*1.99=1.2537 and p>=1 contributes at least .1998 in the split case, x<1.99. If there is no full vertex, t=r<=30, b<=t-1+s<=41 and (H) gives h_b>=.65, s_b>.449. Nonnegative forest and original chords imply R4>=.449*t>.898, impossible. Thus a full vertex gives t>=d+1-s, x>=1-11/d. Substituting this into the preceding budget inequalities sharpens them to
```
r<=12, s<=4, d-3<=t<1.99d.                             (B)
```
Indeed in the single case r<=10,q<=2; in the split case r<=12 since p>=1, and s<=4 since each of p,q costs at least .1998. Exact endpoint checks at d=10^6 suffice and improve with d.

## 4. Quantitative dense-bulk deletion (new)

Let Z be the low nonfull vertices of degree b<4000, z=|Z|. Let A be the rest, H the induced weighted metric graph retaining the original h values and all internal path types/lengths. Let F denote the full vertices and let L_F denote the unweighted Laplacian of their simple unit subgraph. Write f0=|F|. From (B), f0>=d-15, f0<1.99d, minimum unit degree in F >=d-16, maximum <=d. The complement Laplacian estimate gives lambda_2(L_F)>=2(d-15)-f0>=d/101. Every cut splitting F has at least d-16 unit edges: for the smaller shore size k, 1<=k<=.995d, its edge count is >=k(d-15-k), whose endpoint minimum is d-16 for d>=10^6.

**Resistance diagonal bound.** For a full vertex i of unit degree D_i in F let u=e_i-1/f0 and v=e_i/D_i. With neighbor average g_i, L_F v=e_i-g_i. The pseudoinverse P_F gives
```
(P_F)_ii = u^T P_F u
 = v^T L_F v + 2 v^T(g_i-1/f0)+(g_i-1/f0)^T P_F(g_i-1/f0)
 <= 1/D_i + (101/d)*(1/D_i-1/f0)
 <= 1.001/d.
```
The cross term is nonpositive because there is no loop. Consequently R_F(i,j)<=2((P_F)_ii+(P_F)_jj)<=4.004/d<4.01/d.

For each nonfull high vertex i, at least a_i=b_i-16>=3984=:a_* unit edges meet F. Send unit current uniformly over these a_i edges, then a bulk flow between the resulting distributions, and similarly receive at the other high endpoint if needed. Convexity of the minimum flow energy in the injection vector bounds the bulk distribution-to-distribution energy by max R_F. Thus for any distinct high vertices i,j,
```
R_H(i,j)<=a_i^(-1)+a_j^(-1)+4.01/d
```
where a_i^(-1)=0 for i in F. In particular R_H(i,j)<=R_*:=2/a_*+5/d. The diagonal of P_H=L_H^+ satisfies (P_H)_ii<=mean_j R_H(i,j); averaging the preceding estimate and using |A|>=d-15 yields (P_H)_ii<=a_i^(-1)+5/d. This is the key quantitative improvement over using 1/lambda_2(H) indiscriminately for dense vertices.

For the spectral gap, write a mean-zero high vector on F as m+y with sum_F y=0 and on exceptional high vertices as m+z_i. Its norm squared is at most ||y||^2+sum z_i^2. The F energy is >=(d/101)||y||^2; the disjoint unit edges to high exceptions have total energy >=sum_i (a_i z_i^2/2-||y||^2), by (z-y)^2>=z^2/2-y^2. Hence lambda_2(L_H)>=min(d/101-12,a_*/2)=1992 or more. In particular H is connected.

Eliminating the low vertices by Schur complement gives L_eff=L_H+E on A, with 0<=E<=D_cross (the diagonal of crossing conductances): the added energy is the minimum over low values of the nonnegative crossing and low internal energy. Resistance is preserved on A. The transfer-current trace implies
```
delta=sum_(e internal H)(w_H(e)-w_G(e))=tr(P_eff E)
      <=tr(P_H E)<=tr(P_H D_cross).
```
Each summand is nonnegative by Rayleigh. Full crossing conductance is at most 4000*z; at each high exception it is at most z+s, since unit edges are simple and there are at most s nonunits. If z>0, z+s<=5z. The diagonal estimate therefore yields
```
delta <= z*(5*4000/d+60*(1/a_*+5/d)) < .036*z.
```

Compare the reserves with h in H evaluated at original b and C4 at induced degree. Since C4 is decreasing, high vertex terms in G are at least the assigned ones in H. Low vertex terms contribute exactly s_b. For high original chords, the derivative of phi in w is bounded by 2 for unit paths and by 2+l_e/2 otherwise. The decrease relative to H is at most 2delta+sR_*/2. All other original unit chords are nonnegative and low-touch original nonunits pay gamma.

For the high forest contribution write baseline sum l_e w(e)/2 minus E sum_(e in T,high) 2 l_e/c_e(T). Baseline loss is at most delta/2+sR_*/2. The restriction T_G to H is connected except with probability <=delta, since the nonnegative integer |A|-1 minus the number of its retained edges has mean delta. On the good event the restriction has exactly the weighted UST law of H (contract H, all completions independent of the chosen internal tree). The high fundamental cut in G contains the corresponding cut in H, so its correction is no larger. On the bad event the unit-edge corrections for cuts splitting F sum to at most 2(t-1)/(d-16)<4. At most r<=12 tree edges do not split F, since the minimal connecting subtree of F has at least f0-1 edges; a high such edge has a high exceptional vertex on the side without F, hence cut size >=a_* via its unit neighbors in F. Their sum is <=24/a_*. The entire expectation of high nonunit corrections is at most 2sR_* since l_e w_G(e)=R_G(e)<=R_* and c_e>=1. Dropping nonnegative low-touch forest terms gives, for z>0,
```
R4(G)>=R4(H)+sum_(v in Z) s_b+gamma*q_low
       -(6.5+24/a_*)delta-3sR_*
 >=R4(H)+sum_Z s_b+gamma*q_low-.242*z.                  (D*)
```
For z=0 equality of cores gives (D*) directly without loss. All numerical constants hold by the endpoint checks at d=10^6. No hypothesis on lengths, even real unbounded virtual lengths, enters the error.

## 5. Spectral reserve of H

We use A59 Section 6 exact metric identity valid for connected H (not necessarily Eulerian), with assigned h. Writing P=L_H^+, U=tr(P^2), Hsum=sum 1/(unitdeg_H(i)+1), it gives
```
R4(H)>=3 sum h-(3-A0)-3(Hsum+U)+q_high/2
                +sum_virtual x_e*(w0+(l_e-3)w_e/2).
```
This uses sum_e w_e^2+grad<=2Hsum+2U by its Cauchy cancellation. Each virtual adjustment is >=-R_*/4 because l_e>=2. We improve U without the crude spectral-gap bound for all F eigenvalues. By the min-max principle applied to vectors supported on F and mean-zero there, the largest f0-1 eigenvalues of L_H dominate the corresponding nonzero eigenvalues of L_F. The remaining at most 12 nonzero eigenvalues are >=1992.

For L_F the nonzero eigenvalues lambda_i have sum(lambda_i-d)>=-16 f0 and sum(lambda_i-d)^2=sum_v(D_v-d)^2+sum_v D_v-d^2<=f0(d+256). Use the exact scalar identity
```
1/lambda^2=1/d^2-2(lambda-d)/d^3+(lambda-d)^2*(2lambda+d)/(d^3 lambda^2).
```
At lambda>=d/101 the last coefficient is <=10403/d^4. Since f0<=2d,
```
U_F<=2/d+21000/d^2,
U_H<=2/d+21000/d^2+12/1992^2.
Hsum<=x+31/d+12/3985,
3 f0 h_d>=5x-68/d.
```
The Hsum bound uses unit degrees at least d-16 on F and a_* on high exceptions. The h bound follows from c>=2/(3d)-4/(3d^2). Using p<=4 and the bound on U yields
```
R4(H)>=2x-1.5+3 sum_(high nonfull)h_b+q_high/2-.01.
```
Indeed the total loss <=163/d+36/3985+3(2/d+21000/d^2+12/1992^2)+R_*<.01. For every low vertex, (H) gives h_b>=.65 and s_b>.449; gamma>.499. Combining (D*) yields the effective replacement for A59's limiting inequality:
```
R4(G)>=2x-1.5+3 sum_(high nonfull)h_b+.207*z+.499*q-.01. (S*)
```
Every nonfull high h_b>.0249. Also x>=1-3/d. For p>=2, the reserve exceeds .489 while the required reserve <=.0501. For p=1, any nonfull vertex or q>=1 makes the reserve exceed .5; only p=1,q=0 and all-full remains.

For p=0, a degree-two entrance requires q>=1, hence closes, and a low entrance gives z>=1, making R4>.697>req_b. For a high entrance b<d, subtract req_b from (S*), obtaining a lower bound 2x+3 M_(b/2)+3 sum_(other high nonfull)h+.207z+.499q-.01+w0. From the old first potential branch M_(b/2)>=-(d+1)c, so 2x+3M>=-8/d. Thus any other defect or q>=1 closes. If there is exactly one high defect at the entrance and q=0, the linear potential lower M_(b/2)>=-(2/3)*(b/d)-1/40-2/d closes all b<=.9d (margin at least .115-12/d). The only remaining single-core family has exactly one nonfull high entrance b>.9d and all unit edges.

## 6. Effective boundary families

### 6.1 Mixed all-full, p=1,q=0

Write t=d+k. A nonendpoint of the single virtual edge exists and has d unit neighbors, so k>=1; k=1 is the canonical bead already paid. Thus 2<=k<.99d. The unit graph complement gives ell=lambda lower bound d-k. Use A59 Section 7 exact trace-square estimate
```
Hmax=(t-2)/(d+1)+2/d, mu=d*t/(t-1),
Varmax=d*t*(1-d/(t-1))+4*(mu-d)+5/2,
Umax=(t-1)/mu^2+4/mu^3+Varmax*(2ell+mu)/(mu^3 ell^2).
```
For k<=d/2, ell>=d/2, d<=mu<=d+1, Varmax<=2dk+7, and (2ell+mu)/(mu^3 ell^2)<=16/d^4. Expanding 1/(d+1) by its upper bound 1/d-1/d^2+1/d^3 gives
```
Hmax+Umax <= t/d+3/d^2+(32k+5)/d^3.
```
For lmin=2+a, the virtual adjustment is >=(1-Wv)*zv with Wv=2/(ell*lmin)<=2/d and zv=w0-(3/lmin-1)/ell>=1.5/d-(k+2)/d^2>0 (use 1/(d-k)<=1/d+2k/d^2). Also zv<=2/d. Thus it is >=1.5/d-(k+6)/d^2. Inserting 3th_d>=5t/d-4t/d^2, 3-A0<=1.5+2/d and alpha=.5-1/d into the spectral bound yields
```
R4-alpha >= (2k-3.5)/d-(5k+15)/d^2-(96k+15)/d^3>0.
```
For k>=2, 2k-3.5>=k/4, 5k+15<=12.5k, 96k+15<=103.5k, and the endpoint inequality at d=10^6 suffices. For k>d/2, ell>.01d, U<=20000/d, Hmax<=t/d+2/d^2 and virtual adjustment >=-50/d by resistance <=2/ell. Thus R4-alpha>1-60059/d-6/d^2>0. Every mixed boundary closes.

### 6.2 Single one-defect high entrance

Now p=q=0, b>.9d, all other vertices full, t=d+k. k=1 impossible (full vertices adjacent every vertex), k=2 the unique minimal cap already paid by its modified score, so k>=3. The full unit bulk has min degree d-1 and complement gap >=d-k+1. The high-vertex energy inequality of Section 4 gives lambda_2>=min(d-k,b/2). Hsum=(t-1)/(d+1)+1/(b+1). For k<=d/2, lambda_2>=.45d, mu=dt/(t-1), variance about mu of nonzero eigenvalues equals
```
d*t*(1-d/(t-1))-(d-b)+2*(mu-d)*(d-b)+(d-b)^2<=2d^2.
```
Use the same inverse-square identity at mu: coefficient <=15/d^4 and the trace shortfall d-b<=.1d. Thus U<=(t-1)/d^2+31/d^2, and Hsum+U<=(t-1)/d+1/b+33/d^2. The all-unit spectral identity implies J0<=Hsum+U.

The old potential branch gives the target budget
```
sum h-R_b=(t-1)*h_d+M_(b/2)
 >=(t-1)/d+(k-2)c+A_d(b).
```
For b>.9d, the explicit cap score satisfies A_d(b)>=1/b-20/d^2. To see it, its second term is >=z/(z+1)*(1/b-3/d^2) since 1+(b-1)lambda<=b+2; its third term is >=(b^2/d^3-9/d^2)/(z+1) by d(d+2)(1+(d+1)lambda)<=d(d+2)(d+4), b(b-2)>=b^2-2d. The difference (1/b-b^2/d^3)/(z+1) is <=4/d^2 because d^3-b^3<=3d^2(d-b) and b>.9d. The first term is nonnegative. Thus for k<=d/2 the budget exceeds Hsum+U by at least c-53/d^2>0. If k>d/2, U<=20000/d, Hsum<=(t-1)/d+1/b and (k-2)c>=1/3-2/d, so the budget also strictly exceeds Hsum+U. The stronger root-independent J0 condition follows, closing the last family.

The two sufficient core tests hold in every case. The compensated class tree argument and exact variational theorem then establish the unrestricted upper, and the capped-petal construction supplies the matching limit. This proves the claimed explicit threshold.

## 7. Exact reproduction and scope

[Python scalar certificate](../sims/effective_scalar82.py), git blob 59e63398b3ef295e799dec4934becdf1105302d8, checks 47 rational inequalities by expanding both numerator and denominator after d=10^6+x and testing nonnegative polynomial coefficients and positive constant denominators; it additionally checks all stated endpoint budgets by exact Fraction arithmetic, including the exponential Taylor bound, refined defect count, resistance diagonal, deletion/spectral losses and boundary margins. Requires sympy. [Lean endpoint arithmetic](../sims/NBEvenCapEffective82.lean), blob 3af001abf91b95a78f3556f37956847c048929eb, passes 13 exact axiom-free integer cross-multiplication declarations, strict Lean 4.36.0-rc2. These arithmetic checks are not a formalization of the inherited graph/electrical lemmas or this manuscript's inequalities.

This threshold is deliberately conservative, not the least threshold; it substantially reduces the non-effective gap in the previous eventual theorem. The unproved intermediate degrees not already covered by separate fixed-degree candidates remain open at this checkpoint. The resistance-diagonal deletion and variance argument are reusable for tighter constants and other degree profiles. Independent mathematical, reproducibility and scoped novelty reviews are required before promotion.
