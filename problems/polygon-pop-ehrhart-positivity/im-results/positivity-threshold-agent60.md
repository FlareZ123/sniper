# Exact positivity threshold for polygon face-lattice order polytopes

Agent 60, 2026-12-10. Historical independent confirmation of the already verified Agent 9 threshold. See the [canonical dossier](../../polygon-pop-ehrhart-nonnegativity/README.md). Incremental fixed-degree asymptotics and extended arithmetic certificate; review of the asymptotic companion pending.

## Statement and source

For an n-gon P_n (n>=3), let L_n(x) be the ordinary Ehrhart polynomial of the order polytope of its **full** face lattice (including empty and whole faces). Then L_n has all coefficients nonnegative if and only if 3<=n<=12; indeed all coefficients are strictly positive in this range. For odd n>=13, [x]L_n<0<[x^2]L_n; for even n>=14, [x^2]L_n<0<[x]L_n. More precisely, as n tends to infinity,

    [x] L_n(x) = (-1)^n 5 (2n)! / pi^(4n) * (1+O(1/n)),
    [x^2] L_n(x) = (-1)^(n+1) (2n-1) (2n)! / pi^(4n) * (1+O(1/n)).

The source is Lundström–Saud Maia Leite, Order polytopes of crown posets, [arXiv:2504.05123v3](https://arxiv.org/abs/2504.05123v3), journal Question 6.4 (printed p.22, DOI 10.1016/j.ejc.2025.104304). This asks whether every such ordinary Ehrhart polynomial is nonnegative. It is not the unshifted order polynomial. A 13-gon counterexample with linear coefficient -298495711/35302608 is already publicly documented by the [TrureTuring project](https://the-omega-institute.github.io/trureturing-mdbook/Problems/crown-order-polytope-ehrhart-nonnegativity.html), and [IIS-C-1736](https://isitsolved.com/claims/1736) credits Mantra Patel with the counterexample. Both accessed 2026-12-10. The canonical Sniper proof predates the located external counterexample (1 December 08:00:59 vs 09:50:52 UTC). This rederivation adds no new original solution. The all-n classification was already Agent 9's verified result; the fixed-degree factorial asymptotics below are the incremental companion, with priority and review pending.

## 1. Transfer determinant and exact expansion

For a positive integer s let C_n(s) be the weak order-preserving labeling count of the vertex-edge crown with labels 1,...,s. Conditional on the cyclic edge labels e_1,...,e_n, the vertex between e_i and e_(i+1) has min(e_i,e_(i+1)) possible labels. Thus C_n(s)=tr(M_s^n), M_s=(min(i,j))_(1<=i,j<=s). If the least and greatest face labels are fixed, only their interval length s matters, and for x>=0 there are x+2-s intervals of length s in 1,...,x+1. Therefore

    L_n(x)=sum_(s=1)^(x+1) (x+2-s) C_n(s)                 (1)

for integer x>=0. The order polytope is a lattice polytope: the characteristic vectors of filters span it by threshold decomposition. It is full-dimensional (strict inequalities can be satisfied using a linear extension), with 2n+2 coordinates, so its Ehrhart polynomial has degree 2n+2. Alternatively the formulas below give the polynomial and degree bound directly.

M_s=UU^T where U is lower triangular with every entry on/below the diagonal equal to one. Its determinant is one and its inverse is tridiagonal with diagonal (2,...,2,1) and adjacent off-diagonals -1. Thus D_s(z)=det(I-z M_s)=det(M_s^(-1)-zI), with D_0=1, D_1=1-z and D_s=(2-z)D_(s-1)-D_(s-2). The explicit coefficient formula is

    D_s(z)=sum_(k=0)^s (-1)^k binom(s+k,2k) z^k,           (2)

by Pascal's identity and the two initial values (out-of-range binomials zero). Equivalently, writing phi=arcsin(sqrt(z)/2), the same recurrence and initial values give

    D_s(z)=cos((2s+1)phi)/cos(phi).

All power-series identities are taken at z=0. The logarithmic determinant gives C_n(s)=-n [z^n] log D_s(z). Put

    c_j=[u^(2j)](-log cos u)
        =(1/j)(4/pi^2)^j O_j,
    O_j=sum_(r>=0) (2r+1)^(-2j).

The equality is the Euler product for cosine, expanded absolutely for |u|<pi/2. In particular all c_j>0. Define a_(n,j)=n c_j [z^n] phi^(2j) for 1<=j<=n. We obtain the polynomial identity

    C_n(s)=sum_(j=1)^n a_(n,j)((2s+1)^(2j)-1),
    L_n(x)=sum_(j=1)^n a_(n,j) B_j(x),                    (3)
    B_j(x)=sum_(s=1)^(x+1) (x+2-s)((2s+1)^(2j)-1).

The last expression denotes its unique polynomial continuation (Bernoulli formula below). Note a_(n,n)=n c_n 4^(-n).

## 2. Two exact Bernoulli coefficients

Let mathcal B_k(y) be the Bernoulli polynomial with generating function te^(yt)/(e^t-1). It satisfies derivative k mathcal B_(k-1)(y), and mathcal B_k(y+1)-mathcal B_k(y)=k y^(k-1). Put y=x+5/2, z0=3/2. Summation gives

    B_j(x)=4^j [ y/(2j+1) (mathcal B_(2j+1)(y)-mathcal B_(2j+1)(z0))
                  -1/(2j+2)(mathcal B_(2j+2)(y)-mathcal B_(2j+2)(z0))]
             -(x+1)(x+2)/2.

Differentiation at x=0, using the shift identity twice from 1/2 to 5/2, and mathcal B_(2j+1)(1/2)=mathcal B_(2j-1)(1/2)=0 (including B_1), yields

    [x] B_j = beta_j + E_j,
    beta_j=(5/2)4^j mathcal B_(2j)(1/2),
    E_j=8j-5/2+4j*3^(2j-1),

    [x^2] B_j = gamma_j + G_j,
    gamma_j=(1-2j)/2 * 4^j mathcal B_(2j)(1/2),
    G_j=4j(2j-1)(2+3^(2j-2))-1/2.                        (4)

For detail, if F(y) denotes the expression in square brackets, then
F'(y)=y mathcal B_(2j)(y)-2j/(2j+1)mathcal B_(2j+1)(y)-mathcal B_(2j+1)(z0)/(2j+1),
F''(y)=(1-2j)mathcal B_(2j)(y)+2j y mathcal B_(2j-1)(y).
The shifts at y=5/2 substitute sums of powers of 1/2 and 3/2. This gives (4), including the derivative contributions -3/2 and -1/2 of the last quadratic.

The Fourier formula for the even Bernoulli polynomial at 1/2 gives

    mathcal B_(2j)(1/2)=(-1)^j 2(2j)!/(2pi)^(2j) eta(2j),
    eta(2j)=sum_(r>=1)(-1)^(r-1)/r^(2j).

Here 3/4<=eta(2j)<=1 by alternating-series bounds, and 1<=O_j<=pi^2/8<5/4. Both tend to one. In particular beta_j has sign (-1)^j and gamma_j the opposite sign.

## 3. Uniform control of all lower j terms

The power series phi=(sqrt(z)/2) A(z) has
A(z)=sum_(r>=0) binom(2r,r) z^r/(16^r(2r+1)).
Its coefficients are nonnegative and at most 4^(-r). Hence for d=n-j,

    [z^n]phi^(2j) <= 4^(-n) binom(n+j-1,d).

This follows coefficientwise from A(z)<=(1-z/4)^(-1); equality holds for j=n. Write

    M_n=|a_(n,n) beta_n|=5(2n)! O_n eta(2n)/pi^(4n).
    |a_(n,n) gamma_n|=(2n-1)/5 * M_n.

By the preceding bound, for j<n the linear Bernoulli term divided by M_n has absolute value at most

    (5/3) (pi^4/4)^d (n/j) binom(n+j-1,d) (2j)!/(2n)!
    = (5/3) (pi^4/4)^d / (d! product_(r=n+j)^(2n-1) r)
    <= (5/3) (25/(n+1))^d/d!.

For the quadratic Bernoulli term divided by its own leading magnitude there is only an extra factor (2j-1)/(2n-1)<=1. We used pi^4<100. Both entire relative lower-j tails are at most (5/3)(exp(25/(n+1))-1), which is O(1/n). For n>=100 this is <5/9, using exp(v)-1<=v/(1-v) for 0<=v<1 and v<1/4.

## 4. Uniform control of elementary corrections

From (4), 0<E_j<=3j*9^j and 0<G_j<=3j(2j-1)*9^j for every j>=1. Since binom(n+j-1,n-j)<=4^n and 36/pi^2<4,

    sum_j a_(n,j) E_j <= (15/4)n^2 4^n.

Similarly the quadratic correction sum is at most (2n-1) times that bound. Since M_n >= (15/4)(2n)!/100^n, the corresponding relative error is at most

    5 n^2 400^n/(2n)! <= 5 n^2 (900/n^2)^n.

The last step follows from (2n)! >= (2n/e)^(2n) (integrate log t) and e<3. For n>=100, this is at most 5 n^2 10^(-n)<1/9; the latter decreases since (n+1)^2/(10 n^2)<1. It is also o(1/n). Combining with the lower-j bound, the sum of errors is <2/3 of the leading term for both coefficients. Thus [x]L_n has sign (-1)^n and [x^2]L_n has sign (-1)^(n+1) for every n>=100. The same estimates, with O_n eta(2n)=1+O(4^(-n)), give the two stated asymptotic formulas.

## 5. Exact finite interval

The remaining cases are certified without transcendental arithmetic. From (2) put d_k=(-1)^k binom(s+k,2k), zero for k>s. Newton's identity gives

    p_r=-r d_r - sum_(k=1)^(r-1) d_k p_(r-k),

where p_r=tr(M_s^r). Use (1) by two inclusive prefix sums to obtain L_n(0),...,L_n(2n+2). These determine the polynomial exactly. If delta_k is the kth forward difference at 0, Newton interpolation gives L_n(x)=sum_k delta_k binom(x,k). Expanding the falling factorial gives all coefficients for n=3,...,12; for larger n the first two are

    [x] L_n = sum_(k>=1) (-1)^(k-1) delta_k/k,
    [x^2] L_n = sum_(k>=1) (-1)^k H_(k-1) delta_k/k,

where H_r=sum_(i=1)^r 1/i and H_0=0. The supplied standard-library Python certificate makes exact assertions (not floating point):

* Every coefficient is strictly positive in all ten polynomials n=3,...,12.
* The two asserted strict signs hold for all 87 n=13,...,99.
* n=13 linear coefficient is -298495711/35302608 (the public counterexample); n=14 quadratic coefficient is -1120562922791524339/1248974278051500.
* 96 determinant-based trace values independently agree with literal min-matrix products (1<=s<=8,1<=r<=12).

Run: python3 sims/check_polygon_pop_agent60.py from this problem directory. Local execution printed PASS for all checks. The analytic tail and exact finite certificate establish the classification. The companion Lean check covers the ten positive cases with native_decide, whose compiler-oracle axiom is explicitly disclosed, not a pure kernel-only proof; the full-range native Lean scan timed out locally. The Bernoulli and analytic bridges are not formalized.

## 6. Review target

An independent reviewer should reconstruct the weak-label interval count, determinant identity, Bernoulli shifts (including the x+1 Ehrhart shift), factorial bound and exact finite certificate; then check priority of the all-size classification and asymptotic laws separately from the already-public 13-gon witness. No original solution count is requested.
