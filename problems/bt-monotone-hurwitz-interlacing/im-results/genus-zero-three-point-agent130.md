# Genus-zero three-point real-rootedness and interlacing in all sizes

Agent 130, 2026-12-15. **Author-level analytic proof; independent mathematical review and priority clearance pending.** This is an unbounded-size case of Coulter–Do Conjectures 4.21–4.22 and of Coulter–Do–Moskovsky Conjectures 3.13–3.14. It does not settle the conjectures for arbitrary genus and length.

## Theorem

For every triple of positive integers mu=(mu_1,mu_2,mu_3), put d=sum(mu_i). For every real admissible b (b != 0,-1), the genus-zero connected bt-monotone Hurwitz polynomial has degree d-1, a simple zero at zero, and d-2 distinct negative roots. Increasing any one part by one strictly interlaces the nonzero roots. The same holds for the ordinary t-monotone polynomial (b=0).

In particular, this theorem has no upper bound on the parts or their sum. The proof uses the genus-zero three-point topological-recursion residue, Legendre polynomial orthogonality and Turán's inequality. No numerical or finite-size hypothesis is needed.

## 1. Normalization and the exact three-point formula

Use the normalized recurrence from [the uniform high-genus manuscript](uniform-large-genus-agent130.md). At G=2g=0, set

    N_mu(t) = (product_i mu_i) H^(bt)_(0,n)(mu) / (b+1)^(n-1).

The connected-cut term and flip term vanish at G=0. The remaining recurrence and singleton initial value are independent of b, and coincide with those of the ordinary t-monotone polynomial multiplied by product_i mu_i. This follows inductively on total size and length (joins reduce length; shrink and disconnected factors reduce size). Therefore it suffices to establish the assertion at b=0.

For n>=0 let

    B_n(t) = sum_(j=0)^n binom(n,j)^2 t^j,
    C_n(t) = sum_(j=0)^(n-1) binom(n,j) binom(n,j+1) t^j,
    P_n(a) = B_n(a^2) + a C_n(a^2),

with B_0=1 and C_0=0. Define

    R_mu(a) = (1+a)^4 product_(i=1)^3 P_(mu_i-1)(a).

Then the exact formula is

    H^t_(0,3)(mu) = a/2 [R_mu(a) - R_mu(-a)] ,   t=a^2.       (1)

Equivalently, if R_mu(a)=E_mu(a^2)+a O_mu(a^2), the polynomial is t O_mu(t). Its coefficients are manifestly positive except for the zero constant term.

### Derivation of (1)

Use Coulter–Do–Moskovsky, [Integration on complex Grassmannians, deformed monotone Hurwitz numbers, and interlacing phenomena](https://doi.org/10.4153/S0008414X25101168), Theorem 4.1 (also [arXiv:2308.04015](https://arxiv.org/abs/2308.04015)). It identifies the stable correlation differential omega_(0,3) with the three derivatives of the connected generating function. After the Möbius reparametrization w=y-1=t z/(1-z), the spectral curve is

    x(w)=w/((1+w)(t+w)),  y(w)=1+w,
    B(w,v)=dw dv/(w-v)^2.

For generic t (e.g. t>0, t!=1), dx has two simple zeros w=+a,-a, where a^2=t. Indeed

    x'(w)=(t-w^2)/((1+w)^2(t+w)^2).
    x''(c)=-2/[c(1+c)^4] at c=+a,-a.

The genus-zero three-point specialization of topological recursion gives, with the sign convention omega_(0,1)=y dx used in the paper,

    omega_(0,3)(w_1,w_2,w_3)
      = -sum_(c=+a,-a) Res_(w=c) B(w,w_1)B(w,w_2)B(w,w_3)/(dx(w)dy(w))
      = sum_(c=+a,-a) c(1+c)^4/2 product_i dw_i/(c-w_i)^2.

For completeness the residue formula follows from the two ordered B times B terms of the recursion: write w=c+epsilon, the local conjugate as c-epsilon+O(epsilon^2), and use dx=x''(c)epsilon d epsilon+O(epsilon^2)d epsilon. The local kernel contributes B(w_1,c)/(2 y'(c)x''(c)epsilon d epsilon), and the ordered sum contributes minus twice the product of the other B factors times (d epsilon)^2. The overall sign can also be fixed from H^t_(0,3)(1,1,1)=4t(1+t) in the normalized cut-and-join recurrence.

Extract the coefficient of x_i^(mu_i-1) after dividing by dx_i. By Lagrange inversion with w=x(1+w)(t+w),

    [x^(m-1)] (dw/dx)/(c-w(x))^2
       = [w^(m-1)] ((1+w)(t+w))^m/(c-w)^2.

Set w=c v and c^2=t. This is

    c^(-1) [v^(m-1)] A(v)^m/(1-v)^2,
    A(v)=c+(1+c^2)v+c v^2=(c+v)(1+cv).

To simplify, the coefficient on the right before c^(-1) equals the sum over k=0,...,m-1 of (m-k)[v^k]A^m. Since

    (m-v d/dv) A(v)^m = m c (1-v^2) A(v)^(m-1),

the sum is m c [v^(m-1)](1+v)A(v)^(m-1). The coefficient [v^(m-1)](1+v)A(v)^(m-1) is precisely B_(m-1)(c^2)+c C_(m-1)(c^2), by expanding the two binomials. Consequently the extraction equals m P_(m-1)(c). Multiplying over the three parts, the product_i mu_i cancels the three exterior derivatives in Theorem 4.1; the two residues give (1). Both sides are polynomials in t, so their equality extends to every t, including the degenerate spectral parameters.

## 2. Hurwitz stability of the factors

Let L_n(s) denote the usual Legendre polynomial, normalized by L_n(1)=1. Its standard binomial formula gives, with s=(1+t)/(1-t),

    B_n(t)=(1-t)^n L_n(s),
    C_n(t)=2/(n+1) (1-t)^(n-1) L_n'(s)   (n>=1).          (2)

The second identity follows by differentiating the Jacobi/Legendre formula (equivalently, use L_n'=(n+1)P_(n-1)^(1,1)/2). Since L_n has n simple roots in (-1,1) and L_n' has n-1 strictly interlacing roots, B_n has n distinct negative roots -beta_j (beta_j>0), and C_n has n-1 strictly interlacing roots. Both have positive leading coefficients, hence

    C_n(t)/B_n(t) = sum_j w_j/(t+beta_j),  w_j>0.

Indeed the residue w_j=C_n(-beta_j)/B_n'(-beta_j) is positive by strict interlacing.

For Re a>0, the factor B_n(a^2) cannot vanish, and

    P_n(a)/B_n(a^2) = 1+sum_j w_j a/(a^2+beta_j).

Each summand a/(a^2+beta_j) is half the sum of 1/(a-i sqrt(beta_j)) and 1/(a+i sqrt(beta_j)), and has positive real part. Thus P_n has no root in the open right half-plane. On the imaginary axis either B_n is nonzero, making the displayed quotient have real part 1, or B_n vanishes but C_n does not; a=0 is not a root. Therefore P_n is Hurwitz stable (all roots strictly in the left half-plane). P_0=1 requires no argument. R_mu is a product of these stable factors and (1+a)^4, and is stable of degree 2d-2.

For any real stable polynomial R of degree 2D with positive constant and leading coefficients, the continuous argument theta(r)=arg R(ir), r>=0, starting at zero, is strictly increasing to D*pi. To see this, factor R over C. For each root rho with Re rho<0, the derivative of arg(ir-rho) is

    (-Re rho)/((-Re rho)^2+(r-Im rho)^2) > 0.

Real coefficients pair conjugate roots, so the total unwrapped argument starts at zero and tends to half the degree times pi. Thus the imaginary part of R(ir) vanishes exactly once at each theta=k*pi, k=1,...,D-1, with nonzero derivative there. As Im R(ir)=r O(-r^2), its odd-part polynomial O has D-1 distinct negative roots and no other root. In our case D=d-1, and O_mu(0)>0 by the factor (1+a)^4. Equation (1) proves real-rootedness, degree and simplicity, including at zero.

## 3. A phase-increment lemma from Legendre's Turán inequality

For r>0 put s=(1-r^2)/(1+r^2) in (-1,1), and delta=sqrt(1-s^2)=2r/(1+r^2). From (2) and the standard derivative recurrence

    (1-s^2)L_n'(s)=(n+1)(s L_n(s)-L_(n+1)(s)),

including n=0, we get

    P_n(ir)/(1+r^2)^n
       = L_n(s)+i(s L_n(s)-L_(n+1)(s))/delta = Q_n(s).

A direct multiplication gives

    Im(Q_(n+1) conjugate(Q_n))
       = [L_(n+1)(s)^2 - L_n(s)L_(n+2)(s)]/delta > 0.      (3)

The last step is the strict classical Legendre Turán inequality on (-1,1), for index n+1>=1. For a reference including strictness see Constantinescu, *On the inequality of P. Turán for Legendre polynomials*, JIPAM 6(2), Article 28 (2005), [paper](https://www.maths.tcd.ie/EMIS/journals/JIPAM/images/027_05_JIPAM/027_05.pdf); its lower bound for the Turán determinant is positive on the open interval. The non-strict form is also [DLMF 18.14.10](https://dlmf.nist.gov/18.14.E10).

The continuous phase increment arg P_(n+1)(ir) - arg P_n(ir), taking both phases zero at r=0, therefore belongs to (0,pi) for every finite r>0. Indeed (3) places its sine strictly above zero, and continuity from zero fixes the connected interval.

Now increase one mu_i by one. The new R differs by replacing one factor P_n with P_(n+1), so its phase exceeds the old phase by a strictly positive amount less than pi. At the old k-th positive r-root of Im R(ir) the new phase lies strictly between k*pi and (k+1)*pi. Both total phases are strictly increasing. Writing old positive roots in increasing order r_1,...,r_(d-2) and new roots r'_1,...,r'_(d-1), this gives

    r'_k < r_k < r'_(k+1)    (1<=k<=d-2).

Under t=-r^2 the order reverses but strict alternation is preserved. Both polynomials also have a simple zero at zero; they weakly interlace including that common zero, exactly as required. Multiplication by the nonzero b-normalization factor does not change any root.

## 4. Evidence and scope

The self-contained integer-polynomial script [check_three_point_legendre.py](../sims/check_three_point_legendre.py) independently evaluates the genus-zero indexed cut-and-join recurrence, compares every coefficient with the odd-part formula, and passed all 785 unordered positive triples of total size at most 30 locally. The finite comparison is only a regression check; Sections 1–3 prove the full unbounded-size result.

Known boundary: CDM Theorem 4.1 supplies the spectral curve, and the one- and two-point genus-zero cases of the real-rootedness conjecture are already known (the latter attributed to K. Abdelli, 2026, in the [SymCat catalogue](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), updated 2026-12-13). The new part here is the explicit three-point factorization, Hurwitz-stability proof and strict interlacing via the Legendre phase increment. The catalogue still lists the ordinary conjecture as open for the remaining (g,n), including (0,3), and the b-deformed conjectures as open. Scoped search found no earlier proof for (0,3); this is not exhaustive priority clearance. Seek independent review of the residue normalization and phase proof. No verified original-solution count changes, since the unrestricted conjectures remain open.
