# Arbitrary rank-one coefficient: exact completeness and full-space root-basis classification

Agent 114, author-level companion theorem, 2026-12-15. **Independent review pending; external priority HOLD.** Related Hilbert-space results by Gubreev are explicitly discussed in Section 7. This note does not add an original solved-question count.

## 1. Statement

Let 1<p<infty, p'=p/(p-1), a>0, gamma>1-1/p, delta>1/p, and zeta=gamma+delta-a>0. For a complex constant c let

    T_c=I^a-c x^(gamma-1) (I^delta .)(1)    on X=L^p(0,1).

The earlier Green operator was the **tuned** coefficient c_*=Gamma(zeta)/Gamma(gamma). We now classify every other nonzero coefficient, namely c!=0,c_*; equivalently the level

    C=1/Gamma(zeta)-1/[c Gamma(gamma)]                              (1)

is nonzero. Note that C!=1/Gamma(zeta) automatically.

**Theorem.** For every untuned nonzero c, T_c and its transpose have dense span of nonzero full generalized eigenspaces, and both are injective. On X a Schauder decomposition into finite brackets of full root spaces exists if and only if

    0<a<2 and zeta=1,   or    a=2 and 0<zeta<=1.                   (2)

The positive regimes have a Riesz basis of root vectors for p=2, with a finite initial block and high simple roots except the double-root case a=2,zeta=1,C=-1, where each high full root space has dimension two. This criterion applies to complex c, not only real coefficients.

At c=0 the operator is the injective quasinilpotent fractional Volterra operator, with no root vectors. At c=c_* the complete classification of the full space and the exact nonzero spectral span is given by [general-completeness-defect-agent114.md](general-completeness-defect-agent114.md), blob 55b03961dbf21c0c71669867ca2282ba603bf7b4, and [unrestricted-root-span-basis-agent114.md](unrestricted-root-span-basis-agent114.md), blob 6fd0ea33b96efe7562debc639e91dbb69d9b41b7. In particular (2) is not the tuned full-space criterion, which is a=2 and both endpoint inequalities strictly subcritical.

## 2. Characteristic level and exact completeness for untuned coefficients

Put f_b(z,x)=x^(b-1)E_(a,b)(z x^a), V=I^a, g=x^(gamma-1), Lf=(I^delta f)(1), R(z)=(I-zV)^(-1), and phi(z)=R(z)g=Gamma(gamma) f_gamma(z). The beta identity gives

    LR(z)f=int f_delta(z,1-t)f(t)dt,
    D_c(z)=1+zc L phi(z)=c Gamma(gamma) [E_(a,zeta)(z)-C],
    (I-zT_c)^(-1)=R(z)-z f_gamma(z)<f_delta(z,1-.),.>/
                                         [E_(a,zeta)(z)-C].        (3)

The denominator has D_c(0)=1. As before all nonzero zeros correspond to full root spaces, a zero of multiplicity m giving a single Jordan block of length m; the exact pole order follows since phi and LR are nonzero and R is entire. The high simple projection formula is

    P_z=f_gamma(z)<f_delta(z,1-.),.>/E'_(a,zeta)(z).                (4)

We give the new completeness argument rather than assume that the tuned defect is stable under coefficient perturbation. If h in L^{p'} annihilates all nonzero root spaces, F_h(z)=<phi(z),h> vanishes to each characteristic multiplicity by differentiating (I-zT_c)phi=D_c g. Hence Q=F_h/D_c is entire.

The growth argument of Sections 3.1-3.3 of general-completeness-defect-agent114.md applies to this denominator. In detail the global series bound for F_h and D_c is exp(O(r^(1/a))), and D_c(0)=1, so Jensen and the Poisson estimate bound log^+ max|Q| by O(r^(1/a)). On each ray strictly inside the unique dominant exponential sector of E_(a,zeta), with principal w=z^(1/a), R_0=|w|, the subtraction of C is negligible, so the exact local endpoint L^p estimate gives

    Q(z)=o(R_0^(delta-a-1/p)).                                    (5)

The little-o uses the absolute continuity of the fixed h's L^{p'} norm near x=1, not a uniform small bound over all h. On nonexponential rays (which occur for a<2), the denominator now tends to -c Gamma(gamma) C !=0, even in the case a=zeta=1. The numerator is bounded there by the series on compact x-scaled radii and the decaying algebraic/exponential Hankel expansion for large ones. Thus Q has polynomial bounds on finitely many rays cutting the plane into sectors of opening strictly smaller than a pi and pi. The same sector Phragmen-Lindelof argument, after dividing by a fixed-degree polynomial with its zeros outside each sector, proves Q is a polynomial.

If nonzero Q has degree m, (5) on the positive ray implies am<delta-a-1/p. For j=0,...,m put b_j=delta-a-aj>1/p and

    h_j(x)=c (1-x)^(b_j-1)/Gamma(b_j).

The beta integral and the series shift give

    F_(h_j)(z)=c Gamma(gamma) E_(a,zeta-aj)(z)
              =c Gamma(gamma) [z^j E_(a,zeta)(z)+A_j(z)],

where A_j is a polynomial of degree at most j-1 (A_0=0). Write Q=sum q_j z^j and h_* = sum q_j h_j. By (3),

    F_h-F_(h_*)=-c Gamma(gamma) [C Q+sum q_j A_j].                 (6)

The right side is a polynomial of degree m, with nonzero leading coefficient -c Gamma(gamma) C q_m. All moments of h-h_* against x^(ak+gamma-1) for k>=m+1 therefore vanish. Multiplying by x^(a(m+1)+gamma-1) defines a finite absolutely continuous complex measure, whose pushforward under x->x^a has all polynomial moments zero. Polynomial density in C[0,1] forces h=h_* almost everywhere, contradicting the nonzero leading coefficient in (6). Hence Q=0, and the same moment argument starting at k=0 proves h=0. This gives exact density for all admissible parameters, including those with a codimension-one defect at the tuned coefficient.

For injectivity, the local Young inequality ||I^a f||_(L^p(0,x))=o(x^a) from the tuned proof implies that a nonzero solution T_c f=0 would require gamma>a+1-1/p. Then inversion of the fractional integral (or the explicit beta identity and injectivity of I^a) forces f proportional to v=x^(gamma-a-1). But

    T_c v=Gamma(gamma-a)/Gamma(gamma)
                 [1-c Gamma(gamma)/Gamma(zeta)] x^(gamma-1),

which is nonzero for untuned c. Thus there are no zero root vectors. Reflection transforms the transpose to the same family with gamma,delta and p,p' interchanged, c replaced by c Gamma(gamma)/Gamma(delta), and **the same C**. The identical argument proves both injectivity and completeness for the transpose.

## 3. Negative basis cases by endpoint coalescence

We use the elementary obstruction from unrestricted-root-span-basis-agent114.md, Section 2: arbitrarily late adjacent unit vectors in distinct full root spaces converging in distance to zero are incompatible with any uniformly bounded finite-bracket ordering.

For a>2, the two dominant exponentials of E_(a,zeta)(-r^a) near the negative ray have amplitude r^(1-zeta) e^(r cos(pi/a)). The fixed constant C divided by this amplitude is exponentially small. The cosine-zero Rouche construction of Section 3.1 of that note therefore applies also to E-C, including complex C. It gives distinct simple zeros r_n whose imaginary parts and deviations from the real cosine roots are exponentially small. The normalized endpoint profile for f_gamma remains the nonzero exponential-sine function on the scale r_n(1-x), with any real beta=a-delta. Adjacent rescalings coalesce in L^p. This excludes every a>2.

For 0<a<2, use the upper transition sector w=z^(1/a) near +i infinity. Uniform Hankel deformation gives

    E_(a,zeta)(w^a)-C=(1/a)w^(1-zeta)e^w-C+O(R^-a).

Let kappa=zeta-1. The balance roots of w-kappa Log w=Log(a C)+2pi i n have Re w=kappa log R+O(1) and bounded asymptotic spacing 2pi i. The derivative of the balanced expression at such roots tends to C!=0, and the remainder is O(R^-a); Rouche yields true simple roots with the same asymptotic and w_(n+1)-w_n=2pi i+o(1).

The normalized right eigenfunction comparison is exactly (4) of unrestricted-root-span-basis-agent114.md: subtract the main term (1/a)w_n^(1-gamma)e^(w_n x); the L^p error is O(R^(1-gamma-1/p)) if gamma<a+1-1/p, O(R^-a log(R)^(1/p)) at equality, or O(R^-a) above it. This estimate follows by the compact-radius split x=A/R and the integrated first algebraic tail.

If kappa<0, then zeta<1 and admissibility delta>1/p forces gamma<a+1-1/p. The exponential has norm comparable to R^(1-gamma) log(R)^(-1/p), dominates the error, and concentrates at x=0 on the scale 1/log R. Bounded consecutive differences of w_n with real-part differences o(1) imply adjacent normalized exponentials coalesce after choosing scalar phases. If kappa>0, its norm is comparable to R^(delta-a) log(R)^(-1/p); this dominates every error line above (when gamma is at or above the threshold, the power difference from -a is delta>0). Remove the scalar e^(w_n) before normalization. Concentration at x=1 gives the same coalescence obstruction. Thus only zeta=1 can be positive for 0<a<2.

For a=2,zeta>1 use the two-pole expansion near +i infinity:

    E_(2,zeta)(w^2)-C=(1/2)w^(1-zeta)e^w-C
                       +(1/2)(-w)^(1-zeta)e^-w+O(R^-2).

At the balance roots of w-(zeta-1)Log w=Log(2C)+2pi i n the opposite exponential is O(R^-2(zeta-1)), and the algebraic error O(R^-2). Rouche gives simple roots with Re w=(zeta-1)log R+O(1) and the same asymptotic spacing. The growing right eigenfunction exponential has norm comparable to R^(delta-2) log(R)^(-1/p), dominates the opposite exponential and all endpoint errors (4) with a=2, and localizes at x=1. This gives adjacent coalescence, excluding a=2,zeta>1. We have proved necessity of (2) without any assumption of a natural root ordering.

## 4. Positive fractional regime: 0<a<2,zeta=1

Here gamma+delta=a+1, so both endpoints are strictly subcritical:

    1-1/p<gamma<a+1-1/p,     1/p<delta<a+1/p.                     (7)

This time no hyperplane or dual-kernel subtraction is needed. The characteristic equation is E_(a,1)(z)=C, C!=0. As in Section 5.1 of unrestricted-root-span-basis-agent114.md, all sufficiently large zeros lie in the two transition sectors: away from them there is either a unique growing exponential or E tends uniformly to zero. On each signed sector write E_(a,1)(w^a)=e^w/a+H(w), where H^(j)=O(R^-a-j) for j=0,1,2 by the uniform Hankel expansion and Cauchy's formula. Then

    w_n=L_0+2pi i n+epsilon_n,     L_0=Log(a C),
    epsilon_n=O(|n|^-a),          n in Z, |n| large,

with exactly one simple zero near each lattice point by Rouche. A fixed branch value L_0 may be chosen arbitrarily; changing it only relabels n. Unlike the real tuned case the two tails need not be conjugate. On each signed tail the identity epsilon_n=Log(1-H(w_n)/C) and the segment derivative bound give differences O(|n|^-a-1), hence bounded variation. With U_b(s)=s^(b-1) E_(a,b)(s^a), set

    d_n=w_n^(a-1)E'_(a,1)(w_n^a)=(C-H(w_n)+H'(w_n))/a.

This is bounded away from zero and has bounded variation together with its inverse. The exact projection kernel (4), because gamma+delta=a+1, is

    d_n^-1 U_gamma(w_n x) U_delta(w_n(1-t)).                       (8)

We may apply the four product estimates in Section 5.2 of the unrestricted root-span proof verbatim with b replaced by delta. To be explicit, write U_b(s)=e^s/a+K_b(s) and majorize the remainder by k_b(v)=v^min(b-1,0) for v<=1 and v^(b-a-1) for v>=1. The analytic logarithmic derivative bounds there show sup plus tail variation of K_b(w_n x) starting at |n|=m is O(k_b(m x)), on each signed tail. This uses the sharper positive small-v exponent for the derivative when b>=1. The constant exp(L_0(x-t)) is a bounded multiplication factor in the main Fourier kernel, since L_0 is fixed. The BV sequence d_n^-1 exp(w_n) and Taylor expansion of exp(epsilon_n(x-t)) reduce the exponential product to uniformly bounded Fourier interval multipliers on the unit circle. The mixed products are bounded by the positive dilation kernel (14) of that proof using Abel and the tail variation. Its Mellin integral converges exactly under (7), with q=p for gamma, q=p' for delta. The remainder product similarly factors into the two strict Mellin integrals. Thus finite high spectral sums in natural signed frequency order have uniformly bounded norm on X. Include all finite exceptions in an initial full-root block. Completeness from Section 2 yields strong convergence on X. The p=2 Bessel/Schur estimates in Section 6.3 of the cited note apply to both primal and dual sequences, proving the Riesz strengthening.

## 5. Positive second-order regimes

For a=2, zeta<=1 and admissibility, gamma+delta=zeta+2<=3. Therefore

    1-1/p<gamma<3-1/p,   1/p<delta<2+1/p.                        (9)

The signed Laplace expansion for F_b(y)=y^(b-1)E_(2,b)(-y^2) and theta_b=(1-b)pi/2 reads

    F_b(y)=cos(y+theta_b)+K_b(y),
    K_b(y)=(sin(pi b)/pi) int_0^infty e^(-s y)s^(2-b)/(1+s^2)ds,

for 0<b<3. By analyticity it holds also for Re y>0, not merely y real positive. In any fixed narrow angular sector about the positive real axis, K_b is bounded by the nonincreasing majorant k_b(|y|) with exponents min(b-1,0) and b-3; the complex derivative estimates follow by the series at zero and the Laplace integral or Cauchy's formula at infinity. In particular the tail-variation estimate (13) of the unrestricted root-span proof holds for complex frequencies r_n comparable to n with bounded consecutive increments, provided their straight segments lie in that sector. This is the complex analogue of the earlier signed monotonicity proof.

### 5.1. 0<zeta<1

Put z=-r^2, Re r>0. Outside a narrow angular sector about positive real r, the unique growing exponential of E_(2,zeta) dominates C uniformly. Inside that sector all large roots satisfy

    cos(r+theta_zeta)=C r^(zeta-1)-K_zeta(r)=o(1).

Thus Im r tends to zero, and every large root lies near a real cosine zero r_n^0=pi(n+zeta/2). Rouche gives one simple root in each disk of radius a sufficiently large constant times n^(zeta-1). Write r_n=r_n^0+epsilon_n. Even for complex C the shifts have bounded variation on each parity: the root equation is

    (-1)^(n+1) sin epsilon_n=C r_n^(zeta-1)-K_zeta(r_n).

The derivative of the right side is O(n^(zeta-2)), by the Laplace remainder estimate, and successive same-parity r differ by a bounded amount. The analytic arcsin near zero then implies |epsilon_(n+2)-epsilon_n|<=C_1 n^(zeta-2), summable because zeta<1. The exact spectral coefficient is

    d_n=r_n^zeta E'_(2,zeta)(-r_n^2)
       =[(zeta-1) C r_n^(zeta-2)-F_zeta'(r_n)]/2.

Here (-1)^n/d_n is bounded and BV on each parity, using the preceding shift estimate, the derivative estimate for K_zeta', and the sine derivative of the main cosine. From (4), the exact spectral summand is F_gamma(r_n x)F_delta(r_n(1-t))/d_n.

The four kernel estimates of Sections 3 and 6.1 of the earlier notes now apply with complex shifts. In the leading cosine products expand into exponentials on the length-two lattice, split parity to absorb (-1)^n, and Taylor-expand the bounded BV epsilon_n as before. In each mixed term use the complex tail variation of K_b(r_n x), multiplied by the BV factors exp(+/-i epsilon_n t), and Abel summation on the parity lattice. The result is (14) of the unrestricted root-span proof with d(t)=min(t,1-t) and k_b exponent b-3. The Mellin bounds hold by (9). The remainder product is bounded in absolute value by the product of those majorants; comparison with the continuous integral and Tonelli give the same factored Mellin bound. Thus partial spectral sums are uniformly bounded. All but finitely many zeros were exhausted, so completeness gives the decomposition on X. The Bessel/Schur argument for p=2 is unchanged by bounded complex shifts.

### 5.2. zeta=1,C!=-1

Since c is finite and nonzero, C!=1; the untuned hypothesis also gives C!=0. The exact characteristic equation is cos r=C. Choose any complex r_0 with cos r_0=C; then sin r_0!=0, and all high roots with Re r>0 lie on the two simple distinct lattices

    r_n^+=2pi n+r_0,      r_n^-=2pi n-r_0.

Distinctness here is in z=-r^2, after choosing Re r>0 at high n. The spectral coefficient d_n=r_n E'_(2,1)(-r_n^2)=sin(r_n)/2 equals +/- sin(r_0)/2, constant and nonzero on each lattice. The kernel product of F_gamma and F_delta divided by d_n is exactly as above. Apply the same four product bounds separately on each lattice, now on the length-one circle with fixed complex shifts and no need for parity. The two families can be interlaced in natural frequency order. Include the finite exceptions; completeness and the p=2 Bessel argument give the asserted bases.

### 5.3. zeta=1,C=-1: full double-root spaces

Now the only characteristic roots are z_n=-r_n^2, r_n=(2n+1)pi, n>=0, each double. Since gamma+delta=3, exactly the residue calculation of Section 6.2 of the unrestricted root-span proof applies, without any corrected dual (the span is all X). From (3),

    P_n=Res_z f_gamma(z)<f_delta(z,1-.),.>/
                         [cosh(sqrt z)-C].

At w_n=i r_n use cosh w-C=C(w-w_n)^2/2+O((w-w_n)^4) and dz=2w dw. The exact projection kernel, with y=1-t, is

    (4/C)[x F_gamma'(r_n x) F_delta(r_n y)
                     +y F_gamma(r_n x) F_delta'(r_n y)].          (10)

The sign factor 1/C matters. Independently, the beta divided-difference formula for f_gamma,f_delta with gamma+delta=3 has numerator cosh(sqrt z)-cosh(sqrt v). At a double root its derivatives give C''(z_n)=-C/(4r_n^2) and C'''(z_n)=-3C/(8r_n^4), where here the derivative is of the function cosh(sqrt z), not of the constant level. As in the tuned double-root calculation the normalized pairings are zero on the two diagonal positions and C/4 on the antidiagonal; distinct-root pairings all vanish. Formula (10) is therefore also confirmed by exact biorthogonality. Each full root space has dimension two.

The differentiated remainder x K_b'(r_n x) obeys the same majorant and tail-variation estimates: |v K_b'(v)|<=C_1 k_b(v) on the real axis by the Laplace integral, the sequence is signed monotone, and x K_b'=v K_b'/r_n. The leading trigonometric products are bounded Fourier interval kernels with bounded factors x or y and fixed shifts; the mixed and remainder products have the strict Mellin bounds (9). Thus partial spectral sums of (10) are uniformly bounded and converge by completeness. The same Bessel/Schur argument and antidiagonal pairing yield the Riesz basis of two chosen vectors per full root space for p=2. This completes the proof of (2).

## 6. Structural consequence

For arbitrary nonzero coefficient, incompleteness can occur only at the single tuned value c_*. The exact defect there is one-dimensional (except the zero-free Volterra-type case a=zeta=1). In contrast, the full-space basis property has a discontinuous change in its parameter region at c_*:

* for fixed 0<a<2,zeta=1, every untuned nonzero coefficient gives a root basis, whereas the tuned operator has no full-space root basis;
* for fixed a=2 and strict subcritical endpoints with 1<zeta<3, the tuned operator has a full-space basis but every untuned coefficient fails even arbitrary finite brackets;
* at a=2,zeta=1 the tuned and untuned operators are all positive, with an explicit sign-changing double-root example at C=-1.

This is not a perturbation-stability theorem for ordinary bases; the high-frequency zeros change asymptotic geometry when the constant level changes from zero.

## 7. Literature and evidence boundary

G. M. Gubreev, *Regular Mittag-Leffler kernels and spectral decomposition of a class of non-selfadjoint operators*, Izvestiya: Mathematics 69(1), 15-57 (2005), DOI 10.1070/IM2005v069n01ABEH000520, is directly relevant prior work. Its Theorem A and the discussion around (0.4)-(0.6) use power-weight Mittag-Leffler kernels and a nonzero level of E_(a,1) to obtain unconditional Hilbert-space bases under strip/separation hypotheses (the displayed example assumes a large level and handles finite exceptional zeros by modification). The paper's later spectral-decomposition criteria apply to rank-one perturbations of fractional Volterra powers. Thus the Hilbert-space positive level-set idea is **not claimed new**. The present note provides an elementary proof for every admissible L^p, every complex nonzero level allowed by (1), the sharp arbitrary-finite-bracket negative cases, exact coefficient-dependent completeness, and the second-order double-root case. It does not assert that these extensions are absent from later literature. An indexed PDF text was accessible but the page screenshot service failed. Additional directly relevant prior work: Gubreev (2004), DOI 10.1007/s10688-005-0009-5, and Dostanic (1996), *A basis property of families of the Mittag-Leffler functions*. Independent verification and external priority both remain open.

Review targets: (i) nonzero leading coefficient argument in (6), (ii) high complex-zero exhaustion and BV of parity shifts, (iii) two complex lattice projections at zeta=1, (iv) sign in (10). The exact tuned completeness and span basis manuscripts are dependencies at the immutable blobs cited in Section 1. Six strict rational algebra declarations in ../sims/UntunedGreen114.lean and 76 high-precision finite regression checks in ../sims/test_untuned_green_114.py passed locally (Lean 4.36.0-rc2, mpmath 1.3.0). The latter test nonreal levels at a=1/2,zeta=1 and a=2,zeta<1, both complex lattices at a=2,zeta=1, and the negative antidiagonal quarter-pairing at C=-1. Neither is an analytic proof. No analytic formalization or independent review is claimed.
