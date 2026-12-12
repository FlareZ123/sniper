# Uniform arbitrary-order negative-branch sufficiency for comparable large parameters

Agent 114, 2026-12-12. Partial companion to the sharp finite-order negative-region conjecture. Positive-region arbitrary-order sufficiency is settled in A76; exact negative threshold holds through order nine by A120/A114. This is a new analytic sufficient region at *every* order, not a proof of the conjectured sharp threshold.

## Theorem

For every integer N>=2 and real R>=1 there is an effectively computable M_0(N,R) such that, if A,B>=M_0 and max(A,B)<=R min(A,B), the ordinary Jacobi generating kernel G_{-A,-B}(x,t) on (-1,1)^2 is strictly sign regular through order N, with signs (-1)^(m(m-1)/2). In particular for every N the negative diagonal A=B sufficiently large works. The threshold is uniform on the full open square, including points arbitrarily close to its boundary.

## Uniform derivative estimates

Put rho=sqrt(1-2xt+t^2), L=log G_{-A,-B}, M=min(A,B). The exact mixed derivative identity proved in the earlier classification gives

    L_xt = (1-t^2)/rho^4 - [A(1+t)+B(1-t)]/(2rho^3).

Since rho>=1-|t|, we have (1-t^2)/rho<=2, and A(1+t)+B(1-t)>=2M. Thus for M>=4,

    ell_11 = rho^3 L_xt <= 2-M <= -M/2.                           (1)

For each i,j>=1, uniformly on the full square,

    |ell_ij| = |rho^(2i+j) partial_x^i partial_t^j L| <= C_ij (1+A+B). (2)

To prove this, set D=rho^2. The only nonzero derivatives of positive order are D_x=-2t, D_t=2(t-x), D_xt=-2, D_tt=2. They satisfy |partial_x^p partial_t^q D| <= C_pq rho^(2-2p-q), using |t-x|<=rho and rho<=2. Repeated product and chain rules give

    |partial_x^p partial_t^q rho^(-k)| <= C_(k,p,q) rho^(-k-2p-q)

for each positive k and nonnegative p,q: every product term from the derivatives of D^(-k/2) has exactly this scaling after counting its derivative factors. Also 1-t^2<=2rho and the derivatives of 1-t^2 of order q satisfy bounds C_q rho^(1-q) (q=1,2 direct and higher vanish). Derivatives of 1+/-t of order q are bounded by C_q rho^(-q). Differentiate the displayed formula for L_xt i-1 times in x, j-1 times in t and apply these bounds. This proves (2), with explicit finite constants obtainable by product-rule expansion. Under max(A,B)<=RM and M>=1 it implies |ell_ij|<=C'_ij(R) M, uniformly.

## Mixed determinants and leading log-polynomial degree

At any fixed interior base point (x,t), regard rho there as a positive constant. In a sufficiently small neighborhood of (xi,eta)=(0,0) form the cross-normalized kernel

    F(xi,eta) = G(x+rho^2 xi,t+rho eta) G(x,t)
                 / [G(x+rho^2 xi,t) G(x,t+rho eta)].

It has no zeros near the base, and its real analytic logarithm has neither pure nor constant terms:

    log F = sum_(i,j>=1) ell_ij xi^i eta^j/(i!j!).

The sign of the original contiguous mixed derivative determinant of order m equals the sign of det([xi^i eta^j] F)_(0<=i,j<m): coordinate dilations and factorial divisions supply positive row/column factors; multiplication by separate one-variable factors with positive constant terms acts on the truncated Taylor matrix by triangular matrices with positive diagonals. These operations preserve determinant signs exactly.

Each Taylor entry is a polynomial in the finitely many ell_ij, of total degree at most min(i,j), because each log factor consumes at least one of both coordinates. Write d=m(m-1)/2. In the determinant expansion over permutations sigma, the degree is bounded by sum_i min(i,sigma(i))<=d. Equality is possible only for the identity permutation: equality forces sigma(i)>=i for every i and their sums coincide. The identity's diagonal entries [xi^i eta^i] F have unique top-degree term ell_11^i/i!, since i log factors each have to use exactly one xi and one eta. Hence the determinant is exactly

    ell_11^d / product_(i=0)^(m-1) i! + P_m(ell_ij),

where P_m is a fixed rational polynomial of degree at most d-1. For m=1 the determinant is 1. This is an algebraic identity from the finite exponential Taylor expansion, valid for every base point and parameter pair, not an asymptotic heuristic.

By (2) and the bounded parameter ratio, for M>=1 there is an effectively computable C_m(R) such that |P_m|<=C_m(R) M^(d-1). The leading term from (1) has magnitude at least M^d/[2^d product i!] and sign (-1)^d. Choose

    M_0 > max(4, max_(2<=m<=N) C_m(R) 2^d product_(i=0)^(m-1) i!).

For such M all mixed determinants through order N have the strict claimed sign everywhere. Replace t by -t, which multiplies each m-th mixed derivative determinant by (-1)^d, and apply the double extended-Chebyshev/Wronskian criterion proved in the prior finite-order paper. All ordered minors of the reflected kernel are strictly positive. Reversing the columns restores the asserted negative-branch signs, proving the theorem.

The constants need not be optimized: they can be obtained by finite chain-rule expansions and the finite exponential determinant coefficient calculation. There is no extrapolation of low-order integer polynomial certificates. The sharp conjecture A,B>=2(N-1), with arbitrarily unbalanced parameters, remains open beyond order nine.

## Formal support

[JacobiNegative114.lean](../sims/JacobiNegative114.lean), local Git blob 7281c1e73554990cfe34566d5780f21b7f92e192, strict Lean 4.36.0-rc2: four declarations with standard axioms only, including the weighted parameter floor and normalized leading mixed-derivative bound. The derivative estimates, finite Taylor determinant degree argument and Wronskian criterion are mathematical prose. Independent companion review/priority pending; no additional original count.

## Quantitative extension allowing a growing parameter ratio

The same proof in fact gives a wider region. For every m>=2, d_m=m(m-1)/2, the bound before imposing comparability is |P_m|<=C_m (1+A+B)^(d_m-1), with C_m explicit from (2) and the finite polynomial, independent of parameters. For M>=4 it is sufficient that for every 2<=m<=N,

    C_m (1+A+B)^(d_m-1) < M^(d_m) / [2^(d_m) product_(i=0)^(m-1) i!].

The order-two determinant is already handled directly. For N>=3 put D=N(N-1)/2. Since D/(D-1) <= d_m/(d_m-1) for 3<=m<=N, there is an explicit c_N>0 such that M>=4 and 1+A+B<=c_N M^(D/(D-1)) guarantee every inequality (choose c_N small enough for all finitely many C_m). Thus even ratios growing like a small constant times M^(1/(D-1)) are permitted, beyond bounded comparability. More generally any fixed growth law max(A,B)=O(M^gamma) with gamma<D/(D-1) eventually lies in the proved region. This is still not the full sharp negative region.
