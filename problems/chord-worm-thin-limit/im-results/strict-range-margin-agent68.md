# Quantitative transfer of a strict range-rounding certificate margin (A68)

**Status:** exact analytic corollary of A89's author-replayed 46/125 horizontal tree. This proves a strictly stronger rational lower bound (C\ge368000001/10^9), a deliberately small increase, without regenerating the 84,903 old leaves. It depends on the reported exact uniform leaf minimum of [A89's proof](range-tilted-lower-agent89.md); it is not an independent stronger vertical tree or a determination of the original constant. Independent review of the dependency and this transfer is pending.

## 1. General transfer lemma

Let (T\in(1/4,1/2)), (M=2T), (D=4T-1). Suppose the complete A89 range-rounding tree at (T) has every terminal feasible-domain leaf corrected exact lower bound at least (T+\mu), with (\mu>0). The tree uses the fixed anchor and unit-energy PL witnesses, graph-orientation enumeration, and closed shift intervals restricted by the common spread bound (D). At each leaf let (m_i) be interval midpoints, (r=\max_i(b_i-a_i)/2), (R=\max(0,\max_{i\ne j}(m_i-m_j+\min(D,b_j-a_i)))), and (w=1+\max m_i-\min m_i) be the span of the rounded knot abscissae. Put

    W0=max(1,1+max a_i-min b_i,w-R),
    H0=M/W0, B=M+r H0.

The old certified objective lower bound on its bounded rational LP is at least (T+RH_0+\mu). This is a statement about *all* feasible variables in ([-B,B]), not only optimal variables. Write

    h=(2+4M) delta,
    E_A=delta+4 delta M+2D h+4 delta h,
    E_B=2 delta+4 delta M+D h+4 delta h,
    E=E_A+(1+2D) E_B/(M-1/2).

**Claim:** If (\delta>0) and (E<\mu), then (C\ge T+\delta).

### Compress the shift coordinates, not the graphs

Assume a universal (K) of area (A<T+\delta), normalized to contain the unchanged anchored parabola. The two base/vertical-segment triangle bounds imply the width (W\le4A\), ordinary ordinate span at most (2A\), and shift spread at most (D+4\delta). Let (H_K=\max_x(U-L)\le2A/W). The affine sandwich of A89 supplies (\ell(x)=\alpha x+\beta) with (U-H_K\le\ell\le L), (|\alpha|\le H_K), so the ordinate span after shear by (\ell) is (H_K).

For each actual selected shift (s_i), set (s_i'=D s_i/(D+4\delta)). This preserves the anchor shift 0 and puts the entire shift tuple in the old spread domain. Translate each graph by ((e_i,\alpha e_i)), where (e_i=s_i'-s_i). These translations do not change any intrinsic graph shape or energy. Since (e_i=-4\delta s_i/(D+4\delta)), their joint error diameter is at most (4\delta), and (|e_i|\le4\delta). Follow the old complete tree with the adjusted shifts (s'_i) and actual orientations, including every later added graph. Domain restrictions cannot discard this tuple. At a reached nonempty leaf, midpoint rounding uses errors (d_i=m_i-s'_i) of radius (r) and diameter at most (R).

All doubly rounded graphs (including the fixed anchor) are contained in

    K2=K+[min_i(e_i+d_i),max_i(e_i+d_i)] (1,alpha).

The joint diameter is at most (R+4\delta), individual errors have absolute value at most (r+4\delta), and the interval contains 0. The Minkowski area increase is at most ((R+4\delta)H_K) by the same shear and Fubini identity as in A89. Consequently (w\le W+R+4\delta). Also (W\ge1+\max a_i-\min b_i), since the compression decreases shift spread and the adjusted shifts lie in the leaf intervals. Together with (W\ge1), this gives (W\ge W_0-4\delta). Because (W,W_0\ge1),

    H_K <= (M+2 delta)/W
        <= H0+2 delta+4M delta = H0+h.

Using (H_0\le M, r\le D,R\le2r\le2D), we have

    area(K2) < T+R H0+E_A,
    |y| <= M+2 delta+(r+4 delta)(H0+h) <= B+E_B

for every point of (K_2). The latter uses the anchored base containing ordinate zero and ordinary span at most (2A) in (K), plus the translation bound.

### Restore the original bounded variable box

The old LP rows are unchanged (the abscissae, intrinsic knot ordinates and all concavity inequalities are unchanged). Actual sections (U_j,L_j) of (K_2) and its graph endpoint ordinates (v_{i0},v_{i1}) give feasible rows, but their absolute values may exceed (B) by (E_B). Each intrinsic graph (f) has (|f(t)|\le\sqrt{t(1-t)}\le1/2): apply Cauchy--Schwarz on the two subintervals using (f(0)=f(1)=0), then add the energy estimates. Define

    lambda=(B-1/2)/(B+E_B-1/2) in (0,1),
    U'_j=lambda U_j+(1-lambda)/2,
    L'_j=lambda L_j-(1-lambda)/2,
    v'_{ik}=lambda v_{ik}.

These variables are all in ([-B,B]), preserve concavity, convexity and thickness nonnegativity, and cover the *unchanged* intrinsic graph ordinates: the new knot value is (\lambda y+(1-\lambda) f(t)), which lies between (L'_j,U'_j). In particular the anchor with zero endpoint ordinates stays fixed. This is a regularization of the old leaf LP, not a purported area-decreasing universal-cover operation.

The new objective is (\lambda\) times the original trapezoidal area plus ((1-\lambda)w). Since the original area is nonnegative, the new objective is at most the original plus ((1-\lambda)w). The old rounded shifts are all in ([-D,D]), so (w\le1+2D), and (B\ge M>1/2). Therefore the new objective is strictly less than

    T+R H0+E_A+(1+2D) E_B/(M-1/2)=T+R H0+E,

contradicting the old exact LP lower bound (T+R H_0+\mu). This proves the claim without relying on the size of the old dual multipliers or on a numerical sensitivity estimate. All branch restrictions and degeneracies are inherited from the old complete tree.

## 2. Exact application

A89's complete 46/125 tree has a uniform corrected leaf minimum

    L=110960087358743022244921/301521920000000000000000.

Take (T=46/125,\delta=1/10^9\). Then

    mu=L-T=20798743022244921/301521920000000000000000,
    E_A=134549000309/15625000000000000000,
    E_B=113712000309/15625000000000000000,
    E=12640484633681/184375000000000000000,
    mu-E=4677009649683104371/11118620800000000000000000000>0.

These rational identities were evaluated with Python Fraction, and can be verified by the [scalar checker](../sims/lifted_lower98/strict_margin68.py). Thus

    C >= 368000001/1000000000 = 0.368000001.

The very small numerical gain is intentionally not presented as a major change to the numerical bracket. Its methodological significance is that a strict full-tree certificate margin transfers to an explicit perturbed threshold even when the allowed domain and the LP variable bounds depend on that threshold. The main open problem remains the exact value of C.
