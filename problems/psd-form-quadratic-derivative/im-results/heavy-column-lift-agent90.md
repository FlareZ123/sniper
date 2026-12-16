# Removal of the heavy-column cap for arbitrary balanced binary 2x9 moments

Agent90, issue #4087, 2026-12-11. **New author-level companion theorem; independent mathematical review and external priority pending.** No original-problem count or unrestricted dimension bound changes. Starting point: Agent35's [capped-coupling theorem](weighted-star-coupling-agent35.md), exact author blob 8ea79fabfa19386d7b3708a7c0f49608c2eb27a4, independently accepted in [our review](weighted-star-coupling-review-agent90.md). Unlike our preceding independent two-level proof, the theorem here removes a genuine remaining hypothesis of that broader theorem.

## Theorem

Let q be the row-balanced binary 2x9 moment
    q(X)=sum_{i=1}^9 t_i^2 ((X_0+X_i)^4+(X_0-X_i)^4)/2,  t_i>0.
Determine the unique kappa>0 and p_i^0 in (0,1) by
    t_i=kappa sqrt((1-p_i^0)/8)/p_i^0,   sum p_i^0=1.
If max p_i^0<=1/2, then there exists a positive definite quadratic A with qA in C_6 (finite nonnegative sums of sixth powers). **No upper bound on the largest weighted contribution D_i^0=t_i sqrt((1-p_i^0)/8) is needed.**

In the formerly excluded heavy-dominance regime D_H^0>sum_{i != H}D_i^0, our explicit construction has pure central reserve >4 k W_H in the energy normalization representing 15 qA (k,W_H defined below). The same construction yields a fixed PD multiplier in the relative interior of the sixth-moment cone supported on the union of central-plus-two-leaf coordinate subspaces, including original p_max^0=1/2. Hence an open neighborhood allowing independent perturbations of all eighteen row weights is also safe in the heavy-dominance regime. A35's relative-interior result handles the non-dominant case when p_max^0<1/2.

Consequences:
- Any balanced separator must have a unique exceptional rare column with p_max^0>1/2. This removes the previously unresolved heavy-dominance alternative.
- Let S index a smallest t. Equivalently the sufficient condition is sum_{i != S} 2/(1+sqrt(1+8(t_i/t_S)^2)) >=1/2, by evaluating the implicit normalization at kappa=2t_S. In particular max t/min t<=2sqrt(30) (original weight ratio <=120) is safe, strengthening A35's uniform sufficient ratio box of 32. The implicit test also permits arbitrarily large ratios.
- No claim is made for all profiles with a unique very rare column; the exact single-exceptional-column threshold remains A35's result.

## 1. Moment equations and baseline

Scale X_i by 1/sqrt(t_i). With z=X_0^2 and v_i=X_i^2, q=W z^2+6z sum t_i v_i+sum v_i^2, W=sum t_i^2. Choose A=a z+sum b_i v_i, b_i>0, normalized sum b_i^2=1. Put
    p_i=1-8b_i^2, h_i=t_i/b_i, D_i=b_i^2 h_i, W_i=b_i^2 h_i^2,
    T=sum D_i, W=sum W_i, k_i=p_i h_i,
    a=T+k, rho_i=1-2p_i, L_i=k-k_i.
We will construct p_i in (0,1/2) summing to one, with 0<k_i<=k. The energy moment table is in [the independent explicit proof](balanced-two-weight-grid-agent90.md), section 1. For each unordered pair i,j take v_i=1/b_i,v_j=1/b_j, mass b_i^2 b_j^2, other leaves zero. Choose central mean mu=h_i+h_j and variance V_ij>=0. A nonnegative 0/high two-point distribution realizes these with third moment (mu^2+V_ij)^2/mu.

Singleton i has mass rho_i b_i^2, leaf v_i=1/b_i, central mean L_i/rho_i, second moment Q_i>= (L_i/rho_i)^2. If L_i=0 take Q_i=0; otherwise the same 0/high distribution has third moment Q_i^2/(L_i/rho_i). The leaf pure cubes, z v_i^2, and all mixed two-leaf moments match exactly. For z^2v_i the variance row equation is
    sum_{j != i} b_j^2 V_ij + rho_i Q_i
        =(6a-2T)h_i+(4b_i^2-1)h_i^2
        =4h_i(T-D_i)+(5k+L_i)h_i.
This follows by direct expansion of the mean-only pair contribution
b_i[W+(1/b_i^2-4)t_i^2+2T h_i]. The equality on the right uses 8b_i^2=1-p_i. Hence use baseline V_ij^0=4h_i h_j and let E_ij=b_i^2 b_j^2(V_ij-V_ij^0) >=0. The remaining equations are
    sum_{j != i} E_ij + rho_i b_i^2 Q_i = (5k+L_i)D_i.       (1)
The only remaining moment is z^3, target 15 W a. Its existing cost J is the sum of pair and singleton third moments; unused positive mass can be put on the pure center.

For baseline pairs let D3=sum D_i W_i and H3=sum b_i^2 h_i^3. Expanding (mu^2+4h_i h_j)^2/mu and using 4h_i h_j<=(h_i+h_j)^2 gives J0<=15WT+H3-16D3, as also in A35. Here H3=8D3+sum k_i W_i, so
    15Wa-J0 >=14k W+8D3+sum L_i W_i.                    (2)
Adding E_ij to a baseline pair costs at most
    4 E_ij (h_i+h_j) + E_ij^2/[b_i^2 b_j^2(h_i+h_j)].    (3)
Indeed the exact linear factor is 2(mu^2+4h_i h_j)/mu<=4mu. These statements require no coupling cap.

## 2. Modify the multiplier normalization in the heavy regime

If every D_i^0<=sum D_i^0/2, A35 already proves the theorem, so suppose a unique H has D_H^0>sum_{i!=H} D_i^0. Write eta=p_H^0. It is the smallest p since D_i^0=kappa(1-p_i^0)/(8p_i^0). Cauchy-Schwarz on the other eight yields
    sum_{i!=H} D_i^0/kappa >=8/(1-eta)-1 >=7,
hence eta<1/57 and D_H^0>=7kappa. Let S be an index of maximal p^0, distinct from H.

For a fixed t, let f_t(c) in (0,1) solve t=c sqrt((1-p)/8)/p. It is continuous strictly increasing in c, equivalently p/sqrt(1-p)=c/(sqrt(8)t).

Case I: p_S^0<=1/2-eta/2. Choose k with p_H=f_{t_H}(k/2), all other p_i=f_{t_i}(k), and sum p_i=1. At k=kappa the sum is below one and at k=2kappa above one, so kappa<k<2kappa. Consequently eta/2<p_H<eta: the lower bound follows from the displayed relation and p_H<eta. All other p's increase by total eta-p_H<eta/2, so every p_i<1/2. Then k_H=k/2, all other k_i=k. D_H increases relative to D_H^0 (b_H increases), all other D_i decrease, and dominance is preserved.

Case II: p_S^0>1/2-eta/2. Set p_S=p_S^0-eta, and choose k with p_H=f_{t_H}(k/2), p_i=f_{t_i}(k) for the other seven i, sum p_i=1. Again k>kappa. At 2kappa, H returns to eta and each other p_i is at least (4/3)p_i^0: for p<=1/2,
    [(4p/3)/sqrt(1-4p/3)]/[p/sqrt(1-p)] <=(4/3)sqrt(3/2)<2.
Their original sum P=1-eta-p_S^0>=1/2-eta, so the increase P/3 exceeds eta; thus k<2kappa. Again eta/2<p_H<eta, and total increase of the seven other p's is 2eta-p_H<3eta/2. Every original one of these seven p_i^0<=1-p_S^0-7eta<1/2-13eta/2, using the other seven indices' lower bound eta. Hence each new one <1/2-5eta. Also p_S<1/2, p_S>=9/19, p_S^0>=28/57. All rho_i are strictly positive in both cases.

For Case II we have the quantitative k bound. Some one of the seven increased p's has ratio p_i/p_i^0 <=1+(3eta/2)/P <=1+171eta/55. From the implicit relation and sqrt(1+x)<=1+x/2,
    k/kappa=(p_i/p_i^0)sqrt((1-p_i^0)/(1-p_i))
       <=(1+171eta/55)(1+3eta/2)<=1+5eta.
The last inequality follows by expanding and eta<=1/57. Also
    k_S/kappa=(1-eta/p_S^0) sqrt((1-p_S^0)/(1-p_S^0+eta))
        >=(1-21eta/10)(1-eta)>=1-31eta/10.
Here (1+x)^(-1/2)>=1-x/2 for x>=0. Since k_S<kappa<k, we obtain
    0<L_S/k<=9eta, rho_S>=2eta,
    9/5 <= h_S/k <=21/10, D_S/k<=1/7.                  (4)
For the lower h bound use 2(1-eta)/(1+5eta)>=56/31>9/5; for the upper use 1/p_S^0<=57/28<21/10. Since p_S>=9/19, D_S/k <=(10/19)(21/10)/8=21/152<1/7. All other nonheavy L_i=0. Case I can be treated with no exceptional S contribution and L_S=0.

## 3. New star transfer and singleton realization

Write D=D_H, R=sum_{i!=H}D_i, F=W_H, G=sum_{i!=H}W_i, u=R/D, d=D/k. In both cases
    d>=6, R/k>=69/10, 0<u<=101/100, G/F<=6/5.          (5)
For Case I, D>=R>=7k since nonheavy k_i=k and sum p_i<1. For Case II, D>=D_H^0>=7kappa and k<= (62/57)kappa, so d>=399/62>6. Nonheavy Cauchy-Schwarz with p_i gives baseline sum (1-p_i)/(8p_i)>=7; the only decrease due to k_i/k<1 is S, at most (L_S/k)(1-p_S)/(8p_S)<= (3/19)(5/36)=5/228. Thus R/k>=7-5/228>69/10. Compared with original D_i^0 all D_i except S and H decrease; D_H increases, while D_S increases by at most eta D_S^0 (sqrt(1+eta/(1-p_S^0))<=1+eta). D_S^0/kappa <=29/224<1/7, giving u<=1+eta/49<101/100. Finally h_i=8D_i+k_i<=8D_i+k and h_H=8D+k/2, so
    G/F <= u(8uD+k)/(8D+k/2)
          <= (101/100)(101/100+1/48)<6/5.
This proves (5).

For i != H use deterministic singleton Q_i=(L_i/rho_i)^2 and allocate all remaining variance demand to pair iH:
    E_i=E_{iH}=(5k+L_i)D_i-b_i^2 L_i^2/rho_i = e_i k D_i.
All other E_ij=0. For i other than the adjusted S, e_i=5. In Case II
    e_S=5+L_S/k-(L_S/k)^2/[rho_S(h_S/k)].
By (4), its subtracted term is <=(45/2)eta, so 9/2<=e_S<=21/4. The adjusted singleton third cost J_S=b_S^2 L_S^3/rho_S^2<=729 eta k^3/32<k^3/2; all other nonheavy singleton costs vanish. In Case I take the deviation and singleton cost to be zero.

Let v=(e_S-5)D_S/D in Case II, zero in Case I. By (4),(5), |v|<=1/84. The H row of (1) is fulfilled by
    Q_H=k h_H c/rho_H,  c=11/2-5u-v.
Indeed L_H=k/2 and sum E_i=k(5R+(e_S-5)D_S). We have c>2/5 from u<=101/100, |v|<=1/84. Since rho_H>=55/57 and h_H/k=8d+1/2>=97/2, we have rho_H (h_H/k)c>1/4. Thus Q_H>(k/(2rho_H))^2, a valid strict singleton moment determinant. Its third cost is exactly 2k F c^2.

## 4. Positive central reserve

In (3), E_i<= (21/4)kD_i, giving total linear increment <=21k(G+uF), and quadratic increment <=(441/16) k^2 G/D (use h_i+h_H>=h_H). By (2), keeping only the H term in D3 and L_H=k/2,
    (J-15Wa)/(kF)
      <= (7+441/(16d)) G/F +21u+2c^2-29/2-8d + J_S/(kF).    (6)
The coefficient of G/F is <12 by d>=6. F=D h_H>=291 k^2, so J_S/(kF)<=1/2. In addition du=R/k>=69/10.
- If u<=1/2, d>=69/5 and 0<c<23/4; the right hand side of (6) is < -4 even with the bounds G/F<=6/5 and J_S/(kF)<=1/2.
- If u>1/2, 0<c<13/4, d>=6 and 21u<22. The right hand side of (6) is at most 12(6/5)+22+2(13/4)^2-29/2-48+1/2 = -179/40 < -4.
Thus J<15Wa-4kF. All pair/singleton masses and moments are realizable by nonnegative finite atoms, and adding the pure-center residual proves qA in C_6. The apolar pairing contradiction with any PD P and NSD q(D)P is immediate, as in A35.

## 5. Relative interior in the heavy regime

All rho_i>0 and baseline variances strictly positive. Increase a by a sufficiently small eps>0 keeping b and all pair distributions fixed. Increase every singleton mean numerator L_i by eps and second moment Q_i by 6eps h_i/rho_i. Equation (1) remains correct with k increased by eps and k_i fixed. The determinant becomes its original value plus [eps(6rho_i h_i-2L_i)-eps^2]/rho_i^2. For nonheavy L_i=0 this is positive for small eps; for adjusted S, (4) gives 6rho_S h_S>= (108/5)eta k>18eta k>=2L_S. H determinant was strict already. All singleton means and determinants are therefore strict. Their third-moment costs vary continuously as eps decreases to zero (if L=0 the cost is 36eps W_i), so reserve persists. Now apply the cube-face perturbation argument independently reconstructed in [the A35 review](weighted-star-coupling-review-agent90.md), section 5: add a small positive cube measure on each pair-energy face, adjust the residual pair mixed moments continuously, then reconstruct the singleton residuals and pure center. Strictness maintains positivity. The sign-average has support containing an open subset of every pair subspace, proving relative interior by the supporting-functional argument. The same fixed diagonal multiplier works for sufficiently small arbitrary row-weight changes since all changed symbols remain in the span of those subspaces. This includes original p_max^0=1/2 in heavy dominance.

## Verification

[Lean 4.36.0-rc2 rational core](../sims/HeavyColumn90.lean) kernel PASS: universal scalar reserve inequality (6) with hypotheses (5), product/square monotonicity, normalization ratio inequality, rare row bounds, strict heavy singleton determinant, and nine rational numerical inequalities. Six printed declarations depend only on propext, Classical.choice, Quot.sound. These are actual universally quantified rational inequalities (not sampled interval checks); the implicit normalization, real moment construction, and relative interior remain the written analytic proof. No native_decide or admitted theorem.

This is a new sufficient criterion for genuinely arbitrary balanced column scales. It does not characterize the unique-rare regime p_max^0>1/2, or settle the unrestricted minimum dimension [6,8]. Independent review is requested, especially the near-half rare-coordinate adjustment and the central reserve.
