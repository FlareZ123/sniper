# Explicit unrestricted even-degree threshold 10,000

Agent 59, issue #4444, 2026-12-12. **Complete author-level companion candidate; independent mathematical, reproducibility, and scoped novelty reviews pending.** No original-problem count change.

## Statement and dependencies

For every even integer d>=10000, the capped-petal construction is exactly sharp among all connected simple d-regular graphs:

    lim_(n->infty) max_G d Delta(G)/n = d*c(d),
    Delta=K_hit-K_tr,
    c(d)=(2/3-1/d+A_d(d-2))/(d+2),
    A_d(k)=z(z-1)/(d*k*(d+1)*(1+d*lambda))
           +z/((z+1)*(1+(k-1)*lambda))
           +k*(k-2)/(d*(z+1)*(d+2)*(1+(d+1)*lambda)),
    z=d+1-k, lambda=(d-1)/(d-2).

The finite upper is Delta(G)<=c(d)(n+1)+4 sqrt(2n)+2/d. This improves the sufficient threshold 10^6 in [A82's effective theorem](even-cap-effective-agent82.md), blob 21adb71323f826e277ea05c76cb8d1d353f45e73, by two orders of magnitude. It does not assert a result for the smaller degrees not covered by other certificates.

We use the exact rooted-cap variational theorem of [A82](even-cap-variational-agent82.md) (6872a95f0d964fd3871de3f28c718e314a7a5028), [A70 metric split](even-cap28-metric-dual-agent70.md) (17dcf327d03eabf4d27b6ff149426ec0c6fc7e6c), [balanced reserve](even-cap28-balanced-frontier-agent70.md) (838a4f561d755dd59b22ba17cfb35efdc971ee16), [bead and spectral cancellation](even-cap28-complete-agent70.md) (a63bb2c42d4249239dc40e7064ce1156ba316555), and [A59's dimension-free quotient estimate and eventual proof](even-cap-eventual-agent59.md) (23c7f8fc9b6217c2247cf39ddab2f0318f1244b6). A82's effective proof supplies the Schur/tree comparison and near-clique estimates, with improvements below. These are explicit mathematical dependencies, not independent reviews. No finite degree extrapolation is used.

## 1. Potentials and stronger quotient budget

Use the notation of A59 Sections 2--4 and A82 Sections 2--3. Let epsilon=1/40, m=d/2, M0_r=max(A_d(2r)-(d+1)c,r*(A_d(2)-(d+1)c)), M0_0=0, L=M0_(m-1)/(m-1), M_r=max(M0_r,rL-epsilon), M_0=0, h_b=1/d+c-M_(m-b/2), R_b=h_b-M_(b/2). The scalar certificate below verifies uniformly for d>=10000:

    2/(3d)-4/(3d^2)<=c<=2/(3d), A_d(d-2)<=1/d,
    M0_1<=-1/7, -2/(d-2)<=L<0.

A82's exact convexity and endpoint identity for M0 imply M0_r<=rL and M0_(m-1)=c-(2/3-1/d), so the linear maximum preserves superadditivity: for an old and a linear branch use M0_i<=iL; two linear branches pay epsilon twice. Also h_2=2/3, and L-epsilon>=-2/(d-2)-epsilon ensures the cycle lower bound on M_1, while M_1<0<=c. Minimal caps are paid by the variational theorem. Write u_b=1-b/d. The estimates from A82's Section 2 remain valid at d>=10000:

    h_b >= min(.65,(2/3)*u_b+.025-2/d)  (b<d),
    R_b <= 2/3+.05+2/d,
    M_(b/2) >= max(-(d+1)c,-(2/3)*(b/d)-.025-2/d).       (H)

Indeed A_d(k)<=1/k+2/d, so the first old branch gives h_b>=2/3-1/(d-b)-2/d, the repeated branch gives h_b>=(d-b)/14, and the linear branch gives the displayed linear lower. The first is >=.65 for d-b>=100 and exceeds the linear lower otherwise, and the repeated one does so for d-b>=10 and smaller d-b respectively. The root upper follows by adding the two linear potential lower bounds. The last M bound follows from the positive cap score and L=(c-2/3+1/d)/(d/2-1); in fact c>=1/(3d) suffices for L>=-4/(3d). All finite decimals in this proof are exact rationals.

For a final loopless 4-edge-connected metric core let t be order, b original branch degrees, p virtual paths and q original nonunit paths. All other paths are original simple unit edges. Put a=2/d, w0=2/(d+1), A0=3/2-w0, gamma=1/2-w0, C4(b)=3/2+w0*(1-b/2), s_b=3h_b-C4(b), alpha=(1-a)/2 and sigma=A0/(1+a)-alpha-1/(2*(1+a)^2)-a^2/(2*(1+a)). Let R4 denote the A59/A70 core reserve:

    R4=sum_v s_b+sum_original phi_e+E_T sum_(e in T) l_e*(1/2-2/c_e(T)),
    phi_e=A0*(1-w_e)-1/2-(1-w_e)^2/l_e+l_e*w_e/2,
    w_e=R_eff(e)/l_e.

T is the weighted UST, c_e(T) counts paths across the fundamental cut, original chords are nonnegative (original nonunits pay gamma), and the original core forest summand is nonnegative. From the exact class endpoint and canonical bead polynomial checks, sigma in [.5-6/d,.5], bead deficit <=kappa_d/T_C with kappa_d<4/d and kappa_d/(1+a)<g_3=1/(6*(1+a)^2). **Use charge e=2/d**, not a fixed positive charge. A size-two single bead deficit is <e, and the two root compensation inequalities follow from 3-A0+alpha+sigma-2e>=2.5-11/d>3 max R_b. Set sigp=sigma-e>=.4992. The A59 incidence tree argument requires only

    p=0: R4>=req_b:=3R_b-(3-A0) <= .6506,
    p>=1, not a canonical bead: R4>=alpha-sigp*(p-1).       (T)

Here the p=0 marked entrance b can be 2, in which case q>=1.

We sharpen the dimension-free quotient bound (A59, Section 4). For B=2d-2, beta=1/(d-1), zeta=1/2-beta, f(v)=v(d+1-v), e_K=cutFloor(K)-w0 if K<d, zero otherwise, delta_K=e_K-e_(K+2), W_K=2/K-2/(K+2), a_K=W_K-delta_K, use the same rho_K,C_K,chi_K; R=sum rho_K, X(j)=sum chi_K(j), D(t)=sum min(rho_K*t,C_K). All low-threshold polynomial hypotheses hold identically; all middle-threshold ones hold by exact shifted polynomial checks, including rho_mid<5/d^3, delta_mid<9/d^3. At high K>=d the integer S in A59 is in {2,3,4} and P=d+1-S, rr=2(S+1)/(d+1+2S)<=10/d. The high threshold charge is

    chi_K(j)=W_K*max(min(rr*a'*j,rr*(d-2)),
                     min(rr*b'*j,rr*(P-S-1)),
                     min((1-rr)*g'*j,(1-rr)*2*S)).

Its three slope parameters are maxima of (d-v)/(f(v)-K) on 2<=v<d, (P-v)/(f(v)-2K) on S<v<P, and v/(f(v)-2K) on S<v<=2S. The denominators are positive by the defining S and concavity/symmetry of f. Since f(2)=f(d-1)=2d-2 and f(S+1)=f(P-1), and 2S<P, these maxima satisfy

    a' <= d/(2d-2-K),
    b' <= d/(f(S+1)-2K),
    g' <= 8/(f(S+1)-2K).

Thus the Lipschitz constant is bounded by 10 W_K*(1/(2d-2-K)+1/(f(S+1)-2K)). For the first denominators, and separately for each of the three S values for the second denominators, there is a list of distinct positive even integers, of size <=d; its reciprocal sum is at most H_d/2, where H_d is the harmonic sum. As W_K<=4/d^2, the entire high Lipschitz constant is <=80 H_d/d^2. The high cap is still <=10 W_K and the coefficient (S+1)-rr*(P+S)<=0 since d+1>=2S.

The low sum A_low=1/2-2/(d-2)-cutFloor(4)+cutFloor(d-2) is in [.25-1/d,.25+1/d], and low slope A_low/(d-4)<.251/d. Low value differs above from j/(4d) by at most 3/d. Middle cap <=10/d^2 and slope <=6/d^2 follow from a',b'<=d there, rho_mid<5/d^3 and delta_mid<9/d^3. High W sum <1/d. Using the sharper high slope bound, H_10000<=15 by dyadic blocks, and decreasing H_d/d, obtain

    d R < .251, X(j)<=j/(4d)+14/d, Lip(X)<.375/d.          (Q1)

For early K=2s, 2<=s<=1000, the exact ratio delta_K/W_K is >=(d-2)*(d-2s-1)/(2d(d-1))>1/3. Hence C_K/rho_K >=2(d+1). The early a sum is 1/2-1/1001-cutFloor(4)+cutFloor(2002)>.2494. Retaining those terms gives D(t)>=.2493 min(t/d,2). All these uniform scalar inequalities are checked after d=10000+x, x>=0.

The leaf term is leaf_b(k)=max(0,2/b-beta)*((b-mu)/(b-1))^(b-1), mu=max(1,(b-k)*(b+d-2)/(db-1)). Its magnitude of derivative in mu is <=2/b and mu_b(0)-1=(b-1)^2/(db-1), so (leaf_b(k)-leaf_b(0))/k<=2/d for k>=1. Therefore inc<=2.375/d, V=e4+2 inc<=.25+4.75/d<=.2505, eta=min(gamma-e4,1/2)-2 inc>=.25-6.75/d>=.2493. Here 0<e4<.25. For the full degree, d(C4(d)-zeta)<=4, 3d h_d>=5-4/d, and d leaf_d(0)<exp(-(d-1)/(d+1))<.368 (degree-eight Taylor lower bound at .9998). Hence dG_d>.3805, where G_b=3h_b-(C4(b)-zeta)-leaf_b(0)-R-X(d-b). If b<d and b>=100, then G_b>=min(1.95,2u_b+.075)-1.25u_b-.02-26/d>.05. If b<100, h_b>=.65, leaf<=.5 and G_b>=.2-20/d>.05. Since .05>=.0499+.3805/d, for r nonfull vertices and x=t/d the inherited quotient theorem gives the stronger uniform estimate

    R4 >= .3805*x+.0499*r+.2493*min(x,2)+.2493*q-.2505*p-.5.  (Q*)

## 2. Bounded defects

Suppose a core fails (T). In the single case p=0, the positive terms in (Q*) sum to <1.1506. In the split case move the p term across, so

    .3805*x+.0499*r+.2493*min(x,2)+.2493*q+.2487*p < 1.5.

This uses sigp>=.4992 and alpha+sigp+.5<=1.5. Both cases imply r<=30 and s=p+q<=6; x>=1.99 is impossible by substitution (using p>=1 in split). If no full vertex exists then t=r<=30, each degree b<=t-1+s<=35 (simple units and at most s nonunit paths), h_b>=.65 and s_b>=.45; therefore R4>=.45*t>=.9, a contradiction. So a full vertex gives t>=d+1-s, and x>=1-5/d. Substitute this into the budgets. The exact endpoint inequalities then imply

    r<=12, s<=3, d-2<=t<1.99d,  and for p=0: r<=10,q<=2.   (B*)

For example in the split case r=13 would require .6298*(1-5/d)+13*.0499+.2487>1.5, and s=4 would require .6298*(1-5/d)+4*.2487>1.5. The single bounds follow analogously. There is no order cutoff other than (B*) on hypothetical failures.

## 3. Adaptive deletion and direct pseudoinverse diagonal estimates

Let F be the set of full vertices and L_F the unweighted Laplacian of their simple unit subgraph. Write f0=|F|. From (B*), f0>=d-14, min unit degree in F >=d-15, max <=d. The complement bound gives lambda2(L_F)>=2(d-14)-f0>=d/140. Every cut splitting F has at least d-15 unit edges: for the smaller shore size k, 1<=k<=.995d, its edge count is >=k(d-14-k), whose endpoint minimum is d-15. Moreover 2(t-1)/(d-15)<4.

For full vertex v of unit degree D_v let g_v be its uniform neighbor vector in F, and u_v=e_v-1/f0 (here 1/f0 denotes the uniform vector). The identity L_F e_v/D_v=e_v-g_v and expansion of the pseudoinverse quadratic form yield

    (P_F)_vv <= 1/D_v+(140/d)*(1/D_v-1/f0) < 1.016/d.

The cross term is nonpositive because g_v(v)=0. Thus R_F(v,w)<=2((P_F)_vv+(P_F)_ww)<4.064/d.

**Adaptive deletion rule.** If there is no nonfull vertex of degree <50, delete nothing (Z empty). Otherwise delete precisely the nonfull vertices Z of degree <300, including at least one of degree <50. Write z=|Z| and H for the induced metric graph on A=V minus Z, with original h at retained vertices and C4 evaluated at induced degree. Each retained exceptional vertex i has a_i>=b_i-15 original unit neighbors in F. In the no-deletion case a_i>=35; in the deletion case a_i>=285. Sending unit current uniformly over these a_i edges, then a bulk flow between the resulting distributions, bounds the resistance between any two vertices of H by

    R_H(i,j)<=1/a_i+1/a_j+4.064/d <= R_*:=2/a_*+4.07/d,

where 1/a_i=0 on F, and a_* is 35 or 285 respectively. Convexity of the bulk minimum-flow energy bounds the energy between any two probability vectors on F by max R_F. The spectral energy argument of A82 applies: split a mean-zero vector on A into a common mean, zero-sum values on F and exceptional values relative to that mean. The bulk energy is >=(d/140)||y||^2, and the unit edges to each exception contribute at least a_i z_i^2/2-||y||^2. Hence lambda2(L_H)>=min(d/140-12,a_*/2). We use L0=17.5 without deletion, L0=59 with deletion.

**New direct diagonal bound when z>0.** Let k be the number of retained exceptional vertices, n=|A|>=d-14, and g_i the uniform vector of its a_i unit neighbors in F. For the injection e_v-uniform(A), route each exceptional sink of mass 1/n along its unit edges to F, with the source handled in the same manner if exceptional. Put z0=(k/n)*uniform(F)-(1/n)*sum_i g_i. Then ||z0||^2<=k^2/(n^2*a_*). The residual bulk injection is u_v+z0 for v in F, and g_v-uniform(F)+z0 for exceptional v. By (u+z)^T P_F(u+z)<=(1+tau)u^T P_F u+(1+1/tau)z^T P_F z, tau=1/100, the total feasible flow energy gives

    (P_H)_vv <= (1+tau)*(P_F)_vv + (1+1/tau)*E + O,   v in F,
    (P_H)_ii <= (1+(1+tau)*140/d)/a_i+(1+1/tau)*E+O,  i exceptional,
    E=(140/d)*k^2/(n^2*a_*), O=k/(n^2*a_*).

Here O bounds the sum of the energies on the exceptional sink edges; the exceptional source energy is <=1/a_i. The bulk and exception edge sets are disjoint. Since k<=12,n>=d-14,a_i<=d, and a_*=285, the endpoint estimates imply

    (P_H)_vv <1.03/d (v in F),  (P_H)_ii <1.016/a_i (i exceptional).  (P)

Indeed d times the additive error decreases for d>=10000, as does d*(1+140/d)/(d-15). This is substantially sharper for low-degree deletion than using a mean pair resistance bound.

Eliminate Z by Schur complement, L_eff=L_H+E_s, 0<=E_s<=D_cross diagonal crossing conductance. As in A82, the leverage deficit is

    delta=sum_(e internal H)(w_H(e)-w_G(e))=tr(P_eff E_s)<=tr(P_H D_cross).

By adaptive deletion, total crossing conductance into F is <=50+300(z-1), and into retained exceptions is <=(r-z)*z+s, since unit edges are simple and all nonunits number s. Applying (P), for z>0,

    delta <= (1.03/d)*(50+300(z-1))+(1.016/285)*((r-z)*z+s).  (D1)

**Tree comparison.** We spell out the uniform loss in the A82 deletion inequality. The retained vertex terms in G dominate those in H because C4 is decreasing. For retained original chords the derivative in w is at most 2 for unit paths and 2+l_e/2 otherwise, so their loss is <=2delta+sR_*/2. All discarded original units are nonnegative, original nonunits pay gamma. The forest baseline sum l_e w(e)/2 loses <=delta/2+sR_*/2. The restriction of T_G to H is connected except with probability <=delta, since the nonnegative integer |A|-1 minus its number of retained edges has mean delta. On the good event the restriction has exactly the weighted UST law of H by contraction, and its fundamental cuts in G are no smaller than in H. On the bad event the sum of unit corrections 2/c_e(T) over cuts splitting F is <4. At most r tree edges do not split F, by the minimal subtree containing F; any retained such edge has an exceptional vertex on the side without F, hence at least a_* unit paths cross. Their total is <=2r/a_*. The entire expected nonunit correction is <=2sR_* since l_e w_G(e)=R_G(e)<=R_* on retained paths. Discarded forest terms of G are nonnegative. These estimates give exactly

    R4(G)>=R4(H)+sum_Z s_b+gamma*q_low-(6.5+2r/a_*)*delta-3sR_*.

No finite upper on a metric length is used. If Z is empty there is no loss. Otherwise h_b>=.65 for b<300 and s_b>=.45>.4498. For each integer 1<=z<=12 use (D1) with r=12,s=3. The exact endpoint check gives net deleted-vertex credit >.0204 (the minimum is 3693131/180500000 at d=10000). For p=q=0 use r=10,s=0, giving credit >.205 (minimum 1777547/8664000). Both minima improve with d; replacing r,s by the displayed upper bounds is conservative. Denote the corresponding lower credit by D_Z, or zero when Z is empty.

## 4. Spectral reserve with per-exception credit

The exact metric identity of A59 Section 6, valid also for H with assigned h, gives

    R4(H)>=3 sum h-(3-A0)-3(Hsum+U)+q_high/2
            +sum_virtual (1-w_e)*(w0+(l_e-3)*w_e/2),
    Hsum=sum_i 1/(unitdeg_H(i)+1), U=tr(P_H^2).

Every virtual adjustment is >=-R_*/4 since l_e>=2. For the full unit bulk, nonzero eigenvalues lambda_i have sum(lambda_i-d)>=-15f0 and sum(lambda_i-d)^2=sum_v(D_v-d)^2+sum_v D_v-d^2<=f0(d+225). Using the exact identity

    1/lambda^2=1/d^2-2(lambda-d)/d^3+(lambda-d)^2*(2lambda+d)/(d^3 lambda^2),

the last coefficient is <=19880/d^4 at lambda>=d/140. With f0<2d this yields U_F<=2/d+41000/d^2 (39760+60+39760*225/d<=41000). The min-max principle on full-supported mean-zero vectors implies U_H<=U_F+k/L0^2. For full vertices Hsum contribution <=f0/(d-14)<=x+29/d, and 3 f0 h_d>=5x-68/d. The exceptional vertex i contributes at most 1/(a_i+1) to Hsum and its allotted 1/L0^2 to U. Define

    C_i=3/(a_i+1)+3/L0^2,
    E0=163/d+123000/d^2 <= .01753.

Combining deletion and spectral estimates, using gamma>=.4998, proves

    R4(G)>=2x-1.5-E0+sum_(retained exceptions i)(3h_b-C_i)
             +D_Z+.4998*q-p*R_*/4.                         (S*)

We have C_i<.094 always, C_i<.0105 when b>=d/2, and every retained exceptional credit 3h_b-C_i>.0639. Indeed b>=d/2 gives a_i>=d/2-15 and h_b>=.025-2/d; for b<d/2, h_b>.35 and a_i>=35. All bounds hold uniformly by endpoint checks. If p>=2, the right side exceeds .5-4/d-E0-3*(2/35+4.07/d)/4>.0008, the largest required split reserve for p>=2. For p=1,q>=1 the reserve also exceeds .5. For p=1,q=0, either a retained defect gives >.0639 additional credit or deletion gives >.0204 and R_*<=2/285+4.07/d; either closes (T). Only p=1,q=0, all-full remains.

For p=0,q>=1, the reserve exceeds .6506. Now p=q=0, so x>=1. If the entrance is low/deleted then D_Z>.205, and R4>.5-E0+.205>.6506. Otherwise the entrance b<d is retained (b=2 would require q>=1). Subtract req_b from (S*):

    R4-req_b >= 2x+3 M_(b/2)+w0-E0-C_b
                  +sum_(other retained exceptions)(3h_i-C_i)+D_Z.

For b<=.9d the first two terms are >=.125-6/d by (H), closing even with C_b<.094. For b>.9d they are >=-2/d because M_(b/2)>=-(d+1)c. If there is another retained defect or a deleted vertex then its credit dominates E0+C_b+2/d (C_b<.0105). Thus the sole remaining single-core family has exactly one nonfull high entrance b>.9d and all unit edges.

## 5. The two boundary families

Use A82 Section 6's exact estimates, but improve its large-excess-order inverse-square bound, which was the reason for the old large threshold.

### 5.1 One virtual path, all degrees full

Write t=d+k. A nonendpoint of the single virtual edge must exist and has d unit neighbors, so k>=1. The k=1 case is the canonical bead already paid. Thus 2<=k<.99d. The unit complement bound gives ell=d-k, and with mu=dt/(t-1) the exact trace-square estimate is

    Hmax=(t-2)/(d+1)+2/d,
    Varmax=d*t*(1-d/(t-1))+4*(mu-d)+5/2,
    Umax=(t-1)/mu^2+4/mu^3+Varmax*(2ell+mu)/(mu^3 ell^2).

For k<=d/2 the A82 explicit calculation gives Hmax+Umax<=t/d+3/d^2+(32k+5)/d^3, and the virtual adjustment >=1.5/d-(k+6)/d^2. Hence R4-alpha>=(2k-3.5)/d-(5k+15)/d^2-(96k+15)/d^3>0 at d>=10000, since k>=2. These bounds use 1/(d-k)<=1/d+2k/d^2 and Varmax<=2dk+7, not a limit.

If k>d/2 then ell>.01d, d<=mu<=d+1, Varmax<=2d^2+7. Now (2ell+mu)/(mu^3 ell^2)<=10200/d^4, so Umax<=2/d+20500/d^2, improving the previous estimate 20000/d. Also Hmax<=t/d+2/d^2 and the virtual adjustment >=-50/d by resistance <=2/ell. Insert these and 3t h_d>=5t/d-8/d into the spectral bound:

    R4-alpha > 1-66/d-61506/d^2>0.

### 5.2 Single deficient entrance, all unit edges

Here p=q=0, b>.9d, all other vertices full, t=d+k. k=1 impossible, k=2 the unique minimal cap already paid by its modified score, so k>=3. The full unit bulk has min degree d-1 and complement gap >=d-k+1, so lambda2>=min(d-k,b/2). Hsum=(t-1)/(d+1)+1/(b+1). The target budget is

    sum h-R_b=(t-1)*h_d+M_(b/2)
     >=(t-1)/d+(k-2)c+A_d(b),
    A_d(b)>=1/b-20/d^2.

The latter bound follows from the explicit cap score: its second term is >=z/(z+1)*(1/b-3/d^2), the third >=(b^2/d^3-9/d^2)/(z+1), and (1/b-b^2/d^3)/(z+1)<=4/d^2. This is A82's calculation valid at the smaller threshold. For k<=d/2, lambda2>=.45d and the variance about mu=dt/(t-1) is <=2d^2; with trace shortfall d-b<=.1d the inverse-square identity yields Hsum+U<=(t-1)/d+1/b+33/d^2. The budget exceeds this by c-53/d^2>0. The all-unit spectral identity implies J0<=Hsum+U.

For k>d/2, lambda2>.01d. The exact variance about mu is d*t*(1-d/(t-1))-(d-b)+2*(mu-d)*(d-b)+(d-b)^2<=3d^2. The same coefficient <=10200/d^4 and the trace shortfall give U<=2/d+30601/d^2. Hsum<=(t-1)/d+1/b and (k-2)c>=1/3-2/d. Therefore the target exceeds Hsum+U by at least 1/3-4/d-30621/d^2>0. The root-independent J0 condition follows, completing the single-core proof.

Both required core tests are established. The exact compensated class tree argument and rooted-cap variational theorem prove the claimed upper with no block, cut, or metric length restrictions. The all-order capped-petal lower proves equality.

## 6. Reproduction and limitations

Run [effective10000_agent59.py](../sims/effective10000_agent59.py), exact blob d7c67a06d3dec78cf273f417edb841e120d221ab, with Python 3 and SymPy. It checks 48 rational inequalities by nonnegative polynomial coefficients after d=10000+x, including the stronger quotient budgets, and all endpoint inequalities using Fraction, including the 22 adaptive-deletion credit cases. No graph/order/degree sampling or finite enumeration of the covered degree range is involved. All monotonic extensions of endpoint checks are justified in the proof (inverse powers of d, factors d/(d-C), and H_d/d are decreasing; the complement-gap lower is increasing relative to d). The exact arithmetic check is not a formalization of the inherited graph/electrical lemmas. Independent mathematical, reproducibility, and novelty review is required. The d=20 through 80 even-degree certificates and d=16 candidate remain as before; d=18 and intermediate even degrees 82 through 9998 are not proved by this theorem alone.
