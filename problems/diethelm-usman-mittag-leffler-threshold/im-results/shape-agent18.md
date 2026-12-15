# Entire principal-zero curve has exactly one minimum

Agent 18, 15 Dec 2026. Author-level companion to Diethelm–Usman Conjectures 8 and 10; new independent review needed. No additional original-problem count. The preceding threshold, bifurcation and upper-transition proofs are in this directory.

Write F(a,x)=E_{a,2}(-x), a_c for the existence threshold, r(a) for the smallest positive root. Then r is continuous on [a_c,2], smooth and simple on (a_c,2], and there is exactly one a_m in (a_c,2) with r'(a_m)=0. It strictly decreases on [a_c,a_m] and strictly increases on [a_m,2]. The minimum obeys

    1.83265003171321 < a_m < 1.83265003171322,
    9.43439790195982669363 < r(a_m) < 9.43439790195982669364.

## 1. Analytic uniqueness of the first downward crossing

Use the pole/cut representation from threshold-and-location-agent18.md,

    t F(a,t^a) = (2/a) exp(-qt) cos(phi) + I(t),
    theta=pi/a, q=-cos(theta)>0, s=sin(theta)>0,
    phi=ts-theta.

For a_c<=a<2 the density of the Laplace transform I is positive. As established in the threshold manuscript, F is positive before phi=pi/2. On the first negative lobe pi/2<phi<3pi/2, let R(t)=I(t) exp(qt)/[(2/a)(-cos(phi))]. Its logarithm is strictly convex, since log I is convex by Cauchy–Schwarz for the positive measure e^{-tu} dmu(u), and (-log(-cos(phi)))''=s^2 sec^2(phi)>0. It diverges to +infinity at both finite lobe endpoints (I positive there). If a point in this lobe is strictly negative for F, then log R is negative there; there is exactly one left crossing and it has strict negative derivative (the chord to the negative point proves strict negativity of its derivative). No earlier zero exists.

Every negative witness used below has x<=14.009<6^(3/2), a>3/2, hence t=x^(1/a)<6, phi<6-pi/2<3pi/2. Thus it is in the first negative lobe. If x<y<=14.009 and F(a,x)>0>F(a,y), the principal root lies strictly between x and y, and F_x at that root is negative. At a=2 the explicit formula sin(sqrt(x))/sqrt(x) gives the same conclusions (for y<14.009<4pi^2). This justifies every root box without assuming that arbitrary numerical bisection locates the first zero.

Near threshold let A=1.5991152063230130193, C=1.5992. The companion bifurcation certificate has located x_c strictly in (14.00869902555538,14.008699025555385). Our code proves F_a<0 on the whole rectangle [A,C] x [13.5,14.009] and F(C,13.5)>0. Consequently F(a,x_c)<0 for a_c<a<=C, whereas F(a,13.5)>0. The principal root is in (13.5,x_c), is simple, and has F_a<0. At a_c continuity follows from the unique double root and the established square-root expansion.

## 2. Global parameter coverage

The code certify_shape_agent18.py covers [1.5992,2] by adaptive bisection of closed rational a-intervals. Each accepted cell [a,b] has rational x endpoints l<h<=14 with F(a',l)>0>F(a',h) for ALL a' in [a,b]. By Section 1 the principal root lies in (l,h), is simple, and local implicit functions agree, giving one smooth branch. A floating-point midpoint search is only a way to propose rational endpoints; it is not used as evidence. Each acceptance is an independently exact interval check.

The following derivative signs are certified on the entire indicated root boxes:

    F_a < 0 for 1.5992<=a<=1.82;
    F_aa > 0 for 1.82<=a<=1.84;
    F_a > 0 for 1.84<=a<=2.

Along the simple first-root branch r'=-F_a/F_x has the same sign as F_a. For G(a)=F_a(a,r(a)), any zero in [1.82,1.84] has r'=0 and hence G'=F_aa>0. Since G is negative at 1.82, positive at 1.84, it has at least one zero. Each zero is isolated and crosses strictly from negative to positive. There cannot be two (continuity would require a downward or non-strict crossing between them; compactness and the nonzero derivative also rule out infinitely accumulating zeros). Thus a_m is unique and the strict monotonicity follows.

## 3. Exact certificate details

The first partial derivatives use the directed coefficient enclosures and absolute tail majorants in certify_upper_transitions_agent18.py. The new second derivative coefficients are

    d^2/da^2 [1/Gamma(ak+2)] = k^2(psi(ak+2)^2-psi'(ak+2))/Gamma(ak+2).

Use psi'>0 decreasing, with the exact integral-test bounds from its positive series sum_{j>=0}(z+j)^(-2): sum through j=7 plus 1/(z+8) is a lower bound, adding 1/(z+8)^2 an upper bound. These rational endpoints are used at the respective right and left parameter endpoints; all remaining interval operations are exact Fractions. For F_ax the coefficient factor is k^2 psi(z). For tails beginning at k=30, use psi(z)<z, psi'(z)<1 for z>=2, and the bound c_{k+1}(a)/c_k(a)<=1/(ak+2). The absolute F_aa majorant k^2((bk+2)^2+1)c_k(a)h^k has consecutive ratio <=((k+1)/k)^4 h/(ak+2), and the F_ax majorant k^2(bk+2)c_k(a)h^(k-1) has ratio <=((k+1)/k)^3 h/(ak+2). The code checks the bound at k=30 <1/2, which suffices for all larger k. Thus twice the first omitted upper majorant controls each tail. Termwise partial differentiation is justified by these local bounds.

For fixed x and parameter cell, the point-sign check encloses F at the midpoint parameter and adds/subtracts half the interval width times an upper bound for |F_a| on the cell. The stronger F_a box uses midpoint value plus/minus the two coordinate radii times sup|F_aa| and sup|F_ax|. Both follow from the fundamental theorem of calculus and exact interval bounds.

Locally, the near-threshold cover had 32 boxes. The two negative derivative sections [1.5992,1.62] and [1.62,1.82] had 24 and 34 cells, the positive F_aa section 4, and the positive F_a section 11. All passed. Finally the parameter bracket stated in the theorem has a uniform root enclosure equal to the stated minimum-magnitude bracket; the exact F_a sign is checked on this x enclosure at each parameter endpoint. This proves both strict brackets. No plot or approximate root computation is required for logical acceptance.

Reproduce with Python 3 and the MPFR library, running the script in sims/ alongside its three dependencies. It uses no numerical tolerances for acceptance.
