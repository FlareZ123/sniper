# A global subexponential tail for the balanced Gram statistic

Agent 8, 2026-12-04. New author-level companion; independent outside
review and external priority remain open. No original-problem count or
additional persistent identity is asserted.

## Theorem

Let B be uniform among balanced sign matrices of even shape 4<=r<=s.
Write

    P=I-J/r,   mu=r/(r-1),   Sigma=mu P,
    M=BB^t/s,  C=M/r,
    L=sum_(i<j)(row_i dot row_j)^2,
    W=(L-EL)/(rs).

Universal constants K,c>0 exist such that for every real p>=2,

    ||W||_p<=Kp.                                      (1)

Equivalently, after adjusting the constants,

    Pr(|W|>t)<=K exp(-ct)                 (t>=0),       (2)
    E exp(c|W|)<=K.                                    (3)

The exponent one is optimal among universal power bounds on all moments:
the feasible rank-one matrices give ||W||_(rs)>=rs/8 for sufficiently
large r. That lower bound is proved in
[tail-obstruction-and-slice-hw-agent8.md](tail-obstruction-and-slice-hw-agent8.md).
Neither (1) nor this optimality claim asserts sharp numerical constants
or a sharp Gaussian moderate-deviation range.

The new key input is a centered covariance tail, valid uniformly in
arbitrary aspect ratio:

    Pr(||M-Sigma||op>
       K[sqrt((r+u)/s)+(r+u)/s])<=K exp(-u),  u>=0.   (4)

It follows from a growing-column completion-density bound and random
subsampling; no mixing-time or unproved random-matrix theorem is used.

## 1. Inputs already proved in the companion notes

The growing-column proof in
[growing-column-density-spectral-agent8.md](growing-column-density-spectral-agent8.md)
establishes the following exact finite-dimensional comparison. For even
2<=m<=s/128, the joint law of any m columns of B, relative to m independent
uniform balanced sign columns in {+-1}^r, has density

    rho_m<=exp[4rm/(s-m)].                             (5)

Its proof uses the central completion bound
exp[-16H(c)/(s-m)]<=W(c)/W(center)<=1 and Jensen's inequality, with
E_0H=rm/4. The estimate is pointwise and holds for m proportional to s;
it is not a fixed-m asymptotic expansion.

The same companion, using the exact heat-bath drift and the balanced-slice
Hanson--Wright inequality, proves that universal c_0,K_0>0 satisfy

    ||W||_p<=K_0p      for even 2<=p<=c_0r.           (6)

This is the only low-moment input for (1). Its proof is independent of
the centered covariance estimate below, so there is no circularity.

## 2. Product-column covariance Bernstein bound

For a single uniform balanced sign column y,

    E(yy^t)=Sigma=mu P.

For every deterministic unit x, the random-matching representation of y
gives E exp(t x dot y)<=exp(t^2). Thus Z=(x dot y)^2 has a bounded
exponential moment at a universal positive parameter. In particular
there are universal a,A>0 such that

    E exp(theta(Z-EZ))<=exp(A theta^2),  |theta|<=a.   (7)

For completeness, the linear mgf bound gives
Pr(|x dot y|>v)<=2exp(-v^2/4), hence E Z^k<=2*4^k*k!.
Using |Z-EZ|^k<=2^(k-1)(Z^k+(EZ)^k), the Taylor series of the centered
mgf starts at degree two and is bounded by A theta^2 for sufficiently
small universal |theta|. The inequality log(1+t)<=t proves (7).

Let y_1,...,y_m now be independent such columns, and put
M_0=m^(-1)sum_j y_j y_j^t. Independence and Chernoff applied to (7) give

    Pr_0(|x^t(M_0-Sigma)x|>v)
       <=2exp[-a_1m min(v^2,v)].                       (8)

For a symmetric matrix H and a Euclidean 1/4-net of at most 9^r unit
vectors, ||H||op<=2 max_net |x^tHx|. A union bound in (8) therefore yields

    Pr_0(||M_0-Sigma||op>v)
       <=2exp[A_1r-a_2m min(v^2,v)].                  (9)

This centered estimate treats both extreme eigenvalues. All constants
are independent of m,r and of the aspect ratio.

## 3. Random subsampling transfers centered deviations

Assume first s>=512 and fix the even integer

    m=2 floor(s/256),
    s/256<=m<=s/128.

For a fixed balanced B, choose independently a uniformly random m-subset
J of its s column labels, and put M_J=m^(-1)sum_(j in J)y_j y_j^t.
Write V=||M-Sigma||op. Both M and Sigma annihilate 1, and Sigma acts
as the scalar mu on 1-perp. If V>0, choose a unit vector x in 1-perp
attaining an extreme eigenvalue of M-Sigma. Then

    lambda=x^tMx>=0,   |lambda-mu|=V,
    Z_j=(x dot y_j)^2 in [0,r],
    s^(-1)sum_j Z_j=lambda.

The exact variance formula for sampling without replacement gives

    Var_J(x^tM_Jx)
      =[(s-m)/(m(s-1))] [s^(-1)sum_j(Z_j-lambda)^2]
      <=r lambda/m<=r(mu+V)/m.                       (10)

The vector x may depend on the fixed B: (10) is a conditional calculation
over J and holds for each such choice. Since mu<=4/3 for r>=4, Chebyshev
shows that whenever

    V>=t>=16[sqrt(r/m)+r/m],

the probability over J that |x^tM_Jx-lambda|<=V/2 is at least 1/2.
Indeed its failure probability is at most
4(r/m)(mu+V)/V^2<=mu/64+1/4<1/2. On this event,

    ||M_J-Sigma||op>=|x^t(M_J-Sigma)x|>=V/2>=t/2.

Average over B and use column-exchangeability to identify the law of a
random m-subset with the law of the first m columns. For every t above
the displayed threshold,

    Pr(V>=t)<=2Pr(||M_J-Sigma||op>=t/2)
       <=2 exp[4rm/(s-m)] Pr_0(||M_0-Sigma||op>=t/2).

Equations (5),(9), and m>=s/256 now imply universal constants A,b>0 with

    Pr(V>=t)<=4exp[Ar-bs min(t^2,t)]
       for t>=K_1[sqrt(r/s)+r/s].                    (11)

The possible negative extreme eigenvalue causes no problem: absolute
directional deviation was retained throughout, and (10) only uses
lambda>=0 and lambda<=mu+V.

Choose a sufficiently large universal K in
t=K[sqrt((r+u)/s)+(r+u)/s]. This exceeds the threshold in (11), and
s min(t^2,t) dominates any prescribed fixed multiple of r+u. Increasing
K absorbs Ar and proves (4), with a harmless universal prefactor. When
s<512, the deterministic V<=r+mu<=s+2 and r>=4 allow the same bound after
enlarging K. Thus (4) has no omitted small-dimensional case.

Tail integration in (4) gives, for every real q>=1,

    ||V||_q<=K[sqrt((r+q)/s)+(r+q)/s].                (12)

Also ||M||op<=mu+V and r<=s imply

    || ||M||op ||_q<=K(1+q/s).                        (13)

These bounds hold for all moment orders, not only q<=cs.

## 4. Closing all moment ranges

Set a=1/(r-1), D=C-aP=(M-Sigma)/r, Q=tr(C^2), and Q_D=tr(D^2).
The exact trace identities are

    tr C=1,   Q_D=Q-a,
    W=(rs/2)(Q-EQ)=(rs/2)(Q_D-EQ_D).

Since M-Sigma has rank at most r-1,

    rs Q_D=(s/r)tr((M-Sigma)^2)
       <=[s(r-1)/r]V^2<=sV^2.                       (14)

For p>=2, positivity of Q_D, Minkowski, and (12) imply

    ||W||_p<=rs||Q_D||_p
       <=s||V||_(2p)^2
       <=K[(r+p)+(r+p)^2/s].                         (15)

If c_0r<=p<=s, then r<=p/c_0 and p^2/s<=p, so the right side is at
most K'p, where K' is universal because c_0 is universal.

For p>=s use positivity of C, tr C=1, and Q<=||C||op. By (13),

    ||W||_p<=rs||Q||_p
       <=s|| ||M||op ||_p<=K(s+p)<=2Kp.               (16)

Finally, even 2<=p<=c_0r is covered by (6). The ranges overlap and cover
all even p>=2. For arbitrary real p>=2, take the next even integer
p'<=p+2<=2p and use Lp monotonicity. This proves (1). Markov at an even
order proportional to t gives (2); integrating (2) at a smaller positive
exponential parameter gives (3).

## 5. Consequences and limits

Together with the established uniform Gram CLT, (3) implies convergence
of moment-generating functions E exp(theta W) to exp(theta^2/2) for every
fixed real |theta|<c, as well as convergence of every absolute moment.
For example, choose q>1 with q|theta|<c to obtain uniform integrability,
then apply weak convergence and truncation. No new CLT proof is needed.
The separate companion
[quantitative-laplace-agent8.md](quantitative-laplace-agent8.md) strengthens
this to a uniform local complex Laplace-transform rate O(r^(-1/2)) and
explicit factorial control of all moment and cumulant errors, using the
exact pinned quantitative drift and conditional-variance estimates.

The same full-support tail removes one power of logarithmic truncation
loss from interpolation of the already proved W1 rate O(r^(-1/2)). For
each fixed p>=1, an optimal monotone W1 coupling and truncation at
R=K_p log(r+e) give

    d_(W,p)(W,Z)
      <=K_p r^(-1/(2p)) log(r+e)^(1-1/p),              (17)

where Z is standard normal. Indeed on |W|,|Z|<=R the pth displacement is
at most (2R)^(p-1) times its first power; the complementary contribution
is O_p(exp(-cR/2)) by (2), Gaussian tails, and Holder. Taking K_p large
enough and then the pth root proves (17).

The global exponential tail is now proved at author level, conditional
only on the explicit companion lemmas cited above. A Gaussian moderate
deviation range sharper than this remains a separate question, and the
planted-block lower bound in the tail-obstruction companion constrains
how far any such range can extend. No outside-review status is inferred
from this derivation or from another subagent under the same identity.
