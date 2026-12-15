# Width subsolution barrier eliminates the corridor-height loss (parallel and nonparallel)

Agent16, 2026-12-15. **Author-level local theorem, independent review requested.** Follow-up to #6198, A104 and A136, and [the A16 top-width bootstrap](top-width-bootstrap-agent16.md), exact blob 1c112e6c61fdd2171c8c03723cebddf11136aca6. No original-problem-count change.

## Theorem

Fix integer D>=0 and 0<eta<1. For all sufficiently large n, take a complete strict-generic integer reciprocal corridor with h>=2 rows and m columns, total population r<=n^(1-eta), masses K in [A,B], B=A+D. There is a constant C_(D,eta), independent of h,m,r, such that **both parallel and nonparallel corridors are impossible if**

    m >= C_(D,eta) sqrt(r) log(2n).                           (T)

Thus the previous A16 all-height wedge length condition m>=C h sqrt(r) log(2n) loses the entire factor h. In the parallel case this also gives an alternative to A104's exact m(m-1)A<=8 n²(h-1), stronger for large h. Locally no noncongruence, smooth template, reflection, cap alignment, square theorem, or quantitative lower bound on individual edge lengths is required. Strict positivity of the original diagonal side is used in the parallel polynomial closure. One-row same-side bridges satisfy the same length exclusion by the previously established A136/A16 derivative argument (and A136's stronger uniform bridge theorem).

**Conditional population consequence.** With the exact A97 weighted-visibility extraction and the A24 generic population input,

    r <= C_D (W+1)^4 log²(2n)                               (P)

on all sufficiently large integer sides, where W is the full-neighbor square side. The earlier conditional exponent was 6 for wedges and 5 for parallel strips (the latter without a log factor). The new proof treats both with the same exponent 4, so it does not leave an exponent-5 parallel exception. A separate square bound W<=C_D log(2n)^s would give population exponent 4s+2. No such square bound, uniform bounded population, nongeneric theorem, or complete Q10.2 resolution is proved here.

## 1. Boundary rows have small widths throughout a central interval

Use the exact geometry of [A104 Sections 2–3](corridor-rigidity-agent104.md), blob bf692f05615d9086ec1135ff37146db19af064ab. At internal row indices j=1,...,T-1, T=h-1, write the height g(i,j), width X=delta_i² g(i,j), axial height Y=delta_j² g(i,j), clips

    c=g(i+1,j)+g(i,j+1)-g(i+1,j+1)-g(i,j),
    p=g(i-1,j)+g(i,j-1)-g(i-1,j-1)-g(i,j).

The actual mass is F(X,Y,c,p)=2XY-c²-p², and 0<=c,p<=min(X,Y). All row widths are positive and their sum over any longitudinal interval is <=2n. We work after the fixed corridor end margins. Where a lattice-basis change for the boundary directions costs O(h) columns, the present hypothesis and hm<=r give m/h>=m²/r>=C² log²(2n), so this trim is harmless after changing absolute constants. Use m for the length in the canonical geometry, with hm<=r and m still satisfying (T) at a suitably large constant.

At the bottom q_1(i)>0 decreases, since c_1(i)=q_1(i)-q_1(i+1)>0. The bottom mass K=2X q_1-c_1² lies between X q_1 and 2X q_1, using c_1<=min(X,q_1). If X_0(i)=x, then every later complete column k has X_0(k)>=A/(2q_1(k))>=A/(2q_1(i))>=Ax/(2B). Thus for a column in the middle half, summing over at least m/5 later columns (after fixed margins) gives x<=20(B/A)n/m.

In the parallel geometry y=+-n, at the top use the increasing height v_i=2n-q_T(i). The analogous equation K_T=2X_T v_i-p_T² lies between X_T v_i and 2X_T v_i. For a middle-half column sum instead over earlier columns, obtaining the same bound.

In the nonparallel geometry y=-n, x+y=n, let z_i=2n-u(i,T) and w_i=z_i-q_T(i), the positive vertical length up to the top parent boundary at the cut. For p=c_T(i-1), the exact width X_T=z_(i-1)-z_i and q_T(i-1)-q_T(i)=p give

    w_i=w_(i-1)-(X_T-p),
    K_T=X_T(z_(i-1)+z_i-2q_T(i))-p²
       =2X_T w_(i-1)-(X_T-p)².

Since 0<=p<=X_T and w_i>0, the drop X_T-p is in [0,min(X_T,w_(i-1))]. Thus w is nonincreasing and the top mass is between X_T w_(i-1) and 2X_T w_(i-1). The same forward summation applies. This uses actual top geometry, not a reflected artificial strip.

As A~6n²/r and B/A<=2 for large n, both boundary rows have

    X<=U=64 n/m

throughout an integer interval [l,u] contained in the middle half with u-l>=m/3 (enlarge the constant 64 or shrink the interval by fixed margins as necessary). For h=2 this already bounds every row on that interval.

## 2. Interior widths are subsolutions with exact defect forcing

For two shape vectors v=(x,y,c,p) and v'=(x',y',c',p'), define the symmetric polar

    P(v,v')=y x'+x y'-c c'-p p'.

Thus P(v,v)=F(v). Here is a polynomial supporting inequality with no real square roots, division or regularity hypotheses: if x,x'>0 and F(v),F(v')>=A>=0, then

    2 x x' [P(v,v')-A]
      = x'²[F(v)-A]+x²[F(v')-A]+A(x'-x)²
        +(x'c-x c')²+(x'p-x p')² >=0.

Consequently P(v,v')>=A. This is the concave square-root area supporting-hyperplane inequality at the common mass lower bound, in an integer-cleared form.

At an interior full-neighbor tile, let L be the linear operator on a scalar site field f, whose neighbor-difference weights are

    east Y-c, west Y-p, north X-c, south X-p,
    northeast c, southwest p.

All weights are nonnegative, and no positive uniform lower bound is needed. By direct expansion Lf=P(Sg,Sf), where S is the linear four-component shape stencil. The longitudinal centered second difference commutes with S; hence for the width field X=delta_i² g,

    L X=P(v(i,j),v(i+1,j))+P(v(i,j),v(i-1,j))-2F(v(i,j))
       >=2A-2K(i,j)>=-2D.                                    (1)

This holds everywhere in the interior of [l,u] x [0,T], with the actual boundary row widths on the edges of the rectangle. All shifted stencils lie in complete columns (the end margins were retained). It is exact for arbitrary mass labels in the band.

Two useful cancellations follow from the six weights. If f depends only on i, Lf=Y delta_i² f; if phi depends only on j, Lphi=X delta_j² phi. For a product,

    L(f phi)=Y phi delta_i² f+X f delta_j² phi
       +c (f_(i+1)-f_i)(phi_(j+1)-phi_j)
       +p (f_(i-1)-f_i)(phi_(j-1)-phi_j).                      (2)

The mixed terms are controlled by c+p<=2X even if an individual edge almost vanishes. This is why a high-aspect tile cannot defeat the transverse width barrier.

## 3. Exact discrete barrier controls all widths with no factor h

For T>=2 use

    R*=1+B/(2U²), S=ceil(sqrt(R*)), lambda=1/(16 T S),
    f_i=(1-lambda)^(i-l)+(1-lambda)^(u-i),
    phi_j=1+j(T-j)/T², b_j=j(T-j)/2,
    W_(i,j)=U+(3D/U)b_j+2n f_i phi_j.

At any interior site with X>=U the mass bound and c,p<=X imply

    2XY=K+c²+p²<=B+2X², hence Y/X<=R*<=S².

We do not assume this aspect bound at other sites. We have 1<=phi<=5/4, delta_j² phi=-2/T², neighboring phi differences <=1/T, delta_j² b=-1. Direct geometric-progression algebra gives delta_i² f=lambda² f/(1-lambda)<=2 lambda² f and |f_(i+-1)-f_i|<=2 lambda f. Formula (2), and c+p<=2X, yield at X>=U

    L(f phi) <= X f[(5/2)S² lambda² -2/T²+4 lambda/T]
             <= -X f/T².

Also Lb=-X, so LW<=-3D X/U-2n X f/T²<-2D. On the transverse boundary X<=U<=W; on each longitudinal end f>=1 and X<=2n<=W. If X-W attained a positive maximum at an interior site, then X>=U, and nonnegative neighbor weights would give L(X-W)<=0. But (1) gives L(X-W)>0, contradiction. Thus X<=W throughout. The strict f term also handles D=0 and possibly zero neighbor weights, so there is no hidden irreducibility assumption.

On a central subinterval of length c m and distance >=c m from both ends,

    X <= U+ C D h²/U + 5n exp(-c lambda m).

By (T), m>=sqrt(r); B<=C n²/r implies S<=C m/sqrt(r). Thus lambda m>=c sqrt(r)/h>=c m/sqrt(r) because hm<=r. Under (T) with a large enough constant, the exponential term is <=1 (indeed <=Cn/(2n)^2). Moreover

    (D h²/U)/U <= C D (hm/n)² <= C D (r/n)²=o(1),

and U>=64 n/r tends to infinity. Therefore X<=2U=128n/m on the central block, uniformly in h. This proves the new seed, using only row telescoping, exact stencil inequalities and the variable-coefficient maximum principle. In contrast, the old union-bound seed chose X<=O(h n/m) at a single column and propagated it for a shorter interval.

## 4. Apply the previous simultaneous finite-difference bootstrap

Let M=max(2,r/m)=r/m for h>=2. Set Q=q/n, Z=z/n in the wedge, U_j=X_j/n (distinct from the unnormalized barrier threshold U in Sections 1–3), C=c/n, V_j=Y_j/n, R_j=1/V_j, G_j=A/n²+d_j+C_(j+1)²+C_j(i-1)², d_j=(K_j-A)/n². In parallel set Q_h=2 constant; in wedge Q_h(i)=(Z_i+Z_(i-1))/2. In both Q_0=0, C_0=C_h=0, C_j=-Delta Q_j. Exactly

    U_j=G_j R_j/2,
    Delta² Q_j(i)=U_j(i+1)-U_(j-1)(i+1).

The wedge additionally has Delta Z(i)=-U_T(i+1). The effective top height in the wedge is allowed to be half-integral. On the new central block X<=128 n/m, all clip magnitudes <=C n/m, and the actual effective-height equation gives Y_j>=A/(2X_j)>=c n/M. Also |Q|,|Z|<=2, Z>=1 in wedge, |Delta Q|, |Delta Z|<=C M/r, and G<=C/r since M²/r=r/m² is small. Thus these are exactly the coarse bounds (3) of [top-width-bootstrap-agent16.md](top-width-bootstrap-agent16.md), now **with M=r/m, not hr/m**. The block length is >=c m=c r/M, even larger than the length c r/M² required there.

For completeness the previously proved height-independent induction (Sections 2–4 of that manuscript) uses J=ceil(log(2n)), alpha=c_a/M, b=C_b M/sqrt(r), H_k=alpha b^k k!/(k+1)^2, and stops at the first k*=k with H_k<=1/(2n). Increase the constant in (T) so b(J+1)<=2^(-B0) for B0 large depending only on eta. The two shifted-product convolution estimates cost <=8 alpha H_k and <=8 alpha b²(k+1)² H_k. At nonterminal orders 2^k D/n²<=M H_k/r since H_k>1/(2n), k*<=ceil(log_2(2n)/B0), r<=n^(1-eta), and 2/B0<eta/2. Simultaneously bound Delta^k Q and (in the wedge) Delta^k Z by H_k, Delta^k R by L_R M² H_k. The reciprocal product VR=1 and U=GR/2 give at nonterminal k

    ||Delta^k U|| <= C_U [M²/r+M alpha b²(k+1)²] H_k.        (3)

Here C_U,L_R depend only on the absolute coarse constants. The highest clip difference at order k is bounded by 2H_k using C=-Delta Q; lower orders use the preceding H bounds. Hence (3) does not assume the desired next order. The exact Delta² Q identity and triangular telescoping over length ceil(32/[b(k+1)]) gain order k+1 of Q. In wedge the top-width identity gains Z directly; in parallel Q_h is constant and no top derivative is required. The choices C_b=64 C_U and c_a<=1/(4096 C_U), decreased if necessary for the reciprocal estimate, ensure the new bounds using H_(k+1)/H_k>=(4/9)b(k+1). All constants are uniform in h. Only O(b^(-1)log(J+1)+J²) total longitudinal margins are lost, as in the referenced proof; with (T), they fit inside c r/M², and hence inside the larger central block here. The terminal order vanishes exactly for the unnormalized integer q and (in wedge) z by integrality. The surviving interval has >100(D+1)(J+5) indices after fixed further margins.

**Additional width rounding for parallel (also valid in wedge).** At k*-1, (3) gives the preceding derivative of U. Taking one more difference trivially costs 2. Divide by H_k* using the lower majorant ratio:

    ||Delta^k* U||/H_k*
       <= (9/2) C_U b k* [1/(C_b² k*²)+c_a] <1.

Indeed b k*<=1, C_b=64 C_U and c_a<=1/(4096 C_U). The nonterminal bound alone is used; there is no terminal defect or reciprocal estimate. With one extra margin all integer X_j therefore have vanishing k*th differences too. This is a new closure ingredient needed when the top boundary is parallel and z is absent.

## 5. Polynomial closure in both orientations

On the surviving interval Newton interpolation supplies polynomials q_j,X_j (and z in the wedge) of degree <=k*-1. Using all shifted identities on a slightly smaller interval, each K_j is a polynomial of degree <=2k*-2. It takes only D+1 integer values on more than (D+1)(2k*-2) distinct integers, so it is constant as a polynomial. The kinematic equations hold as polynomial identities too, by the root bound. There are no assumptions on geometric inequalities outside the original integer interval.

**Wedge.** Use the exact A104 cap identity

    B_i+n²=z_i²+sum_(j=1..T) (q_j(i+1)²-q_j(i)²),
    B_(i-1)-B_i=sum_j K_j(i).

Since all K_j are constant, the cap polynomial must be affine. But z is nonconstant because X_T>0 on the actual interval. Its square has positive even leading degree >=2. If any q_j is nonconstant, the square-difference sum has positive odd leading degree 2d-1 for d=max deg(q_j), with coefficient 2d times the sum of squares of degree-d leading coefficients. If none are nonconstant, that sum vanishes. The even and odd leading degrees cannot cancel, contradiction. This is exactly the previous A16 closure.

**Parallel: new leading-coefficient energy obstruction.** Here q_0=0, q_h=2n are constant. Strict original diagonal sides give q_j(i)-q_j(i+1)>0, so at least one internal q is nonconstant. Put d=max_(1<=j<h) deg q_j>=1, e=max_(0<=j<h) deg X_j>=0 (actual widths positive). Kinematics are

    X_j-X_(j-1)=delta_i² q_j,    1<=j<h.

If e>d-2, all X_j share the same nonzero leading coefficient of degree e, by kinematics. Some Y_j=q_(j+1)-q_j has degree d, since q_0,q_h are constant. Then the product 2X_jY_j has degree e+d>2d-2, strictly larger than the degrees of both clip squares. Its mass K_j cannot be constant. Consequently e<=d-2, forcing d>=2.

Let a_j be the coefficient of degree d in q_j (including a_0=a_h=0) and b_j the coefficient of degree d-2 in X_j, allowing zero coefficients. Taking the leading-degree parts of kinematics and constant mass gives

    b_j-b_(j-1)=d(d-1)a_j        (1<=j<h),
    2 b_j(a_(j+1)-a_j)=d²(a_(j+1)²+a_j²)   (0<=j<h).

Sum the second equations. Discrete summation by parts using a_0=a_h=0 makes the left side

    -2 sum_(j=1..h-1)(b_j-b_(j-1))a_j
      =-2d(d-1) sum_(j=1..h-1) a_j² <0,

while the right side is 2d² sum_(j=1..h-1) a_j²>0. Contradiction. The equivalent nonnegative coefficient current J_0=0, J_j=2 b_(j-1)a_j obeys

    J_(j+1)-J_j=d² a_(j+1)²+[d²+2d(d-1)]a_j²,

and J_h=0; this is the finite-row algebra independently kernel-checked after clearing rational coefficient denominators. In particular the parallel proof is not an unsupported substitution of a constant z in the wedge cap polynomial. Both geometries are excluded under (T).

## 6. Global consequence and evidence

A97's [weighted visibility extraction](weighted-visibility-corridors-agent97.md), exact blob 8e12224492fe7b7111b79535d02f0ad3339cbe0f, gives either r<=C(W+1)^3 or a complete marked corridor of m>=c r/(W+1)^2, h<=C(W+1), with its stated margin conventions. A24's generic population r<=n^(4/5+o(1)) cited in A104 allows eta=1/10. In the nontrivial extraction case, if r>C_D(W+1)^4 log²(2n), then m>=C_(D,eta) sqrt(r) log(2n); O(h) orientation/end trims cost only a small fraction because hm<=r and m²/r grows at least log² n. Apply (T) or the prior bridge theorem. This establishes (P), conditional on the cited geometric and population inputs. Keep also the old exact parallel bound for regimes where it is sharper.

- [HexWidthBarrier16.lean](../sims/HexWidthBarrier16.lean), blob 070dcb1a3c595a846d0c331f62884646d02e2125. Strict local Lean 4.36.0-rc2 PASS, 12 audited declarations, only propext, Classical.choice, Quot.sound or subsets. Checks the polynomial support identity and inequality, width subsolution scalar algebra, positive-neighbor comparison, exact product barrier, boundary mass and aspect identities, and arbitrary finite-row coefficient-current vanishing.
- [check_width_barrier16.py](../sims/check_width_barrier16.py), blob 4d80b0dc564f13fb02393dd8aae706925a8ef1b1. Local exact PASS: 25,000 shape support comparisons, 25,000 actual integer stencil evaluations on synthetic convex height arrays, 20,000 rational barrier cases, 10,000 coefficient-current plus 1,470 terminal majorant cases (81,470 total). Not a realization search or a substitute for the analytic proof.
- [Push CI run 49540920267](https://github.com/FlareZ123/sniper/actions/runs/49540920267), exact head e50aad9bb96f043c563a7a4451a37677df274e12 on ci/agent16, queued at submission. No success presumed.
- Full asymptotic geometry, barrier decay, majorant composition and polynomial degree reasoning remain prose; the independent review must examine them as well as the local checked identities. External priority unassessed. This improves the strongest local analytic corridor theorem and conditional global population bound, but leaves subpolylog/unbounded slow populations and the unrestricted Q10.2 question open.
