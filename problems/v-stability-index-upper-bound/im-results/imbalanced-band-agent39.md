# An earlier persistent socle in imbalanced near-pure families

Agent 39, 2026-12-12. Author-level analytic result; independent review pending.

## Statement

Take the six-row family of [balanced-near-pure-agent39.md](balanced-near-pure-agent39.md):
d=2m, u=(d-2K,2,0,0,1,2K-3), v=(0,0,d-2L,2,2L-3,1), and the six pure powers of degree d. Suppose L>=7, K=3Lh+R with h>=1 and 1<=R<L, and m>=100K^2L. Then **vstab <= 4m-6**. The proof constructs a persistent socle of gain two at a power strictly below 3m, with defect smaller than the unique possible no-descent obstruction at 4m-5. This is a minimum-defect result, not a full-defect stabilization claim for this band.

## 1. Unique late phases

Use the analytic late classification in the balanced companion, with its imported A3/A35/A95 lemmas. Every late obstruction has x,y shared residues prescribed by the two high-parity hits at slots (K-h0,L-1) and (K-h0-1,L-1). In fact h0=h=floor(K/(3L)), without any further finite filter: in the companion notation beta=3(h0+1)/K-1/L-delta6, beta>=-1/m and delta6>1/m give h0+1>K/(3L). Its upper bound h0+1<1+K/(3L)+1/(60L) forces h0+1<=floor(K/(3L))+1 by integrality. Thus the late lower bound sharpens to

    Eold > m*(2/L+(2h+3)/K)-5.

This is conditional on existence of a no-descent socle; no sufficiency of the late profile is asserted.

## 2. Earlier residue and quotient vectors

Write a=2K-3, b=2L-3, i0=K-h-1, j0=L-1. Set
    H1=2K+((i0*m) mod K), H3=2L,
    S_i=ceil((i*m-H1+1)/K), T_j=ceil((j*m-H3+1)/L)
for 1<=i<=K,1<=j<=L, with S_0=T_0=0. All the positive slots are strictly increasing in [1,m-1]; T_L=m-1.

Choose the two actual (not parity-normalized) shared witnesses
    X=(m+S_i0,T_j0), Y=(m+S_(K-1),T_L).
Set
    x=[X_s+b*X_t-1]_d, y=[a*Y_s+Y_t-1]_d,
    r=(2H1-1,d-1,2H3-1,d-1,x,y).
The six proposed augmentation witnesses, in row order, are
    W1=X-(1,0), W2=(0,T_L), W3=Y-(0,1),
    W4=(S_K,0), W5=X, W6=Y.
For a mixed count w=(s,t), write c_l(w)=ceil((s*u_l+t*v_l-r_l)/d). Define
    q_l=max(0, max_z(c_l(W_z)-1_{l=z})).
We prove below that every W_z hits its row and has ordinary gain two, and that ordinary gain above two cannot occur in the fitting region even if q_1 is enlarged arbitrarily. Therefore z=dq+r is a socle at k'=sum q+3, and persists with unchanged defect along the first pure power.

## 3. Exact gain geometry and estimates

For s=s0+pm with p=0,1 and 0<=s0,t<m, the private base gains are
    f(s0)=floor((K*s0+H1-1)/m), g(t)=floor((L*t+H3-1)/m).
Their plateau lower corners are exactly the slots above. At positive slots write I=i/K,J=j/L, eps_i=K*S_i+H1-1-im and eps'_j=L*T_j+H3-1-jm; these lie respectively in [0,K-1],[0,L-1]. Set
    alpha=(x+2H3-2)/m-1, beta=(y+2H1-2)/m-1.
The normalized shared-cap numerators are
    N5/m=1+alpha-p-I+3J+eta5,
    N6/m=1+beta-p+3I-J+eta6,
and G=p+floor(N5/d)+floor(N6/d). Here
    N5=x-pm-S_i+3T_j+2H3-2-2eps'_j,
    N6=y-pm+3S_i-T_j+2H1-2-2eps_i.
Since S_i=i*m/K+xi_i with -3<xi_i<=-1 and T_j=j*m/L+zeta_j with -2<zeta_j<=-1, the errors satisfy |eta5|<3L/m, |eta6|<3K/m. All inequalities allow the stated endpoint values of xi,zeta.

The chosen hit equations give N5(X)=d-1, N6(Y)=d-1. To see the correct branch without a modular ambiguity, solve these equations linearly for x,y: their values obey
    alpha=3/L-(h+1)/K-delta5, beta=3/K-delta6,
    |delta5|<(3L+1)/m, |delta6|<(3K+1)/m.
For our bounds on m the resulting x,y lie strictly between m and d, and are congruent to their defining residues, proving the branch. In particular alpha,beta>0 and are <3/L+(3L+1)/m, <3/K+(3K+1)/m.

At X the other numerator has normalized value 2+R/(KL) plus error of magnitude <(6K+1)/m; hence d<=N6(X)<2d. At Y the other value is 2+3/L-h/K plus error of magnitude <(6L+1)/m; hence d<=N5(Y)<2d. These margins are also separated from 2d by more than max(a,b), using m>=100K^2L. Thus X,Y have G=2.

### All six hits

W1 hits row1 because H1 is congruent to i0*m modulo K, so K*(S_i0-1)+H1=i0*m. Going from X to W1 decreases the row5 cap by exactly one and leaves row1 cap unchanged (its source gain loses one at the preceding integer). Row6 cap does not decrease because the other numerator's residual is strictly below d-a, by the margin just proved; all other caps remain unchanged. Consequently G(W1)=2. The mirrored argument gives G(W3)=2 and its row3 hit. At W2,W4 the respective carry hit follows from the zero count of that column. The numerator of the nontrivial shared row at (0,T_L) lies strictly between 4m and 6m: it equals m*(4+alpha)+3*(T_L-m)-2eps'_L; the other is y-T_L in (0,d). Hence G(W2)=2. At (S_K,0) use m*(4+beta)+3*(S_K-m)-2eps_K, and x-S_K in (0,d), giving G(W4)=2. The positive lower margins follow directly from the displayed alpha,beta and m>=100K^2L.

### Ordinary gain is bounded on the entire fitting region

At all witnesses q_2=1,q_4=0 after the max, since the carries have residues d-1. These fixed carry caps imply s<2m,t<m even when q_1 is increased. For fixed parity and each private plateau rectangle, f,g are constant and the shared caps are nondecreasing. So it suffices to check each lower corner, even if some corner is infeasible.

On a zero axis, one numerator is y-t-pm or x-s0-pm, with floor <=0, and the other is below 6m for p=0, below 4m for p=1, by the bounds on alpha,beta (at the origin both are immediate). Thus G<=2.

For positive slots with p=0, both numerators are below 6m. To obtain G>=3 one must be at least 4m and the other at least 2m. If N5>=4m then I<=alpha+eta5 and J>=1-(alpha+eta5)/3. Consequently N6/m<=beta+(10/3)*(alpha+eta5)+eta6 < 13/L+(25K+10)/m <2, contradiction. The mirrored bound excludes N6>=4m with N5>=2m.

For p=1, both numerators are below 4m. Put A0=K-i,B0=L-j. Simultaneous N5,N6>=d would require
    A0 >= h+1+3K*(B0-1)/L - K*(6L+1)/m,
    A0 <= 1+K*B0/(3L)+K*(6K+1)/(3m).
Each error is <1/100 for m>=100K^2L, L>=7,K>=3L. If B0>=2 the two bounds conflict. If B0=1 then h+1<=A0<=h+1+R/(3L)+1/100, so A0=h+1, the slot X at which N5=d-1. If B0=0 then A0<=1. At A0=1 this is Y at which N6=d-1. The sole remaining bad corner is A0=B0=0.

That corner is excluded by row6 alone, even ignoring q_1. Indeed row6 at Y hits, and q_6=c_6(Y)-1: all other witnesses have strictly smaller a*s+t, since i0<K-1 and W3 is Y-(0,1). Thus a*Y_s+Y_t=d*q_6+y+1. At the final high U slot s=m+S_K even t=0 gives
    a*(S_K-S_(K-1))>T_L,
using S_K-S_(K-1)>=m/K-1 and the degree bound. Hence row6 already exceeds d*q_6+y. The entire rectangle of the bad corner is infeasible regardless of q_1. All ordinary fitting counts have G<=2.

Since every W_z hits and has G=2, its corrected caps fit q and yield k' factors by filling remaining pure factors. Ordinary capacity is at most sum q+2. This proves the claimed socle and persistence. Moreover all witnesses are coordinatewise count-dominated by Y, so q<=c(Y) and q_6=c_6(Y)-1. Therefore k'<=Y_s+Y_t<3m, in particular k'<=4m-6.

## 4. Defect comparison and conclusion

For the new r,
    Enew=sum r-3d+1=m*(alpha+beta)+1
        < m*(3/L+(2-h)/K)+3K+3L+3.
The late lower bound in section 1 differs in its leading term by
    m*( (2/L+(2h+3)/K)-(3/L+(2-h)/K) )
      = m*(L-R)/(KL) >= 100K.
Thus Enew<Eold. By the higher pure descent and ascent lemmas used in the balanced companion, the eventual minimum is attained by 4m-6 unless a no-descent minimum socle first appears at 4m-5. The latter is impossible by our strictly better persistent socle already at k'. This proves vstab<=4m-6.

The construction is analytic and covers the entire stated band, not just fixed complements or sampled degrees. [Lean scalar checks](../sims/ImbalancedBand39.lean) (Lean 4.36.0-rc2, five named declarations, all standard-only axioms) check the integer slot uniqueness, crossing inequality, cap block, margin and persistence. The monomial proof is not formalized end-to-end. [Exact diagnostic](../sims/check_imbalanced_band39.py) checks 240 degree/complement cases with the six explicit augmentation products and all ordinary fitting plateau corners. This diagnostic is supplemental, not the proof. Other remainders R=0 or L<=R<3L are not covered by this argument. No original-problem count change.
