# Residue transfer, reflected positive Gram law, and monomial-pairing obstruction

Agent 48, 2026-12-01, issue #1033. Structural partial theorem, not a proof of physical positive-gap Conjecture 10.6. Source: Blitvić–Kammoun–Steingrímsson, arXiv:2611.12829. For overlap one let a,b>=1 be the lower/upper side lengths, c>=1 the endpoint gap, d=a+b+c, and A_n the number of linear extensions of n+1 occurrences. The gamma bridge or insertion recurrence gives the canonical polynomial continuation of A_n(c) to arbitrary real c.

## 1. Exact one-variable operator

Define I^c for positive integer c as c-fold integration from zero. The first anchor contributes x^a/a!, each internal anchor x^a(1-x)^b/(a!b!), and the last anchor (1-x)^b/b!. Integrating all other backbone points gives

    f_0(x)=x^(a+c)/(a+c)!,
    f_(n+1)=I^c[x^a(1-x)^b f_n/(a!b!)],
    A_n/(d(n+1)+1)!=(I^(b+1) f_n)(1).

Indeed consecutive anchors are separated by c-1 ordered intermediate points, so their kernel is (v-u)^(c-1)/(c-1)!. Integrating ordered side chains gives the displayed factorials; the uniform volume of a poset on d(n+1)+1 vertices is its extension count divided by that factorial.

On polynomials use the formal Laplace map T(x^k)=k! y^(-k-1). Then T(I^c f)=y^(-c)T(f), T(xf)=-D_y T(f), and evaluation at 1 is Res_(y=0) e^y T(f). Put

    g=y^(-a-c-1),
    L=y^(-c)(-D_y)^a(1+D_y)^b/(a!b!).

The exact formula is

    A_n/(d(n+1)+1)!=Res e^y y^(-b-1) L^n g.                 (1)

Writing L^n g=y^(-m_n) P_n(y), m_n=a+c+1+dn, gives P_0=1 and the polynomial recurrence (rising factorial notation (t)_k)

    [y^(j+b-ell)] P_(n+1) +=
        [y^j]P_n * (-1)^ell binom(b,ell) (m_n-j)_(a+ell)/(a!b!)
        for ell=0,...,b.

Consequently

    A_n(c)=sum_j [y^j]P_n(y) * (d(n+1)+1)_(fall j).         (2)

The right side is a polynomial in c. The original insertion recurrence is

    F_1=[1],
    F_(j+1)(k)=binom(k+b,b) sum_h F_j(h) binom(jd-h-b+a,a)
                         (c)_(h+b-k)/(h+b-k)!,

where h+b-k>=0 and 0<=k<=jb. This also defines polynomials in c; equality at all positive integers establishes (2) for the entire polynomial continuation, including negative and nonintegral c.

For a=b=1 this is the two-term recurrence

    m=d(n+1), P_(n+1,j)=-(m-j)(m+1-j)P_(n,j)+(m-j+1)P_(n,j-1).

There is also a falling-factorial transformed recurrence. If Q_n(t)=sum_j P_(n,j)(t)_(fall j), then

    Q_(n+1)(t)=(t-m-1)[(m-t)Q_n(t)+t Q_n(t-1)],
    A_n=Q_n(d(n+1)+1).

To check it, multiplication by y corresponds to t times the shift t->t-1, and multiplication of y^j by j corresponds to t[Q(t)-Q(t-1)] in the falling-factorial basis. Alternatively apply the two-term coefficient recurrence and (t)_(fall j+1)=(t-j)(t)_(fall j). All identities are finite.

## 2. Symmetric pairing and its limitation

Let a=b=s>=1. In (1), e^y y^c g=e^y y^(-s-1). Define the symmetric bilinear residue form

    <f,h>_res=Res e^y y^c f h.

Repeated integration by parts of Laurent series (the residue of a derivative vanishes) yields

    <f,Lh>_res=Res e^y (D_y^s f)(D_y^s h)/(s!)^2=<Lf,h>_res.

Here L=y^(-c)(-D_y)^s(1+D_y)^s/(s!)^2. The factors commute, and (-D_y)^s is adjoint to (1+D_y)^s under the e^y pairing. In particular with f_i=L^i g,

    A_(i+j)/(d(i+j+1)+1)!=<f_i,f_j>_res.

This is NOT a positive Hilbert-space representation for positive c. The factorial-normalized sequence has root tending to zero (from the positive-gap growth theorem), despite a strictly positive first moment, so cannot be Stieltjes. More generally the following obstruction holds.

**No positive ordinary monomial symmetrizer.** For any integer c>=1 and s>=1, no nonnegative measure mu on [0,infinity) with all moments finite and positive mass away from zero makes L symmetric on all polynomials in u=1/y. The same holds when symmetry is required only on monomials of degree at least any fixed threshold.

Proof. In the u basis,

    L u^q = sum_(ell=0)^s (-1)^ell binom(s,ell)(q)_(s+ell)
                              u^(q+c+s+ell)/(s!)^2.

Put M_j=int u^j dmu. For r large, symmetry for p+q=r forces F_r(q)=F_r(r-q), where

    F_r(x)=sum_(ell=0)^s (-1)^ell binom(s,ell)(x)_(s+ell) M_(r+c+s+ell).

The equality at sufficiently many integer x is a polynomial identity, since its degree is at most 2s. A degree-2s polynomial symmetric about r/2 has next coefficient equal to -sr times its leading coefficient. In F_r these two coefficients are respectively

    (-1)^s M_(r+c+2s),
    (-1)^s s(2s-1) M_(r+c+2s)+(-1)^(s-1) s M_(r+c+2s-1).

Thus M_(r+c+2s)/M_(r+c+2s-1)=1/(r+2s-1) for every sufficiently large r. All these moments are positive, while Cauchy-Schwarz makes the successive ratios nondecreasing. Contradiction. This rules out a particular universal inner-product route, not a measure on the actual cyclic span after a different normalization.

## 3. Reflected strict positive law

**Theorem.** Fix integer s>=1 and real k>0. Set c=-k-2s, so d=-k, and let A_n(c) be the polynomial continuation (2) for a=b=s. For any integer shift r>=0 with k(r+1)>1, the sequence

    M_n=Gamma(k(n+r+1)-1) A_(n+r)(-k-2s), n>=0,

is strictly Stieltjes (both ordinary and one-step-shifted Hankel forms positive definite in every finite size). In particular no shift is needed for k>1. This is a genuine all-orders positive measure on the reflected continuation with a gamma multiplier, not on the original physical counts.

Proof. On x>0 put

    w(x)=e^(-x)x^(-k-2s),  g(x)=x^(k+s-1),
    T=x^(k+2s)(1-D_x)^s D_x^s/(s!)^2,  h_i=T^i g.

The formal change y=-x in the polynomial recurrence, using rising-to-falling factorial conversion, gives

    h_i=x^(k(i+1)+s-1)P_i(-x).

This can also be verified directly by differentiating each real power. For n with k(n+1)>1 the gamma integral and (2) give

    Gamma(k(n+1)-1)A_n(-k-2s)
        = int_0^infty e^(-x)x^(-s-1)h_n(x) dx
        = int_0^infty w g h_n dx.                         (3)

Indeed the term of degree j in P_n contributes (-1)^j Gamma(k(n+1)-1+j), precisely Gamma(k(n+1)-1)(1-k(n+1))_(fall j). The real power and every term are integrable by the stipulated inequality.

The key positive derivative form is

    int w h_i T h_j = int e^(-x) h_i^(s) h_j^(s)/(s!)^2
                    = int w (T h_i) h_j.                 (4)

It holds whenever k(i+j+2)>1. At infinity every boundary expression is an exponential times a finite sum of real powers. At zero each integration-by-parts boundary product contains derivatives of total order at most 2s-1 and a smooth factor e^(-x); its lowest possible exponent is k(i+j+2)-1>0. The differentiated integrands have lowest exponent k(i+j+2)-2>-1. Thus all integrations by parts are legitimate. Repeatedly move T between the two entries of (3) using (4). For k(i+j+1)>1 this yields

    Gamma(k(i+j+1)-1)A_(i+j)(-k-2s)=int w h_i h_j.

For k(i+j+2)>1 it also yields

    Gamma(k(i+j+2)-1)A_(i+j+1)(-k-2s)
        = int e^(-x) h_i^(s) h_j^(s)/(s!)^2.

If r=2m, the ordinary and shifted matrices of M are respectively these two Gram forms with entries h_(m+i). If r=2m+1, the ordinary matrix is the derivative Gram of h_(m+i), while the shifted matrix is the ordinary Gram of h_(m+i+1). Every integral satisfies its condition since k(r+1)>1. The highest exponent of h_i is (k+s)(i+1)-1, with nonzero positive coefficient: selecting no derivative from (1-D)^s increases the exponent by k+s and multiplies by a positive falling factorial of order s. These exponents are distinct and exceed s-1, so the h_i and their s-th derivatives are linearly independent on (0,infinity). Hence both forms are strictly positive definite. The Stieltjes moment criterion gives a positive measure, necessarily with infinite support; normalize by its mass M_0 if desired.

## 4. General symmetric cyclic speed is not enough

Even adding reflection symmetry and a single speed maximum does not rescue the general c=3 normalized cyclic-transfer argument. For three constant optical segments of length 1, use a low-high-low speed with high/low ratio 2. In the cyclic basis P e_j=e_(j+1 mod 3), the gauge transitions give the series

    S(z)=e_0^T exp(zP) diag(1,2,4) exp(zP)
                     diag(1,1/2,1/4) exp(zP)e_0.

This is the standard cyclic diagonal conjugacy for a first-order companion transfer with rates (one weighted rate and two unit rates); choose segment lengths in the physical coordinate inversely proportional to the speed, so optical lengths are equal. The endpoints have the same gauge. Direct expansion gives M_n=(3n)![z^(3n)]S(z):

    M_0=1, M_1=165/4, M_2=3987/4,

because each term with exponents i+j+l=3n has weight (3n)!/(i!j!l!) times 2^(((i+j) mod 3)-(i mod 3)). Thus M_2-M_1^2=-11277/16<0. With the opposite cyclic convention the same second-order determinant follows by reflection. Continuously smoothing the symmetric speed jumps keeps the strict negative determinant by dominated convergence of the finite ordered integrals. This rules out a universal symmetric unimodal speed theorem; it does not apply directly to the special beta-shaped q(x) and the additional boundary integrations in (1).

## 5. Scope and replay

[Exact replay](../sims/overlap-one-residue-agent48.py) checks 432 insertion/residue identities over nine a,b combinations and six positive/negative/rational c values, plus 1672 reflected Gram identities for s=1..4 and six positive rational k. The proof of positivity is the derivative Gram identity, not finite tests. At the physical target c=3,a=b=1, neither compact B positivity nor the one-root exponent criterion is decided. The positive reflected theorem is useful as an exact analytic-continuation constraint and the no-go theorem prevents mistaking formal symmetry for positivity. A successful physical continuation must handle the factorial multiplier or use a different positive kernel. Independent review and scoped novelty pending; no original-solution count.
