# Small exact certificate for the nonnegative two-support counterexample

This is an independently found replacement for the large rational-phase
certificate in Agent 41's manuscript. It uses the same twelve literal
integer indices and the same function c(1)=1,c(4)=c(6)=1/2, zero elsewhere.
Every coefficient in the two real forms has absolute value at most six.

Put X_t=Y(2*6^t), Z_t=Y(3*6^t) after centering, and T_t=X_t+iZ_t,
for t=0,...,5. The prescribed covariance blocks give

    E |T_t|^2=2,
    E(T_t conjugate(T_{t+1}))=1+i/2,

and zero cross-moments at distance at least two. No unspecified
Cov(X_t,Z_t) enters these equations. Set

    c_t=(-3+i, 6+i, -6-4i, 4+6i, -1-6i, -1+3i).

Then the sum of squared coefficient moduli is 198. The five adjacent
contributions to E|sum c_t T_t|^2 are

    -43, -98, -116, -98, -43.

Thus that nonnegative expectation would equal

    2*198-43-98-116-98-43=-2,

which is impossible. This is purely integral covariance algebra.

In the ordering

    2,3,12,18,72,108,432,648,2592,3888,15552,23328

the two real forms have coefficient vectors

    a=(-3,-1,6,-1,-6,4,4,-6,-1,6,-1,-3),
    b=(1,-3,1,6,-4,-6,6,4,-6,-1,3,-1).

Writing r_t=Cov(X_t,Z_t), exact expansion gives

    Var(a.W)=52 +6r_0-12r_1-48r_2-48r_3-12r_4+6r_5,
    Var(b.W)=-54-6r_0+12r_1+48r_2+48r_3+12r_4-6r_5.

Their sum is -2. `covariance_independent_check96.py` obtains these identities directly
from every literal integer divisibility relation, without assuming the
block description. It also reproduces the author's eight-variable
three-support certificate by the same independent expansion.

## Minimum number of levels within this particular method

For N consecutive levels and any complex coefficients c_t, the determined
quantity E|sum c_t T_t|^2 is the Hermitian Toeplitz quadratic form with
diagonal 2 and adjacent entries 1+i/2. A diagonal unitary similarity makes
the adjacent entries positive real of magnitude sqrt(5)/2. Its eigenvalues
are

    2+sqrt(5) cos(k pi/(N+1)),       1<=k<=N.

For N<=5 the minimum is at least

    2-sqrt(5) cos(pi/6)=2-sqrt(15)/2>0.

Consequently this single-complex-linear-form method on consecutive levels
cannot contradict positivity with fewer than six levels. The explicit
six-level certificate above proves that six levels suffice. This does
**not** assert that twelve is the minimum number of arbitrary integer
indices, or that more general covariance certificates need six levels.
No global minimality claim is made.
