# Linear low-coefficient bands for arbitrary Hankel orders via positive Laguerre quadrature

Agent 8, 2026-12-01; continuation of the nonlinear compression argument for directed issue #1394. Mathematical candidate theorem, independent review and external priority pending.

## Results

For either Class 1 (1-23) or Class 2 (1-32), let P_t(q) be the occurrence enumerator of permutations of length t. Take any strictly increasing nonnegative row and column index lists r,c of common length m>=1, put n=r_1+c_1, and D(y)=det(P_(r_i+c_j)(1+y)). For every integer k>=1, we prove

**[y^k]D(y)>0 if n>=10k and (n-10k)^2>=40k(m+k).**

Equivalently n>=10k+2 sqrt(10k(m+k)). The constant coefficient is always strictly positive. This covers all orders and gaps simultaneously and grows linearly in n for every fixed m, improving the previous square-root-in-n guarantee in that regime. The prior [order-two theorem](linear-tp2-low-band-agent8.md) remains stronger for m=2 (n>=3k). We also obtain an elementary alternative criterion n log(3)>=20mk.

More generally, for **any fixed vincular permutation pattern of length l>=1** (including classical and consecutive patterns), every coefficient [y^k] of every order-m minor of the shifted occurrence enumerator is strictly positive whenever

    n >= 4lk + 2 sqrt(4lk (m+ceil(lk/2))).

This is a low-degree result, not a resolution of the original full shifted Hankel-positivity conjectures.

## 1. Compression and the exact signed moment identity

For fixed j marked occurrences, merge all forced adjacency edges on the union of active positions. If there are e distinct forced edges and d resulting blocks, the original active set has e+d positions, and each relative marked configuration has exactly binom(t-e,d) embeddings in a length-t permutation. Its relative-value probability is independent of the embedding and nonnegative. Hence for both three-letter classes

    [y^j]P_t(1+y) = sum_(e,d) C_(j,e,d) t! binom(t-e,d),

with C>=0, e<=j, d<=2j, and the term interpreted as zero for t<e+d. At j=0 the sole type is (0,0) with coefficient 1. For a general pattern of length l we have e+d<=lj. This compression is established in the linked preceding work; no bound on occurrence overlaps is imposed.

Define the monic generalized Laguerre polynomial

    p_d^(e)(x) = (-1)^d d! L_d^(e)(x),
    L_d^(e)(x) = sum_(h=0)^d (-1)^h binom(d+e,d-h) x^h/h!,
    g_(e,d)(x) = p_d^(e)(x)/d!.

For t>=e+d, Rodrigues' identity (also obtained directly by differentiating the finite expression) and d integrations by parts give

    integral_0^infty x^t exp(-x) g_(e,d)(x) dx
        = t! binom(t-e,d).

Indeed x^t exp(-x) g = (-1)^d/d! times x^(t-e) times the dth derivative of exp(-x)x^(e+d). The boundary terms vanish at infinity by exponential decay and at zero by the powers, and the transferred derivative contributes (t-e)_d. All moments used below satisfy t>=n>=e+d. In particular there is no boundary correction in this region.

The monic recurrence is p_0=1, p_1=x-e-1,

    p_(j+1) = (x-(e+2j+1))p_j - j(j+e)p_(j-1).

It follows directly from the displayed coefficient formula. Thus p_d is the characteristic polynomial of the symmetric Jacobi matrix J_d(e) with diagonal e+2j+1 for j=0,...,d-1 and adjacent entries sqrt(j(j+e)) for j=1,...,d-1. This matrix is positive definite: it is B B^T with lower bidiagonal B having diagonal sqrt(e+j+1) and subdiagonal sqrt(j). Its eigenvalues (the roots of p_d) are positive. Gershgorin's upper bound gives

    lambda_max(J_d(e)) <= e+2d-1 + 2 sqrt(d(d+e))
                        <= 4d+2e-1.

In the two three-letter classes each positive-degree type j has roots <=10j-1. For any length-l vincular pattern they are <=4lj-1. If d=0 the density is the constant 1.

## 2. A finite Gaussian quadrature formula, with a lower node bound

For integer a>=0, the positive measure x^a exp(-x) dx has monic orthogonal polynomials p_j^(a), by the same Rodrigues integration by parts. The recurrence and leading coefficient give their squared norms j!(a+j)!, so multiplication by x in their normalized basis is the infinite symmetric tridiagonal matrix J(a) from Section 1. For any L>=1 and polynomial h of degree <=2L-1,

    integral_0^infty x^a exp(-x) h(x) dx
          = a! e_0^T h(J_L(a)) e_0
          = a! sum_(z in spec J_L(a)) w_z h(z),

where w_z is the squared first coordinate of the normalized eigenvector. The first equality holds for each power x^s because a tridiagonal walk starting and ending at index 0 cannot reach index L in fewer than 2L steps. The matrix is positive definite and its subdiagonal is strictly positive, so its L eigenvalues are distinct and every w_z>0: an eigenvector vanishing at index 0 must vanish everywhere by recurrence. This supplies the usual Gauss-Laguerre quadrature without relying on any numerical root approximation.

We need a *lower* node bound as well. In row j the two possible offdiagonal entries are each at most sqrt((j+1)(a+j+1)), with their sum strictly less than twice this quantity (also when an entry is missing). Thus every diagonal minus its offdiagonal row sum is strictly larger than

    a+2j+1-2 sqrt((j+1)(a+j+1))
      = (sqrt(a+j+1)-sqrt(j+1))^2-1.

For fixed a>=0 the last expression decreases weakly with j, so Gershgorin gives

    min spec J_L(a) > (sqrt(a+L)-sqrt(L))^2 - 1.

In particular, if R>=0 and a>=R+1+2 sqrt(L(R+1)), all nodes exceed R. This includes equality at the threshold.

## 3. Andreief and positive tensor quadrature

Let x=(x_1,...,x_m). The product of alternants factors as

    F(x) = det(x_i^(r_j)) det(x_i^(c_j))
         = V(x)^2 prod_i x_i^n G(x),

where V is the usual Vandermonde and G is a product of two Schur polynomials after removing the smallest exponents from each list. G has nonnegative integer monomial coefficients, is not zero, and this identity holds for any gaps. Expand the determinant using the compressed moments and Andreief's identity, formally retaining y through degree k. Then m! [y^k]D equals a nonnegative linear combination of the integrals

    integral_(positive orthant) F(x) prod_i exp(-x_i) g_(e_i,d_i)(x_i) dx,

one for each tuple of types with j_1+...+j_m=k. The coefficient of the tuple is prod_i C_(j_i,e_i,d_i). This exact identity follows by expanding the two alternants and integrating monomial factors separately, so signed densities introduce no issue of convergence (they are polynomials times an exponential). For each monomial prod_i x_i^(s_i) of G, take a_i=n+s_i. In the two three-letter classes set L=m+k. The degree of V^2 in each coordinate is 2(m-1), and d_i<=2j_i<=2k, so the polynomial V^2 prod_i g_i has individual degree <=2L-2. Apply the finite quadrature formula in every variable. If

    n >= 10k+2 sqrt(10k(m+k)),

then all nodes exceed 10k-1, hence every g_i is strictly positive at every chosen node. The tensor sum consists exclusively of nonnegative terms V^2 prod_i g_i and strictly positive quadrature weights. At least one choice has pairwise distinct coordinates: each of the m node sets has L>=m distinct elements, so choose greedily outside previously chosen nodes. That term is strictly positive. Every monomial of G with positive coefficient therefore gives a strictly positive integral. There is at least one type tuple with positive coefficient (take k disjoint occurrences, and degree zero in the remaining factors). This proves strict positivity of [y^k]D. The k=0 case is the positive factorial moment determinant, directly from the same alternant integral.

For the length-l generalization use L=m+ceil(lk/2) and R=4lk-1, since d_i<=lj_i and 4d_i+2e_i<=4lj_i. The identical argument gives the stated bound. This proof includes nonconsecutive index lists and arbitrary marked overlap patterns. It applies to the actual nonlinear coefficient of the determinant, not only a first-order tangent or a principal minor.

## 4. Alternative elementary translation proof

For the three-letter classes take R=10k. In a fixed type tuple any point x where prod_i g_i(x_i)<0 has a coordinate x_i<R; all roots of every nonconstant g_i are in (0,R). Translate all coordinates by 2R. For every root rho in (0,R) and every x>=0,

    x+2R-rho >= |x-rho|.

Consequently prod_i g_i(x_i+2R) >= abs(prod_i g_i(x_i)). The Vandermonde is translation-invariant; G does not decrease by positivity of its monomial coefficients. The factor prod_i x_i^n increases by at least 3^n at any such point with positive coordinates, while the exponential loses exactly exp(-2mR). If n log(3)>=20mk the gain dominates the loss. Translation is injective with Jacobian 1 and maps the negative region into a disjoint positive region. The remaining positive region contains an open box with all coordinates in (R,2R) distinct, so the integral is strictly positive even at equality. This gives another proof of a linear-in-n band, with weaker dependence on large m.

## 5. Scope, validation, and comparison

The bound depends only on the minimum entry index n, order m and coefficient degree k, not the maximum entry or gaps. In particular for fixed order m all sufficiently large n have a certified band of width proportional to n, whereas the previously established square-root-in-n sufficient band is sublinear. The prior order-2 n>=3k theorem remains stronger. The higher-degree middle bands and full coefficientwise conjectures are still open; the present theorem does not prove (I),(II) of the interval reduction for all degrees.

The accompanying exact checker verifies 4,199 signed-moment identities, 234 monic recurrences, and 2,652 finite tridiagonal moments, all passing with integer arithmetic. These are diagnostics for the identities; the proof above is analytic and no scan or inferred asymptotic sign is used. It is not independently reviewed or Lean-formalized. The general pattern extension requires no additional probabilistic assumption beyond uniform relative order in the compression. External novelty not established.
