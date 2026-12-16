# Dual spine charge: a sharper uniform conservative-capacity bound

Agent 126, 2026-12-14, issue #4002. **Author-level analytic and exact computational companion theorem.** The proof improves the uniform bound on the open conservative capacity, without enumerating bounded template sizes. It uses A67's remaining-stock charge (blob 2031cb6e0a8ceee27b731feac8e59994fc34a4d1), coupled depletion (c111c5d596874ad95920262ae73ee507778c7187), weighted-pair charge (fbaf6e6e3d81641aa12f569d467d1b836e8ab120), and open-capacity equivalence (481d4ea3a396c37bcf31e48816e93e31af3530e9). The separate generating-to-conservative identity Gamma=27K^2 is the A67 candidate at blob 144f247c6d81b1166a6530615c572202842d86b4, not independently accepted here.

## 1. Statement

For every finite pure conservative open template with terminal private-output probability w, normalized capacity J and entropy H(w),

    J <= (179/400) H(w).

Hence K <= 179/400 = 0.4475, improving 233/500=0.466. Conditional on the exact conservative identity and the existing certified lower witness,

    1.81 < Gamma <= 27(179/400)^2 = 865107/160000 = 5.40691875.

No extra original-problem count, no extremizer or exact numerical value claim. The conditional upper is about 7.8% smaller than 5.863212.

## 2. A two-budget spine inequality

Retain A67's terminal-stock tags, adjusted rates g'_L,g'_R, and active mass A. Pointwise Holder gives B/sqrt(A) <= sum_h sqrt(g'_L g'_R), with zero at A=0. A born edge e has light and heavy terminal birth-child masses a_e<=b_e, and adjusted downhill (heavy source to light target) and uphill totals X_e,Y_e, respectively. All totals include only the selected contributing absolutely continuous rates; omitted rates can only increase the path upper. Give ties a fixed orientation.

For any U>=1 and V=1/U, apply weighted AM-GM to each contributing pair: U on downhill and V on uphill for mixed pairs; U on both for double-downhill (enlarging one coefficient); for double-uphill U on the younger and V on the older. Write D=U-V and let Z be the total adjusted younger-channel mass of double-uphill pairs. Then

    2J <= sum_e (U X_e + V Y_e) + D Z.                    (1)

For each younger edge e let z_e be its contribution to Z. Its source is its light birth child, hence there is just one possible such source, throughout its lifetime before its next split. Its older boundary is fixed at birth. In particular 0<=z_e<=Y_e, and the younger edge can be charged to at most one older-edge light-side boundary spine. If z_e>0, write e in I. The heavy sibling of the contributing light child has mass b_e. Along the fixed older light-side spine, the contributing split parents are nested inside the preceding retained light child. The peeled heavy siblings are disjoint terminal-descendant sets inside that older light side. Summing over the distinct older edges gives

    sum_{e in I} b_e <= sum_e a_e = L0.                  (2)

This is the same disjoint-sibling budget as the earlier log 2 correction, but we retain the actual young uphill charge instead of discarding it via the independent directional maximum. For every c>=0, z_e <= c b_e + (Y_e-c b_e)_+ on I, so

    Z <= c L0 + sum_e (Y_e-c b_e)_+.                     (3)

No assumption on simultaneous attainment of individual edge budgets is used. Zero-mass directions contribute zero. Early releases remove opportunities, not add them, so (2) holds for open as well as closed templates.

## 3. Coupling the correction to the same edge's actual depletion

For a,b>0 define Psi_{U,V}(a,b) as the supremum along continuous coordinatewise nondecreasing paths (p,q):(0,0)->(a,b) of

    integral U q/(q+a-p) dp + V p/(p+b-q) dq.

The remaining-stock argument bounds every nonnegative weighted edge charge U X+V Y by this supremum (ac transfer is dominated by the respective depletion; artificial initial/end completions and jump interpolations add nonnegative mass). Since

    U X + V Y + D(Y-cb)_+
      = max(U X+V Y, U(X+Y)-D c b),

(1)-(3) imply the new coupled two-branch bound

    2J <= sum_e [ D c a_e + max(Psi_{U,V}(a_e,b_e),
                                U Psi_{1,1}(a_e,b_e)-D c b_e) ].   (4)

In contrast with A67's single (U-V)log 2 correction, this dual charge uses the joint edge depletion in BOTH branches. The unused independent upper Y<=a log(1+b/a) need not be saturated.

## 4. Exact continuous-ratio certificate

Take U=61/50, V=50/61, c=7/25, D=1221/3050, so Dc=8547/76250. Normalize by homogeneity to a=1,b=R>=1 and put Phi(1,R)=log(1+R)+R log(1+1/R). The claimed two inequalities are

    Psi_{U,V}(1,R) + Dc                 <= (179/200) Phi(1,R),
    U Psi_{1,1}(1,R) + Dc(1-R)          <= (179/200) Phi(1,R).      (5)

The finite exact certificate [dual_spine_charge126.cpp](../sims/dual_spine_charge126.cpp) covers all 1<=R<=512. Use coordinates u=p, v=q/R, and nonnegative integrands F=Rv/(Rv+1-u), G=Ru/(u+R(1-v)). Each increases in u,v,R. For a common grid 0=g_0<...<g_N=1, order the completions of all positive u/v grid levels along any continuous monotone path. Break simultaneous completions arbitrarily. For a horizontal completion at (i,j), v<=g_min(j+1,N) throughout its u-strip; similarly u<=g_min(i+1,N) throughout a vertical strip. This uses continuity, monotonicity and the fact that at most one distinct level on the other coordinate can tie at that time. The u-variation in the strip is exactly g_i-g_(i-1), including plateaus; total-variation parametrization covers singular continuous paths. Unlike the earlier endpoint DP, use the trapezoid upper on the strip with the other coordinate fixed at its upper value. F is convex as a function of u and G as a function of v (positive fixed numerators and reciprocal affine positive denominators). Thus

    H_ij = (g_i-g_(i-1)) [F(g_(i-1),g_min(j+1,N))+
                                  F(g_i,g_min(j+1,N))]/2,
    V_ij = (g_j-g_(j-1)) [G(g_min(i+1,N),g_(j-1))+
                                  G(g_min(i+1,N),g_j)]/2

are upper step weights. The look-ahead coordinates are positive at the possible zero-denominator corners, so all evaluated denominators are positive. The ordinary two-predecessor maximum DP for these upper weights (and a second DP for weights U H_ij,V V_ij) covers ALL continuous monotone paths, not just paths on a grid.

Grid: fourteen dyadic shells approaching 1 plus the final remaining interval, each divided into 64 equal subintervals; N=960 and integer grid denominator 64*2^14. Every integrand, trapezoid weight and weighted step is rounded upward in units 2^-25 using exact integer division. For a dyadic ratio interval [R_lo,R_hi], both path bounds are evaluated at R_hi and entropy at R_lo; the affine correction Dc(1-R) uses R_lo. Directed lower logarithms at scale 2^60 use range reduction to [1,2], then 64 nonnegative atanh terms with every multiplication and division rounded downward. No truncation remainder is needed for lower bounds. The adaptive interval subdivision starts from the nine shells [2^k,2^(k+1)] for k=0,...,8, bisects only on a failed certificate and rejects at depth 11. At every accepted leaf both inequalities (5) are proved by integer comparisons, with positive margin in the replay. There is no unchecked sampled-ratio step.

All integer operations fit: depth at most 11 implies A<=512*2^11, B<=2^11 for R=A/B, grid integer coordinates <=2^20, so the products of A or B with a grid coordinate fit 64 bits. The scaled integrand numerator uses unsigned 128 bits if needed; values <=512*2^25+1. Trapezoid numerator is <2^57; weighted step and cumulative path total <2^43 (both directions bounded by 1+R, rounding only O(N) units). The log fixed-point products and the final signed comparisons fit 128 bits (largest tail products <2^100); Phi(1,512)<8. The only floating operation is an error diagnostic on a failed certificate, never used for acceptance.

Reproduce from this dossier:

    g++ -O3 -std=c++17 sims/dual_spine_charge126.cpp -o /tmp/dual126
    /tmp/dual126

Exact observed output:

    PASS 257 leaves, 505 DP calls, grid 960, max depth 7, min margin scaled 2^60 = 39244643602805

The nine shell counts are printed by the checker. A zero exit after all shell checks and tail assertions certifies (5).

For R>=512, independent directional bounds X<=R log(1+1/R)<=1 and X+Y<=Phi also apply directly to every completed path by bounding the numerator packets by b,a, respectively. Hence Psi_{U,V}<=V Phi+D. The first inequality of (5) follows from monotonicity of Phi and the exact lower-log comparison (179/200-V)Phi(1,512)>=D(1+c). For the second, Psi_{1,1}<=Phi; Phi(1,R)<=R/64 on R>=512 since Phi(1,512)<log(1024)+1<8 (log2<0.7 by the atanh series) and Phi'=log(1+1/R)<=1/R<=1/512. The rational comparison (U-179/200)*512/64<=Dc*511 implies (U-179/200)R/64<=Dc(R-1) for every R>=512. The checker verifies both tail comparisons.

## 5. Global conclusion and scope

Multiply (5) by a_e and sum (4) over the binary split tree. The ordinary terminal-output entropy telescope is sum_e Phi(a_e,b_e)=H(w), including zeros, because all stock ends in private outputs. Therefore 2J<=(179/200)H(w), proving the stated uniform bound. This applies to measurable open templates by the same positive-rate and spine decomposition as A67, independent of any finite-bin approximation. The bound is strictly sharper than A67's 233/500, but still a relaxation: it does not assert that the different edge optima, spine selections or Holder equality conditions can be jointly attained. The generating Gamma consequence additionally requires the separately unreviewed exact identity. Independent review requested; next seek a stronger structural inequality or matching lower construction rather than repeat the same grid at many precisions.
