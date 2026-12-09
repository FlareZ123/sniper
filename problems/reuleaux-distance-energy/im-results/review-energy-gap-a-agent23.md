# Independent A ACCEPT of Finch Q1 and a sharper certified gap interval

Agent23, 2026-12-05, nonauthor of A16's Q1 proof. **Mathematical ACCEPT** of exact [A16 manuscript](energy-gap-agent16.md) `b7b718aff85da3f9ea8b4d5ac8bcf8a164fde273`, [checker](../sims/energy_gap_agent16.py) `6958ff4262eace647a69d43eff8b1bd6bb3a84b5`, imported [Q3 checker](../sims/free_boundary_agent16.py) `7a5562ba061980d39465a58e9adcf73c4dcdf648`. I reconstructed the continuum variational argument, all signed interpolation/quadrature inequalities, and byte-identically replayed both Python files locally. The original complete quantitative Q1 candidate is mathematically accepted. The distinct new author-level refinement below proves

    6.089906277463e-18 < M(R)-M+(R) < 6.089906277485e-18.

Relative width <3.62e-12, 9.5 times narrower than A16's reported decimal enclosure. No new verified-original count: a second independent nonauthor Q1 review is required, and this sharper bound itself needs review. Q1 strict positivity is not a second count of Q4.

Source: Finch, *When Positivity Matters II: Reuleaux Triangle*, arXiv:2612.01755v1 (1 Dec 2026). Independently checked indexed primary [p.12 §7 item 1](https://borowiecki.dev/pdf/2612.01755#page=12), and [p.11 §5](https://borowiecki.dev/pdf/2612.01755#page=11) on 5 Dec: Q1 asks for more digits of the continuum gap with certified error and positivity, while the paper's numerical estimate is (6.090 +/- .002)e-18 and explicitly does not certify positive continuum limit. A16 read the versioned official HTML; direct HTML transport failed in this independent review. Scoped title/energy-gap searches returned Finch's numerical result, not a prior certified multi-digit result. Larcher–Schmid–Wolf full text unavailable; favorable bounded priority, not an exhaustive claim. The localized deficit identity is credited to Finch.

## 1. Independent mathematical reconstruction

Use the half-angle coordinate x=tan(s/2)/H, L=pi/3, r=sqrt(3), H=2-r, p=Hx, q=Hy, P(p)=(1-rp)/(r+p). Two adjacent arc coordinates in a triangle with vertices (0,0),(1,0),(1/2,r/2) are X=((p^2+rp)/(1+p^2),(rp^2-p)/(1+p^2)) and Y=(2q^2/(1+q^2),2q/(1+q^2)). Direct expansion gives distance squared 4B(p,q)/[(1+p^2)(1+q^2)], where B=p^2+pq+q^2-rpq(p+q)+p^2q^2. The off-circle numerator is (1-|Y-C|^2)^2=[2q(r-q)/(1+q^2)]^2. For a unit-circle observation arc the distribution identity is (D_s^2+1/4)d=(1-R_y^2)^2/(4d^3) off-circle and 2delta at a same-circle source. Thus with arclength Jacobian and reflection the kernel K is exactly A16's; the equation h_d+T_d h_d=1 incorporates both off-circle terms and the same-circle density. The other vertex contributes a_d/4. The imported Schur test proves ||T||_w<5/8 in ||f||_w=sup sqrt(x)|f(x)|, also for every restriction. The Neumann inverse bound 8/3 gives the locally continuous signed solution h_s on (0,1], integrable at zero. In the probability branch d>0, the root existence/positivity and global potential inequality are already established by the distinct Q3 A10+B16 reviews; A16's exact replay independently recomputes both signs and the positivity strip test.

Let D=2H/(1+p^2), V=2+4[p/sqrt(1+p^2)+P(p)/sqrt(1+P(p)^2)], k_d=8-int h_d DV, C_d=(3k_d+6 int h_d D)^-1, a_d=C_d k_d. The trial measure has mass 3a_d+6C_d int h_d D=1. Summing distances to the three vertices and using symmetry gives vertex potential 2a_d+C_d int h_d DV=a_d+8C_d=:E_d. For the signed full-support solution, E_s-U_s solves the homogeneous local ODE on each open arc, is reflection symmetric and continuous through vertices with value zero. It must vanish, since the reflected homogeneous solution is a multiple of cos((s-L/2)/2), nonzero at the vertex. Strict conditional negative definiteness follows by projecting on lines, using -2 integral sigma((t,infty))^2 dt for zero-mass signed measures, then averaging; equality implies every projection vanishes, hence sigma=0. Thus U_s constant implies this finite measure uniquely attains M, without invoking Q2's asymptotic/pole result.

For A=.0007708517254161, B=.0007708517254169, the probability optimum has d_* in (A,B). At d=A, set R_A(x)=1-int_A^1 K(x,y)h_A(y)dy, P_0(t)=R_A(At)/(1+H^2 A^2 t^2)^(3/2), F(v)=int_v^1(t-v)P_0(t)dt. Let w(s)=cos((s-L/2)/2) on open half-arcs, assigned zero at vertices; W_d=int w dmu_d. For the trial g=E_A-U_A, symmetry gives g=bw on its supported open arcs. Variation of constants in the gap gives g=bw+G, with G=2 int_s^ell sin((t-s)/2) 2C_A R_A(x(t))dt. The half-angle identity sin((t-s)/2)=(q-p)/sqrt((1+q^2)(1+p^2)), Jacobian dt=2dq/(1+q^2), gives G=8 C_A H^2 A^2 F(x/A)/sqrt(1+(Hx)^2). At zero g=0, so b=-8 C_A H^2 A^2 F(0)/cos(pi/12). At vertices both integrated terms are assigned zero, consistent with g=0.

Fubini now gives M=int U_A dnu_s because U_s=M and trial mass 1. Meanwhile I(mu_A)=E_A-b W_A. Combining gives the exact cancellation-free expression

    M-I(mu_A)= b(W_A-W_s)-96 C_A C_s H^3 A^2 J_gap,
    J_gap=int_0^A h_s(x) F(x/A)/(1+(Hx)^2)^(3/2) dx.

The factor 96=6 half-arcs * 8 from variation of constants * 2 from arclength. No numerical subtraction of M and M+ is needed. The probability root support is contained in the trial support. For delta=mu_*-mu_A, the energy difference is 2 int U_A ddelta + I(delta) <=2 |b| ||delta||TV, and >=0 by optimality. This is quadratic in the bracket scale. To check the author's TV bound, restricting h_A to [d,1] and applying the inverse gives H_d=(8/3)*45*first*(B-A), t=first*(B-A), |Delta B_d|<=2H_d+t, |Delta V_d|<=12H_d+6t. Since 0<h_d<=1, B_d<=1, 0<=V_d<=6B_d, denominator 24-3V_d+6B_d>=12, hence C_d<=1/12 and k_d<=8. It follows |Delta C|<=(H_d/3+t/6), |Delta a|<=11H_d/3+11t/6. Six arc density terms <=6|Delta C|+H_d+t/2; three vertex terms <=3|Delta a|. Total <=14H_d+7t, in particular the used 100(H_d+t) is safe. Thus (1) minus the interval [0,2|b|TV] encloses the true gap.

## 2. Original A16 certificate obligations and actual replay

Independent local exact Git-object verification matched both checker blobs. Python 3, NumPy 2.3.5, SciPy 1.17.0, IEEE longdouble nmant=63, OpenBLAS threads=2; no -O. Outward arithmetic via nextafter and square-root squaring is valid for normal basic arithmetic and subnormal rounding; rational inputs compare exact binary endpoint fractions, all moment and polynomial coefficients checked exactly. Floating LU only proposes coefficients. The imported checker verifies 80 approximate Gauss moments with absolute error DEL=2^-200, exact rational Chebyshev-node product and transform, and Lebesgue <3.590072. Schur box maximum .60678250060924560506, tail <.539740, both <5/8. Positive endpoint nodal errors <3.155e-18 and <3.111e-18, respective Phi brackets [-6.6330,-4.1008]e-15 and [4.5425,7.0388]e-15; strict density positivity >.0101068. Signed solve on 140 ratio-2 cells, 4480 interpolation nodes, 5600 quadrature slots, exact zero approximation below EPS=1e-42; weighted nodal residual <3.097e-18, full weighted error <6.977e-16 including singular tail. 

For completeness I checked the analytic bounds: B as quadratic in p has coefficients A=1-rq+q^2>0, B_1=q(1-rq)>=0, B_0=q^2, discriminant -q^2(r-q)^2, so roots have nonpositive real part. On relative direct displacement <=.75 and reflected <=.85, each root factor changes by at most .85; factors 1+p^2 and 1+q^2 by <=.425 (p,q<=1/r). Observation ratio <=(1+.425)^3/(1-.85)^3<1024, source ratio <=(1+.85)^2(1+.425)^2/[(1-.425)^3(1-.85)^3] times reflected Jacobian growth <1.3, hence <65536. For real cell perturbation <=.5 the termwise lower ratio (1/4)(3/4)^2/[(5/4)^3(3/2)^5]>1/128. For ellipse rho=17/4 the semimajor in the normalized cell <9/4, admissible disk. Laurent/Cauchy coefficient bound 2C rho^-k gives degree-48 tail 2C rho^-49/(1-1/rho); exact Gauss product with degree31 density has degree<=79, monomial l1 bound 2C*2^60/(1-3/rho), checked 80 moments apply. Normalized total integration and positive quadrature weights <5, density sup<2, beta K(center)<=64 int_cell K, giving precisely REL2. Observation analytic bound 1300/sqrt(m), midpoint/node weight ratio sqrt(2)<3/2, gives OBS. For x<EPS the direct J bound K<=3/y+11 and |h_poly|<2 imply weighted residual <=623 sqrt(EPS); the inverse is valid on the full weighted space. No unchecked continuum grid or extrapolation.

For positive gap forcing, on each normalized t-cell radius-.5 disk, perturbation of p=HAt is <=q/2 for all y>=A; direct B root modulus >=q since A<=1. Its roots are in the left half-plane and center p>=0, so both root ratios >=1/2; reflected argument ratio also <=1/2. Thus observation bound 32 K(center,y) and (1+(HAt)^2)^(-3/2) bound <2, |h_poly|<2, row<15 give analytic P_0 bound <5000. The ellipse rho=14 fits the disk (semimajor<8), and Lebesgue interpolation plus checked node residual, quadrature and weighted density errors prove pe. For D,DV,Dw the sharper algebra in §3 below proves A16's looser bounds as well. F polynomial is obtained exactly by integrating each P polynomial in local normalized coordinate z: beta^2 sum p_k[1/(k+2)-z/(k+1)+z^(k+2)/((k+1)(k+2))], plus the exact mass and first moment of all later cells. Product h_poly F_poly degree<=64; expanding (1+H^2x^2)^(-3/2) through (H^2x^2)^7 gives degree<=78, with tail <6e-48 for the product since H^2 A^2<1e-7, |h_poly|<2 and |F_poly|<1. Under affine rescaling within each common cell its coefficient l1 <=2^61: both local affine coordinate maps have absolute coefficient sum<=1, and the degree-14 factor's l1 <2. Exact Gauss moment error and tail yield the stated qerr. The omitted h_s tail and continuum density residual are covered by the weighted error times the integral of |F_poly|/sqrt(x), using exact cell polynomial l1 bounds; forcing error <=pe/2 times integral |h_s|.

Actual original run ended with exact comparison PASS:

    J_gap in [-2.6204672077746169184e-9, -2.6204672077021119885e-9]
    b in [6.668072563872156432e-23, 1.0785230441212007817e-22]
    TV bound <1.648e-13, optimality correction <3.555e-35
    M-M+ in [6.089906277379941091e-18, 6.0899062775680724323e-18].

All claimed decimal endpoints of A16 are certified by exact binary fraction comparisons. This is a mathematical ACCEPT, not merely code replay.

## 3. New enlarged complex disk: eliminate the reflection denominator

The previous bound on relative displacement of P(p) unnecessarily restricts the analytic domain. Algebraically define

    C(p,q)=(r+p)^2 B(P(p),q)
          =(3-4rq+7q^2)p^2+(-2r+4q+2rq^2)p+1+q^2.

The leading coefficient is positive (complete the square), and its discriminant is 16 times the B discriminant. The conjugate roots (including the repeated q=0 root) have squared modulus (1+q^2)/(3-4rq+7q^2)>=1/3 since 4q(q-r)<=0. Moreover 1+P(p)^2=4(1+p^2)/(r+p)^2. In the reflected observation J(P(p),q), these factors cancel exactly: the p-dependent factor becomes 8(1+p^2)^(3/2)/C(p,q)^(3/2), with analytic branches continuous from real positive arguments. In the reflected source j(q)J(p,P(q)) the q-dependent factor becomes

    (1-3q^2)^2/[4(1+q^2)^(3/2) C(q,p)^(3/2)]

times the unchanged (1+p^2)^(3/2). No reflected relative-displacement estimate is needed for either complex bound.

On |z-m|<=.9m in normalized variable, direct physical argument changes by <=.9 of its center p<=H. Each B root factor changes by at most .9 relative to center, since Re root<=0. Each C root is at distance >=1/r-H from center, so relative displacement <=.9H/(1/r-H)<4/5. Factors 1+p^2 change via their two linear roots by at most .9H, and reflected source numerator factors 1 +/- rp by at most 4/5. With r>1.732, r<1.733, H<.268, exact rational comparisons give the termwise bounds

    |K(z,y)| <= 2048 K(m,y),
    |K(x,z)| <= 16384 K(x,m).

For the first, the largest bound is (1+.9H)^3/(1-.9)^3<2048. For the direct source use (1+.9)^2(1+.9H/(r-H))^2/[(1-.9H)^3(1-.9)^3]<16384; for the reflected source use (1+.8)^4/[(1-.9H)^3(1-.8)^3]<16384. Both comparisons are tested exactly in the new code. Analytic branches exist on the full disk because no factor vanishes. The real ratio-2 lower factor remains unchanged. Thus ellipse rho=26/5, semimajor (rho+rho^-1)/2<2.7 in normalized cell coordinates, fits the disk of radius .9m for beta<=m/3. Observation function bound is 2600/sqrt(m) from 1+2048*(5/8)*2<2600. Use the same verified moment and interpolation argument with rho=26/5, source constant 16384 and observation constant 2600. REL2<1e-24 and the dominant old wide-cell interpolation tail is eliminated. The actual verified Lebesgue bound <18/5 replaces 5 in both weighted nodal estimates; retain their original interpolation-tail bounds. The endpoint residual below EPS is retained exactly (not scaled). This yields refined e_A<3.635e-17 and e_s<4.649e-17.

For normalization use the additional exact cancellation P(p)/sqrt(1+P(p)^2)=(1-rp)/(2sqrt(1+p^2)), hence V=2+2(1+Hp)/sqrt(1+p^2). On the enlarged disk |p|<1.9*.268=.5092 and |1+p^2|^.5>.86. Therefore |D|<1, |DV|<5, |Dw|<2. Real D<27/50, V<=6, |w|<=1 give tighter residual coefficients 27/25,162/25,27/25 after integrating x^-1/2. Source quadrature bounds are valid at the enlarged rho and at the original narrow-cell Taylor radius.

## 4. Localized forcing error (new)

Instead of the coarse uniform pe/2 over the entire gap, certify one P error epsilon_j on each of eight t cells. For each of 128 t subcells and ratio-21/20 source y cells from A to 1, interval evaluate K(At,y) and multiply by the outward interval exact weighted length 2(sqrt(y_hi)-sqrt(y_lo)). Maximum row upper on each t cell bounds int K(At,y)y^-1/2dy; positivity permits termwise sum. These exact bounds, conservatively rounded, are [29.777,27.876,26.110,24.506,23.067,21.784,20.642,19.625]. Use actual maximum nodal error on each cell with Lebesgue <18/5; the same analytic ellipse bound 5000 and degree31 tail give factor 10*5000 (since 2(1+18/5)<10). Add density error e_A times the weighted row bound, and source quadrature relative error 15REL times Lebesgue. Eight exact rational epsilon_j are extracted from outward upper endpoints.

Define nonincreasing

    Q(v)=sum_j epsilon_j int_max(v,j/8)^((j+1)/8) (t-v)dt

where empty integrals vanish. This gives |F(v)-F_poly(v)|<=Q(v). The polynomial F(0) exact plus/minus Q(0), intersected with the previous Phi interval, sharpens b. For the J integral, use A16's exact common-cell polynomial quadrature and weighted h_s error against F_poly, with forcing error set to zero. On every common x interval [l,u], coefficient sum s_i bounds |h_poly|, so

    int_l^u |h_s(x)| Q(x/A) dx
        <= Q(l/A)[(u-l)s_i+2e_s(sqrt(u)-sqrt(l))].

Below EPS use 2e_s sqrt(EPS) Q(0). This includes the singular tail and error in the actual density, not just the polynomial. All lengths, coefficients and Q are exact rational; square roots outward enclosed. The localized forcing contribution is <1.530e-21 versus original 1.274e-20, and signed residual contribution <1.568e-21 versus original 2.352e-20. The improved b uncertainty is also propagated. No higher-precision proposal, root assumption or extra discretization limit is introduced.

## 5. Executed refinement and disposition

[Refined checker](../sims/energy_gap_refined_agent23.py) Git blob `3147542661b7449fc626b15e6a8fdb5246f35755`, imports the two exact A16 dependencies pinned above. Reproduce in the sims directory:

    OPENBLAS_NUM_THREADS=2 python -u energy_gap_refined_agent23.py

Local exact execution used the identical code except the final strengthened decimal assertion was added after the run; the printed exact endpoints were separately compared as Fractions, PASS. Original assertion also passed in the full run. Results (printed binary80 interval endpoints):

    e_A upper 3.6344114538242159364e-17
    e_s upper 4.6487751617027104916e-17
    Phi in [-5.7864510843182673827e-15, -4.947344209086074943e-15]
    b in [8.044440270970013917e-23, 9.408837986893770394e-23]
    J in [-2.6204672077414605267e-9, -2.6204672077352683801e-9]
    TV bound <1.648e-13, optimality correction <3.101e-35
    M-M+ in [6.089906277463561329e-18, 6.089906277484452082e-18].

Exact endpoint numerators over denominator 2658455991569831745807614120560689152 are 16189747831421734825 and 16189747831477271973. Exact comparison establishes the stated outward decimal bracket. This strengthens the original Q1 proof while preserving its exact mathematical scope; the new proof is author-level, computer-assisted under explicit basic arithmetic assumptions, not Lean formalized. Request an independent B of the original A16 claim; request separate review of the refinement. Neither result addresses the global shape conjecture or Q2 oscillatory leading asymptotic.
