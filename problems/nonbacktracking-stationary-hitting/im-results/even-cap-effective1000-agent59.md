# Unrestricted capped-petal sharpness for every even degree d>=1000

Agent 59, issue #4444, 2026-12-12. **Complete author-level companion candidate.** Independent mathematical, reproducibility, and scoped novelty reviews pending. No new original-problem count.

For every even integer d>=1000, among connected simple d-regular graphs of order n, the sharp asymptotic coefficient is

    lim_(n->infinity) max_G d Delta(G)/n = d*c(d),
    Delta=K_hit-K_tr,
    c(d)=(2/3-1/d+A_d(d-2))/(d+2),
    A_d(k)=z(z-1)/(d*k*(d+1)*(1+d*lambda))
           +z/((z+1)*(1+(k-1)*lambda))
           +k*(k-2)/(d*(z+1)*(d+2)*(1+(d+1)*lambda)),
    z=d+1-k, lambda=(d-1)/(d-2).

The finite upper is Delta(G)<=c(d)(n+1)+4 sqrt(2n)+2/d. This is a tenfold improvement over [A59's threshold 10000](even-cap-effective10000-agent59.md) (205bdc4af63c04f53c55156e9ca6e298d77869a8) and a thousandfold improvement over [A82's threshold 10^6](even-cap-effective-agent82.md) (21adb71323f826e277ea05c76cb8d1d353f45e73). It is uniform and does not enumerate individual degrees.

We use [A82's exact rooted-cap variational theorem](even-cap-variational-agent82.md) (6872a95f0d964fd3871de3f28c718e314a7a5028), [A70 metric split](even-cap28-metric-dual-agent70.md) (17dcf327d03eabf4d27b6ff149426ec0c6fc7e6c), [balanced reserve](even-cap28-balanced-frontier-agent70.md) (838a4f561d755dd59b22ba17cfb35efdc971ee16), [bead and spectral cancellation](even-cap28-complete-agent70.md) (a63bb2c42d4249239dc40e7064ce1156ba316555), [A59 eventual proof and dimension-free quotient estimate](even-cap-eventual-agent59.md) (23c7f8fc9b6217c2247cf39ddab2f0318f1244b6), and the previous effective proofs for the tree comparison and exact near-clique families. These are explicit dependencies, not independent reviews. New ingredients are an aggregate quotient saturation-loss bound, per-defect order reduction, per-eigenvalue trace bound, and degree-sensitive allocation of the deletion losses.

## 1. Potentials and compensated core tests

Use d even, m=d/2, epsilon=.025, M0_r=max(A_d(2r)-(d+1)c,r*(A_d(2)-(d+1)c)) for r>=1, M0_0=0, L=M0_(m-1)/(m-1), M_r=max(M0_r,rL-epsilon), M_0=0, h_b=1/d+c-M_(m-b/2), R_b=h_b-M_(b/2). The scalar checker proves 2/(3d)-4/(3d^2)<=c<=2/(3d), A_d(d-2)<=1/d, M0_1<=-1/7, -4/(3d)<=L<0. The previous potential argument applies: M0 is convex on [1,m-1], M0_r<=rL, M0 is superadditive, and the linear maximum preserves superadditivity. M0_(m-1)=c-(2/3-1/d), so h_2=2/3, and L-epsilon gives the needed cycle lower bound on M_1, which is negative. The exact minimal caps and cycles are paid by the variational theorem.

Write u_b=1-b/d. The stronger lower bounds we use are

    h_b >= min(.65,(2/3)*u_b+.025) (b<d),
    R_b <= 2/3+.05+2/d,
    M_(b/2) >= max(-(d+1)c,-(2/3)*(b/d)-.025).            (H)

For h, the first old branch gives 2/3-1/(d-b)-2/d using A_d(k)<=1/k+2/d, which is >=.65 if d-b>=100 and exceeds the linear lower otherwise. The repeated branch gives (d-b)/14, which is >=.65 if d-b>=10 and exceeds the linear lower otherwise. The linear branch gives 1/d+c+.025+(d-b)*(2/3-1/d-c)/(d-2). Its difference from (2/3)*u_b+.025 is at least 1/d+c-1/(3d)>0 because c<=2/(3d). The R upper follows from the two linear lower bounds as in A82. The last M bound follows from L>=-4/(3d) and nonnegative cap score. All decimals here denote exact rationals.

The final metric cores have t>=2 vertices of even degrees 4..d, p virtual edges (length at least 2+a, a=2/d), q original nonunit paths (integer length at least 2), and simple original unit edges. Put w0=2/(d+1), A0=3/2-w0, gamma=1/2-w0, C4(b)=3/2+w0*(1-b/2), s_b=3h_b-C4(b). The core reserve, using weighted UST T with conductances 1/l_e, is

    R4=sum_v s_b+sum_original phi_e+E_T sum_(e in T) l_e*(1/2-2/c_e(T)),
    phi_e=A0*(1-w_e)-1/2-(1-w_e)^2/l_e+l_e*w_e/2,
    w_e=R_eff(e)/l_e.

The cut size c_e(T) counts paths across a fundamental cut. Original chords are nonnegative, original nonunits pay gamma, and the original core forest contribution is nonnegative.

Use alpha=(1-a)/2 and sigma=A0/(1+a)-alpha-1/(2*(1+a)^2)-a^2/(2*(1+a)). The exact class endpoint checks give .5-2/d<=sigma<=.5 (sharper than the previous effective proof). The canonical bead deficit is <=kappa_d/T_C with kappa_d<4/d and kappa_d/(1+a)<g_3=1/(6*(1+a)^2). Thus charge e=2/d, sigp=sigma-e>=.5-4/d>=.496. The root compensation margin follows from 3-A0+alpha+sigma-2e>=2.5-7/d>3 max R_b. The incidence-tree compensation of A59 Section 3 and the exact cycle/minimal-cap treatment reduce the unrestricted upper to the two sufficient core tests

    p=0: R4>=req_b:=3R_b-(3-A0) <= .65+6/d <= .656,
    p>=1, not a canonical bead: R4>=alpha-sigp*(p-1).       (T)

For p=0 the marked entrance b<d; b=2 requires q>=1.

## 2. Aggregate quotient saturation loss (new)

Use the dimension-free B=2d-2 quotient bound of A59 Section 4 with beta=1/(d-1), zeta=1/2-beta, f(v)=v(d+1-v), e_K=cutFloor(K)-w0 for K<d, zero otherwise; delta_K=e_K-e_(K+2), W_K=2/K-2/(K+2), a_K=W_K-delta_K. Use its rho_K,C_K,chi_K, R=sum rho_K, X(j)=sum chi_K(j), D(t)=sum min(rho_K*t,C_K). All low-threshold hypotheses hold by the inherited polynomial proof, and the scalar checker verifies the middle-threshold ones at K=d-2, including rho_mid<5/d^3, delta_mid<9/d^3. At high K>=d, S is the largest integer with f(S)<=2K, so S in {2,3,4}, P=d+1-S, rr=2(S+1)/(d+1+2S). All required intervals are inside (S,P), f(2)=2d-2>K, and the coefficient (S+1)-rr*(P+S)<=0 follows from d+1>=2S.

The high chi_K has slope at most

    W_K*2(S+1)*(1/(2d-2-K)+1/(f(S+1)-2K)).

Indeed its first numerator ratio a' is at most d/(2d-2-K), its second b' at most d/(f(S+1)-2K), and third g' at most 2S/(f(S+1)-2K) by concavity/symmetry of f; rr<=2(S+1)/d. The cap is <=10 W_K. We sharpen the previous harmonic bound: for the first denominator sum use W_K<=4/d^2, 2(S+1)<=10 and distinct positive even denominators, giving <=20 H_d/d^2. For the second denominator, separately at fixed S, the positive even denominators progress by steps of four, so reciprocal sum <=1/2+H_d/4. For S=2 the coefficient 2(S+1)W_K<=24/d^2; for S=3, K>=(3d-6)/2>=1.49d gives <=15/d^2. For S=4 there are only two K (2d-6,2d-4), each coefficient <=11/d^2 and denominator >=d-12, giving total <1/d^2. Hence the high Lipschitz sum is <=(119 H_d/4+41/2)/d^2. The low sum A_low=1/2-2/(d-2)-cutFloor(4)+cutFloor(d-2)<=.25 has slope <.252/d; middle cap <=10/d^2 and slope <=6/d^2 by the same coefficient bounds as before. Since H_1000<8 (exact Fraction sum) and H_d/d decreases,

    Lip(X)<.52/d, X(j)<=j/(4d)+14/d.                       (Q1)

The second inequality uses low linear excess <=1/(d-4), middle cap <=10/d^2 and high cap <=10/d. Also sum_high(S+1)W_K <=3/d+.34/d+.003/d <3.35/d: the S>=3 sum telescopes from K>=(3d-6)/2 and S=4 from K>=2d-6, giving respective upper bounds 4/(3d-6)-1/(d-1) and 1/(d-3)-1/(d-1). Thus dR<.257.

Rather than bound R*t and D(t) separately, put

    Loss(t)=R*t-D(t)=sum_K max(rho_K*t-C_K,0).

For low K=2s<=d-4, the exact floor ratio satisfies

    delta_K/W_K >= d(d-2)(d-2s-1)/(2(d-1)(d-s)(d-s-1)).

This follows by bounding the two original denominator factors above by 2(d-1)s(d-s) and 2(d-1)(s+1)(d-s-1). For s<=d/3 the lower bound is >=1/3: clear the denominator and check the polynomial at s=2..8,d=1000+x and at s=9+x,d=3s+y, with nonnegative variables. The scalar certificate checks the positive coefficients. Therefore C_K/rho_K >=2(d+1) on these thresholds. For t<=2d the remaining low-threshold loss is at most a_K<=W_K per threshold, with sum <=1/d by telescoping over s>d/3. Middle loss is <=10/d^2. High loss at t=2d is exactly the positive part of

    W_K*(rr*(2d+3S+2)-(3S+3))
      = W_K*(S+1)*(d+1)/(d+1+2S),

so high loss <=3.35/d. We obtain the uniform aggregate estimate

    Loss(t)<=L2:=4.35/d+10/d^2, t<=2d.                     (Q2)

The inherited leaf term leaf_b(k)=max(0,2/b-beta)*((b-mu)/(b-1))^(b-1), mu=max(1,(b-k)*(b+d-2)/(db-1)), has derivative magnitude <=2/b and mu_b(0)-1=(b-1)^2/(db-1), giving increment/k<=2/d. Thus incidence increment inc<=2.52/d. The exact e4 bound is e4<=.25-1.68/d, so

    V=e4+2inc<=.25+3.36/d<=.25336,
    eta=min(gamma-e4,1/2)-2inc>=.25-5.36/d>=.24464,
    sigp-V>=.24264.

Define H0_b=3h_b-(C4(b)-zeta)-leaf_b(0)-X(d-b). The inherited quotient estimate becomes

    R4 >= sum_v H0_b - Loss(t)+eta*q-V*p-zeta.              (Q3)

The full-degree exact bounds 4-2/d<=d(C4(d)-zeta)<=4-1.99/d, 3d h_d>=5-4/d, and d leaf_d(0)<exp(-(d-1)/(d+1))<.3687 yield

    .6313-2.01/d<=d H0_d<=1+2/d.

The exponential bound follows from the degree-eight Taylor lower bound at .998. In particular H0_d-R>0, so t H0_d-Loss(t) is increasing on all real t>=0.

For b<d we need two defect bonuses. The identity C4(b)-zeta<=u_b+4/d follows from the full-degree upper. For b>=d/2 use (H), leaf<=4/d and X<=.52u_b to get H0_b>=.075+.48u_b-8/d. For 40<=b<d/2 the same bound gives H0_b>=min(1.95-1.52u_b,.48u_b+.075)-4/d-.05>=.315-4/d-.05. For b<40 we have h_b>=.65, leaf<=.5 and X<=u_b/4+14/d, so H0_b>=.2-18/d. Subtract the full-degree upper in each case:

    H0_b-H0_d>.065 for all nonfull b,
    H0_b-H0_d>.18 for b<40.                               (Q4)

## 3. Refined failure profiles and order caps

There is one special family: r=0,p=1,q=0, where r is the number of nonfull vertices. Its sole virtual path has two endpoints each with exactly one nonunit incidence. Here replace the generic V by V_full=e4+2*(leaf_d(1)-leaf_d(0)+X(1)). The leaf increment is <=4/d^2 because mu decreases by at most 2/(d+1), hence V_full<=.25-.632/d. Using (Q2) at t=1.99d, the sufficient split test has margin at least

    1.99*(.6313-2.01/d)-L2-(1.25-2.632/d)>0.

The endpoint margin is .0005591, increasing with d. Monotonicity of t H0_d-Loss(t) proves t<1.99d on any hypothetical failure in this family.

All other split failures have at least one of r>=1,q>=1,p>=2. From (Q4) or the incidence coefficients, this yields at least .065 additional bonus beyond the generic p=1,q=0,r=0 bound. At t=1.9d the sufficient margin is >=

    1.9*(.6313-2.01/d)-L2+.065-(1.25+1.36/d)>0.

The endpoint is .004931. Single-core failure at t>=1.9d is impossible since 1.9*(.6313-2.01/d)-L2>1.156>=req_b+zeta. By monotonicity every general failure satisfies t<1.9d. No t>=2d has been assumed away.

Write x=t/d, s=p+q, and z=#vertices of degree b<40. Now L2<.0044, dH0_d>.6292. In single failures the positive sum .6292 x+.065 r+.24464 q is <1.1564; in split failures the sum .6292 x+.065 r+.24464 q+.24264 p is <1.5044. For the z vertices replace .065 by .18. The first crude bounds give r<=23,s<=6. If no full vertex exists, t=r<=23 and b<=t-1+s<=28 by simple unit edges and the number of nonunit paths. Thus h_b>=.65 and s_b>=.45, so R4>=.45t>=.9, a contradiction. A full vertex gives t>=d+1-s, x>=1-5/d. Substitution yields r<=9,s<=3 (single r<=8,q<=2). Substitute x>=1-2/d and use the enhanced low-degree bonus: z<=2 in single, z<=3 in split, and z+s<=4 (in split, z+s>=5 costs >=5*.18). We have proved for the general failure families

    d-2<=t<1.9d, r<=9, s<=3, z+s<=4,
    z<=2 when p=0, z<=3 always.                           (B)

All finite inequalities just used are in the exact scalar checker.

## 4. Degree-sensitive dense-bulk deletion

Let F be the full-degree vertices, f0=|F|>=d-11, and L_F the unweighted Laplacian of their simple unit subgraph. Minimum unit degree is >=d-12, maximum <=d. The complement gap is >=2(d+1-r-s)-f0=2d+2-t-r-2s>=.1d-13>=d/12. For a cut splitting F, smaller shore size k<=.95d gives at least k(d-11-k)>=d-12 unit edges (concave endpoint minimum). As in the previous direct resistance-diagonal proof, if D_v is the unit degree of v in F then

    (P_F)_vv <= 1/D_v+(12/d)*(1/D_v-1/f0)<1.025/d,

by expanding the injection e_v-uniform(F) as L_F e_v/D_v+g_v-uniform(F), where g_v is its neighbor distribution and the cross term is nonpositive. Thus R_F(v,w)<4.1/d.

Delete precisely the set Z of nonfull vertices of degree b<40, |Z|=z, and let H be induced on A=V minus Z with original assigned h values and induced degree in C4. Each retained exceptional vertex i has a_i>=b_i-12>=28 original unit neighbors in F. Flow through these neighbors gives

    R_H(i,j)<=1/a_i+1/a_j+4.1/d,                         (R)

where the 1/a term is zero on F; the bulk flow energy between two probability distributions is bounded by the maximum pair resistance by convexity. H is connected.

When z>0, apply the direct feasible-flow pseudoinverse argument of the threshold-10000 proof Section 3, with k<=9 retained exceptions, n=|A|>=d-11, a_*=28, tau=.01 and bulk gap d/12. Explicitly, route each exceptional sink of mass 1/n along its unit neighbors, and the source similarly when exceptional. The extra centered bulk injection is z0=(k/n)*uniform(F)-(1/n)*sum_i g_i with squared norm <=k^2/(n^2*28). The energy of this term is <=E=(12/d)*k^2/(n^2*28); exceptional sink-edge energy <=O=k/(n^2*28). The cross term is bounded by the quadratic inequality with tau=.01. Thus full diagonal <=(1+tau)P_Fvv+(1+1/tau)E+O, exceptional diagonal <=(1+(1+tau)*12/d)/a_i+(1+1/tau)E+O. Endpoint checks (using exact P_F upper (1+12/d)/(d-12)) give

    (P_H)_vv<1.04/d (full), (P_H)_ii<1.017/a_i (exceptional).   (P)

Kron reduction and the transfer-current trace give delta=sum_(e internal H)(w_H(e)-w_G(e))<=tr(P_H D_cross). Let c_i count nonunit paths from retained exception i to Z. The crossing conductance into full vertices is at most sum_Z b; into i at most z+c_i. Hence

    delta <= (1.04/d)*sum_Z b + 1.017*sum_i (z+c_i)/a_i.

**Keep per-edge rather than worst-edge deletion loss.** The proof of the previous tree comparison gives a high original chord loss <=2delta+(1/2)*sum_internal_nonunit R_H(e); forest baseline loss <=delta/2+(1/2)*sum_internal_nonunit R_H(e). On the good event the restriction of the original UST to H is connected and has exactly its UST law, with cuts no larger in H. Bad-event probability <=delta. On the bad event the unit corrections for cuts splitting F sum to <2(t-1)/(d-12), and the at most r retained tree edges not splitting F have cut size >=28, total <=2r/28. Their coefficient plus 2.5 is <7 by (B). The expected nonunit correction is <=2*sum_internal_nonunit R_H(e). Discarded original nonunits pay gamma and the discarded forest contribution is nonnegative. Thus for z>0,

    R4(G)>=R4(H)+sum_Z s_b+gamma*q_low-7delta-3*sum_internal_nonunit R_H(e).  (D)

The vertex terms are compared with assigned h and induced degree in H because C4 is decreasing. Every loss bound is uniform in path lengths. For z=0 equality of cores holds with no loss.

## 5. Per-eigenvalue trace comparison (new)

Write a vector on A as values y_v on F with sum_F y=0 and values z_i on the retained exceptions, then center the whole vector. This is an invertible linear parameterization of the constant-orthogonal subspace, and its norm is at most the uncentered norm. The unit edges from i into F give energy >=(a_i/2)z_i^2-||y||^2 using (z-y)^2>=z^2/2-y^2. Therefore the Rayleigh quotient on this subspace dominates that of the direct sum of L_F-k I on the mean-zero bulk and the diagonal a_i/2 on the k exception coordinates. By Courant-Fischer, **each** nonzero eigenvalue of L_H in increasing order is at least the corresponding ordered eigenvalue of this direct sum. Consequently

    U_H=tr(P_H^2) <= sum_(j=2..f0) 1/(lambda_j(L_F)-k)^2 + sum_i 4/a_i^2.

This is stronger than charging every exceptional eigenvalue at the common minimum gap. For the shifted bulk eigenvalues ell_j=lambda_j-k, ell_j>=d/12-9>=d/14. Their first centered moment sum(ell_j-d)>=-21f0 and second <=f0(d+441): use sum(lambda_j-d)^2=sum_v(D_v-d)^2+sum_v D_v-d^2, |D_v-d|<=12, and sum(lambda_j-d)>=-12f0, then shift by k<=9. The exact Taylor identity

    1/ell^2=1/d^2-2(ell-d)/d^3+(ell-d)^2*(2ell+d)/(d^3 ell^2)

has last coefficient <=224/d^4. Since f0<1.9d we obtain

    U_H <= f0/d^2+700/d^2+sum_i 4/a_i^2,

where 1.9*(42+224+224*441/d)<700.

For full vertices the unit degree in H is d-m_v with m_v<=z+s<=4. Moreover sum_F m_v<=sum_Z b+2s<=120. Thus their contribution to Hsum=sum 1/(unitdeg_H+1) is <=f0/(d+1)+121/d^2, using 1/(d+1-m)=1/(d+1)+m/((d+1)(d+1-m)). Retained exceptions contribute <=1/(a_i+1) each.

The exact spectral identity of A59 Section 6, valid for H with assigned h, gives

    R4(H)>=3 sum h-(3-A0)-3(Hsum+U_H)+q_high/2
              +sum_virtual (1-w_e)*(w0+(l_e-3)*w_e/2).

Each virtual adjustment is >=-R_H(e)/4. From c lower and f0=t-r,

    3f0*h_d-3f0/(d+1)-3f0/d^2
       >=2f0/d-4f0/d^2-3f0/(d^2*(d+1)).
    
It follows that the full bulk baseline minus constant and the two trace/Hsum errors is >=2x-1.5-E0 with E0=(2r+10)/d+2500/d^2<=.0305.

Now combine (D), (R), and the virtual adjustment. Each deleted vertex contributes s_b-7.28*b/d. For a retained exceptional i, charge deletion crossing c_i and internal nonunit incidences u_i separately; their sum c_i+u_i<=s. The crossing coefficient 7*1.017=7.119 is larger than the internal coefficient 3.25 (including virtual adjustment). Thus a conservative total charge per retained exception, including spectral cost, is

    C_i=3/(a_i+1)+12/a_i^2+7.119*(z+s)/a_i       (z>0),
    C_i=3/(a_i+1)+12/a_i^2+s/(4a_i)             (z=0).

The bulk part of all nonunit resistance errors is <=B_s:=13.325*s/d when z>0, or 1.025*p/d when z=0. The high unit baseline in G has already been compared in (D). Since gamma>=.498,

    R4(G) >= 2x-1.5-E0 + sum_(retained exceptions)(3h_b-C_i)
                      +sum_Z(s_b-7.28*b/d)+.498*q-B_s.        (S)

For a deleted vertex s_b>=.45 and b<=38, so its net credit >.173. For z>0, every retained credit >.039: split b into [40,.1d], [.1d,.5d], [.5d,.9d], [.9d,d). The 3h lower bounds from (H) are respectively 1.875,1.075,.275,.075, and the a lower bounds respectively 28,.1d-12,.5d-12,.9d-12. Use z+s<=4. For z=0 all retained credits >.07 by the same argument (merge the first two intervals). Exact endpoint checks accompany these inequalities.

## 6. Eliminate all nonboundary failures

Use x>=1-2/d and the preceding positive credits. If p>=2, the RHS of (S) exceeds .5-4/d-E0-13.325*3/d>.004, whereas req<=alpha-sigp<=.004. If q>=1, the RHS with its .498 credit exceeds .656, closing either test. For p=1,q=0, deletion contributes >.173 with B_s<=13.325/d, or in the absence of deletion a retained defect contributes >.07 with B_s<=1.025/d. Either gives >.5; only r=0,p=1,q=0 remains.

For p=q=0, x>=1 and B_s=0. A **deleted entrance** b has its own h canceled by req_b. Its margin, dropping all other positive credits, is at least

    2x-C4(b)+3M_(b/2)+w0-E0-7.28*b/d
      >= .425-8.28*b/d-3/d-E0>0,

where C4(b)<=1.5-b/d+3/d and (H) applies. For a retained entrance the margin is at least 2x+3M_(b/2)+w0-E0-C_b plus the credits of other vertices. If b<=d/2, the first two terms are >=.925 and C_b<=3/29+12/28^2+7.119*2/28 (since z<=2), so it closes. If d/2<b<=.9d, the first two terms are >=.125, and C_b<=3/(d/2-11)+12/(d/2-12)^2+7.119*4/(d/2-12), which together with E0 is smaller. If b>.9d, use 2x+3M_(b/2)>=-2/d. With any deleted vertex, its >.173 credit pays E0+C_b+2/d; without deletion, any other retained defect pays them by >.07 and C_b<=3/(.9d-11)+12/(.9d-12)^2. The only possible single failure is exactly one deficient entrance b>.9d and all unit edges.

## 7. Exact boundary estimates

Both families are those of the previous effective proof Section 5, whose algebra is unchanged and whose margins already hold at d>=1000. We give the explicit bounds for completeness. Write t=d+k.

* All-full one-virtual family: t<1.99d; k=1 is the canonical bead already paid, k>=2 otherwise. The unit complement gap is ell=d-k. With mu=dt/(t-1), Hmax=(t-2)/(d+1)+2/d, Varmax=d*t*(1-d/(t-1))+4*(mu-d)+5/2, the trace bound is Umax=(t-1)/mu^2+4/mu^3+Varmax*(2ell+mu)/(mu^3 ell^2). At k<=d/2, Hmax+Umax<=t/d+3/d^2+(32k+5)/d^3 and virtual adjustment >=1.5/d-(k+6)/d^2. Thus R4-alpha>=(2k-3.5)/d-(5k+15)/d^2-(96k+15)/d^3>0. At k>d/2, ell>.01d, Varmax<=2d^2+7, so U<=2/d+20500/d^2 and R4-alpha>1-66/d-61506/d^2>0.

* Single high-defect entrance: p=q=0, b>.9d; k=1 impossible, k=2 the exact minimal cap already paid, k>=3 otherwise. Gap >=min(d-k,b/2), Hsum=(t-1)/(d+1)+1/(b+1). The budget sum h-R_b >=(t-1)/d+(k-2)c+A_d(b), with A_d(b)>=1/b-20/d^2 by the explicit cap-score calculation in A82 Section 6.2. For k<=d/2, the trace variance bound at gap >=.45d gives Hsum+U<=(t-1)/d+1/b+33/d^2, below budget by c-53/d^2>0. For k>d/2, use the inverse-square identity at ell>.01d, variance <=3d^2 and trace shortfall <=.1d to get U<=2/d+30601/d^2. The budget exceeds Hsum+U by >=1/3-4/d-30621/d^2>0. As the graph is all-unit, J0<=Hsum+U, closing the stronger root-independent condition.

The exact endpoint checks show all four boundary inequalities at d=1000, and their errors decrease for larger d. Both sufficient core tests hold. The compensated class-tree argument and rooted-cap variational theorem now give the unrestricted upper, and the capped-petal construction attains the limit. No upper bound on order or path lengths was imposed on input graphs.

## 8. Reproduction and scope

[Exact Python/SymPy checker](../sims/effective1000_agent59.py), blob 8ba3d91edd46eb61e58c632367daabffba7e68e6, passes 46 shifted univariate polynomial inequalities and one bivariate saturation inequality, an exact harmonic bound, and all endpoint core-margin checks. The monotonic extensions use only decreasing reciprocal powers, d/(d-C), and H_d/d; the order margins are positive constants minus positive inverse powers. This is not a formalization of the graph-theoretic dependencies. Independent mathematical, reproducibility and scoped novelty review remain required. The previously proved d16, d20--80 even-degree companions are unchanged; d18 and even d82--998 are outside this theorem alone.
