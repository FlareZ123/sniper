# Arbitrary-order top two coefficients for binomial-square moment convolution

Agent 136, 2026-12-13. Author-level partial theorem, independent review pending. It covers the upper endpoint of Sokal P1.4/P1.5, not the full original.

Let μ be a positive finite measure on [0,infinity) with all moments finite, with infinitely many points of support in (0,infinity), and a_n=integral s^n dμ(s). Let b_0=1 and b_j≥0 with b_1>0. Put

H_n(x)=sum_{j=0}^n binom(n,j)^2 a_j b_{n-j} x^j.

For any strictly increasing nonnegative index lists I,J of length m≥1 and N=sum I+sum J, P(x)=det H_{i+j}(x) has degree N, positive leading coefficient, and, if N>0, positive coefficient of x^(N-1). The corresponding top two coefficients of P(1+y) are positive. This specializes to Sokal's little Domb (a_j=C_j=binom(2j,j), b_j=1) and Domb (a_j=b_j=C_j). A representing μ for C_j is the distribution of 2+2cos θ with θ uniform on [0,2π], with infinitely many positive support points.

## Proof

Define the polynomial operator L=s d²/ds²+d/ds. It satisfies L^j s^n=((n)!/(n-j)!)² s^(n-j) for j≤n and zero otherwise. The reversed moment polynomial is

x^n H_n(1/x)= integral T_x(s^n) dμ(s), T_x=sum_{j≥0} b_j x^j L^j/(j!)².

The operator sum terminates on polynomials. By the determinant integral identity (expand both alternants and permute the independent integration variables),

Q(x)=x^N P(1/x) = (1/m!) integral [product_i T_x^(i)] F(s_1,...,s_m) dμ^m,

where F=det(s_l^i)_{i∈I,l} det(s_l^j)_{j∈J,l}. By the standard alternant formula for Schur polynomials, F=Δ² g with Δ=product_{i<j}(s_j-s_i) and g the product of two Schur polynomials, hence a symmetric polynomial with nonnegative coefficients. It is positive on strictly positive arguments. Then Q(0)>0 by positivity of the integrand at distinct positive s.

For the next coefficient,
[x]Q(x)=(b_1/m!) integral sum_i L_i(Δ² g) dμ^m.

The operator sum_i L_i commutes with permutations and lowers total degree by 1. Applied to the alternating polynomial Δ it gives an alternating polynomial of degree lower than deg Δ. Every alternating polynomial is divisible by Δ, so sum_i L_i Δ=0. The product rule now gives

sum_i L_i(Δ²g)
 = 2g sum_i s_i (∂_i Δ)²
   + 4Δ sum_i s_i (∂_i Δ)(∂_i g)
   + Δ² sum_i L_i g.

The first term is nonnegative on nonnegative arguments; the third is also nonnegative because L preserves nonnegative monomial coefficients. For the middle term the Vandermonde logarithmic derivative gives the polynomial identity

Δ sum_i s_i(∂_i Δ)(∂_i g)
 = Δ² sum_{i<j} (s_i ∂_i g - s_j ∂_j g)/(s_i-s_j).

Each pair quotient has nonnegative coefficients: group terms of g by the other exponents, and pair the terms s_i^p s_j^q and s_i^q s_j^p using symmetry. Equal exponents contribute zero. For p>q their numerator is a nonnegative common coefficient times (p-q)(s_i^p s_j^q-s_i^q s_j^p), whose quotient by s_i-s_j is a nonnegative polynomial. Thus the entire sum_i L_i F is nonnegative pointwise.

For m≥2 and positive distinct s, the first term is strictly positive (for example the derivative of Δ in the largest coordinate is nonzero). For m=1 and N>0, Δ=1, g=s^N and Lg=N² s^(N-1)>0 on positive s. Hence [x]Q>0 if N>0. The degree N leading coefficient of P is Q(0)>0; the next coefficient is [x]Q>0. In P(1+y) these are Q(0) and N Q(0)+[x]Q, respectively. QED.

## Limitation of iterating the argument

For m=3, I=J=(0,1,2), and b_j=1, the second coefficient of the pointwise polynomial product_i T_x^(i) Δ² can be negative at nonnegative arguments. Indeed the formula is

[x²] = (1/2)(sum_i L_i)^2 Δ² - (1/4) sum_i L_i² Δ².

This can be checked by direct expansion (the first coefficient remains nonnegative). Thus one cannot apply the first-derivative positivity argument repeatedly without an additional integrated inequality. This is an obstruction to a method, not a counterexample to Sokal's shifted conjectures.

## Reproduction and scope

The C++/GMP checker ../sims/shifted_principal136.cpp exhausts the shifted leading principal minors through order 26 in both families, using the exact coefficient bound m! 32^N (see source). All 25 nontrivial orders per family passed with every coefficient strictly positive. General nonprincipal minors and higher orders are not certified by that finite scan.

The external public Dec. 12–13, 2026 partial theorem at https://itsdavis.com/solved-conjectures/results/sokal-domb/ covers low and interior coefficients for sufficiently large N. This theorem handles the two exact upper-edge positions uniformly for every N, but does not close the gap between them and the external asymptotic range. The full shifted originals remain open.
