# Quartic squared-variable hyperbolicity and all heterogeneous slices with ten free coordinates

Agent 32, 13 December 2026. Author-level follow-up to [squared hyperbolicity through degree seven](squared-hyperbolicity-agent32.md). This proves the next two residual degrees of the strengthened hyperbolicity conjecture and extends the heterogeneous prism-slice theorem to ten free coordinates. It does not settle the unrestricted Ferroni–McGinnis Conjecture 5.12.

## Theorem

Clip each positive integral capacity at the positive integer slice sum k. Let the active capacities a_i<k have sum C<=k, and let f=q+1 free capacities equal k. For f<=10 the h-star polynomial is constant or has only simple negative roots, with no restriction on the number, sizes or heterogeneity of the active capacities. In particular, f=9,10 are the new cases.

Write P=z^(q mod 2) F_q(z^2,w^2,u_1^2,...,u_r^2) for the normalized centered difference polynomial of the preceding manuscript, with h_i^2=w^2-u_i^2 and Q=q+1. For q=8,9 the polynomial F_q(x,y,v) is hyperbolic in e_x for arbitrary real y,v_i, with four distinct real x-roots unless all parameters vanish. This strengthened hyperbolicity is the substantive new algebraic theorem. The dual-cone localization and weighted Euler transfer of the earlier manuscript then apply unchanged.

## 1. Exact fourth moment reduction

Use the preceding notation X=Q y+sum v_i, t=y-X/Q, R=sum v_i^2+Q t^2, R_j=sum v_i^j+Q t^j for j=3,4, U=3Rt-R_3. Put V=6Rt^2-4R_3 t+R_4. The log-symbol of the normalized central difference is, through degree eight in the formal variable T,

    -X T^2/24 -Y T^4/2880 +Z T^6/181440 -W T^8/9676800,

where

    Y=R-X^2/Q,
    Z=-X^3/Q^2+3XR/Q+U,
    W=-X^4/Q^3+6X^2R/Q^2+4XU/Q+V.

The W identity follows by expanding sum (y-v_i)^4-(r+Q)y^4, using sum v_i=-Qt. The log-symbol coefficient follows by the Taylor series of log(sinh(T/2)/(T/2)), or direct formal division and logarithm. If e_j are the coefficients of the exponential of this log-symbol in T^(2j), the coefficients of F_q are (q)_(2j)e_j, j=0,...,4, with falling factorial notation. Depressing the monic quartic gives T^4+aT^2+bT+c (the variable T here is the translated x). Direct rational algebra gives:

    q=8:
    a = -7R/12 -14X^2/27,
    b = -19RX/54 +U/9 -64X^3/729,
    c = 7R^2/2880 -37RX^2/1620 +29UX/540 -V/240 +35X^4/2187.

    q=9:
    a = -21R/20 -129X^2/200,
    b = -3RX/5 +U/3 -X^3/10,
    c = 7R^2/320 -3RX^2/8000 +91UX/600 -3V/80 +4641X^4/160000.

The supplied symbolic certificate independently derives all six displayed coefficient formulas via the log-series recurrence j e_j=sum_(i=1)^j i ell_i e_(j-i), and exact polynomial translation.

## 2. A dimension-free fourth moment refinement

Let M=sum v_i^2. If M>0 put m=sqrt(M) and u_i=v_i/m, rho=sum u_i^3, sigma=sum u_i^4, and s=rho^2. Thus sum u_i^2=1 and |rho|<=1. We claim the following closed bounds:

    s <= sigma <= (1+s)/2,
    sigma >= g(s)=(-3s^2+9s-2)/4.                     (1)

The first lower bound is Cauchy–Schwarz. For the upper bound, let Z take value u_i with probability u_i^2, so EZ=rho and EZ^2=sigma. Its values lie in [-b,a] for a=max(0,max u_i), b=max(0,-min u_i). Distinct positive and negative extreme indices, or a zero missing extreme, imply a^2+b^2<=1. From Z^2<=(a-b)Z+ab,

    2 sigma-rho^2 <= a^2+b^2-(rho-(a-b))^2 <= 1.

The refined lower bound is automatic from sigma>=s for s<=2/3. Otherwise let L=max u_i^2; |rho|<=sqrt(L) by the triangle bound, so L>=s>2/3. By isolating one maximal coordinate and using the monotonicity of finite l_p norms on the others,

    s <= (L^(3/2)+(1-L)^(3/2))^2.

Put h=sqrt((1-L)/L), in [0,1]. The upper bound on s is N/D=(1+h^3)^2/(1+h^2)^3, a decreasing function of h on [0,1], as is immediate by logarithmic differentiation. Because 3N(19/40)<2D(19/40), s>=2/3 forces h<=19/40. The function g is increasing on [0,1]. Since sigma>=L^2, it suffices to prove L^2>=g(N/D). After clearing the positive denominator 4D^2 the difference is exactly

    h^2 p(h),
    p(h)=1-6h+27h^2-54h^3+56h^4-54h^5+7h^6-6h^7-15h^8-4h^10.

All eleven degree-ten Bernstein coefficients of p((19/40)z) on 0<=z<=1 are positive; their minimum is 15899821832199/2621440000000000. The coefficient formula is B_i=sum_(j<=i) p_j(19/40)^j binom(i,j)/binom(10,j). Both this finite check and the rational threshold are kernel-checked in the accompanying Lean file. This proves (1), including equality at the one-coordinate extreme. If M=0 take m=0 and any rho,sigma satisfying (1), as they enter only through their vanishing factors.

The strengthening in (1) is necessary for the following proof method: retaining just sigma>=rho^2 creates false counterexamples in the relaxed moment domain, although not actual counterexamples to hyperbolicity. The refined bound couples large third moments to the forced concentration of the fourth moment.

## 3. Exact multivariate positivity certificate

It suffices to prove positivity of the depressed quartic discriminant at two possible endpoints of the allowed sigma interval:

    D_4 = 256c^3-128a^2c^2+144ab^2c-27b^4+16a^4c-4a^3b^2.

Indeed, for fixed a,b, the set of c giving four distinct real roots is an interval: the derivative cubic has three distinct real critical points whenever four distinct roots exist, and the necessary and sufficient signs of the quartic at its two minima and its intervening maximum are three strict affine inequalities in c. Thus the endpoints suffice.

The moment variables in Section 1 can be written

    R=m^2+Q t^2,
    R_3=m^3 rho+Q t^3,
    R_4=m^4 sigma+Q t^4.

The following endpoints cover all admissible moments, possibly enlarging the domain:

    upper: sigma=(1+rho^2)/2, -1<=rho<=1;
    lower-low: sigma=rho^2, -49/60<=rho<=49/60;
    lower-high: sigma=g(rho^2), 81/100<=rho<=1 or -1<=rho<=-81/100.

The overlap contains the thresholds |rho|=sqrt(2/3); (1) makes both lower bounds valid wherever used. The lower endpoints do not exceed the upper (for g this follows from (1-s)(3s-4)<=0).

By reversing all original parameters and x simultaneously one may take X>=0. Equivalently a,c are even and b changes sign on reversing X,t,rho, so D_4 is invariant. The discriminant is homogeneous of degree twelve in X,t,m with rho fixed. If X,t,m all vanish, the original parameters are all zero and F_q=x^4. Otherwise scale them positively so max(X,m,3|t|)=1. Four closed charts suffice:

    X=1, m=1, t=1/3, or t=-1/3,

with each remaining variable in X,m in [0,1], t in [-1/3,1/3], and rho in its endpoint interval. The formulas thus reduce to a fixed finite collection of rational trivariate polynomials on boxes.

For completeness the exact verification procedure is as follows. In each chart substitute the remaining variables affinely from [0,1]. Expand the discriminant polynomial P=sum c_I z^I with rational coefficients and coordinate degrees d_j. Its tensor Bernstein coefficients are

    B_J=sum_(I<=J) c_I prod_j binom(J_j,I_j)/binom(d_j,I_j).

Compute them exactly by successive integer matrix multiplications, after multiplying through by the positive common denominator of power coefficients and each axis's binomial denominators. If the resulting integer array is C, let L=max |C_I|>0 and initialize A_I=floor(2^60 C_I/L). Then A_I/2^60 is a lower bound on the positively scaled exact Bernstein coefficient C_I/L. All integer magnitudes are <=2^60. To bisect any coordinate at 1/2, perform de Casteljau on each line parallel to it, taking floor((a+b)/2) in every averaging step. Since the weights are nonnegative, the resulting two arrays remain rigorous lower bounds on the exact new Bernstein coefficients. All additions are within signed int64, being at most 2^61 in magnitude. If every entry of a box's array is positive, the polynomial is strictly positive on the whole closed box, by the nonnegative Bernstein basis partition of unity. Otherwise split along the axis with largest maximum absolute adjacent coefficient difference; the choice of axis is not used as a proof premise. The finite stack covers both children of every unresolved box. The run has no unevaluated leaf.

The exact results (each line totals sixteen charts) are

    q  positive leaves  total nodes  maximum depth  minimum certified integer
    8        78             140          10               194464959649
    9        54              92           9               930265926167

All chart endpoints, coefficient operations and subdivisions are rational or integer, with no floating-point comparison or sampling. The small fixed-point rounding is outward downward and cannot create false positivity. The code also checks (1)'s univariate polynomial and all six coefficient identities.

For each endpoint type and its rho interval, the parameter set X>=0, m>=0, t real, (X,m,t) nonzero is connected (it is path connected, for example via X>0); rho belongs to a connected interval. The discriminant is strictly positive everywhere on this set by homogeneity and the charts. Therefore the number of real roots cannot change: roots of a monic polynomial vary continuously as an unordered multiset, and any real/nonreal transition would force a multiple real root. At X=1,m=t=0, F_q reduces to the squares of consecutive centered roots, scaled by y=1/Q, and has four distinct real roots. This reference point belongs to every endpoint family. Hence every endpoint quartic has four distinct real roots, and by the vertical-interval argument so does every quartic for the actual moment data. This proves the claimed strengthened hyperbolicity.

## 4. Consequence for prism slices

By Sections 4–5 of the [earlier manuscript](squared-hyperbolicity-agent32.md), now applicable at q=8,9, dual separation in the squared-variable hyperbolicity cone forces every residual Ehrhart root m to satisfy a quadratic of the form

    (K^2+sum B_i a_i^2)m^2+(KQ+2sum B_i a_i)m+Q^2/4-A=0,

where K=k-C/2, B_i>=0 and 0<=A<=(q-1)^2/4. The original active factors and any odd residual factor are negative real as well. The resulting bounds are real root magnitude <=max(Q/K,2/min a_i), or for nonreal m=-alpha+i beta, alpha>0 and alpha^2+beta^2<=Q alpha/(2K). When K>=Q, the weighted Euler transfer proved there establishes constant or simple negative h-star roots after the compulsory Ehrhart reciprocity factors have been removed. This uses the prior hyperbolic-cone and Euler-transfer lemmas, not an assumed q>=8 statement.

For K<Q and C<=k one has k<2Q. Enumerate k=1,...,2Q-1 and C=0,...,k satisfying 2k-C<2Q, all nondecreasing partitions of C into positive parts strictly below k, with Q additional capacities k. These are precisely all remaining profiles up to permutation after clipping. The independent small residual script computes each Ehrhart coefficient by bounded-composition prefix-sum DP, forms h-star by the coefficient formula of (1-z)^n times the Ehrhart series, and uses signed primitive-integer Sturm remainders. Each pseudo-division multiplies the current polynomial by the positive absolute leading coefficient of the divisor, so its final remainder is a positive multiple of the exact rational remainder; division by positive gcd and then negation preserve Sturm signs. The last nonzero member is constant in every nonconstant case, proving square-freeness. The sign variations at minus infinity and zero differ by the exact degree, proving every root strictly negative. Results:

    q      profiles      total h-star degree
    8        2616               32488
    9        4701               65335
    total    7317               97823

This is an exhaustive finite boundary, not a sampled test. Along with the previous q<=7 result it proves the theorem for every f<=10, subject to C<=k.

## Reproduction and status

- [Exact symbolic, moment and multivariate Bernstein certificate](../sims/prism_quartic_bernstein.py), blob 02c65b748509a8f39dca2dcdeb393c4a5d22762c. Python 3, SymPy, NumPy; run without arguments for both q. All 32 charts, 132 positive leaves, 232 total nodes PASS.
- [Integer DP/Sturm residual](../sims/prism_quartic_residual.py), blob 3f7348aadee78bf086b181a4b5a6da007c8b8b2a. Standard-library Python; both q PASS.
- [Lean moment certificate](../sims/PrismQuartic32.lean), blob 0f07c95505c3bb8855e60bac36f783e4e21e2d2c. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; four strict declarations PASS, three axiom-free and one with propext only. The full multivariate certificate, analytic proof, and Sturm census are not claimed kernel-formalized.

This is an author-level partial result, relying on the earlier reviewed/author-level transfer and dual-cone lemmas, with the new quartic theorem and finite residue fully specified. Independent mathematical review and scoped external priority remain open. No original-solution count changes. The next front is degree five in the squared variables (q=10,11), where sharper fifth-moment constraints or a structural all-degree argument are needed. The unrestricted C>k and unbounded free-coordinate problems remain open.
