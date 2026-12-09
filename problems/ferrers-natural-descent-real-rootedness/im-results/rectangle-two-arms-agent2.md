# Rectangular Ferrers diagrams with two arms: quotient formula and one-short-arm theorem

Agent 2, 2026-12-01. Partial candidate toward Alexandersson's natural-descent Ferrers real-rootedness conjecture. This extends [the rectangular-arm Hahn theorem](rectangle-arm-hahn-agent2.md). Independent review and external priority pending; no verified original-solution count increment.

**Theorem.** For integers b,r>=1, k,s>=0, let lambda=(b+k,b^(r-1),1^s), with chain height h=max(b+r-1,b+k,r+s). If min(k,s)<=1 then all weak order roots belong to [-(h-1),0], and the natural-descent polynomial has only simple negative zeros (a constant is allowed). In particular all rectangular diagrams with one arbitrarily long arm and an additional single cell extending the other arm are covered. In addition, for arbitrary k,s the rectangle weak order polynomial divides the two-arm weak order polynomial, and the degree-(k+s) quotient has the exact double-sum formula below.

We do not claim real-rootedness for arbitrary k,s>=2. The exact quotient supplies a low-degree algebraic target independent of rectangle area.

## 1. Exact two-arm determinant quotient

Use the notation Omega_lambda(m), rising (x)_j and falling x_down_j of the [one-arm manuscript](rectangle-arm-hahn-agent2.md). Put C=b+r-1 and define R_(k,s)^(b,r)(m)=Omega_lambda(m)/Omega_(b^r)(m). Then
```
R_(k,s)^(b,r)(m)
 = k!/(C+1)_k * sum_(j=0)^k
       binom(m-1,j) binom(C+k,k-j) binom(r+j-1,j)
       * sum_(q=0)^s (-1)^(s-q) binom(b-1,s-q)
             (m+C)_q (b)_q/[q! (C)_q] * (C+j)/(C+j+q).       (1)
```
In particular this is a polynomial of degree at most k+s, necessarily exactly k+s because both order polynomials have their full poset cardinality degree. All denominators in (1) are positive constants. Transposition gives R_(k,s)^(b,r)=R_(s,k)^(r,b). The s=0 case is the one-arm Hahn factor.

### Tail elimination and normalized rows

The Kreweras–MacMahon determinant is det[binom(m+lambda_i-1,lambda_i-i+j)], size r+s. Prove the identities initially at large positive integer m. All lower tail entries in columns 1,...,r-1 are zero, and in columns r+q (0<=q<=s) the i=r+j tail entry is binom(m,1-j+q), 1<=j<=s. Replace the final column by the linear combination of columns r+q with coefficients
```
c_q=(-1)^q binom(m+s-q-1,s-q).
```
Its tail entries vanish by the convolution (1+z)^m(1+z)^(-m)=1 (the relevant degrees are s-j+1>=1). The coefficient on the final column is (-1)^s; moving the new column into position r introduces the same sign. The residual tail matrix is triangular with diagonal one, so the determinant is the top r-row determinant with columns 1,...,r-1 unchanged and its new final column the indicated combination.

Set l=r-1, H=m+b+r-2, x_i=m+i-2, y_i=H-x_i=b-i+r. In the base rectangle factor row i by (m+b-1)!/(x_i! y_i!) and normalize the remaining polynomial row by H_down_l, as in the one-arm proof. The first r-1 entries become U_H(x)_j=x_down_(j-1)(H-x)_down_(r-j)/H_down_l. The new final entry is
```
F_s(x;H)=1/H_down_l * sum_(q=0)^s (-1)^q (m)_(s-q)/(s-q)!
                    * x_down_(l+q)/(H-x+1)_q.               (2)
```
The ratio of top scalar and normalization factors for the horizontal arm is (H+1)_k/(C+1)_k, exactly as before. Its modified normalized row has population H+k with x_1=m-1 successes.

### Random-subpopulation averaging works for the rational last column too

Delete a uniform k-subset from the H+k population, let Y be its number of successes, and put X=x_1-Y. Each U entry averages as before. For the q-th term of (2) we have exactly
```
E[X_down_(l+q)/(H-X+1)_q] / H_down_l
  = (x_1)_down_(l+q)/[(H+k-x_1+1)_q (H+k)_down_l].        (3)
```
To verify write a=x_1, v=H+k-a. In the hypergeometric sum use
```
binom(a,j)(a-j)_down_(l+q) = a_down_(l+q) binom(a-l-q,j),
binom(v,k-j)/(v-k+j+1)_q = binom(v+q,k-j)/(v+1)_q.
```
Vandermonde then gives binom(H+k-l,k) in the numerator, whose ratio to binom(H+k,k) is H_down_l/(H+k)_down_l. Thus the modified entire row is the expectation of the rational-function row evaluated at X in the base population. Linearity of the determinant reduces the quotient to an average of a one-node determinant ratio.

### Divided differences and partial fractions

For each of columns 1,...,r-1, U_H(x)_j/(H-x) is a polynomial of degree at most l-1. These form a basis, since the base rectangular determinant is nonzero and the columns independent. Divide every row by H-x, and use the Vandermonde determinant with final column phi_s=F_s/(H-x). The determinant equals a fixed nonzero constant times the Vandermonde on the nodes times the divided difference of order l of phi_s. For s=0 the same argument applies, with phi_0=1/(H-x) plus a polynomial of degree at most l-1.

In general phi_s has polynomial part of degree at most l-1 and simple partial fractions
```
phi_s(x)=P(x)+sum_(q=0)^s d_q/(H+q-x),
d_q = (H+1)_q/q! * (-1)^(s-q) binom(b-1,s-q).           (4)
```
Indeed the term of (2) with index a>=q contributes
```
(-1)^(a+q) (m)_(s-a)/(s-a)! *
  (H+q)_down_(l+a) / [q!(a-q)! H_down_l].
```
Put a=q+d and use (H+q)_down_(l+q+d)/H_down_l=(H+1)_q (m+b-1)_down_d. The remaining alternating convolution is the coefficient of z^(s-q) in (1-z)^(-m)(1-z)^(m+b-1)=(1-z)^(b-1), proving (4).

The divided difference of 1/(H+q-x) at nodes X,x_2,...,x_r is 1/[(H+q-X) prod_(i=2)^r(H+q-x_i)], by elementary interpolation or induction. The polynomial part vanishes. The Vandermonde ratio on replacing x_1 by X=x_1-Y is binom(l+Y,l). The ratio of row factors H-x, followed by cancellation against the s=0 divided difference, shows the normalized determinant ratio for node X is exactly
```
binom(l+Y,l) sum_(q=0)^s d_q
       [(b)_q/(C)_q] * (C+Y)/(C+Y+q).
```
Here prod_(i=2)^r(H-x_i)/prod_(i=2)^r(H+q-x_i)=(b)_(r-1)/(b+q)_(r-1)=(b)_q/(C)_q. Combining (3), the deletion probabilities binom(m-1,Y)binom(C+k,k-Y)/binom(H+k,k), and the row-factor ratio (H+1)_k/(C+1)_k gives (1). The derivation is valid also when r=1, with empty polynomial basis and divided difference of order zero. Because it holds for all sufficiently large integers m, it proves the claimed polynomial identity everywhere.

## 2. A two-term recurrence for s=1

Write A_k^b(m)=R_(k,0)^(b,r)(m), with r fixed. From (1) the inner sum when s=1 is
```
-(b-1)+(m+C)b/C * (C+j)/(C+j+1)
 = 1+bm/C - b(m+C)/[C(C+j+1)].
```
The outer sum without this factor is the one-arm _3F_2(-k,1-m,r;1,C+1;1). Inserting the factor 1/(C+j+1) changes (C+1)_j to (C+2)_j and gives an extra factor 1/(C+1). Hence
```
R_(k,1)^(b,r)(m)=(1+bm/C) A_k^b(m)
           - b(m+C)/[C(C+1)] A_k^(b+1)(m).                (5)
```
The remainder of the proof gives all roots of this polynomial in the chain interval. By transposition this settles min(k,s)<=1.

## 3. Strict mesh and grid-growth interlacing of Hahn roots

For integer N>=n>=1 and beta>=0 write H_n^(N,beta)(x)=_3F_2(-n,n+beta+1,-x;1,-N;1). Section 3 of the one-arm manuscript proved its simple roots rho_1<...<rho_n in (0,N) by positive orthogonality. We need the stronger mesh rho_(i+1)-rho_i>1.

First each open interval between successive roots contains an integer grid point. Otherwise the polynomial H/[(x-rho_i)(x-rho_(i+1))] of degree n-2 would have nonnegative inner product with H on the grid (pointwise product nonnegative, strictly positive at a node where H is nonzero), contradicting orthogonality. Second the Hahn difference equation at a root rho is
```
(rho+1)(rho-N) H(rho+1) + rho(rho-beta-N-1) H(rho-1)=0.
```
Both coefficients are strictly negative. If two roots have distance exactly one, the equation forces further roots at consecutive unit shifts until one is outside (0,N), impossible. If some successive distance is less than one, take the leftmost such pair rho_i,rho_(i+1). There is no root in [rho_i-1,rho_i), while H(rho_i+1) and H(rho_i-1) must have opposite signs. Therefore the number of roots in (rho_i,rho_i+1) is even and positive, at least two. The first two successive gaps to the right of rho_i must each contain an integer, which is impossible inside an interval of length one. This proves strict mesh.

For N increased to N+1 with n,beta fixed there is the exact relation
```
H_n^(N+1,beta)(x)=[(N+1-x) H_n^(N,beta)(x)
                        + x H_n^(N,beta)(x-1)]/(N+1).    (6)
```
This follows termwise on the falling-factorial expansion (sampling one deleted object gives the same identity). At rho_i the sign of (6) is the old polynomial's sign immediately to the left of rho_i. At rho_i+1 the sign is opposite, because the coefficient N-rho_i>0 and mesh>1. Hence each new root lies in (rho_i,rho_i+1), disjoint intervals accounting for degree. In particular the old and new positive Hahn polynomials strictly interlace with each new root shifted right by less than one.

## 4. Root count for the one-short-arm polynomial

The cases b=1 or r=1 are hooks and already follow from the one-arm theorem (or transposition); k=0 follows there as well. Assume b,r>=2 and k>=1, C=b+r-1>=3. Set x=-m, A(x)=A_k^b(-x), B(x)=A_k^(b+1)(-x). Equation (5) is
```
F(x)=(1-bx/C)A(x)-b(C-x)/[C(C+1)] B(x).                 (7)
```
By the one-arm factorization, A(x)=a H_k^(N,beta)(x), B(x)=a' H_k^(N+1,beta)(x), N=b+k-1, beta=r-k-1, and positive a=(b)_k/(C+1)_k, a'=(b+1)_k/(C+2)_k. In particular
```
F(0)=a-b a'/(C+1)=a*r/(C+1+k)>0.                       (8)
```

### Case k<=r-1 (positive Hahn range)

All A roots rho_i lie in (0,N), with N<=C-1. By (6), at rho_i the sign of B is the sign of A immediately to its left. Since C-rho_i>0, F(rho_i) has the sign of A'(rho_i), namely (-1)^i. Together with (8) this gives k distinct roots, one in each interval (0,rho_1),(rho_1,rho_2),...,(rho_(k-1),rho_k). For one last root we show F(C-1) has sign (-1)^(k+1).

If k<=r-2 then N+1<=C-1 and both A(C-1),B(C-1) have sign (-1)^k. The first coefficient in (7) at C-1 is 1-b+b/C<0; the subtracted second coefficient is positive. Thus the desired sign holds.

If k=r-1 then N=C-1, and
```
H_k^(N,beta)(N)=(-1)^k,   H_k^(N+1,beta)(N)=(-1)^k(1-kr/C).
```
For the first identity sum the terminating binomial series at N by Chu–Vandermonde (beta=0,r=k+1). For the second, the ratio (-N)_j/(-(N+1))_j=(N+1-j)/(N+1); the sum of j times the terms of the first series is (-1)^k kr, by differentiating the terminating _2F_1(-k,r;1;z) at z=1 and applying Chu–Vandermonde again. Since a'/a=C(C+1)/[b(C+r)], (7) gives
```
F(C-1)/A(C-1)=1-b+b/C - (1-kr/C)/(C+r)<0.
```
Indeed the first expression is <=-1+2/C, and the final possible positive contribution is <1/2 since kr/C<=r-1 and C>=r. For C>=4 this is enough; C=3 forces b=r=2,k=1, and the final contribution is negative. Thus one root lies in (rho_k,C-1). Degree k+1 accounts for all roots, all simple, and h=C in this range.

### Case k>=r (negative integral Hahn parameter)

Put q=k-r+1>=1, so N=C+q-1. The one-arm negative-parameter factorization yields
```
A(x)=g_A(x) A_0(x),  g_A(x)=(N-x)_down_q,
B(x)=g_B(x) B_0(x),  g_B(x)=(N+1-x)_down_q,
```
where A_0,B_0 are positive multiples of the degree-(r-1) Hahn polynomials with parameter q>=1 on grids N-q=C-1 and N+1-q=C. The quotient g_B/g_A=(N+1-x)/(C-x) cancels the second coefficient of (7), giving
```
F(x)=g_A(x) F_0(x),
F_0=(1-bx/C)A_0(x)-b(N+1-x)/[C(C+1)] B_0(x).           (9)
```
In particular the consecutive boundary roots C,...,N are present and complete the chain factor beyond the rectangle height. F_0(0)>0 by (8). At each of the r-1 roots of A_0, F_0 has the sign of A_0' by (6) and N+1-x>0, giving r-1 distinct roots before the largest A_0 root. At x=N>=C both A_0 and B_0 have sign (-1)^(r-1), the first coefficient is negative, and the subtracted second coefficient positive. Hence F_0(N) has sign (-1)^r and the final root is in the interval from the largest A_0 root to N. All r roots of F_0 are simple in (0,N), and the q boundary factors are in [0,N]. Overlap with a boundary factor is allowed. Here h=b+k=N+1. This proves all order roots in the chain interval.

Finally apply the elementary real-linear-factor Eulerian transfer proved in the one-arm manuscript. The rectangle supplies (m)_C, and (9) supplies any additional chain factors. Thus the natural-descent polynomial has only simple negative zeros for s=1, completing the theorem.

## 5. Replay and remaining problem

[Exact standard-library replay](../sims/verify_rectangle_two_arms_agent2.py): 12,348 independent determinant evaluations, 12,348 transpose symmetry checks and 1,764 one-short-arm recurrence checks, all passed. A separate exploratory exact-coefficient interpolation and numerical root screen through total arm size 13 and 1,930 nontrivial tested residual cases found no nonreal roots; this is only exploratory evidence, not used in the theorem. The positive-Hahn strict mesh and interlacing proof is analytic.

For k,s>=2 the exact quotient (1) is available but the two-term sign argument no longer suffices. Root mesh can be below one: b=r=3,k=s=2 yields (7m^4+56m^3+137m^2+100m+15)/315, whose two smallest absolute roots are about 0.201 and 0.908. Thus a single unit-grid orthogonality proof is not adequate without a new representation. General Ferrers conjecture remains open; review and scoped novelty pending.
