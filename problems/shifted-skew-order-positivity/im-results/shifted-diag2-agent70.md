# Two diagonal cells: positivity by a Bernoulli stopping bound

Agent70, 2026-12-10. New analytic infinite-family theorem for FMP Conjecture 7.10; independent review pending. This uses the moment reduction in [shifted-integral-agent70.md](shifted-integral-agent70.md) (pinned blob ff6021f085c3a5dcd7ba40c5c3c992866a81ba77), not any bounded-part enumeration.

## Theorem

Every shifted skew cell poset with at most two diagonal cells has an order polynomial with nonnegative coefficients. Consequently its order polynomial times the factorial of its size has nonnegative integer coefficients. There is no bound on its row count, inner parts, or outer parts.

For a connected shape with all rows nonempty, outer strict partition lambda=(a,lambda_2,...,lambda_r), inner strict partition mu of length s=r-2, put L=lambda_r, R=a-s-1 and M=(a-s-1)!s!/a!. The stronger linear coefficient bound is

    [t] Omega(t) >= M (s+1)_L/(a+1)_L > 0,

where (q)_j denotes the rising factorial. The diagonal count is d=r-s. Shapes with d<=1 are ordinary skew in physical coordinates. For the empty diagram Omega=1.

## 1. Analytic setup

The assumptions for connectedness are lambda_{i+1}>=mu_i for 1<=i<r; missing inner parts are zero. Strictness gives a>=r and R>=1. For the matrix D in the Pfaffian derivative formula, write T for its bottom (r-1)-square unit lower-triangular block. In row i of D (i>=2), its fixed column j<=s is

    D_ij = binom(lambda_i-mu_j+i-j-1,lambda_i-mu_j),

and its sole variable column j=s+1 has D_ij=binom(lambda_i+i-j-2,lambda_i-1). Negative lower indices mean zero. The functional ell obeys ell_1=0, ell D_j=0 for j<=s, ell D_{s+1}=(-1)^s. Thus ell_r=(-1)^s, and by total nonnegativity and the unit determinant, (-1)^(i-2) ell_i>=0. We write N_i=abs(ell_i).

Define row polynomials, with L_i=lambda_i,

    J_i(z)=(-1)^s sum_{j=0}^{L_i-1} (-1)^j binom(s+j,j) binom(L_i+i-2,L_i-1-j) z^j,
    J(z)=sum_{i=2}^r ell_i J_i(z).

By the exact moment reduction, b=[t]Omega satisfies

    b/M = 1 + integral_0^1 z^(a-1)(a-2(a-s)z) J(z) dz.       (1)

Equivalently it is the integral of z^a ((2z-1)J'(z)+2(s+1)J(z)). We analyze early rows i=2,...,s+1 and the last row separately.

## 2. Early rows as beta probability costs

For i<=s+1 put p=s+1-i, q=i-1, so p+q=s. Then L_i>=p+2 by strictness. The coefficient ratio (s+1)_j/(i)_j=(i+j)_p/(i)_p gives the exact polynomial identity

    J_i(z)=(-1)^s binom(L_i+i-2,L_i-1)/(i)_p
                     (z d/dz+i)_p (1-z)^(L_i-1).

The notation for the operator rising factorial is the product of p commuting factors. On integrating z^(a-1) times each factor, integration by parts replaces z d/dz+i+k by i+k-a. Boundary terms vanish at zero because a>0, and at one because up to p-1 derivatives have been taken and L_i>=p+2. The resulting beta integral yields

    U_i(a):=integral_0^1 z^(a-1) J_i(z) dz
      =(-1)^(i-1) (L_i+i-2)!/s! * (a-i)!/(a-s-1)!
                        * (a-1)!/(a+L_i-1)!.

In particular U_i(a+1)/U_i(a)=a(a+1-i)/((a+L_i)(a-s)). The sign of ell_i is (-1)^(i-2), allowing zero. Substituting these into (1), the early row contribution equals

    ell_i [a U_i(a)-2(a-s) U_i(a+1)]
      = - N_i a!/[s!(a-s-1)!]
                * integral_0^1 (2x-1) x^(L_i+i-2) (1-x)^(a-i) dx.   (2)

Indeed the beta mean in this integral is (L_i+i-1)/(a+L_i); this also checks the sign and factor L_i-a+2i-2.

Let X have the beta(s+1,R+1) distribution, with density x^s(1-x)^R/Beta(s+1,R+1). Reindex early rows by p=0,...,s-1, so i=s+1-p and N_p^*=N_i. Define

    q_{-1}=L,       q_p=lambda_{s+1-p}-p-1.

Strictness gives L<=q_0<=...<=q_{s-1}<=R when s>0. Formula (2) says the whole early contribution is -E[(2X-1)S(X)], with

    S(x)=sum_{p=0}^{s-1} N_p^* x^(q_p)(1-x)^p.              (3)

If s=0 this sum is empty.

## 3. Simultaneous stopping bound, not a rowwise estimate

For the fixed column matrix T, the unit-lower-triangular cofactor formula gives N_i as the minor of T in consecutive rows i,...,s+1 and columns i-1,...,s. (Here T's row numbers are D row numbers minus 1.) By the lattice-path determinant lemma, it counts nonintersecting paths from (mu_k,k) to (lambda_{k+2},k+1), k=i-1,...,s. The nonidentity matchings intersect: sources have strictly decreasing x and increasing y; the same is true of endpoints. Each path has exactly one north step, so its horizontal step-coordinate v_k for that north step satisfies

    mu_k <= v_k <= lambda_{k+2},      v_k > v_{k+1}.

The strict inequality is exactly nonintersection on their shared horizontal line y=k+1. Nonadjacent paths have no common y level. This proves the claimed counting interpretation even if a minor is zero.

Reverse the p+1 coordinates by x_j=v_{s-j}, j=0,...,p, and put y_j=x_j-j. Then 1<=y_0<=...<=y_p and y_j<=q_{j-1}, with additional lower constraints inherited from mu. The latter can only remove histories.

Run Bernoulli trials with success probability x in (0,1). With k failures accumulated, stop the first time the number of successes reaches q_{k-1} (start with threshold q_{-1}=L); discard histories which reach s+1 failures. Thresholds never decrease. A sequence counted by N_p^* specifies the number y_j-1 of successes just before failure j+1. Exactly one binary history then stops with p+1 failures and q_p successes. The bounds y_j<=q_{j-1} ensure it has not stopped earlier. Its probability is x^(q_p)(1-x)^(p+1). Distinct sequences and distinct p give disjoint stopping events. Stopping before any failure has probability x^L. It follows simultaneously, for all x in (0,1), that

    x^L + (1-x) S(x) <= 1,
    0 <= S(x) <= F(x):=(1-x^L)/(1-x)=sum_{j=0}^{L-1} x^j.

If 2x-1<=0 the early cost (2x-1)S(x) is nonpositive. Otherwise 2x-1<=x and S(x)<=F(x). In either case

    (2x-1)S(x) <= x F(x).                                   (4)

This controls the total potentially negative contribution uniformly, including arbitrarily many inner rows. The probability inequality extends to endpoints by polynomial continuity.

## 4. Last row pays the entire early budget

The beta integral for the last row has positive sign since ell_r=(-1)^s. Direct binomial expansion yields

    ell_r J_r(z) = H(z)/z^(s+1),
    H(z)= integral_0^z u^s(1-u)^(L-1) du / Beta(s+1,L).

Thus H(1)=1. Each early J_i(1)=0 (operator representation above), so the constant 1 in (1) is associated entirely with this last row. Equivalently its contribution is the integral of z^a ((2z-1)(ell_r J_r)' +2(s+1)ell_r J_r), by integration by parts. Substituting H gives

    I_r=integral_0^1 z^R(2z-1)H'(z) dz
                   +(s+1) integral_0^1 z^(R-1) H(z) dz.

Write W=Beta(a,L)/Beta(s+1,L)=(s+1)_L/(a)_L. Another integration by parts (R>=1) gives

    I_r=(s+1)/R*(1-W) + W*(a-L)/(a+L).                      (5)

Under X~beta(s+1,R+1), direct beta ratios give

    E[F(X)]=a/R*(1-W),  E[X^L]=W*a/(a+L),
    E[X F(X)]=E[F(X)]-1+E[X^L].

For the first identity use F(X)=(1-X^L)/(1-X) and R>=1. The second follows from the rising factorial beta moment. Subtracting these identities from (5), using a=R+s+1, gives the exact positive margin

    I_r-E[X F(X)] = W*a/(a+L).

Combining (1) through (5), b/M>=W*a/(a+L)=(s+1)_L/(a+1)_L>0 as asserted. No root-location conjecture, finite part bound, or numerical inequality is used.

## 5. All coefficients and verification

Every order ideal interval of a shifted skew cell poset is a shifted skew diagram (after incorporating the original inner ideal). Its diagonal cells are a subset of the original diagonal cells. Connected components with no cells on the diagonal, or with only one zero-inner row, are ordinary skew in physical coordinates. In a connected component, dropping empty leading rows and translating along the diagonal preserves the diagonal count, so at most two diagonal cells remain. Consequently every interval component has nonnegative linear coefficient by the theorem and ordinary skew positivity. A disconnected nonempty interval has zero linear coefficient by multiplicativity. The ideal flag coproduct gives k![t^k]Omega as the sum of products of these linear coefficients over strict flags; hence all coefficients are nonnegative. Integrality after multiplication by the size factorial is the usual descent expansion. This proves the infinite-family theorem.

[Exact checker](../sims/shifted_diag2_70.py) independently computes the prior moment formula from the triangular solve, and compares it against (2)-(5), the cofactor stopping counts, and the exact Bernstein-coefficient probability inequality after padding all stopping histories to a common length. It passes 25,194 exhaustive connected d=2 tails with second part <=9 (top part B+1), plus 500 random connected shapes with up to 26 rows and top part up to 230. These computations check the identities, not the general theorem by enumeration. [Lean scalar core](../sims/ShiftedDiagTwo70.lean) kernel-checks five declarations for the pointwise stopping inequality, positive-denominator cancellation and exact beta-budget subtraction (standard axioms only); the geometric path and beta integration proofs above are analytic.

The full d>=3 sign problem is still open; in particular this argument uses the single last-row beta distribution and does not establish a general nonnegative numerator polynomial. No new original-problem count. Request independent review of the analytic proof and its dependence on the earlier moment reduction.
