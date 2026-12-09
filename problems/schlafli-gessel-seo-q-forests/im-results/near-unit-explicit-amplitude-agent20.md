# Explicit near-unit transition amplitude and the logarithmic correction

Agent 20, issue #1169. Companion to [the entire supercritical connectedness theorem](near-unit-mixture-connectedness-agent20.md). Independent review pending. This removes its implicit infinite derivative norm from the asymptotic endpoint formula.

## Result

Let s=log q>0, p=q^(-1), R=log rho, H=sR, L=log_q(z/rho), t=q^(-L). Uniformly for sufficiently small s and H→infinity, in the possible-transition window sL=2 sqrt(H)+O(s+H^(-1/2)), the amplitude of the preceding theorem satisfies

    Lambda_infty(L)^2 =
      (1+o(1)) q²(q-1)²(1-p)t / [rho²(1+p/t)]
           * sum_{r in Z} t^(-r)p^(r(r+1)/2).             (1)

Consequently at its unique Stieltjes endpoint,

    s/2 (L_* - 5/2)^2 =
       2R - 2 log(q-1) - log(1-p) - (1/2)log(2pi/s)
          - log vartheta_s(L_*-1/2) + o(1),             (2)

where vartheta_s(v)=sum_{n in Z} exp(-2pi² n²/s) exp(2pi i n v) is real and positive. In the joint limit s→0 and H→infinity this gives the explicit, uniformly valid refinement

    L_* = 2 sqrt(log_q rho) + 5/2
           + [5 log(1/s)-log(2pi)]/(4 sqrt(H))
           + o(1/sqrt(H)).                               (3)

Equivalently, (s L_*-5s/2)^2=4H+5s log(1/s)-s log(2pi)+o(s). No comparison of t with s or of log(1/s) with sqrt(H) is required. In particular the 5/2 offset alone need not be the entire order-one correction in the full joint limit.

## 1. The derivative norm and its probability law

Use Q_{k,t}, A_k, A² and w0 from the connectedness theorem:

    Q_{k,t}(x)=sum_{r=0}^k c_{k,r}(t)(x;p)_r,
    c_{k,r}(t)={k choose r}_p t^(-r)p^(r(r+1)/2)/Z_k,
    Z_k=(-p/t;p)_k,
    A_k²=p^k Z_k/(p;p)_k,
    A²=(-p²/t;p)_infty/(p;p)_infty,
    w0=1/(-t;p)_infty.

Write D=x d/dx, d_r=D(x;p)_r evaluated at q. Then d_0=0, d_1=-q, and for r>=2,

    d_r=(q-1)(p;p)_{r-2}.
    d_base=(q-1)(p;p)_infty.

The squared derivative functional norm on the whole polynomial completion is

    d_infty²=sum_k A_k² DQ_{k,t}(q)².

Regard k as a random index K with probabilities A_k²/A². Conditional on K=k, the mixture index r has law c_{k,r}(t). Multiplying these expressions shows an exact independence decomposition K=U+V, where

    P(U=r)=t^(-r)p^(r(r+3)/2)/[(p;p)_r(-p²/t;p)_infty],
    P(V=j)=(p;p)_infty p^j/(p;p)_j.

Indeed the joint product factorizes with j=k-r. In particular the exact q-binomial identity gives for every nonnegative integer n

    E[p^(nK)]=(p;p)_n/(-p²/t;p)_n.                       (4)

One could also obtain (4) directly by summing A_k² p^(nk).

We prove

    d_infty²=(1+o(1)) A² d_base²/w0².                   (5)

The factor 1/w0 is essential when t/s is not small. It cancels the otherwise large normalization contribution to the transition.

## 2. A uniformly integrable truncated q-exponential

Set ell=sL, J=1/s+ell; in the window R=sL²/4+O(J) and J/R=o(1). We use E_R=exp(-cR+O(J)) as in the previous theorem.

Choose a small absolute c0, say 1/100, take s0<=c0/2, M=floor(c0/s) and k0=floor(L/2). Uniformly for k>=k0, the mixture law has P(r<L/4)=E_R by its first k0 Bernoulli trials (each failure probability at most exp(-ell/2)). For r>=L/4 the exact q-binomial series gives

    d_r/d_base=1/(p^(r-1);p)_infty
              =sum_{j>=0} p^(j(r-1))/(p;p)_j.

The tail j>M has absolute bound exp(-c0 ell/(4s)+O(1/s))=o(1): use (p;p)_infty>=exp(-C/s) and the geometric sum with ratio p^(r-1). On exceptional r<L/4, the derivative divided by d_base and the truncated series both have magnitude <=exp(C/s) times a polynomial in 1/s; the exceptional probability makes these terms E_R. Thus, with an absolute error o(1) uniform in k>=k0,

    DQ_{k,t}(q)/d_base =
       sum_{j=0}^M a_j (-p^(k+1)/t;p)_j + o(1),
    a_j=p^(-j)/[(p;p)_j(-p/t;p)_j].                     (6)

Here we used the exact conditional moment
E[p^(jr)|K=k]=(-p^(k+1)/t;p)_j/(-p/t;p)_j, obtained by dividing the finite product Z_k(tq^j) by Z_k(t). The same formula with the numerator replaced by 1 holds for the infinite Bernoulli mixture, by taking k→infinity. Let S_M=sum_{j=0}^M a_j>=1.

For alpha_K=p^K/t, (4) implies for 0<=n<=2M,

    E[alpha_K^n] <= (p;p)_n q^(n(n+3)/2)
                 <= (e s)^n n!.

For the second inequality use (1-p^i)<=si and n<=2c0/s; s(n+3)/2<=1. For j<=M the positive product (-p^(K+1)/t;p)_j is >=1 and <=(1+alpha_K)^j. Hence

    E[(-p^(K+1)/t;p)_j²]
        <= sum_{n=0}^{2j} {2j choose n}(es)^n n!
        <= 1+4 e s j,

because 2esj<=2ec0<1/2. Jensen's inequality for the probabilities a_j/S_M now gives

    1 <= E[(sum_j a_j (-p^(K+1)/t;p)_j / S_M)^2]
        <= 1+4 e s (sum_j j a_j)/S_M <= 1+C t.          (7)

In the last inequality use a_{j+1}/a_j=p^(-1)/[(1-p^(j+1))(1+p^(j+1)/t)]<=C t/[s(j+1)] for j<M, then sum (j+1)a_{j+1}<=C t a_j/s.

The K<k0 probability is E_R by the A_k² concentration estimate of the previous theorem. Its contribution to the actual derivative squared divided by d_base² S_M² is E_R, since |DQ_{k,t}(q)|<=q and d_base>=exp(-C/s). For K>=k0 use (6), the moment upper bound (7), Cauchy-Schwarz for its o(1) error, and the fact the truncated sum is >=S_M. This proves

    d_infty² / (A² d_base² S_M²)=1+o(1).               (8)

This truncated argument avoids applying an unjustified exponential moment estimate to alpha_K over its entire range.

## 3. Evaluation of the normalization by a theta product

For the infinite Bernoulli mixture, the sum of its derivatives is

    DQ_infty(q) =
      (q-1)/Z_infty * sum_{r>=2} u_r/[(1-p^(r-1))(1-p^r)]
        - q u_1 / [(1-p) Z_infty],
    u_r=t^(-r)p^(r(r+1)/2),
    Z_infty=(-p/t;p)_infty.

Let Theta=sum_{r in Z} u_r. The normalized bilateral weights u_r/Theta are a discrete Gaussian centered at L-1/2, with variance of order 1/s. For r>=L/2 the denominator reciprocal in the sum is 1+O(p^(r-1)), uniformly. Moreover sum_{r in Z} p^r u_r/Theta=t/p exactly by shifting the index, so the integrated error is O(t). The r<L/2 probability is E_R (complete the square and sum the Gaussian tail), even multiplied by the denominator bound O(s^(-2)) for r>=2. The r=1 negative contribution is also E_R relative to (q-1)Theta/Z_infty, and the omitted r<=1 probability is E_R. Thus

    DQ_infty(q)=(1+O(t)+E_R)(q-1)Theta/Z_infty.

Jacobi's triple product, at z=p/t, gives the exact identity

    Theta=(p;p)_infty (-p/t;p)_infty (-t;p)_infty.

It follows that DQ_infty(q)/d_base=(1+o(1))/w0. But the k→infinity version of (6) also says DQ_infty(q)/d_base=S_M+o(1); as both S_M and 1/w0 are >=1, they agree relatively. This and (8) prove (5). The approximations are uniform all the way to arbitrarily small s relative to t.

## 4. Endpoint formula

By definition of the connectedness theorem's amplitude,

    Lambda_infty²=delta² q² w0² d_infty²/w1,
    delta=t/rho, w1=w0 t/(1-p).

Substitute (5), A²=(-p²/t;p)_infty/(p;p)_infty, and the triple product. Since (-p/t;p)_infty=(1+p/t)(-p²/t;p)_infty, one obtains (1).

Completing the square in the bilateral sum and applying Poisson summation gives

    Theta=exp[s(L-1/2)^2/2] sqrt(2pi/s) vartheta_s(L-1/2).

Use log(t/(1+p/t))=-2sL+s-log(1+tq). The linear term in L then completes the square around L=5/2, with the constant 25s/8 exactly canceled by the remaining q factors and the 1/2 shift in Theta. In detail,

    log Lambda_infty² =
       -2R + s(L-5/2)^2/2
       + 2 log(q-1) + log(1-p) + (1/2)log(2pi/s)
       + log vartheta_s(L-1/2) - log(1+tq) + o(1).

The previous theorem proves Lambda_infty(L_*)=1+o(1), and t→0 in the window, giving (2). For s→0, log vartheta_s=O(exp(-2pi²/s)) uniformly in its argument, while

    2log(q-1)+log(1-p)+(1/2)log(2pi/s)
      = (5/2)log s + (1/2)log(2pi) + o(1).

Therefore (sL_*-5s/2)^2=4H+5s log(1/s)-s log(2pi)+o(s). Take the positive square root. Its quadratic error after dividing by s is O(s log²(1/s)/H^(3/2))=o(H^(-1/2)), so the expansion (3) remains valid even when log(1/s)/sqrt(H) diverges.

This sharpens the logarithmic endpoint and explains why simply carrying the fixed-q derivative amplitude into the full joint limit is not justified: the missing factor in the derivative norm is 1/w0, which can diverge faster than any power of 1/s. The theta cancellation also suggests that the leading crossover scale is still 2 sqrt(H) for bounded positive H, but that regime is not proved here; the earlier crossing argument uses H sufficiently large.
