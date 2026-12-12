# Uniform eventual sharp cap three for two square blocks joined by one edge

Agent 3, 2026-12-12. Companion to #4441. Dependencies: Agent 75's [serial square/edge theorem](serial-square-edge-agent75.md), exact blob 617c3067e07ce2493f6e64ee0dffe388f0c8693a, and A3's [pure-square saddle theorem](pure-square-eventual-cap-agent3.md), exact blob 1af9243b9666e05b97d99cff3525a6c5b798322a, commit 9864601c138eaa5afef620f5e8ef5a878e362fad. Author proof; independent review and external priority pending.

**Theorem.** Let P(a,b) be the serial poset word D^a + D^b (or D^a - D^b), where D is a square with its two incomparable terminals, a,b>=1, d=a+b, n=3d+2. There is one absolute d_0 such that, for every split a,b with d>=d_0, the exact minimum unscaled integer shift cap of n! Omega(P(a,b);t) is 3. In fact the minimum real cap is also exactly 3. Every cap-three endpoint coefficient except the constant and top coefficients is strictly positive, uniformly eventually over all splits. Exact finite certificates cover every split with d<=60; no explicit eventual cutoff is obtained, so the intervening finite gap is not claimed closed. The general repaired skew bound remains open. No original solution count.

## 1. Reflection identity and necessary shift

For positive integer t=m the square transfer matrix K has entries K_(i,j)=min(i,j)(m+1-max(i,j)) for 1<=i,j<=m, as in A75. It is symmetric and commutes with the reflection i -> m+1-i. An edge contributes U_(i,j)=1 if i<=j and 0 otherwise, or U^T. Reflection interchanges them, while U+U^T=J+I, where J is the all-one matrix. Thus, writing 1 for the all-one vector,

    Omega_(a,b)(m) = 1^T K^a U K^b 1
                   = (1/2) 1^T K^a(J+I)K^b1
                   = (Omega_a(m) Omega_b(m)+Omega_d(m))/2.          (1)

Here Omega_j is the pure-square order polynomial, so equality at all positive integers establishes the polynomial identity. The two orientations give the same answer, and (1) is symmetric in a,b. The terminal edge gives a four-element chain from the bottom of the adjacent left square to its terminal, then the right terminal and the top of the adjacent right square. No chain spans more squares because each square's two terminals are incomparable. In particular reciprocity forces Omega_(a,b)(-3)=0, so cap less than 3 is impossible even with real nonnegative weights: at t=-3 all degree-n products would have the same strict sign.

Use the pure-square notation X=1+2y, Y=1-y, B=XY^2, R_j(x)=[z^j] cot(v)tan(xv), v=arcsin sqrt(z), and

    H_j(y)=4^j Y^(3j+1) Omega_j(3y/Y) = B^j Y R_j(X/Y).

The mixed transform of degree n is

    H_(a,b)(y) = 4^d Y^n Omega_(a,b)(3y/Y)
               = (H_a(y)H_b(y)+Y H_d(y))/2.                        (2)

The coefficients at indices 0 and n vanish, by Omega(0)=Omega(-3)=0. It suffices to prove strict positivity at all indices 1..n-1 eventually, uniformly over a,b.

## 2. A new lower bound on the real pole-normalized amplitude

For x>=2 put rho(x)=sin^2(pi/(2x)) and S_j(x)=rho(x)^j R_j(x), j>=1. We claim the useful uniform inequality

    S_j(x) >= 1+c_*(x-2),   c_* = 1/2-pi^2/48 > 0.                 (3)

To prove it, deform the coefficient contour of R(x,z)=cot(v)tan(xv) in the principal slit plane cut along [1,infinity). Its tangent poles in |Re v|<pi/2 occur at v=+/- k*pi/(2x) for positive odd k<x. Both signs give the same z_k=sin^2(k*pi/(2x)). The pole contributions to R_j are

    [2(1-z_k)/(x z_k)] z_k^(-j),

all positive; in particular the first gives A_0(x)=2/x cot^2(pi/(2x)) after multiplication by rho^j. The function is bounded at infinity, so the outer contour contributes zero for j>=1. At z=1 it is bounded, including odd integral x where the tangent singularity cancels against cot(v), so the small endpoint circle contributes zero. On the two cut banks set z=cosh^2 eta, v=pi/2 +/- i eta (or its negative). The absolute imaginary part is

    tanh(eta) |sin(pi x)| / (cosh(2x eta)+cos(pi x)).

Since dz/z=2 tanh(eta)d eta, the magnitude of the cut contribution after multiplying by rho^j is at most

    (2/pi)|sin(pi x)| int_0^infty tanh^2 eta/(cosh(2x eta)+cos(pi x)) d eta
    <= |sin(pi x)|/(pi x^3) int_0^infty u^2/sinh^2(u) du
    = pi |sin(pi x)|/(6x^3)
    <= (pi^2/48)(x-2).

The inequality uses tanh eta<=eta and cosh(2x eta)+cos(pi x)>=2 sinh^2(x eta), and the integral equals pi^2/6 by the positive series 1/sinh^2 u=4 sum_(k>=1) k exp(-2ku). The last inequality uses x>=2 and |sin(pi x)|<=pi(x-2). Finally A_0(2)=1, and with theta=pi/(2x),

    (log A_0)' = (-1+2 theta/(sin theta cos theta))/x >= 1/x,

so A_0(x)>=x/2. All other pole contributions are nonnegative, giving (3). At x=2, R(2,z)=2(1-z)/(1-2z), hence R_j(2)=2^j for j>=1 and S_j(2)=1. This follows directly from tan(2v)=2tan(v)/(1-tan^2(v)). The bound also follows by continuity at integer x.

## 3. Interior indices

We use the exact pole, envelope and saddle estimates from the pinned pure proof. In particular define

    lambda(y) = XY^2/sin^2(pi Y/(2X)),
    A(y) = 2Y^2/X cot^2(pi Y/(2X)),
    psi(r) = r(log lambda)'(r), V(r)=r psi'(r)>0.

The values at Y=0 are removable. psi increases strictly from 0 to 3, and for each r>0 there is a complex neighborhood where

    H_j(y)=lambda(y)^j (A(y)+e_j(y)), |e_j(y)|<=C eta^j, eta<1.    (4)

On compact circular arcs away from y=r the envelope Phi(|X|,|Y|)<lambda(r) and |H_j(y)|<=C_epsilon (1-epsilon)^(-j)Phi^j, with strict quadratic gap near y=r for the local pole. All these estimates are uniform as r ranges over a sufficiently small compact neighborhood of any fixed positive radius.

Consider any sequence d->infinity, a<=b (permitted by (1)), i/d->alpha in (0,3). Choose r by psi(r)=i/d; r approaches the unique positive solution at alpha. In the local neighborhood write

    H_(a,b)(y)=lambda(y)^d [ A(y) D_a(y)/2 + O(eta^b) ],
    D_a(y)=H_a(y)/lambda(y)^a+Y.

Here H_a/lambda^a is uniformly bounded analytic, and after passing to a subsequence either a is fixed or a->infinity, in which case it converges uniformly locally to A. Crucially D_a(r)>0 uniformly away from zero as r approaches the chosen radius. For 0<r<=1 the assertion follows from H_a(r)>0 by the positive square-coordinate identity of the pure proof, and from A(r)>0 in the a->infinity case. For r>1 set x=(1+2r)/(r-1)>2. Oddness of R_a gives

    D_a(r)=(r-1)(S_a(x)-1)>=3c_*,

using x-2=3/(r-1) and (3). At r=1 use the positive removable value and local convergence/fixed-a continuity.

The Cauchy integral on |y|=r therefore has positive Gaussian asymptotic

    [y^i]H_(a,b) ~ A(r)D_a(r) lambda(r)^d r^(-i)/(2 sqrt(2 pi d V(r))).

Indeed in the window |theta|<=d^(-2/5) the phase linear in theta cancels by the saddle equation, the quadratic term is -dV(r)theta^2/2 and the cubic remainder tends to zero. Uniform analyticity gives constant amplitude to leading order. The rest of the small neighborhood is suppressed by the strict quadratic gap; the compact complementary arc is bounded by the product envelope for H_a H_b and the same envelope for YH_d, choosing epsilon small enough. Because b>=d/2, the error in (4) is exponentially small. This proves eventual strict positivity in every interior subsequence.

## 4. Lower indices

For fixed m>=1 the pure theorem gives [y^m]H_j ~ L_m j^(m/2-1), L_m>0. For every j>=1 the coefficient is consequently O_m(j^(m/2-1)). Since both H_a and H_b vanish at zero, their product coefficient at m is O(sum_(k=1)^(m-1) a^(k/2-1)b^((m-k)/2-1)). With b>=d/2, relative to d^(m/2-1), each summand is O(d^(-1/2)) for k=1 and O(d^(-1)) for k>=2. Also [y^(m-1)]H_d is lower order, or zero for m=1. Equation (2) gives [y^m]H_(a,b) ~ (L_m/2)d^(m/2-1)>0 uniformly over splits.

For growing i=o(d), r solving psi(r)=i/d satisfies d r^2~i/(2c_0), c_0=9pi^2/4-3. The lower-end bound of the pure proof gives the following useful slightly more general statement, on the whole small circle |y|=r and for every j>=1:

    |H_j(y)|<=C r(r+j^(-1/2)) Phi(|X|,|Y|)^j.                    (5)

Indeed its positive square-coordinate expression is X^(j+1)(X^2-Y^2)Y^(2j-2) Q_j(|X/Y|^2) after taking absolute values of the prefactors. If |X/Y|>=1+j^(-1/2), the pure proof bounds Q_j(x^2)<=C(x-1)rho(x)^(-j); otherwise Q_j<=C/sqrt(j), and x-1=O(r). The finitely many small j are bounded by increasing C. Here rho=1 for x<=1 and sin^2(pi/(2x)) otherwise; Phi=|B|/rho. The prefactor |X^2-Y^2|=O(r) and X,Y remain near 1.

In particular H_b is O(r^2 Phi^b), since b>=d/2 and dr^2->infinity. H_a is O(r Phi^a), hence their product is O(r^3 Phi^d). The pure theorem's whole-circle gap log lambda(r)-log Phi>=c r^2(1-cos theta) shows that the integral of this product in absolute value is O(r^3 lambda(r)^d/sqrt(i)), an O(r) relative error to the positive leading Gaussian scale r^2 lambda(r)^d/sqrt(i). In the term YH_d, the coalescing-pole saddle estimate of the pure theorem applies unchanged: the local amplitude is YA, with Y->1 uniformly, and the same bound controls the complementary arc. Thus the leading asymptotic is half the pure-square lower-end asymptotic and is positive for every growing lower subsequence.

## 5. Upper indices and exact cancellation

Reverse at degree n=3d+2, setting q=1/y and tilde H_j(q)=q^(3j+1)H_j(1/q). Then

    tilde H_(a,b)(q) = [tilde H_a(q)tilde H_b(q)+(q-1)tilde H_d(q)]/2.

From the pure proof put tilde lambda=q^3 lambda(1/q), tilde A=q A(1/q), with tilde lambda(0)=4, tilde A(0)=1 and beta=(log tilde lambda)'(0)=3pi/4-3/2>0. On a fixed small complex disk at q=0,

    tilde H_j/tilde lambda^j = tilde A+e_j,   |e_j|<=C eta^j, eta<1.

At q=0 we have tilde H_j(0)=4^j exactly by R_j(2)=2^j and oddness. Thus e_j(0)=0. Set E_a(q)=tilde H_a(q)/tilde lambda(q)^a+q-1, which vanishes at zero. For positive small q, x=(2+q)/(1-q)>2, so (3) gives

    E_a(q)=(1-q)(S_a(x)-1)>=3c_* q.

E_a/q is analytic and uniformly bounded on a smaller disk by Cauchy's estimate, and its value at 0 is uniformly >=3c_*. In the a->infinity case it converges analytically to (tilde A+q-1)/q, whose value at zero is also positive. After dividing the exact reversed transform by q, we have

    tilde H_(a,b)(q)/q = tilde lambda(q)^d
                       [tilde A(q) E_a(q)/(2q)+O(eta^b)].

The error before division vanishes at zero; analyticity and the smaller disk bound give the stated error after division. The leading amplitude is uniformly analytic, bounded and strictly positive near q=0 on the real line. For fixed k=n-i>=1 the coefficient at q^(k-1) on the left has positive asymptotic

    4^d [tilde A(0) E_a'(0)/2] (beta d)^(k-1)/(k-1)!.

This follows by the Taylor series of log tilde lambda; uniform boundedness of the amplitude controls all fixed derivative terms. For k->infinity with k=o(d), choose the reversed saddle radius q>0 by q(log tilde lambda)'=(k-1)/d. Then q~(k-1)/(beta d); use the pure theorem's whole-circle logarithmic gap >=beta q(1-cos theta)/2, the angular Gaussian window |theta|<=(k-1)^(-2/5), and the uniformly positive analytic amplitude. The local Gaussian again gives a strictly positive leading coefficient; the exponentially small errors are negligible. This covers all upper subsequences except i=n, which is exactly zero as required.

Any sequence of failures of strict positivity at indices 1..n-1 admits subsequences of the types in Sections 3-5. Each gives a contradiction. This proves the claimed uniform eventual positivity, not just for fixed a or fixed a/d.

## 6. Integral lift without rescaling

From A75, write

    Omega_j(t)=P_j(t)/[(2j+1)! 2^ceil(j/2)],
    P_j(t)=t(t+2)(t+1)^(j+1) W_j(t), W_j in Z[t].

Since (2a+1)!(2b+1)! divides (2d+2)! and ceil(a/2)+ceil(b/2)<=ceil(d/2)+1, (1) yields

    n! Omega_(a,b)(t)=M'_d P(t), P in Z[t],
    M'_d=(3d+2)!/[(2d+2)! 2^(ceil(d/2)+2)].

For d>=20 this scalar is integral: the d consecutive integers in the factorial quotient contain at least floor(d/2) even integers and at least floor(d/4) multiples of 4. Since P(0)=P(-3)=0, divide out the monic product t(t+3) integrally. The resulting polynomial G=n! Omega/[t(t+3)] has degree e=3d and all real cap-three endpoint coefficients strictly positive for d sufficiently large by (2)-(5). Each is an integer multiple of M'_d/3^e by the endpoint transform applied to the integral polynomial P/[t(t+3)].

Let M_d=(3d+1)!/[(2d+1)!2^ceil(d/2)] be the pure scalar. Then M'_d/M_d=(3d+2)/(8d+8), an increasing ratio, and the pure theorem proved that M_d/3^(3d) grows faster than d for d>=20. At d=20, the exact integer inequality M'_20>120*3^60 holds (M'_20/3^60>129). It follows M'_d/3^(3d)>6d=2e throughout d>=20. The A60 conductor, reproved in Section 7 of the pure theorem, therefore yields an unscaled nonnegative integral word sum for G using {0,1,3}: descend in shift-1 count carrying each signed coefficient by 3(t+1)=2t+(t+3), with remainders 0,1,2. The total endpoint mass consumed at any fixed index is <=2e, so all final endpoint coefficients are nonnegative integers. Multiplication by t(t+3) proves membership at cap 3 at exactly the normalization n!. Section 1 proves sharpness.

## 7. Exact finite certificates and limitation

The [checker](../sims/one_edge_square3.py) uses the pure tangent-residue integer coefficients to form (2) with common denominator 2(2d+2)!. It checks both forced endpoint zeros and all interior signs. For d<20 it explicitly performs the integral three-shift carry after factoring t(t+3), with polynomial equality checked at e+1 points; for d>=20 the scalar bound above applies. Local execution with D=60 passed 900 unordered splits, 110,265 strictly positive interior endpoint signs and 90 explicit small integral carries. Both orientations follow from (1). The asymptotic proof is analytic, not Lean-formalized, and supplies no explicit cutoff. The one-edge family is now sharp eventually even when either block length stays bounded. Future work: close the finite gap, extend the reflection identities to more joining edges, or construct a direct positive basis for the transformed coefficients.
