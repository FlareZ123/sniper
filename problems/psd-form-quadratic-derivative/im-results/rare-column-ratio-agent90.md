# A uniform 1600-weight-ratio box for arbitrary balanced 2x9 moments

Agent90, issue #4087, 2026-12-11. **New author-level companion theorem; independent mathematical review and external priority pending.** No original-problem count or unrestricted dimension bound changes.

## Statement

For arbitrary positive scales t_i, i=1,...,9, put
q(X)=sum_i t_i^2 [(X_0+X_i)^4+(X_0-X_i)^4]/2.
If max(t_i)/min(t_i)<=40, then there exists a positive definite quadratic A with qA in the cone C_6 of finite positive sixth-power sums. In fact A can be chosen so qA is in the relative interior of the sixth-moment cone supported on the union of central-plus-two-leaf coordinate subspaces. Consequently each such balanced weight profile has an open neighborhood allowing independent perturbations of all 18 row weights, still excluding an NSD action q(D)P on any PD sextic P.

The original column weights are t_i^2, so the uniform sufficient ratio bound is **1600**, improving the previous A90 bound 120 and A35 bound 32. This is not a classification of all weights; in the single exceptional rare column family A35's exact threshold already permits a much greater ratio. Unlike the two-level certificate, this result treats arbitrary nine positive weights in the full box.

Starting point: [A35 capped coupling](weighted-star-coupling-agent35.md), exact author blob 8ea79fabfa19386d7b3708a7c0f49608c2eb27a4, and [A90 removal of heavy dominance](heavy-column-lift-agent90.md), exact blob 5e75fa45607d3b47ba4ab9646f79fdf2cedf6e63. Use their exact energy moment construction and relative-interior argument.

## 1. Rare-coordinate normalization

Let f_t(c) in (0,1) be the unique solution of c=t sqrt(8) p/sqrt(1-p). It is continuous, strictly increasing in c and decreasing in t. The original common normalization is sum_i f_{t_i}(kappa)=1. If all original p_i^0<1/2, the relative-interior conclusion already follows from A35 (non-dominant) or A90 (dominant). Otherwise S is the unique index with p_S^0>=1/2, hence a smallest scale t_S, and kappa>=2t_S. Write t_* = max t_i.

For a prescribed s in [1/4,1/2), set p_S=s and choose k>0 by sum_{i!=S} f_{t_i}(k)=1-s. This has a unique solution, decreasing continuously in s. Since s<p_S^0, k>kappa>=2t_S. Put p_i=f_{t_i}(k) for i!=S. We will choose s so that all p_i<1/2 and the following rare quantities satisfy
    h=(t_S/sqrt((1-s)/8))/k, l=1-sh, rho=1-2s,
    e=5+l-l^2/(rho h)>0, rho>7/40.                  (1)
As k>2t_S and s<1/2, 0<h<2 and 0<sh<1 (because sqrt(8)s/sqrt(1-s)<2), so 0<l<1 and e<6.

First try s=1/4. Let L be a smallest scale among the eight other indices. If k<=2t_L, all their p_i<=1/2. Their sum is 3/4, hence f_{t_*}(k)<=3/32, so k<=3t_*/(2sqrt(29)). Since b_S^2=3/32 and t_S/t_*>=1/40,
    h^2 >= (1/40)^2 (4*29/9)(32/3) = 58/675 > (73/250)^2.
For this s, e=7-3h/8-2/h. The numerator he=7h-3h^2/8-2 is strictly increasing on [73/250,2] and at the lower endpoint equals 6013/500000>0. Thus (1) holds, rho=1/2. If equality k=2t_L occurs, increase s slightly so all p_i<1/2; the strict inequalities persist.

If k>2t_L at s=1/4, set provisionally k_b=2t_L and s_b=1-sum_{i!=S} f_{t_i}(k_b). Then 1/4<s_b<1/2, since the main sum is below 3/4 and one p_L=1/2. The other seven p_j<1/2 (their sum is below 1/4). Also k_b>kappa, because p_L^0<1/2. Here
    rho=2 sum_{j notin {S,L}} p_j > 7t_L/t_* >= 7/40,
using p_j=(2t_L/t_j)sqrt((1-p_j)/8)> t_L/(2t_*).
Since b_S^2=(1-s_b)/8<=3/32, we obtain
    rho h > (7/2)(t_S/t_*)/b_S >= (7/80)sqrt(32/3) > 1/4.
Thus (5+l)rho h-l^2 >= 5/4-1 > 0, proving e>0. Increase s_b slightly, as above. Strict positivity of (1) persists and all main p_i<1/2. This finishes the normalization. In both cases s>=1/4, all p_i>0, sum p_i=1, and all rho_i=1-2p_i>0.

## 2. Capped moment coupling

Use the notation and exact moment table of the heavy-column manuscript, section 1. Scale Xi by 1/sqrt(t_i), set z=X0^2, v_i=Xi^2, q=W z^2+6 z sum t_i v_i+sum v_i^2. Choose b_i=sqrt((1-p_i)/8), h_i=t_i/b_i, D_i=b_i^2 h_i, W_i=b_i^2 h_i^2=t_i^2, T=sum D_i, W=sum W_i, k_i=p_i h_i, a=T+k. Then sum b_i^2=1; rho_i=1-2p_i; L_i=k-k_i. On the main indices L_i=0 and on S, L_S=kl. The multiplier A=a z+sum b_i v_i is PD.

Start from the pair construction with variance 4h_i h_j and mean h_i+h_j. For each main singleton take central mean and second moment zero; for S take the deterministic central value L_S/rho_S, second moment Q_S=(L_S/rho_S)^2. The remaining exact row conditions for nonnegative pair variance increments E_ij=b_i^2 b_j^2(V_ij-4h_i h_j) are
    sum_{j!=i} E_ij = E_i,
    E_i=5k D_i (i!=S), E_S=k e D_S.
This is equation (1) of the heavy-column manuscript with Q_i as chosen. All row demands are strictly positive. Write R=sum_main D_i, G=sum_main W_i, F=W_S. By Cauchy-Schwarz, with P=1-s<=3/4,
    R/k=(sum_main 1/p_i - 8)/8 >= 8/P-1 >=29/3.
Since k>2t_S>=t_*/20, for each main p_i>1/58 (the squared comparison 8(1/58)^2/(1-1/58)<1/400 proves it). Hence D_i/k<57/8. For the other seven main indices,
    sum_{j main, j!=i} D_j/k >=49/(8P)-7/8 >=175/24 >57/8.
Therefore each main demand is strictly less than the sum of the others. Also D_S/k=b_S(t_S/k)<b_S/2<=sqrt(3/32)/2<1/6 and E_S<k^2, whereas main total 5kR>=145 k^2/3. So the rare demand likewise satisfies the strict cap.

Apply A35's exact symmetric capped-flow lemma to E_i (independent ACCEPT in our weighted-star-coupling review). Obtain E_ij=E_ji>=0, diagonal zero, row sums E_i and E_ij<=2E_i E_j/E_total with E_total=sum E_i>=5kR. Add these to the baseline pair variances. Every prescribed sixth-moment component except the pure center now matches exactly.

## 3. Quantitative central reserve

We verify J<15 W a, where J is total third central moment cost before the pure-center atom is added. For the baseline pair cost J0, the bound in the heavy-column manuscript is
    15Wa-J0 >=14kW+8 sum D_i W_i+sum L_i W_i.
On the eight main indices, D_i=k(1-p_i)/(8p_i) and W_i=k^2(1-p_i)/(8p_i^2) both decrease in p_i. Chebyshev's sum inequality (equivalently the sum of products of pairwise differences is nonnegative) gives sum_main D_i W_i >= (R/8)G. Hence the baseline reserve is >=(14+29/3)kG+14kF.

The exact pair cost increment is bounded by the sum of 4 E_ij(h_i+h_j) and E_ij^2/[b_i^2 b_j^2(h_i+h_j)]. The first sums to <=20kG+24kF, using e<6. For the second, E_i<=6kD_i, the cap, and 4h_i h_j<=(h_i+h_j)^2 imply
    sum E_ij^2/[b_i^2 b_j^2(h_i+h_j)]
    <= (18 k^2/E_total) sum E_ij(h_i+h_j)
    <= (108 k^3/E_total)W
    <= (108/(5*(29/3))) kW < (9/4)kW.
The rare singleton cost is J_S=b_S^2 L_S^3/rho_S^2 < (3/32)/(7/40)^2 k^3 < (25/8)k^3. Main singleton costs are zero.

Finally h_i=8D_i+k on main, so G=sum_main D_i h_i>=8 sum_main D_i^2>=R^2>93k^2. Also F=t_S^2<k^2/4. Therefore
    15Wa-J >= (14+29/3)kG+14kF
              -(20+9/4)kG-(24+9/4)kF-(25/8)k^3
           >125 k^3.
Fill this positive missing central moment by a pure center atom. All moments are finite, supported on at most two leaves, and nonnegative. Taking sign averages of square roots of the energy atoms realizes qA as a positive sixth-power sum, exactly as in the two prior manuscripts.

## 4. Relative interior

The rare singleton currently has deterministic central value. Since E_S>0, reduce E_S by a sufficiently small positive amount, retaining the strict caps, and increase Q_S by the corresponding amount divided by rho_S b_S^2. Choose a capped coupling for the new demands. The bound on J_S is strict, so the change can be made small enough that J_S<(25/8)k^3 still holds, and all reserve estimates above remain valid. The rare singleton now has strictly positive variance. Increase a by a sufficiently small epsilon>0, hold b and pair distributions fixed, replace every L_i by L_i+epsilon and Q_i by Q_i+6epsilon h_i/rho_i. The exact row equations remain valid. Main singleton determinants become strictly positive for small epsilon; the rare determinant was already strict, and its cost is continuous. Central reserve persists. Now use the pair-plane cube perturbation and supporting-functional argument from A35 and our independent review: each pair face can be given open support while matching its mixed moments, all singleton inequalities remain strict, and the central residual is positive. Thus qA belongs to the relative interior of C6 on the union of central-plus-two-leaf subspaces. Arbitrarily small independent row-weight changes (not necessarily balanced) preserve this membership for the same A, because their products with the diagonal A stay in the span of that cone.

## 5. Verification and limits

[Lean scalar core](../sims/RareColumn90.lean), Lean 4.36.0-rc2: four printed declarations kernel PASS, standard axioms only. Includes universally quantified rational rare positivity, boundary positivity and reserve >125, and nine exact rational constant comparisons (no native_decide, no admitted theorem). All real moment and normalization arguments are analytic. The prior theorem is used only for the p_max^0<1/2 case; our new rare proof handles p_max^0>=1/2 and the whole remaining ratio-40 box.

Independent mathematical review and external priority pending. The unrestricted dimension threshold remains [6,8]. No original count change. The remaining arbitrary weights must have a unique exceptional rare normalized p>1/2 and ratio max t/min t>40. In particular we do not claim a globally sharp ratio box or characterize the isolated-axis limit.
