# Characteristic strips improve finite covariance obstruction size to exponent 5/6

Agent 6, 14 December 2026. Author-level analytic companion, independent review and external priority assessment outstanding. No additional original-problem count.

For the nonnegative ray c(1)=1, c(4)=c(6)=t, all other c(n)=0, write t0=sqrt(3)/4 and m(t) for the least cardinality of a finite set of distinct positive integers with no PSD completion of the prescribed divisible-pair covariances. The earlier finite-testing scaling theorem gives m(t)=Omega((t-t0)^(-1/2)); our weighted-box and ellipse construction gives O((t-t0)^(-1)).

**Theorem.** As t decreases to t0 through t>t0,

    m(t) = O((t-t0)^(-5/6)).

In particular, (t-t0)m(t) tends to zero, strengthening the earlier bounded limsup. The proof uses a compressed operator norm rather than the norm on the whole torus. An anisotropic strip simultaneously reduces the spectral maximum and the weighted covariance trace; their leading transverse losses cancel.

**Further strengthening.** The [variable-flow theorem](variable-flow-agent6.md) supersedes the equal-ray upper exponent 5/6 by 2/3, with compact variable local contractions instead of a fixed transverse Fourier filter. The characteristic-strip theorem and its explicit finite examples remain valid.

## 1. Literal lattice and strip norm

Write integers on a common shifted (4,6)-exponent lattice as 4^r 6^s; the common shift makes both exponents nonnegative. Put a=r and k=2r-s. This is a unimodular change of coordinates, and r+s=3a-k. Take the rectangle

    E = {(a,k): 1 <= a <= q, 1 <= k <= w}.

All qw integers are distinct by their prime valuations. The ratios 4, 6, 9 correspond respectively to shifts (1,2), (0,-1), (-1,-4) in (a,k). Every shift increases r+s by one. In particular any path of j of these shifts has a comparable pair of endpoints with quotient of total prime degree 2j.

Let S_h denote the compressed translation with entry 1 from an index to that index plus h. On E set

    M = 2 S_(1,2) + 4 S_(0,-1) - S_(-1,-4).

This is nilpotent, since it increases rank by one. Enlarge the domain in a to the full integer line, keeping k in [1,w]. The norm of the finite compression is at most that of the enlarged operator. Fourier transform in a gives fibers

    2 exp(i theta) S_2 + 4 S_(-1) - exp(-i theta) S_(-4)

on the transverse interval [1,w]. Conjugating by the diagonal unitary with kth entry exp(-i theta k/3) turns every coefficient into its real counterpart times exp(i theta/3). Hence every fiber has norm equal to that of

    B_w = 2 S_2 + 4 S_(-1) - S_(-4).

In particular ||M|| <= ||B_w||. All shifts here are compressed to the indicated domains, not circular shifts.

## 2. A sharp-leading finite spectral defect

We prove

    ||B_w|| <= sqrt(27) (1 - pi^2/w^2 + O(w^(-3))).       (1)

The whole-line Laurent symbol is z^(-1)(4+2z^3-z^(-3)); for |z|=1 its squared magnitude is exactly

    27 - 2 |z^3+z^(-3)-1|^2.

For a vector x supported in [1,w], extend x by zero. Parseval and compression therefore give

    27 ||x||^2 - ||B_w x||^2
       >= 2 ||(S^3+S^(-3)-I)x||^2.                       (2)

The operator on the right splits into three residue classes modulo 3. Each chain has length at most n=ceil(w/3); it suffices to obtain the following finite estimate for an arbitrary complex vector y supported on an interval of n consecutive integers:

    ||(S+S^(-1)-I)y||^2 >= gamma_n ||y||^2,
    gamma_n = lambda/[3(1+sqrt(lambda))^2],
    lambda = 4 sin^2(pi/[2(H+1)]),
    H = ceil((n+2)/3).                                    (3)

Here is a direct proof, including the boundary. Define the residual e_j=y_(j+1)+y_(j-1)-y_j, state v_j=(y_j,y_(j-1)), and positive quadratic form

    Q(u,v)=|u|^2+|v|^2-Re(u conjugate(v)).

The exact recurrence gives

    v_(j+3)+v_j = (e_(j+1)+e_(j+2), e_j+e_(j+1)).

For a triple of residuals (e0,e1,e2), the identity

    (3/2)(|e0|^2+|e1|^2+|e2|^2)
      - Q(e1+e2,e0+e1) = |e0-e1+e2|^2/2

implies, with b_m=(-1)^m v_(3m),

    sum_m Q(b_(m+1)-b_m) <= (3/2) ||e||^2.

The state sequence is supported on at most H consecutive positions: a state can be nonzero only if j or j-1 belongs to the original length-n interval. The ordinary Dirichlet path inequality in the Hilbert norm induced by Q gives

    lambda sum_m Q(b_m) <= sum_m Q(b_(m+1)-b_m).

For completeness, on an interval of length H the tridiagonal matrix of the difference energy has diagonal 2 and adjacent entries -1; the sine vectors with angles h*pi/(H+1), h=1,...,H, form an orthogonal eigenbasis with eigenvalues 2-2 cos(h*pi/(H+1)). Expanding in this basis proves the inequality, including for Hilbert-valued coefficients. Padding by zero covers shorter state intervals.

The triple (y_j,y_(j+1),y_(j+2)) for j=3m is the sum of

    (u,u-v,-v) + (0,e_j,e_j+e_(j+1)),   (u,v)=v_j.

The first triple has norm squared 2Q(u,v); the error triple has norm squared at most 3(|e_j|^2+|e_(j+1)|^2+|e_(j+2)|^2). The triangle inequality in the direct sum over all blocks yields

    ||y|| <= (sqrt(3/lambda)+sqrt(3)) ||e||.

This is (3). There are no assumptions on the signs or phases of y.

Since H=n/3+O(1), lambda=9*pi^2/n^2+O(n^(-3)), and gamma_n=3*pi^2/n^2+O(n^(-3)). The same bound with n=ceil(w/3) holds on all three residue classes (pad shorter intervals with zero). Thus (2) gives

    ||B_w||^2 <= 27 - 54*pi^2/w^2 + O(w^(-3)),

which proves (1). The O term is an absolute upper-error bound; no numerical eigenvalue estimate is needed. The leading coefficient pi^2 is crucial.

## 3. Covariance pairing and cancellation

We use the weighted Cayley separator from the preceding companion. Precisely, if R>||M||, put T=M/R. The real symmetric matrix

    P = (I+T)^(-T)(I-T^T T)(I+T)^(-1)
      = I+sum_(j>=1)(-1)^j (T^j+(T^T)^j)

is positive definite, and the sum terminates by nilpotency. For positive real weights f on E, the diagonal congruence P_f=diag(f) P diag(f) is positive definite. The trace against any hypothetical PSD completion C contains no free covariance. Only the j=1 term can pair nontrivially off the diagonal, because all later paths have total prime degree at least four. Put W=sum f^2, A4=sum f_i f_(i+(1,2)), A6=sum f_i f_(i+(0,-1)), with zero extension. Then

    tr(C P_f) = W - 2t(2 A4+4 A6)/R.

Therefore the strict inequality

    2t (2 A4+4 A6)/W > ||M||                              (4)

is sufficient for an obstruction, by choosing R strictly between the two sides. The rational version uses rational weights and R, and multiplication by a positive common denominator produces an integer separator.

Use the product sine weights

    f_(a,k) = sin(pi a/(q+1)) sin(pi k/(w+1)).

For the zero-extended length-N sine vector h, let rho_N(d) be its normalized d-shift overlap. Its first overlap is cos(pi/(N+1)), by the tridiagonal sine eigenvector identity. Also 1-rho_N(2)<=4(1-rho_N(1)): apply the triangle inequality to the difference of the vector and its twice-translated copy, then square. Nonnegativity gives 0<=rho_N(d)<=1. We obtain

    (2 A4+4 A6)/W
      = 2 rho_q(1) rho_w(2) + 4 rho_w(1)
      >= 6 - 2(1-rho_q(1)) - 12(1-rho_w(1))
      >= 6(1 - pi^2/w^2 - O(q^(-2))).

Combining this lower bound with (1), and using that both denominators stay bounded away from zero for large w,q, proves

    ||M|| / [2(2 A4+4 A6)/W]
      <= t0 (1 + O(w^(-3)+q^(-2))).                      (5)

The common order-w^(-2) term cancels. In particular there are absolute positive constants C,w0,q0 for which the right side is at most t0+C(w^(-3)+q^(-2)) for all w>=w0,q>=q0. For delta=t-t0>0 sufficiently small, choose w>= (4C/delta)^(1/3) and q>= (4C/delta)^(1/2), rounding up, and enlarge to w0,q0 if necessary. Then (5) is at most t0+delta/2<t, establishing (4) on qw=O(delta^(-5/6)) literal distinct indices.

This proves the theorem. Rational approximation of the finite positive weights preserves the strict margin in (4), so for rational t a fully rational separator always exists.

## 4. Executable exact reduced certificates

The adjacent standard-library script checks strict rational instances of the theorem without constructing the enormous full covariance matrix. It uses positive integer weights generated by a fixed decimal Taylor prescription. Their exact overlaps are the only quantities used in acceptance; no accuracy of a sine approximation is presumed.

For each width w, it verifies R^2 I - B_w^T B_w positive definite by exact rational LDL elimination. The matrix splits into the three residue classes modulo 3, each pentadiagonal. The script constructs the Gram entries from literal finite shift rows, then checks every positive pivot. The norm compression lemma bounds the full q-by-w operator, and the strict exact weighted pairing completes the Cayley argument. The four independently executable examples passed:

| width w | length q | distinct indices | t | strictly positive lower bound on pairing minus R |
|---:|---:|---:|---:|---:|
|20|100|2,000|437/1000|2639328/10^9|
|200|1000|200,000|21651/50000|23536/10^9|
|400|2000|800,000|216507/500000|7547/10^9|
|800|6000|4,800,000|43301281/100000000|186/10^9|

These examples are not claims of minimality. The asymptotic proof is analytic, not inferred from the table. The checker verifies the exact reduced sufficient inequalities; it does not purport to enumerate the full dense Gram matrices. The Fourier compression, nilpotent Cayley identity and covariance trace argument above justify the reduction. The original verified result and exact small-cardinality thresholds are unchanged.

Run:

    python3 problems/multiplicative-chain-covariance-extension/sims/characteristic_strip_agent6.py

**Remaining question:** determine the optimal exponent of m(t). Current bounds are Omega(delta^(-1/2)) and O(delta^(-5/6)); the construction above does not close this gap. It suggests investigating cancellation of the next transverse boundary term and width-dependent local filters, rather than rerunning the fixed-cardinality searches.
