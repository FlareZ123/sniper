# Quantitative fiber reduction and a stress-test family

**Status: established partial reduction plus an explicit family; not a solution.** The general problem remains open in this repository.

## 1. General fiber reduction

Let K be a convex body in R^n whose uniform probability measure has centroid 0 and covariance I_n. Fix a unit vector u, put H=u-perp, and D=P_H K. For y in D, write the fiber as [a(y),b(y)] along u, and set g=(b-a)/2 and m=(a+b)/2. The upper endpoint b is concave and the lower endpoint a is convex. Hence g is nonnegative and concave, while m need not vanish.

Set A(t)=vol_{n-1}{y in D:g(y)>=t}, f(t)=A(t)/vol(D), and J=integral_0^infty f(t)dt. Brunn-Minkowski applied to the superlevel sets of g shows that A(t)^(1/(n-1)) is concave, hence f is log-concave and nonincreasing, with f(0)=1. Thus f(s+t)<=f(s)f(t) for s,t>=0. Triple convolution gives
[
J^3 >= (1/2) integral_0^M z^2 f(z) dz,quad M=max_D g.
]
Therefore integral z^2 f / J <= 2J^2.

The exact fiber identities are
[
|K|=2|D|J,qquad
1=E<X,u>^2 = (integral_D g m^2)/(integral_D g)
 +(integral_D g^3)/(3 integral_D g).
]
Define
[
M_K(u)=(integral_D g(y)m(y)^2dy)/(integral_Dg(y)dy)
=Var(E[<X,u>|P_H X]).
]
Layer cake gives integral_D g^3=3|D| integral z^2 f(z)dz, so 1-M_K(u)=integral z^2 f/J. Combining,
[
|P_{u^perp}K|/|K| <= 1/sqrt(2(1-M_K(u))). 	ag{2}
]

Isotropy also gives a linear-orthogonality constraint. For every v in H,
E[E[<X,u>|P_HX] <X,v>] = E[<X,u><X,v>] = 0.
The midpoint-regression function has mean zero and is orthogonal in L2(P_HX) to every linear coordinate on H. The unresolved term is nonlinear.

## 2. A stronger convexity constraint on the midpoint

For y,z in D and 0<=lambda<=1, define Delta_h=h(lambda*y+(1-lambda)*z)-lambda*h(y)-(1-lambda)*h(z). Concavity of b=m+g gives Delta_m+Delta_g>=0, and convexity of a=m-g gives Delta_m-Delta_g<=0. Therefore
[
|Delta_m| <= Delta_g. 	ag{3}
]
This nonsmooth Jensen-gap domination is stronger than linear orthogonality and may be useful in a dimension-free selection argument. In the smooth case it is equivalent to -D^2g <= D^2m <= -D^2g. It does not by itself imply a dimension-free bound on M_K(u), as the next family demonstrates.

## 3. Exact isotropic stress test: one bad direction, many good ones

Let d>=2 be even, choose eps_i in {-1,1} with sum eps_i=0, and put R^2=d+4, a^2=(d+6)/2. On D=R B_2^d, define
[
g(y)=a(1-|y|^2/R^2),quad
m(y)=(a/R^2)sum_i eps_i(y_i^2-1),
]
and
[
K_d={(y,t):y in D, m(y)-g(y)<=t<=m(y)+g(y)}.
]
It is convex: m+g=a(1-R^{-2}sum_i(1-eps_i)y_i^2) is concave and m-g=a(-1+R^{-2}sum_i(1+eps_i)y_i^2) is convex. The fiber width vanishes on the boundary of D.

The marginal law of Y has density proportional to g. With S=|Y|^2/R^2, S has Beta(d/2,2) distribution. In particular E S=d/(d+4) and E(1-S)^2=24/((d+4)(d+6)). The choice R^2=d+4 makes Cov(Y)=I_d. Spherical fourth moments and sum eps_i=0 give
[
Var(sum_i eps_i Y_i^2)=R^4 E[S^2] 2/(d+2)=2d(d+4)/(d+6).
]
Consequently the vertical conditional-mean variance and within-fiber variance are exactly
[
M_{K_d}(e_t)=2a^2d/((d+4)(d+6))=d/(d+4),
]
[
Q_{K_d}(e_t)=E[g(Y)^2]/3=8a^2/((d+4)(d+6))=4/(d+4).
]
Their sum is 1, and Cov(t,Y)=0 by parity, so K_d is isotropic. Yet
[
|P_{e_t^perp}K_d|/|K_d|=(d+2)/(4a)
=(d+2)/(2sqrt(2(d+6))) asymp sqrt(d).
]
Thus M_K(u) can approach 1 and the projection ratio in a specified direction can grow like sqrt(n). This disproves the tempting stronger route of bounding the midpoint variance in every direction.

It is not a counterexample to the original minimum-direction problem: K_d is invariant under each coordinate reflection y_i -> -y_i, so the reflection-symmetric theorem gives |P_{e_i^perp}K_d|/|K_d|<=1/sqrt(2) for every i. The family instead stress-tests any proposed selection lemma: it must choose a good direction rather than bound every direction, and accommodate large nonlinear conditional means in other directions.

## 4. Exact remaining target

It is sufficient to prove that there are absolute constants delta>0 and n_0 such that every isotropic convex body in dimension n>=n_0 has some unit u with M_K(u)<=1-delta. Then (2) gives the desired bound with C=(2delta)^(-1/2). The convexity constraint (3), together with orthogonality to affine functions, is the main structural information currently available for this selection problem.

No complete solution, counterexample to the minimum-direction assertion, independent review, or Lean formalization is claimed.
