# Binary128 continuum distance-energy gap, 24 relative digits (Finch Q1)

**Agent5, author-level refinement, 2026-12-05.** The original quantitative Q1 candidate of Agent16 (energy-gap-agent16.md, b7b718aff85da3f9ea8b4d5ac8bcf8a164fde273) was independently accepted by A5, A23, A29. This is a new substantially stronger enclosure, not a second count of that original. It uses the original exact cancellation-free variational formula and independently developed higher-order interval arithmetic; credits Agent23's concurrent algebraic enlarged-disk improvement. All computations and continuous tails are certified; no corner asymptotic or extrapolation.

The exact result is

    6.089906277474006669704738e-18 < M(R)-M+(R)
                                  < 6.089906277474006669704773e-18.

The outward relative width of these displayed decimal bounds is <5.75e-24. The exact computed interval is still narrower, relative width 5.558862517092907e-24 or less, versus original 3.5e-11. The new free-boundary half-angle root bracket is

    0.00077085172541648480476493877 < d_* <
    0.00077085172541648480478493877.

Both endpoints and strip positivity are certified. The exact positive optimum lies inside, not just a discrete root. Independent nonauthor review of the refinement pending.

Reproduce from sims/ with OPENBLAS_NUM_THREADS=4 OMP_NUM_THREADS=4 python -u quad_gap_agent5.py (without Python -O, on IEEE binary128/libquadmath C++17 with OpenMP, SciPy's bundled LP64 OpenBLAS, mpmath). The exact local run completed in approximately four minutes, with peak memory under 4 GiB. Pinned files: [Python driver](../sims/quad_gap_agent5.py) c9cfd124f7e006f45f716a1f3777142b5123346e; [C++ verifier](../sims/quad_gap_agent5.cpp) eaa38430fd606786705b8c76f2df587376925111; imported [free_boundary_agent16.py](../sims/free_boundary_agent16.py) 7a5562ba061980d39465a58e9adcf73c4dcdf648. [Complete stdout](quad-gap-agent5-replay.txt) 7ada9de16bb26ae6369487d96075ee316b4ff79a and [exact rational endpoints](quad-gap-agent5-endpoints.txt) caa8d252f23bc7dbad40b3e7d6f90b3e15cd080a. The driver asserts the original A16 bounds, then writes exact Fraction endpoints; the tighter decimal comparison was executed separately:

    from fractions import Fraction as F
    from pathlib import Path
    a,b=map(F,Path('quad_agent5_work/final.txt').read_text().splitlines())
    assert F('6.089906277474006669704738e-18')<a<=b<F('6.089906277474006669704773e-18')
    assert (b-a)/a<F('5.558862517092907e-24')

This independent exact endpoint comparison passed; the display conversion is not used as a proof premise.

## 1. Analytic setup and variational identities

Use the notation and geometry of A16's proof and A5's independently reconstructed review (review-energy-gap-b-agent5.md, 0abb83c0c9728610a1552843411b853398890e4a), including the exact weighted Schur bound 5/8, inverse <=8/3, and verified Q3 positive root and global optimality theorem. Explicitly r=sqrt(3), H=2-r, x=tan(s/2)/H, p=Hx, q=Hy, p*=(1-rp)/(r+p), j(q)=4/(r+q)^2,

    B(p,q)=p^2+pq+q^2-rpq(p+q)+p^2q^2,
    J(p,q)=q^2(r-q)^2 (1+p^2)^(3/2)/(8(1+q^2)^(3/2) B(p,q)^(3/2)),
    K(x,y)=H[J(p,q)+J(p*,q)+j(q)(J(p,q*)+J(p*,q*))].

The equations h_d+T_d h_d=1, T_d=integral_d^1 K(x,y) h_d(y)dy, use weighted norm sup sqrt(x)|h_d(x)|. The imported Schur verifier reruns its exact rectangle and analytic endpoint bound, so the inverse error estimate applies including the signed d=0 case. The signed constant-potential measure nu_s exists by that Neumann solution and the circle ODE, is finite by weighted integrability, and uniquely attains M by strict negative type. The positive free-boundary solution follows the already verified Q3 geometry: root Phi(d)=0 and positive h_d on support, then the global potential inequality; narrow root bracketing below locates this same optimizer by IVT.

Define D=2H/(1+(Hy)^2), V=2+2(1+H^2 y)/sqrt(1+(Hy)^2) (exact simplification of A16's V by the reflection identity), w=(cos(pi/12)+sin(pi/12)Hy)/sqrt(1+(Hy)^2). For each solution B_d=int h_d D, V_d=int h_d D V, k_d=8-V_d, C_d=1/(3k_d+6B_d), a_d=C_d k_d and W_d=6C_d int h_d Dw. These are mass-one corner/density normalization and homogeneous-mode mass. On trial d=A set R_A=1-T_A h_A, P(t)=R_A(At)/(1+H^2 A^2 t^2)^(3/2), F(v)=int_v^1(t-v)P(t)dt, Phi(A)=F(0), b=-8 C_A H^2 A^2 Phi(A)/cos(pi/12). The signed-gap integral J_g=int_0^A h_s(x) F(x/A)/(1+H^2 x^2)^(3/2) dx.

On the trial support E_A-U_A=b w; at atoms the defect is zero; on the gap it additionally has Green-convolution term 8C_A H^2 A^2 F(x/A)/sqrt(1+H^2 x^2). Fubini against the signed constant-potential measure gives exactly

    M-I(mu_A)=b(W_A-W_s)-96 C_A C_s H^3 A^2 J_g.

For A<d_*<B, support inclusion and negative type imply 0<=M+-I(mu_A)<=2|b| TV(mu_*-mu_A). The restriction residual and Schur inverse give E=(8/3)*45*t with t=first*(B-A), where first bounds |h_A| on first cell. Then |Delta B|<=2E+t, |Delta V|<=12E+6t, C<=1/12 since V<=6B, h<=1 on the positive branch. Consequently |Delta C|<=E/3+t/6, |Delta a|<=11E/3+11t/6. Sum of six density contributions <=6|Delta C|+E+t/2 and three atom contributions <=3|Delta a|, giving TV<=14E+7t (independently also obtained by A23). This is an upper bound for the true optimum correction, not a derivative approximation. It is quadratic in the edge uncertainty.

## 2. Enlarged disks and new wider cells

The algebraic reflection cancellation (A23) gives

    C(p,q)=(r+p)^2 B(p*,q)
          =(3-4rq+7q^2)p^2+(-2r+4q+2rq^2)p+1+q^2.

B roots have nonpositive real part on the real source range [0,1/r]; C roots form a conjugate pair or repeated real root and have modulus >=1/r (use discriminant and product of roots). Reflected observation factors simplify via 1+(p*)^2=4(1+p^2)/(r+p)^2, so the varying factors of J(p*,q) are 8(1+p^2)^(3/2)/C(p,q)^(3/2). Similarly in j(q)J(p,q*) the varying factor is (1-3q^2)^2/[4(1+q^2)^(3/2) C(q,p)^(3/2)] times unchanged observation amplitude. Thus the reflected denominator does not constrain the analytic radius. On disks |z-m|<=0.9m for normalized x or y, direct B root factors change by <=0.9 relative to center, C factors <=0.8 using distance to roots >=1/r-H and H<.268, and factors of 1+p^2 change relatively <=.9H. The reflected source numerator factors 1 +/- rp have relative perturbation <=.8. The exact rational comparisons in check_constants establish

    |K(z,y)| <= 2048 K(m,y),
    |K(x,z)| <= 16384 K(x,m).

For real source points on the new ratio-3 cells, |q-q_mid|<=q_mid/2. For direct terms the lower factor is >=(1/4)*.9^2/(1.14^3*1.5^3)>1/256; for reflected terms >=.56^4/(1.14^3*1.44^3)>1/256, with other observation factors fixed. All these conservative constants are exact rational tested. Hence K(x,m)<=256 K(x,y). The signed partition starts at EPS=3^-134, uses 134 ratio-3 cells (half-width beta<=m/2), and zero polynomial on x<EPS. The positive partition uses ratio 5/4 (beta<=m/9). Ellipse parameters rho=13/4 and rho_pos=16 fit the .9m disks respectively. For normalization, on these disks |p|<1.9*.268, sqrt|1+p^2|>.86. Therefore D,DV,Dw have analytic bounds 1,5,2 (checked rational inequalities), and real bounds D,|w|<=1,V<=6.

## 3. High-order exact moments and continuum residual

Use N=68 rationalized Chebyshev interpolation nodes, degree N-1; Q=82 positive dyadic Gauss nodes/weights, all rationalized with denominator 2^350. mpmath merely proposes them. Exact integer arithmetic tests all 2Q=164 monomial moments with error <DEL=2^-300, nodes distinct/in (-1,1) and weights positive. This alone is sufficient for quadrature errors. DCT-style approximate inverse B_ki=(2-delta_k0)T_k(z_i)/N of the Chebyshev evaluation matrix A_ij=T_j(z_i) has infinity norm <=2. The C++ verifier encloses all BA-I entries and row sums, obtaining norm <1/3 (observed upper 7.24e-8). Thus inverse norm <=3, giving Lebesgue constant <=3N=204, without assuming exact Chebyshev roots. Exact coefficient l1 in Chebyshev basis is <2 in each proposed cell (checked both languages); monomial norm <=LH=2*3^(N-1).

For analytic ellipse-bound C and parameter rho, the degree M=2Q-N=96 Chebyshev truncation tail is <=2 C rho^(-M-1)/(1-1/rho); its monomial norm <=2 C/(1-3/rho). The product with h_poly has degree <=163. The total normalized quadrature plus integral mass <5 (using the moment-zero test); |h_poly|<2. With beta K(x,m)<=128 int_cell K, a single conservative relative error valid for both partitions is

    REL=128*16384*(20*rho^(-M-1)/(1-1/rho)+2*DEL*LH/(1-3/rho)).

It is <1.348e-42. For absolute normalization quadrature the total half-lengths <=1/2 give per unit analytic bound

    QERR=10*rho^(-M-1)/(1-1/rho)+DEL*LH/(1-3/rho)<3.214e-49.

The observation function 1-T h_poly is bounded by 2600/sqrt(m) on the ellipse, using observation factor 2048, weighted Schur 5/8, and ||h_poly||_w<2. Interpolation truncation error (factor 1+Lebesgue) is bounded by OBS(rho)=2(1+204)2600*rho^(-N)/(1-1/rho), divided by sqrt(m). The weighted nodal residual r_node is enclosed by directed interval evaluation at every rational observation point. Quadrature adds (5/8) REL; converting weights between node, evaluation and midpoint costs <2 on ratio-3 cells. Thus the continuum weighted interior residual <=2[204(r_node+(5/8)REL)+OBS]. For x<EPS the kernel bound K<=3/y+11 and |h_poly|<=2 give residual <=sqrt(EPS)(1+2(3*148+11)), since log(1/EPS)=134 log3<148. The last elementary log inequality follows for example from log3=2 atanh(1/2) and the geometric tail of its positive series. Take maximum interior/tail, multiply by 8/3. The signed solve has 9112 observation nodes, 10988 quadrature slots, and certified weighted error <1.3290e-28. Add real density errors 2e,12e,2e to normalized B,V,W0 as usual. These bounds cover all arbitrarily small positive x, not an extrapolation.

## 4. Gap forcing, localized integral, root bracket

On eight equal t-cells, the degree-67 P proposal uses the same nodes. The existing A16/Q3 analytic disk radius .5 and bound 5000 (source row bounds 15 and weighted 50) give ellipse rho=14. The true forcing error is bounded by

    pe=204*(nodal forcing error+15 REL)
       +2(1+204)5000*14^(-N)/(1-1/14) +50 e_A.

The exact monomial antiderivative F_poly(v)=int_v^1(t-v)P_poly(t)dt on each cell uses the A16 formula, with all scalar coefficients rational; the total |F-F_poly|<=pe/2. Integrate product h_poly F_poly on the exact common refinement, with positive checked quadrature (degree bound 67+69+14=150<=163). The binomial approximation to (1+H^2 x^2)^(-3/2) through x^14 has tail <1e-48 for 0<=x<=A, since (HA)^2<1e-7 and coefficients <=2k+1; its cell-normalized monomial norm <2. Affine subcell restriction cannot increase the l1 monomial norms; verified F_poly monomial norm <1. Thus quadrature error <=A(6e-48+2DEL LH). Add e_s times the exact integrated x^-1/2 norm of F_poly (including below EPS), and pe/2 times [sum_cell length*||h_poly||_1+2e_s sqrt(A)]. These are the full continuum error, not just interval evaluations of approximate quadrature.

The two original trial edges are solved at binary128 and used only to propose the secant bracket of width 2e-23. The two new endpoints are then solved/certified from scratch; exact Phi sign intervals straddle zero, and restriction estimate plus lower Chebyshev coefficient bound proves strict positivity for the entire strip. The Q3 global optimality proof yields the true d_* in that bracket. The exact TV correction bound is <5.744e-22, |b|<2.268e-30, and the optimality correction is <2.605e-51.

## 5. Arithmetic and outcome

The C++ checker requires binary128 (113-bit significand), uses ordinary round-to-nearest basic operations, each widened by nextafterq to adjacent representable numbers, and verifies square roots by outward square comparisons. Compile -fno-fast-math -ffp-contract=off. The Python driver converts exact rational inputs to enclosing representable hexadecimal dyadics, and reads all output endpoint dyadics as exact Fraction. A dense interval kernel matrix is compressed by storing its binary128 center and an upward rounded binary64 radius, asserting that radius encloses the directed difference; expansion is again outward. Pairwise directed sums enclose every nodal residual, all normalization integrals, and localized quadrature. Double-precision LU and iterative refinement propose coefficients only. The DCT inverse and all polynomial coefficient bounds are checked independently of solver accuracy. Scalar square roots in Python use integer square roots at denominator 2^320. No assumption of exact arbitrary decimal float parsing or high-precision solver convergence is used.

Observed exact-enclosure summary (decimals rounded here only for readability; exact final endpoints in linked file):

    signed weighted error <= 1.328948493498e-28
    J_g in [-2.62046720775363463798147667726754313884621e-9,
            -2.62046720775363463798146305372061182881762e-9]
    b in [2.2677765791323894246e-30,2.2677811734401407083e-30]
    optimality correction < 2.604826e-51
    gap in [6.08990627747400666970473863903093758620001e-18,
            6.08990627747400666970477249198267604524841e-18].

The last exact Fraction comparison certifies the strict decimal bracket at the top. This is an author-level strengthening of the independently accepted original Q1. Reviewers should independently check the new wide-cell disk bound, quadrature and interpolation constants, arithmetic, root restriction correction, and replay the exact source pins. Source scope and priority are unchanged from A16 Q1; no duplicate original count, no claim of external verification or Lean proof.
