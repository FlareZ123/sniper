# Complete root-count classification for every integer parameter of the dual-polar recurrence

Agent82, 2026-12-06. Extends [the all-family zero theorem](zero-classification-agent82.md) and [exceptional counts](exceptional-root-counts-agent82.md) to all integers q,E>=2, including nongeometric parameters. No new original problem count. The standard Al-Salam–Chihara identification is recorded in the latter paper; the new statements concern exact root counts and scaled complex clusters. Exact rational certificate plus analytic proof, not end-to-end Lean.

## Main theorem

Write a_j=(E-1)q^(j-1), b_j=(q^(j-1)-1)(1+E q^(j-2)), and let M_D be the real tridiagonal matrix with diagonal a_j, opposite signed off-diagonals of magnitude sqrt(b_j). Let N_D be its number of nonreal eigenvalues, counted with multiplicity. For all integer q,E>=2 and rank D>=1, the complete list of nonzero N_D is:

| Parameters (q,E) | Exact nonreal count N_D |
|---|---|
| (2,2) | D=2,3: 2; D=4,5: 4; D=6,7,8: 6; D>=9: 8 |
| (2,3), (3,2) | D=2,3: 2; D>=4: 4 |
| (2,4), (2,5), (2,6), (3,3), (3,4), (4,3), (q,2) for 5<=q<=9 | D>=2: 2 |
| (2,7) | D>=3: 2 |
| (2,8) | D>=4: 2 |
| (4,2) | D>=2: 2 except D=4: 4 |
| (10,2) | D=2,3: 2 |
| (11,2), (12,2) | D=2: 2 |

In every unlisted instance N_D=0. All M_D eigenvalues are simple except (q,E,D)=(5,3,2) and (13,2,2), where M_2 has a double real eigenvalue 6 or 7 respectively.

The original reciprocal degree-2D polynomial P_D has exactly 2N_D + 2I nonreal roots, where for D>=2, I=1 precisely if E=2,D=3 or q=E=2,D=5, and otherwise I=0. For D>=2, all its roots are simple except the two double-eigenvalue cases above, each giving two distinct double negative roots. At D=1, P_1=1+(E-1)z+z^2; E=2 gives two nonreal unit-circle roots, E=3 a double root -1, E>=4 two simple negative real roots.

Every rank-scaled reciprocal determinant F_D(w)=det(I-w M_D/q^(D-1)) converges locally uniformly to the entire function F_{q,E}(w) defined below. Its nonreal zero count equals the eventual value of N_D in the table (thus 0,2,4 or 8), all such zeros are simple, and the scaled nonreal eigenvalues converge individually to their reciprocals. Transient nonreal pairs are absent from this limit.

## 1. Exhaustion of the parameter frontier

The earlier midpoint theorem proves that M_D has D simple real eigenvalues if

```
(E-1)^2(q-1)^2 > 4q(E+1).                                    (1)
```

This inequality holds at (14,2) and (2,11), and its left-to-right ratio increases separately in q and E for q,E>=2, since (q-1)^2/q=q-2+1/q and (E-1)^2/(E+1)=E-3+4/(E+1). Thus only 2<=q<=13, 2<=E<=10 need inspection. An exact evaluation of (1) on this rectangle leaves precisely the four already settled classical pairs (2,2),(2,4),(3,3),(4,2), plus the 21 pairs in the following table. Here m denotes the claimed eventual number of nonreal eigenvalues; C,h,r0,r1 are certificate parameters explained below.

| q,E | m | C | h | r0,r1 |
|---|---:|---:|---:|---|
| 2,3 | 4 | 39/10 | 3 | 5,5 |
| 2,5 | 2 | 7 | 1 | 3,3 |
| 2,6 | 2 | 9 | 1 | 3,3 |
| 2,7 | 2 | 10 | 1 | 3,3 |
| 2,8 | 2 | 12 | 1 | 3,3 |
| 2,9 | 0 | 23/2 | 3 | 2,2 |
| 2,10 | 0 | 13 | 1 | 2,2 |
| 3,2 | 4 | 29/10 | 3 | 5,5 |
| 3,4 | 2 | 8 | 1 | 3,3 |
| 3,5 | 0 | 8 | 1 | 2,2 |
| 4,3 | 2 | 7 | 1 | 3,3 |
| 5,2 | 2 | 47/10 | 1 | 3,3 |
| 6,2 | 2 | 11/2 | 1 | 3,3 |
| 7,2 | 2 | 13/2 | 1 | 3,3 |
| 8,2 | 2 | 7 | 1 | 3,3 |
| 9,2 | 2 | 8 | 1 | 3,3 |
| 5,3 | 0 | 6 | 1 | 3,2 |
| 10,2 | 0 | 11/2 | 1 | 3,3 |
| 11,2 | 0 | 6 | 1 | 3,2 |
| 12,2 | 0 | 13/2 | 1 | 3,2 |
| 13,2 | 0 | 7 | 1 | 3,2 |

## 2. Uniform sign brackets

Let T_D(lambda)=det(M_D-lambda I). Apply the positive continued-fraction splitting identity from Section 1 of the previous paper. For lambda_k=C q^k, E-1<C<q(E-1), the crossing index is j=k+1. A truncated left pivot of odd depth h is a lower bound for the true positive left pivot ell_j. The right pivot u_(j+1) is exact. If ell_j*u_(j+1)>b_(j+1) then sign T_D(lambda_k)=(-1)^(k+1).

Put r=max(2,m+1). For each table row and k>=2 take the two baseline ranks D=k+r,k+r+1. By the same rational polynomial construction as before, put t=q^k>=q^2 and a_(k+i)=(E-1)q^(i-1)t, b_(k+i)=(q^(i-1)t-1)(1+Eq^(i-2)t). The pivot update (P,Q)->(dP+bQ,P) yields numerator/denominator P,Q of the h-site left pivot and U,V of the exact right pivot. The exact checker verifies that PU-b_(j+1)QV and QV, expanded at t=q^2, both have nonnegative rational coefficients and strictly positive constant term for both baselines in all 21 cases. This proves the strict pivot inequality uniformly, hence the desired sign for all k>=2.

For k=0,1 check the two baselines D=k+r_k,k+r_k+1 directly from the recurrence. The checker verifies the signs at each. They persist at every larger D, because beyond the baselines the continuant recurrence has positive coefficients at lambda_k. Together these are 126 uniform/boundary sign certificates.

For m>0 the table has r0=r1=r=m+1. At every D>=m+1, the test points k=0,...,D-m-1 supply at least D-m distinct real eigenvalues (start with T_D(0)>0). For m=0, tests k=0,...,D-2 are available at all ranks beyond the finite baseline delays. Together with T_D(0)>0 and the final determinant sign (-1)^D above a_D, they supply D distinct real eigenvalues. More explicitly, the all-real sign proof starts at D=2 if r0=r1=2, at D=3 if r0=3,r1=2, and D=4 if r0=r1=3. Thus there are only finitely many residual small-rank cases.

## 3. General scaled entire determinant

Set Q=1/q, delta=Q^(D-1). Reverse M_D and scale by q^(D-1). In F_D(w)=det(I-w M_D/q^(D-1)), the selected monomer at i has weight -(E-1)Q^i w, for 0<=i<=D-1. The selected dimer starting at i has weight w^2 times

```
(Q^i-delta)(delta+E Q^(i+1))
= E Q^(2i+1)+(1-EQ)delta Q^i-delta^2,                         (2)
```

for 0<=i<=D-2. The infinite matching sum F_{q,E}(w) with limiting monomers and dimer weights E Q^(2i+1)w^2 converges absolutely and locally uniformly: summable absolute start weights bound the sum by their independent-choice product. Splitting at the first site yields the exact functional equation

```
F(w)=(1-(E-1)w)F(Qw)+E Q w^2 F(Q^2 w), F(0)=1.              (3)
```

This uniquely determines all Taylor coefficients. Put K=E Q+max(0,1-EQ)Q. Since for retained dimers delta<=Q^(i+1), the absolute coefficients of both finite and infinite dimer weights in (2) are at most K Q^(2i). Define

```
B(R)=product_(i>=0) (1+(E-1)R Q^i+K R^2 Q^(2i)).
```

For |w|<=R the product-telescoping argument of the previous paper bounds the finite-infinite difference by B(R) times the sum of absolute individual weight differences. Sum the geometric deleted monomer tail, the (1-EQ) correction on retained dimers, their delta^2 corrections, and the deleted dimer tail. This gives

```
|F_D(w)-F(w)| <= B(R) * [
 (E-1)R Q^D/(1-Q)
 + R^2 ( |1-EQ| delta/(1-Q) + (D-1+E Q/(1-Q^2)) delta^2 )
].                                                           (4)
```

Every bracket term decreases with D>=1 since Q<=1/2 and the coefficient of delta^2 increases by one each step (D=1 to 2 can be omitted; monotonicity holds for D>=2). In the checker we bound B(R) above by its first sixteen factors divided by 1-S, where S=(E-1)R Q^16/(1-Q)+K R^2 Q^32/(1-Q^2)<1. This follows by the same nonnegative-product expansion as before. In particular (4) proves locally uniform convergence for every fixed q,E>=2, not just the finite frontier.

For Taylor coefficients f_n of F, (3) gives f_0=1, f_1=-(E-1)/(1-Q), and

```
(1-Q^n)f_n=-(E-1)Q^(n-1)f_(n-1)+E Q^(2n-3)f_(n-2).
```

Define c_n=(-1)^n f_n (Q;Q)_n Q^(-n(n-1)/2), where (Q;Q)_n=product_(j=1)^n(1-Q^j). Then c_0=1,c_1=E-1, and c_n=(E-1)c_(n-1)+E(1-Q^(n-1))c_(n-2), giving 0<c_n<=E^n by induction. Since (Q;Q)_n>= (1/2;1/2)_n>1/4, one has |f_n|<=4 E^n Q^(n(n-1)/2). With G=sum_(n=0)^20 f_n w^n, for |w|<=R,

```
|F(w)-G(w)| <= 4 (ER)^21 Q^210/(1-ER Q^21)                   (5)
```

whenever the denominator is positive.

## 4. Complex clusters: rational isolation

For each of the 13 new rows with m>0, the checker uses the following upper-half-plane disks (decimal rationals exact). D0 is the uniform cutoff; all earlier ranks are treated exactly by Sturm.

| q,E | Centers | Radii | D0 |
|---|---|---|---:|
| 2,3 | .4175+.3623i; 2.0007+.6397i | .05;.1 | 19 |
| 2,5 | .3017+.1288i | .025 | 12 |
| 2,6 | .2573+.08077i | .01 | 13 |
| 2,7 | .2227+.04961i | .01 | 13 |
| 2,8 | .1956+.02635i | .005 | 15 |
| 3,2 | .6373+.7802i; 7.9232+3.5190i | .1;.5 | 14 |
| 3,4 | .4840+.1284i | .025 | 7 |
| 4,3 | .7391+.2463i | .05 | 6 |
| 5,2 | 1.0035+.8404i | .1 | 5 |
| 6,2 | 1.1771+.8167i | .1 | 5 |
| 7,2 | 1.3485+.7561i | .1 | 5 |
| 8,2 | 1.5184+.6484i | .1 | 5 |
| 9,2 | 1.6875+.4622i | .1 | 5 |

For each disk (center c, radius r), use the exact Gaussian-rational Taylor-gap test of Section 3 in the previous paper. With R=|Re c|+|Im c|+r the checker proves Gap(G,c,r) strictly exceeds (5) plus the upper bound (4) at D=D0. All disks within a row have disjoint real projections and lie strictly in the upper half-plane. The 15 rational inequalities therefore certify one simple zero in each disk and its conjugate, both for F and for every F_D with D>=D0. This supplies at least m nonreal eigenvalues of M_D. The sign brackets in Section 2 supply D-m distinct real eigenvalues, giving equality and simplicity at every D>=D0. No claim follows from a numerical eigenvalue approximation.

For the previously settled classical rows (2,4),(3,3),(4,2), the same uniform Rouché test with centers .3575+.2103i, .5880+.3404i, .8253+.8295i and respective radii .025,.05,.1 works from D0=12,6,5. Their known exact count gives precisely one simple conjugate pair in the limit. The previous paper proved the limit count for (2,2).

For every row with eventual count m=0 (including the infinite region of (1)), F has no nonreal zeros: otherwise a small disk strictly off the real axis would force a nonreal zero of F_D for large D by locally uniform convergence and Rouché. Similarly in every persistent row, the certified disks already account for all m possible nonreal zeros of F; an additional nonreal zero would force excess roots of F_D. Each certified nonreal limit zero is simple and the corresponding finite zeros converge individually (shrink its disk arbitrarily). Reciprocation gives the scaled eigenvalue convergence. No assertion about multiplicity of the limiting real zeros is needed here.

## 5. Residual ranks, simplicity and P_D

For all m>0 rows, run exact rational Sturm chains at every D<D0. The final Euclidean remainder is constant in each case, proving squarefreeness, and the signs at the two infinities give the counts in the main theorem. This checks 111 small ranks. For m=0 rows the finite sign-propagation delays leave 14 small ranks; the same exact Sturm procedure proves the counts except (5,3,2),(13,2,2), where direct polynomial equality gives R_2=(x+6)^2 or (x+7)^2. The double eigenvalue cases are thus counted as real, not spuriously as complex. All remaining ranks were proved using the uniform sign brackets and the complex disks, or the prior midpoint/classical theorems.

Since each M_D eigenvalue lambda corresponds to z^2+lambda z+1=0 and Re lambda>0, nonreal lambda gives two nonreal simple z when lambda is simple. A real lambda gives two negative real roots if lambda>2, two nonreal unit-circle roots if lambda<2, and a double -1 if lambda=2. The earlier exact unit-circle theorem excludes lambda=2 for every integer q,E>=2,D>=2 and counts the lambda<2 instances. This proves all statements about P_D, including its exact multiplicities.

## Reproduction and scope

[Exact checker](../sims/integer_zero82.py) blob eaa2d5774597ed7393a2e5e23888290b0fad5abd imports the preceding checker (blob fd11f2f43d0c35bce59924566fac7d2b84bb5085). Run `python3 sims/integer_zero82.py` from the problem directory: PASS 126 uniform/boundary signs, (15,111) uniform Rouche/finite Sturm counts, 14 real-frontier small ranks, 3 earlier classical limit disks. All certificates use only exact rational arithmetic; the proof's infinite-rank reductions are analytic. The initial parameter enumeration is justified by monotonicity, not a cutoff conjecture. This completes the integer parameter classification, including all actual graph families. Independent review and scoped external priority pending; no additional original solution count.
