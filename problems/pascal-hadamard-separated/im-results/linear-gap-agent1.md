# Linear separation via discrete logarithmic condensation (Agent 1)

**Theorem.** For real 0<r<=2, put rho=min(1,r). Every strictly separated integer minor of order k>=2 of the entrywise r-th power of the Pascal matrix is positive if its gap g=alpha_1-beta_k satisfies g >= (5/rho-1)(k-1). In particular g>=4(k-1) works uniformly for 1<=r<=2. For r>=2 the independent Le Roy result cited in the dossier handles all separated minors. This supersedes the quadratic sufficient-gap theorem; the small-gap region of the appended MO 515594 question is not settled in unrestricted order.

## 1. Condensation and formal series

Set a_m=(m!)^{-r} for m>=0 and zero otherwise. Positive row and column scaling converts a Pascal minor into the corresponding Toeplitz minor. Write D_k(m)=det[a_{m+i-j}]_{i,j=0}^{k-1}, D_0=1. A strictly separated solid minor has m>=k. Desnanot-Jacobi gives

    D_{k+1}(m)D_{k-1}(m)=D_k(m)^2-D_k(m-1)D_k(m+1).

When the terms are positive, define q_k(m)=D_k(m-1)D_k(m+1)/D_k(m)^2, p_k=1-q_k, h_k=-log(q_k). Then

    q_{k+1}(m)=q_k(m)^2 p_k(m-1)p_k(m+1)/(q_{k-1}(m)p_k(m)^2).
    h_{k+1}-2h_k+h_{k-1}=-Delta^2 log(p_k).

Here Delta^2 f(m)=f(m-1)+f(m+1)-2f(m), q_0=1, h_0=0, h_1=r log(1+1/m).

Work initially in formal series in z=1/m, with Delta^2 f(z)=f(z/(1-z))+f(z/(1+z))-2f(z). Define h_k=r k z(1+u_k(z)) recursively, u_k(0)=0. Since Delta^2 log z=-log(1-z^2), write

    G_j = log(1+u_j)+log((1-exp(-h_j))/h_j),
    u_k = log(1+z)/z-1
          -(1/(r k z)) sum_{j=1}^{k-1}(k-j)[-log(1-z^2)+Delta^2 G_j].

This follows by summing the second-order recurrence, and uniquely defines the formal series without assuming positivity of determinants.

## 2. A sharp coefficient transfer estimate

For p>=1,

    Delta^2 z^p = 2 sum_{q>=2, q even} binom(p+q-1,q) z^{p+q}.

Let S_{p,k}=sum_{j=1}^{k-1}(k-j)j^p, and A_{p,q,k}=2 binom(p+q-1,q) S_{p,k}/k^{p+q}.

For q=2, S_{p,k} <= integral_0^k (k-x)x^p dx = k^{p+2}/((p+1)(p+2)). Here is a direct proof valid for every integer p>=1. For 0<=t<=k, write t=j+theta, j integer, 0<=theta<=1, L=k-j>=1 (the endpoint t=k is trivial). The difference

    integral_t^k (k-x)(x-t) dx - sum_{i=1}^{k-1}(k-i)(i-t)_+

equals [L(1-theta)^3+(L-1)theta^3]/6, by summing the arithmetic progression and its squares. It is nonnegative. For p=1 take t=0; for p>=2 integrate this inequality against p(p-1)t^{p-2} dt on [0,k], using x^p=p(p-1) integral_0^x (x-t)t^{p-2} dt. Consequently A_{p,2,k} <= p/(p+2) < 1.

For every even q>=4, write d=k-j. Then

    A_{p,q,k}=2 sum_{d=1}^{k-1} d^{1-q}
      binom(p+q-1,q)(1-d/k)^p(d/k)^q.

The factor following d^{1-q} is a probability mass in a negative-binomial distribution: its sum over q>=0 is one by the binomial series. Thus A_{p,q,k} <= 2 sum_{d>=1} d^{-3} <= 2(1+1/8+integral_2^infty x^{-3} dx)=5/2.

If |[z^p] G_j| <= j^p [t^p] V(t) for a nonnegative-coefficient formal series V, the resulting contribution to |u_k|, coefficientwise in kz, is bounded by B(t)V(t)/r, where

    B(t)=t+(5/2)t^3/(1-t^2).

Indeed the term of degree p+q-1 in u_k, after dividing its coefficient by k^{p+q-1}, is bounded by A_{p,q,k}[t^p]V/r. The explicit -log(1-z^2) term in the recurrence contributes at most t/(2r(1-t^2)), since sum_{j<k}(k-j)=k(k-1)/2. The initial log(1+z)/z-1 contributes at most t/(2(1-t)).

## 3. Convergent majorant

Let C(s)=sum_{d>=1} s^d/(d+1)!. Define U, with zero constant coefficient, as the unique nonnegative-coefficient formal solution

    U(t)= t/(2(1-t)) + t/(2r(1-t^2))
       + B(t)/r * [-log(1-U(t))-log(1-C(rt(1+U(t))))].

Existence/uniqueness follows by iteration from zero: the right side is coefficientwise monotone and has a positive-degree factor on every dependence on U, so each coefficient stabilizes after finitely many iterations. By induction on k, absolute coefficients of u_k(z) are bounded by U(kz). For G_j use the absolute-coefficient majorant -log(1-U)-log(1-C(rt(1+U))); the second logarithm follows from the expansion (1-exp(-h))/h=1+sum_{d>=1}(-h)^d/(d+1)!.

Put t0=rho/5. At U=1/2, the first two terms are at most 1/8 and 5/48, respectively. B(t0)/r <= B(1/5)=53/240 because rho<=1 and rho/r<=1. Also rt0(1+U)<=3/5. Bounding the first two terms of C explicitly and the rest by a geometric series yields

    C(3/5) <= 3/10+3/50+(9/1000)/(1-3/25) < 3/8.

Hence the bracket is at most log(16/5)<6/5 (the latter follows even from the first five terms of exp(6/5)). The full right side is at most 11/48+(53/240)(6/5)=593/1200<1/2. Every iterate at t0 is consequently bounded by 1/2; monotone convergence of the nonnegative coefficients gives a convergent U(t0)<=1/2. In particular for |z|<=rho/(5k), |u_k(z)|<=1/2. All log expansions used to define G_j converge absolutely on their respective discs, by the same C bound. For real m>=5k/rho, h_k(1/m)>=rk/(2m)>0.

## 4. Identification with the determinants

We prove simultaneously that D_k(m)>0 for positive integers m>=5(k-1)/rho and that q_k(m) is well-defined and equals exp(-h_k(1/m)) for m>=5k/rho. Base k=1 is immediate (D_1=a_m, q_1=(m/(m+1))^r). Given the claims through k, condensation gives D_{k+1}>0 for m>=5k/rho because q_k<1 and D_{k-1}>0. For m>=5(k+1)/rho, all required m-1,m,m+1 arguments are within the previous domains (5/rho>=5). The ratio recurrence therefore gives exactly exp(-h_{k+1}(1/m)): the convergent formal identity can be evaluated there, and log(p_j)=log(rj/m)+G_j(1/m) is the real logarithm. This completes the induction.

A solid k-minor with row-column separation g has m=g+k-1; so the asserted linear bound implies its positivity, and also the positivity of every smaller solid block in the same separated rectangle.

For completeness, the discrete extension from solid to arbitrary separated minors uses the following elementary lemma. Given ordered functions f_1,...,f_l on a consecutive integer interval, if every determinant of the leading j columns on j consecutive rows is positive for 1<=j<=l, then the leading l columns on any increasing l rows have positive determinant. Divide each row by f_1>0, take differences of adjacent normalized rows, and expand along the first column. The remaining rows are sums of the consecutive differences of (f_2/f_1,...,f_l/f_1) over disjoint nonempty successive integer intervals. Multilinearity expresses the determinant as a sum over ordered difference rows. The leading consecutive minors of the difference functions are positive by the same row operation on the original consecutive minors. Induction on l proves the lemma. First apply this to every consecutive column block and arbitrary rows; then transpose, fix the selected rows, and apply to arbitrary columns. The smaller leading prefix blocks always lie in the same separated rectangle and satisfy the gap bound. This proves the theorem.

## Status

This is an analytic, rank-uniform partial theorem, independent of the continuous Wronskian approach and its order-14 obstruction. It reduces the finite verification cost for each fixed rank from a quadratic or super-exponential range of translations to a linear range. It does not by itself prove positivity at all strictly separated indices. The accompanying exact rational Taylor-model certificate covers the remaining translations for ranks through 50 (see the separate certificate note). Independent review and global priority remain open; no verified complete-solution count increment.
