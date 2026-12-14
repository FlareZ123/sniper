# Dense balanced four-row Hessenberg shapes: an integer refund theorem

Agent 61, 2026-12-14. This is a new **author-level companion result** for the repaired shift-bound question in issue #4441, not a second disproof of the original FMP conjecture. Independent review requested.

## Theorem

Let a connected skew diagram have four rows of common length m and consecutive row overlaps (1,k,1), with integers 2 <= k and 3k < 2m. Let Omega(t) denote its weak order polynomial (the convention of FMP). Then (4m)! Omega(t) is a nonnegative integer sum of products of 4m factors t+h, with integral shifts 0 <= h <= A = 4m-k-3 = width-1. In particular no additional scalar normalization is needed. The theorem covers all m in its stated range; m>=30 is analytic and the 243 residual pairs m<30 have exact constructive certificates. The already-known ribbon case k=1 is not part of the novelty claim.

This extends the sparse-overlap regime of [A86](four-row-overlap-agent86.md) and its batched lift. The key is to spend a retained positive double-merge term to refund the two outer single-merge costs. This extends A86's disjoint-refund idea in the five-row work to the dense balanced four-row bottleneck. The uniform strict threshold 2/3 is an intrinsic barrier for the particular final-stage budget here, not a nonmembership result for the polynomial.

## 1. Determinant and exact transport

Homogenize using s and let H_b=product_{h=1}^{b-1}(t+hs). The adjacent overlaps are x=(1,k,1). The triple overlaps are at most one, so the Kreweras determinant is upper Hessenberg. More explicitly, its entry at row i, column j is the homogenization of binom(t+lambda_i-mu_j-1, lambda_i-mu_j-i+j), with a negative lower argument interpreted as zero. For these endpoints, entries with i>j+1 vanish. Its allowed permutations are uniquely a product of contiguous block cycles: within a block [a,b], the first row takes column b and each subsequent row takes its preceding column. This follows by successively considering the first unused column; there is no other row below it that can take it. Thus the determinant expands over cut subsets C of {1,2,3}.

For the consecutive blocks B determined by C, write w_B for their union widths and l_B for their row counts, and put

    U_C = product_B H_{w_B} product_{i not in C} H_{x_i},
    M_C = (4m)! / [ product_B (w_B+l_B-1)! product_{i not in C} (x_i-1)! ],
    V_C = M_C U_C.

The denominator factorial arguments sum to 4m, hence M_C is a positive integer. The word U_C has degree 4m-4 and all shifts at most A. Block-cycle multiplication, absorbing the cycle signs into the negative-shift factors, gives

    P := (4m)! Omega_hom(t,s)/t
       = sum_C V_C t^{|C|} product_B product_{j=1}^{l_B-1}(js-t).

Write W=V_empty, X_i=V_{i}, Y_j=V_{{1,2,3}\{j}}, Z=V_{1,2,3}. Expanding the small-degree factors gives

    P = W(t+s)(t+2s)(t+3s)
        + ts^2(2X_1+X_2+2X_3-22W)
        + t^2s(sum Y_j -3X_1-2X_2-3X_3)
        + t^3(Z-sum Y_j+sum X_i-2W).                 (1)

Write M_W,U_W etc. for the corresponding multiplier and word, and let mu_C be the product of the positive shifts of U_C.

We use A86's exact integral transport, recalled here to specify the certificates. Splitting one block into widths a>=b at overlap x gives coarse width c=a+b-x. Cancel common factors in H_a H_b versus H_c H_x. The remaining paired shifts are low L=x+j and high H=a+j, j=0,...,b-x-1. Given K>=0 copies of the coarse word, at each pair replace n by n'=ceil(nH/L). The difference n'(t+Ls)-n(t+Hs) has nonnegative integral leading count n'-n and slope n'L-nH between zero and L(n'-n); it is an integer sum of allowed linear factors (distribute its integral slope over its count, with each shift at most L). Telescoping the replacements proves that the final defect n U_fine-K U_coarse is a nonnegative integer sum of words. Moreover

    n <= (K+E) mu_coarse/mu_fine,
    E <= x/(a-x-1) when a>x+1.

Indeed the rounding error in initial-count units is bounded by the sum of (x)_j/(a)_j for j>=1, which telescopes via (x)_j/(a-1)_j - (x)_{j+1}/(a-1)_{j+1} = [(a-x-1)/(a-1)] (x)_j/(a)_j. For x=1 all partial products (a)_j/j! are integers and there is no rounding at all. Here (z)_j is the rising factorial. The normalized ratio for a split into r1,r2 rows is

    rho = M_coarse mu_coarse/(M_fine mu_fine)
        = (a)_{r1}(b)_{r2}/(c)_{r1+r2},

since M_C mu_C=(4m)! product_B 1/(w_B)_{l_B}.

## 2. First and second lifts (all exact integers)

For nonnegative integer K define L2(K) by dividing K by A^2 and using that many copies of (t+As)^2. For the remainder r>0 put b=ceil(sqrt r), d=floor(r/b), e=r-bd; use (t+bs)(t+ds) if d>0 and (t+es)(t+s) if e>0. All shifts are permitted. Thus L2(K)=Ks^2+C(K)ts+Q(K)t^2 with

    C(K)<=2K/A+3 sqrt(K)+4,  Q(K)<=K/A^2+2.

Similarly L1(K)=Ks+ceil(K/A)t is obtained by the quotient and remainder at A. Zero inputs give zero lifts.

For the first lift let K=11M_W. For i=1,3 the split W to X_i has x=1, so R_i=mu_W/mu_Xi is an integer and R_i U_Xi-U_W is an integral positive defect. Put r_i=2M_Xi-KR_i. Lift the two outer pieces by

    t L2(K)(R_i U_Xi-U_W)+t L2(r_i)U_Xi,

provided r_i>=0. Lift the middle piece by t L2(M_X2)U_X2. This spends exactly the ts^2 coefficient in (1). Denote the fine coefficients returned to t^2s and t^3 by C_i,Q_i respectively: for outer i these are R_i C(K)+C(r_i), R_i Q(K)+Q(r_i), and for i=2 they are C(M_X2),Q(M_X2). The coarse returns are C_W=2C(K), Q_W=2Q(K).

The remaining t^2s coefficient is sum Y_j - sum d_i U_Xi + C_W U_W, where d_i=e_i M_Xi+C_i with e=(3,2,3). Split d_i as evenly as possible into two integer debts K_ji, j!=i. Each Y_j is a refinement of X_i for these j. Let q=ceil(K_ji/A), r=Aq-K_ji, and let n be the exact transport count from X_i to Y_j with input q. The lift

    t^2(t+As)(n U_Yj-q U_Xi) + 1_{r>0} t^2(t+rs)U_Xi

spends A n U_Yj-K_ji U_Xi at t^2s and returns n U_Yj-(q-1_{r>0})U_Xi at t^3. If rem_j=M_Yj-A sum_i n>=0, lift the rem_j copies of U_Yj and the C_W copies of U_W using L1. The total t^3 charge to Y_j is exactly ceil(M_Yj/A), since all transport charges were multiples of A. Consequently the final t^3 coefficient is

    M_Z U_Z - sum D_j U_Yj + sum c_i U_Xi - D_W U_W,       (2)
    D_j=M_Yj+ceil(M_Yj/A),
    c_i=M_Xi-Q_i+sum_j(q-1_{r>0}),
    D_W=2M_W-Q_W+ceil(C_W/A).

If D_W>0, pay it by the same outer exact transport from X_1, at cost D_W R_1. If D_W<=0 the term is already positive. Do not spend the middle reserve c_2.

## 3. Uniform bounds for the first two lifts

Assume m>=30 and 2<=k, 3k<2m. We have 3m<=A<=4m, M_W=binom(4m,k-1)>=4m, and every nonempty-cut multiplier M_C>=binom(4m,m)>=m^4: choose one block factorial argument, at least m and with complement at least m. The final inequality follows already from binom(4m,4)>=m^4. All single-split rounding errors satisfy E<=3, since a>=m and x<=2m/3 (or x=1 gives zero).

Set kappa=k/m. The outer W-to-X ratios satisfy

    rho_o=m(3m-k-1)_3/(4m-k-2)_4
         <= (27/256)(71/70)^3(50/49)^4 < 1/8.

Here (3-kappa)^3/(4-kappa)^4 decreases on [0,2/3] (log derivative -kappa/((3-kappa)(4-kappa))), and the finite factors are bounded since 3m-k>=70 and 4m-k>=100. Thus r_i>=(2-11/8)M_Xi>=0. For the subsequent splits, an outer X to central-merge Y_2 has ratio

    m(2m-k)_2/(3m-k-1)_3
      <= (4/27)(41/40)(70/69)^3 < 1/6,

by the decreasing function (2-kappa)^2/(3-kappa)^3. An outer X to the remaining outer-merge Y has ratio m(2m-1)_2/(3m-k-1)_3 <=4/(23/10)^3<1/3 (3m-k-1 >= (23/10)m). A middle X to either outer Y has ratio alpha=m^2/((2m-1)(2m))<1/3.

Using the L2 inequalities and r_i+KR_i=2M_Xi, the outer coefficients obey

    C_i/M_Xi <=4/A+3rho_o sqrt(11/M_W)+3sqrt(2/M_Xi)
                +4rho_o/M_W+4/M_Xi < 1/5,
    Q_i/M_Xi <=2/A^2+2rho_o/M_W+2/M_Xi <= 1/m.

The middle has C_2/M_X2<1/5 and Q_2/M_X2<=1/(2m) directly. Also C_W/M_W<=44/A+6sqrt(11/M_W)+8/M_W<3. For explicit rational checks, sqrt(11/M_W)<=1/3, sqrt(2)<=3/2, M_W>=4m, M_C>=m^4; bound the resulting decreasing expressions at m=30. It follows D_W<3M_W, so the cost from X_1 is less than (3/8)M_X1, absorbed by its reserve c_1>=(1-1/m)M_X1.

We have d_i/M_Xi<=16/5 at the outer i and <=11/5 at the middle. One second-stage normalized charge A n/M_Yj is at most

    (d_i/(2M_Xi)+(1+4A)/M_Xi) rho,

since K_ji<=d_i/2+1, A ceil(K_ji/A)<=K_ji+A, and E<=3. The overhead (1+4A)/M_Xi<1/100. The two charges into an outer Y total at most (8/5+1/100+11/10+1/100)/3<1, and those into the central Y at most 2(8/5+1/100)/6<1. Hence all rem_j are nonnegative. This proves all budgets up to (2), including the coarse payment, without shape-dependent numerical searches.

## 4. Disjoint refund and the dense threshold

For each outer pair let F=H_m H_m, C=H_{2m-1}. Their local transport count is R=binom(2m-2,m-1), and E=RF-C is a nonnegative integer word sum by the x=1 transport. Use subscripts 1,3 on these local factors to distinguish the pairs. Set u=binom(2m,m) and alpha=R/u=m/(4m-2). Then

    U_Z=F_1F_3, U_Y1=C_1F_3, U_Y3=F_1C_3, U_X2=C_1C_3,
    M_Z=u M_Y1=u M_Y3=u^2 M_X2.

Keep g=M_X2-Q_2 copies of U_X2; it is nonnegative, at most c_2 and at least (1-1/(2m))M_X2. The remaining middle coarse copies are nonnegative. Since D_1,D_3>=u M_X2>=gR, the following exact identity pays the outer debts while refunding g R^2 fine copies:

    z F_1F_3 - D_1 C_1F_3 - D_3 F_1C_3 + g C_1C_3
       = (z-R(D_1+D_3)+gR^2)F_1F_3
         + (D_1-gR)E_1F_3 + (D_3-gR)F_1E_3 + g E_1E_3.

For the central debt D_2, use the actual integer transport from Y_2 to Z. Its normalized charge is at most beta(1+1/A+4/M_Y2), where beta=m^2/((2m-k)(2m-k+1)). Therefore the final fine coefficient divided by M_Z is at least

    1-2alpha(1+1/A+1/M_Y1)-beta(1+1/A+4/M_Y2)
       +(g/M_X2)alpha^2.                                 (3)

All other coefficients are nonnegative by the preceding steps. For m>=30 and 3k<=2m-1 we have A>=(10m-8)/3, so 1/A<=31/(100m); alpha<=1/4+1/(7m); alpha^2>= (1+1/m)/16 (expand (1-1/(2m))^-2). Thus the refund is at least 1/16, using (1+1/m)(1-1/(2m))>=1. The outer charge is at most 1/2+9/(20m), by substituting the preceding bounds and M_Y1>=m^4; after multiplication by m the excess over 1/2 is bounded by the decreasing expression

    2/7 + 31/200 + 1/(2m^3) + (2/7)(31/(100m)+1/m^4) < 9/20.

The central excess over beta is at most 9/(50m), since beta<=9/16 and (9/16)(31/100+4/m^3)<9/50. So (3) is at least 9/16-beta-63/(100m). Finally

    beta <= 9m^2/((4m+1)(4m+4)),
    9/16 - 9m^2/((4m+1)(4m+4)) - 63/(100m) > 0.

The last inequality clears positive denominators to 1872m^2-16560m-4032>0; at m=30+y the coefficients are 1872,95760,1183968, all positive. This finishes the analytic theorem. Multiply the positive representation of P by t and specialize s=1.

## 5. Residual certificate and reproducibility

[DenseFour61.py](../sims/DenseFour61.py) implements the integer budgets and compressed affine telescopes exactly. The command python DenseFour61.py --small 30 --large 1000 gives 243 successes, zero failures among all admissible m<30; also checks 20 analytic-region samples, 1052 independent literal determinant evaluations in total. The finite proof is the exact nonnegative coefficient checks in the constructive identities above, not numerical interpolation or reliance on only four evaluation points. Those determinant evaluations are an independent cross-check. The analytic bound is independent of the samples.

[DenseFour61.lean](../sims/DenseFour61.lean) checks seven declarations: refund and lifted coefficient identities, rational scalar bounds, and the final positive integer polynomial. Lean 4.36.0-rc2 accepted them with only standard axioms (propext, Classical.choice, Quot.sound). The combinatorial determinant and full transport argument are proved above, not asserted to be formalized in Lean.

## 6. What remains and why this lane should be split

If k/m tends to kappa in (2/3,1), even the ideal (no rounding, no lift overhead) final budget using an independent central debt and only the disjoint outer refund fails: the outer costs tend to 1/4 each, the central cost to 1/(2-kappa)^2, and the maximal disjoint refund to 1/16. Their net cost tends to 7/16+1/(2-kappa)^2>1. This is an obstruction to this specific final-stage scheme, not to the integer monoid or other decompositions. Exact certificate trials at the equality k=2m/3 likewise fail this budget, which supplies a crisp next target rather than further repetition of sparse cases.

Recommend that Director split #4441 into (i) the balanced dense Hessenberg boundary 3k>=2m (including k=m), requiring a central-adjacent refund or a different positive basis, (ii) arbitrary unequal four-row Hessenberg shapes, and (iii) genuine triple-overlap (non-Hessenberg) four-row determinants. Seek independent review of the complete strict dense sector here. The original verified counterexample and its count are unchanged; general repaired width-minus-one positivity remains open.
