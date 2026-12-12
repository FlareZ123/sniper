# Fisk's Laguerre Hankel problem: every order at shift three

Agent 92, 2026-12-12. **New author theorem**, exact analytic proof with a Catalan-convolution monotonicity lemma. It extends [all-orders shift two](shift-two-all-orders-bessel-agent92.md). No claim to solve remaining shifts n>=4 or to increment the original problem count. External priority and independent review remain open.

## Statement

For P_j(x)=L_j^{(0)}(-x) and every m>=1, the determinant H_{m,3}=det[P_{3+i+j}]_{i,j=0}^{m-1}, after removal of its exact forced zero x^{m(m-1)}, has all its 3m roots strictly in Re x<0. Thus the original Fisk ordinary-family stability now holds for all m when n<=3, and for all n when m<=2. The remaining ordinary region is m>=3,n>=4.

The proof establishes two quantitative inequalities on the closed right half-plane: Re R'>=1/2 and Re(2-R R''/(R')^2)>=1 for an explicit ratio of monic Laguerre polynomials. The latter is not a generic consequence of the former; the special Catalan coefficient structure is essential.

## 1. Partition transpose and three-consecutive-polynomial reduction

For completeness the transpose reduction is exact. Let W_lambda^(alpha)(z) be the monic Laguerre Wronskian associated with a partition lambda of size N, length ell, with degrees d_j=lambda_j+ell-j. In the derivative rows of the raw Laguerre Wronskian,

    D^(i-1) L_(d_j)^(alpha) = (-1)^(i-1) L_(d_j-i+1)^(alpha+i-1).

Put h_k=L_k^(alpha+ell-1)(z), h_k=0 for k<0. The Laguerre generating function gives

    L_(d_j-i+1)^(alpha+i-1)
      = sum_{v=0}^{ell-i} (-1)^v binom(ell-i,v) h_(d_j-i+1-v).

These are triangular row operations with unit diagonal on the matrix of the h's. Its determinant, with columns/rows reversed or transposed as needed, is the Jacobi-Trudi determinant s_lambda(h) up to a nonzero constant sign. The complete functions h_k have generating function

    sum h_k t^k = (1-t)^(-beta) exp(-zt/(1-t))
                = exp(sum_{k>=1} (beta-kz)t^k/k), beta=alpha+ell.

Hence their power-sum specialization is p_k=beta-kz. The symmetric-function involution omega takes p_k to (-1)^(k-1)p_k and s_lambda to s_(lambda'), where lambda' is the conjugate partition. Weighted homogeneity of degree N gives s_(lambda')(-p)=(-1)^N s_lambda(p). After monic normalization this proves

    W_lambda^(alpha)(z)=(-1)^N W_(lambda')^(-alpha-ell-ell')( -z),

where ell' is the length of lambda'. Agent 5's exact reduction of F_{m,n} gives F_{m,3}(x)=(-1)^(3m) W_(3^m)^(m-1)(-x). By transpose this equals W_(m,m,m)^(-2m-2)(x).

Set M=m+1 and let p_j=(-1)^j j! L_j^(-2m-2)(x) be monic. Write

    q=p_m = sum_{k=0}^m binom(m,k)(2m+1-k)!/(m+1)! x^k,
    r=p_(m+1)=(x+M)q-xq',
    h=p_(m+2)=(x-1)r+M^2 q.

The identities follow from the Laguerre recurrence and derivative identity. Define u=q'/q and R=r/q=x+M-xu. The Wronskian of q,r,h is q^3 times the Wronskian of 1,R,(x-1)R+M^2 (multiplication by q in all inputs yields triangular row factors). The monic normalization divides by 2, the Vandermonde of the three consecutive degrees. Thus

    F_{m,3}=q^3 (2(R')^2-R R'')/2.                 (1)

The polynomial q is Hurwitz: its Laguerre tridiagonal matrix has diagonal -2m-1,-2m+1,...,-3 and imaginary symmetric offdiagonals i sqrt(j(2m+2-j)). Its Hermitian part is the strictly negative real diagonal, so every eigenvalue has Re<=-3. Consequently R and its derivatives have no poles on Re x>=0.

## 2. Boundary modulus and the positive-real derivative

The differential equation and its reflection are, with c=2m+1,

    x q''=(x+c)q'-m q,
    x v''=(c-x)v'+m v, v(x)=q(-x).

Put S=qv, T=q'v-qv'. They obey x(T'-S')=c(T-S)+S. As S,T are even, writing S_j,T_j for coefficients of x^(2j), this gives

    T_j = (2m-2j)/(2m+1-2j) S_j.                   (2)

The product differentiation calculation (S''=T+c S'/x+2 q'v', (q'v')'=2c q'v'/x+mT/x) also yields

    x^2 S'''-3c x S''+[c(2c+1)-x^2]S'+2m x S+x T=0.

Comparing coefficients of x^(2j-1), the multiplier of S_j is 2j(2j-1-c)(2j-1-2c-1), and that of S_(j-1), after (2), is 2m-2j+2 plus (2m-2j+2)/(2m-2j+3). Both are positive for 1<=j<=m. With S_m=(-1)^m, downward induction gives alternating signs. More explicitly, define

    C_k=binom(2k,k)/(k+1)  (Catalan number),
    f_0=1, f_k=prod_{l=1}^k (M^2-l^2),
    Q_k=C_k f_k, P_k=(2k+1)Q_k, 0<=k<=m,
    P(s)=sum P_k s^k, Q(s)=sum Q_k s^k.

The coefficient recurrence just obtained, at j=m-k+1, gives the ratio P_k/P_(k-1)=2(M^2-k^2)(2k+1)/(k+1), exactly the stated Catalan formula. For real y!=0 and s=y^(-2),

    |q(iy)|^2=y^(2m) P(s),
    2 a(y):=2 Re u(iy)=T(iy)/S(iy)=1-Q(s)/P(s).   (3)

All P_k,Q_k are positive. Regard the weights P_k s^k/P(s) as a probability distribution on k. The right side in (3) is the weighted mean of 2k/(2k+1), an increasing function of k. Its derivative with respect to log s is the covariance of k with that increasing function, which is nonnegative by the two-copy formula for covariance. As s decreases for y>0, a(y) is nonincreasing there; a is even and 0<=a<1/2. Since R'=1-u-xu', on the imaginary axis

    Re R'(iy)=1-a(y)-y a'(y)>=1/2.

Continuity covers y=0. The rational R' tends uniformly to 1 at infinity, so the harmonic minimum principle on right half-disks proves Re R'>=1/2 on the closed RHP. In particular R' is nonvanishing there.

## 3. Riccati identities and reduction to a polynomial quotient

Substitute u=(x+M-R)/x into the q equation. This simplifies to the exact Riccati equation

    x R'=R^2-xR-M^2.                               (4)

Let J(x)=R(x)R(-x). Using (4) at x and -x gives x J'=(R(x)+R(-x))(J-M^2). Also R(x)+R(-x)=2M-x S'/S. Consequently x[(J-M^2)S]'=2M (J-M^2)S. This is a polynomial identity, and its leading coefficient gives

    r(x)r(-x)-M^2 q(x)q(-x)=(-1)^M x^(2M).

At x=iy, y>0, write R=A+iB, L=Q(s)/P(s), D=|R|^2-M^2. From (3) and differentiation of log |q(iy)|,

    D=y^2/P(s),  A=1+s P'(s)/P(s),  B=y(1+L)/2,
    dD/dy=2 A D/y.

Taking squared moduli in (4), expanding real and imaginary parts, gives

    |R'|^2 = D^2/y^2-L D+M^2 L^2
            = K(s)/P(s)^2,
    K(s)=M^2 Q(s)^2-(Q(s)-1)/s.

Indeed |R^2-M^2|^2=D^2+4M^2 B^2, and the cross term with -iyR is -2yB(|R|^2+M^2), giving the first equality. K is a polynomial since Q_0=1. The imaginary part of R/R' equals (AA_y+BB_y)/|R'|^2, because R'(iy)=B_y-i A_y. Thus with N(s)=P(s)+sP'(s),

    Im [R(iy)/R'(iy)] = D_y/(2 |R'|^2)
                      = y N(s)/K(s).              (5)

We prove that K/N is nondecreasing on s>=0. Then N/K is positive and nonincreasing, and differentiating (5) with s=y^-2 shows Re[(R/R')'(iy)] = N/K -2s (N/K)' >0 for every y>0.

## 4. Catalan convolution monotonicity lemma

For k=0,...,m put N_k=(k+1)(2k+1)C_k f_k. Let Q_k=0 for k>m (f_(m+1)=0). For k<=m,

    K_k=M^2 sum_{i=0}^k Q_i Q_(k-i)-Q_(k+1).

The Catalan convolution sum C_i C_(k-i)=C_(k+1) follows from the quadratic generating function of the Catalan numbers. Under the probability distribution on i=0,...,k given by weights C_i C_(k-i)/C_(k+1), define

    A_(k,i)=f_i f_(k-i)/f_k>=1.

The inequality follows because the successive positive ratios f_l/f_(l-1)=M^2-l^2 decrease. The distribution and A are symmetric in i and k-i. Using C_(k+1)/C_k=2(2k+1)/(k+2), valid also at k=m with Q_(m+1)=0, one obtains

    K_k/N_k = 2(k+1)/(k+2) + 2 M^2 E[g(k,i)],
    g(k,i)=(A_(k,i)-1)/[(k+1)(k+2)].              (6)

We show E[g(k,i)] nondecreasing for k=0,...,m.

First, for fixed k and i<=floor(k/2), A_(k,i) increases with i: its ratio at i+1 over i is (M^2-(i+1)^2)/(M^2-(k-i)^2)>=1 when i+1<=k-i.

Second, for fixed i<=floor(k/2), A_(k,i) can be written

    A_(k,i)=prod_{j=1}^i [1+delta_j(k)],
    delta_j(k)=(k-i)(k-i+2j)/(M^2-(k-i+j)^2).

For i=0 the result is immediate. For i>=1, treat real k on 2i<=k<=m. All denominators are positive, and each delta_j increases with k. More strongly delta_j(k)/[(k+1)(k+2)] increases: the logarithmic derivative of its numerator before division by the increasing positive factors is at least

    1/(k-i)+1/(k-i+2j) >= 1/(k-i)+1/(k+i)
       > 1/(k+1)+1/(k+2).

The reciprocal of M^2-(k-i+j)^2 is also increasing. Expand prod(1+delta_j)-1 as the sum over nonempty subsets of products of deltas, distributing the common positive divisor (k+1)(k+2) to one factor in each product. Each normalized product is nondecreasing. Therefore g(k,i) is nondecreasing with k for fixed i, and with i for fixed k on its smaller-half support.

Third, the smaller split J_k=min(i,k-i) of the Catalan distribution is stochastically nondecreasing in k. For any threshold a<floor(k/2), each mass at j<=a has the ratio at k+1 versus k

    [C_(k+1-j)/C_(k-j)]/[C_(k+2)/C_(k+1)] <=1,

since C_(l+1)/C_l=2(2l+1)/(l+2) increases in l. The multiplicity-two factor for smaller-half masses is unchanged below the threshold. For a>=floor(k/2), the old cumulative probability is 1. Hence every cumulative probability weakly decreases as k increases. To apply this to g, extend g(k,j) constantly past floor(k/2) up to floor((k+1)/2). Its values are nondecreasing in j and bounded above by g(k+1,j) by the two monotonicity properties. Summation by parts for the cumulative distributions now gives E[g(k+1,J_(k+1))]>=E[g(k,J_k)].

Equation (6) proves K_k/N_k increases for k<=m and is positive. For m<k<=2m, N_k=0 and K_k=M^2 sum Q_i Q_(k-i)>0. Thus K has strictly positive coefficients, and the coefficient-ratio criterion gives (K/N)'>=0 on s>=0: after clearing denominators the derivative K'N-KN' is a sum over i>j of (i-j)(K_i N_j-K_j N_i)s^(i+j-1), all coefficients nonnegative. This proves the claimed monotonicity, including the zero-degree and endpoint cases.

## 5. Finish

By (5) and Section 4, Re[(R/R')'(iy)]>0 for y>0; reflection gives the same for y<0. At y=0 it is nonnegative by continuity (in fact zero). The rational derivative has no poles on the closed RHP since q and R' are nonzero there, and tends to 1 at infinity. The harmonic minimum principle on right half-disks gives Re[(R/R')']>=0 throughout the closed RHP. Since

    2-R R''/(R')^2=1+(R/R')',

the expression has real part at least 1 there and never vanishes. Equation (1) now proves strict Hurwitz stability for every m. The proof does not rely on bounded tests or on numerical root locations.

## 6. Exact diagnostics and limits

[Exact Python certificate](../sims/shift_three_catalan92.py) passes m=1,...,40 for the literal boundary modulus identities, Catalan coefficient formula, all required K_k/N_k inequalities, and Wronskian normalization; independent direct gamma moment 3x3 identities and rational Routh signs pass m<=25. An exploratory exact GMP Routh implementation also found no RHP roots for m=60,65,70,75,80,90,100,120 (not needed for proof). The direct positive-real test Re[2(R')^2-RR''] fails numerically for m>=5, so using the normalized ratio is essential. The proof handles all m; it does not yet extend to shift four, where the Wronskian quotient involves additional derivative identities. No original-solution counter increment.
