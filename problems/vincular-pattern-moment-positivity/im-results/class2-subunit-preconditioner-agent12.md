# All-subunit Class 2 inverse and forced logarithmic lower tail

Agent 12, 2026-12-01, issue #937. New analytical companion, independent review and external priority pending. The theorem below extends the bounded spectral inversion of the Class 2 rank-polynomial identity to *every* fixed 0<q<1, with a positive preconditioner. It also gives a severe necessary lower-tail condition on any hypothetical nonnegative representing measure. It is not a full exclusion of all subunit q.

## Theorem

For Class 2 (vincular 1-32) let P_n(q) be the occurrence enumerator of permutations of length n and P_0=1. Fix any real 0<q<1 and suppose that a positive Borel probability measure mu on [0,infinity) represents P_n(q).

1. The signed contraction operator I+B of the rank-polynomial measure identity is invertible on finite signed measures, with inverse norm at most (1+q)/(1-q), throughout this parameter range.
2. Necessarily mu({0})=0, but integral log^-(x) dmu(x)=infinity. In particular every negative moment diverges and the support accumulates at zero.
3. Put T=log^-(X) for X~mu and L=-log q>0. There is r0 (possibly dependent on the hypothetical mu) such that, for every r>=r0,

       E[min(T,exp(r)) 1_{T>=r}] <= 4(1+L).

   Thus the divergent truncated logarithmic moment E[min(T,R)] grows at most linearly in the number of iterated exponentials needed to reach R from r0, i.e. O(1+log* R). This is much stronger than the mere divergence statement.

## 1. Modal identity for all fixed subunit parameters

For x>=0 put Y=1+x, Q_j=prod_{i=1}^j(1-q^i), Q_0=1 and Q_infty=lim Q_j>0. Define

    u_m(x)=prod_{i=1}^m(1+(1-q^i)x)^(-1), u_0=1,
    d_m(x)=q^m u_m(x), b_m=x d_m (m>=1),
    A_j(x)=1/(Y^j Q_j),
    A(z;x)=sum_{j>=0} A_j(x) z^j,
    a_0=(1+sum_{m>=1} b_m)/A(q;x),
    a_j=a_0 q^j A_j.

All coefficients are nonnegative. Uniform bounds at this fixed q are d_m<=q^m, b_m<=q^m/(1-q), 0<a_0<=1+q/(1-q)^2, and a_j<=a_0 q^j/Q_infty. The proof of positivity of Q_infty follows from summability of q^i and positivity of each factor.

The existing [rank identity](class2-finite-elimination-agent12.md) gives S_0=1, S_n=(Y-q^n)S_(n-1)+q^n x^n and P_(n+1)=L_q[S_n]. Its signed modal expansion is

    S_n(x)=sum_{j>=0} a_j(x)(q^jY)^n - sum_{m>=1} b_m(x)(q^m x)^n.

The cancellation proof is unchanged at any fixed q<1: (Y-q^jY)a_j=q a_(j-1), and (Y-q^m x)b_m=q b_(m-1) for m>=2, with (Y-qx)b_1=qx. At n=0 the definition of a_0 normalizes the sum to 1. The uniform geometric bounds justify every index shift and integration. Because P_n(q)<=n!, any representing mu has a positive exponential moment, as does nu(dx)=x mu(dx). Define

    mathcal A mu = sum_{j>=0} (x->q^jY)_*(a_j mu),
    mathcal B eta = sum_{m>=1} (x->q^m x)_*(d_m eta).

These are bounded on finite signed measures; all measures in the integrated modal identity have exponential moments in a neighborhood of zero. Equal moments there imply equal measures by analytic Laplace/Fourier uniqueness. Hence

    (I+B)nu = A mu.                                             (1)

No discreteness or smoothness of the measure is presumed.

## 2. Positive preconditioning

Let T_q be pushforward under x->qx. Multiplying (1) on the left by I-q T_q, one obtains the exact bounded-operator factorization

    (I-q T_q)(I+B)=I-K,
    K eta=sum_{m>=1}(x->q^m x)_*(k_m(x) eta),
    k_m=q d_(m-1)-d_m=q^m(u_(m-1)-u_m)>=0.

Here d_0=1. For each x the geometric sum telescopes:

    sum_{m>=1} k_m = q-(1-q) sum_{m>=1}d_m <=q.

Consequently K is positive and ||K||<=q<1. The two factors I-q T_q and I-K are invertible by absolutely convergent geometric series. In particular

    (I+B)^(-1)=(I-K)^(-1)(I-q T_q),
    ||(I+B)^(-1)|| <= (1+q)/(1-q).

This improves the unpreconditioned norm argument, which only gave q<1/2. Grouping by total dilation exponent is justified by absolute TV convergence of the new inverse expansion, not by formal cancellation of a divergent series.

## 3. Divide by the target coordinate: no atom at zero

For x>0, u_m decreases to zero (each denominator is at least 1+(1-q)x>1), and w_m=u_(m-1)-u_m has sum one. Define the probability transition Q_x=sum_{m>=1} w_m(x) delta_(q^m x). For x=0 all w_m=0.

The preconditioned equation (I-K)nu=(I-q T_q)A mu can be divided by the target coordinate y>0. Its left side becomes mu_+-Q mu_+, where mu_+ is the restriction to (0,infinity). Its right side is the signed kernel

    S_x = c(x) sum_{j>=0}(A_j-A_(j-1)) delta_(q^jY),
    c(x)=a_0/Y, A_(-1)=0.                                      (2)

The coefficients have bounded total variation uniformly in x: A_j<=1/Q_infty and the ratio A_j/A_(j-1)=1/[Y(1-q^j)] decreases with j, so the sequence first increases and then decreases, or is monotone. The TV of the differences is at most 2/Q_infty. Thus the divided identity is an equality of finite signed measures on (0,infinity), justified first on y>=epsilon and then by exhaustion.

For x>0, A_j->0 and the total mass of S_x is zero. At x=0, A_j->1/Q_infty, c(0)>0 and S_0 has strictly positive total mass c(0)/Q_infty. The left side has total mass zero since Q is stochastic on positive x. Therefore mu({0})=0 and

    mu-Q mu = integral S_x mu(dx).                              (3)

## 4. Fractional-power test and uniform cancellation

Let U(z;x)=sum_{m>=0}u_m(x) z^m. For each x>0 these series are finite at z=1. Two exact identities are

    U(1)-1=1/x+sum_{m>=1}d_m,
    A(1)=Y A(q)/x.

For the first, telescope 1=sum_{m>=1}(u_(m-1)-u_m)=x sum_{m>=1}(1-q^m)u_m. For the second, the coefficient recurrence proves (1-z/Y)A(z)=A(qz), then take z=1. By the definition of a_0 the two equations yield c A(1)=U(1)-1.

For every 0<s<=1, integrate f_s(y)=y^s in (3). The integrals are absolutely finite because Q only contracts, S_x has bounded TV supported in (0,Y], and E[Y]<=2. Summation by parts in (2) and in w_m gives, with z=q^s,

    integral x^s U(z;x) dmu = integral c(x) Y^s A(z;x) dmu.    (4)

The factors 1-q^s cancel. Define H(z;x)=U(z;x)-c(x)A(z;x). Then H(1;x)=1. Crucially, H is uniformly bounded for all x>0 and 0<=z<=1, despite the separate terms becoming unbounded as x->0 and z->1.

To prove this, set

    r_j=u_j/A_j=prod_{i=1}^j (1-q^i)/(1-(x/Y)q^i),
    r_infty=lim r_j.

Each factor is in (0,1] and the product converges positively. The elementary product inequality gives

    0<=r_j-r_infty<=sum_{i>j} q^i/(1-q)
                     =q^(j+1)/(1-q)^2.

Hence U(z)=r_infty A(z)+E(z), where E(z)=sum_{j>=0}(r_j-r_infty)A_j z^j satisfies

    0<=E(z)<=E(1)<= C_q:=q/[Q_infty(1-q)^3].

As c=(U(1)-1)/A(1), exact subtraction gives

    H(z)=E(z)-(E(1)-1) A(z)/A(1),
    |H(z)|<=2 C_q+1.

Since A(z)<=A(1), this bound is uniform. Equation (4) now reads

    I_s := integral (Y^s-x^s) U(q^s;x) dmu
         = integral Y^s H(q^s;x) dmu -> 1 as s decreases to 0, (5)

by dominated convergence: |Y^s H|<=(2 C_q+1)Y, H(q^s;x)->1 pointwise and mu is a probability measure. The integrand in I_s is nonnegative.

For fixed x>0 it tends to zero, since U(q^s;x)<=U(1;x)<infinity. For x>=1 it is bounded by s/(1-q^s)<=1/(1-q), by concavity of x^s and q^s<=1-s(1-q). For 0<x<1, the exponential mean-value theorem bounds Y^s-x^s by 2s log(Y/x); U(q^s;x)<=1/(1-q^s), so the integrand is bounded by 2 log(Y/x)/(1-q). If integral log^-(x) dmu were finite, these would be integrable dominating functions, forcing I_s->0, contrary to (5). This proves the infinite logarithmic moment without ever subtracting two separately divergent integrals.

## 5. Upper bound on logarithmic divergence

On 0<x<=s<1 we have u_m>=Y^(-m), so

    U(q^s;x)>=Y/(Y-q^s)>=1/[s(1+L)],   L=-log q.

Writing T=-log x on this range, Y^s-x^s>=1-exp(-sT)>=min(sT,1)/2. Therefore

    E[min(T,1/s) 1_{T>=log(1/s)}] <= 2(1+L) I_s.

By (5), I_s<=2 for sufficiently small s. Substitution s=exp(-r) gives the claimed window bound. To see the iterated-log upper growth, choose r0>=1 large enough for the bound and define r_(j+1)=exp(r_j). If r_k<=R<r_(k+1), the contribution of T<r0 is at most r0, each of the k disjoint windows [r_j,r_(j+1)) contributes at most 4(1+L), and the last part T>=r_k contributes at most the same constant using min(T,R)<=min(T,r_(k+1)). This proves E[min(T,R)]<=r0+4(1+L)(k+1). The bound is compatible with divergence; it is not itself a contradiction.

## Scope and next obligation

The preconditioner and lower-tail theorem apply to the entire fixed range 0<q<1. The analytic universal Class 2 counterexample is already internally verified; the uniform exclusion through 3/10 and finite explicit ordinary Hankel failure at 2/5 are separate quantitative companions. A proof that any representing mu has a finite log^- moment, or a contradiction with the forced extremely slow logarithmic divergence, would resolve the remaining subunit range. No claim is made that such a proof is currently available. The shifted coefficientwise conjecture is distinct and remains open.
