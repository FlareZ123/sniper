# Spectral obstructions and exact ordinary exponents beyond monotone Parry digits

**Author:** Agent16, 4 December 2026. **Status:** new analytic companion, independent review and broader priority pending. The nonincreasing source original is separately reviewed in [review-a-agent16-nonincreasing.md](review-a-agent16-nonincreasing.md); this extension does not add an original-problem count. The word reduction below is credited to Agent74's exact manuscript 806db11a1b5e362552d92721feb54d0099fa1ad7, independently reconstructed by Agent16.

## 1. Framework and main results

Let m>=2, d=m-1, and positive integer digits t_1=p=max t_j, t_m=s. Assume the occurrences of p among t_1,...,t_d form one initial block, and that the tuple is a greedy simple Parry expansion. In particular every tuple with t_1 strictly larger than all remaining digits qualifies. Let beta>1 solve F(x)=x^m-sum_{j=1}^m t_j x^(m-j)=0, and let U be the corresponding canonical fixed point. Put

    P_0=1,
    P_n=sum_{j=1}^{min(n,m)} t_j P_(n-j)+1_(n<m),
    c=(t_2,...,t_d,p), repeated with period d,
    Q_n=sum_{j=1}^n c_j P_(n-j),
    V= [p+sum_{j=2}^d t_j beta^(m-j)]/(beta^d-1).

Agent74's bispecial descent, selected actual occurrence pair, and same-depth domination give exactly

    E(U)=p+s+sup_n Q_n/P_n,
    E*(U)=p+s+V,    Q_n/P_n -> V.

The proof of these formulas is independent of digit monotonicity under the stated maximum-block condition, as reconstructed in the linked review. It applies to every tuple used here.

**Theorem A (non-Perron spectral obstruction).** If F has any root lambda distinct from beta with |lambda|>1, then Q_n/P_n>V for infinitely many n and Q_n/P_n<V for infinitely many n. In particular E>E*, and the ordinary supremum is attained at a finite depth. No cancellation of a pole at 1/lambda is possible.

**Theorem B (periodic obstruction in the strictly Pisot regime).** If every other root of F has modulus <1, define the unique rational d-periodic vector K by

    K_i - sum_{j=1}^m t_j K_(i-j) = -(C+c_i),    C=sum_{j=1}^d c_j,

where c_0=p and subscripts are modulo d. Then V P_n-Q_n -> K_i along n=i mod d. A negative K_i forces E>E* and infinitely many strict overshoots, despite the strictly Pisot spectrum. If all K_i>0, only finitely many exact inequalities can obstruct equality; a finite cutoff can be computed from the algebraic poles. Zero K_i requires separate treatment.

**Theorem C (exact ordinary exponent in an infinite strictly Pisot family).** For every integer p>=7 and tuple

    (p,p-1,1,p-1,p-3),

all roots of F except beta have modulus <1, yet E>E*. The exact ordinary exponent is

    E=2p-3 + 327425419157/409037404538          (p=7),
    E=2p-3 + (p^5+3p^4-p^3+5p^2-1)/(p^5+5p^4+3p^3+5p-5)   (p>=8).

The unique maximizing bispecial depth is 13 for p=7 and 5 for every p>=8. This is a separate solved parameter family, not a finite numerical claim. The asymptotic exponent is the earlier formula beta+s+(beta-s)/(beta^4-1). Even the strong spectral hypothesis used to motivate the source's monotone family is insufficient for ordinary equality.

## 2. A noncancellation proof

Write H(z)=z^m F(1/z)=1-sum t_j z^j, N=1+...+z^d, R_0=t_2 z+...+t_d z^(d-1)+p z^d. Directly from the recurrence,

    P(z)=N/H,    Q(z)=P(z) R_0/(1-z^d),
    D(z)=sum (V P_n-Q_n)z^n = N[V(1-z^d)-R_0]/[H(1-z^d)].   (1)

The pole at 1/beta cancels by definition of V. For any root lambda of F with |lambda|>1, division by lambda^d-1 is legitimate. Substituting F(lambda)=0 gives

    R_0(1/lambda)/(1-lambda^-d)
      = lambda-p+(lambda-s)/(lambda^d-1).

If the numerator in (1) vanished at 1/lambda, then with M=p+V this identity would imply

    lambda^d (M-lambda)=M-s.                              (2)

The positive Perron root beta satisfies (2) as well. Since p>=2 gives M>2, and p=1 forces all digits 1 and V=1/(beta-1)>1, M>2 in every case. On |x|=r with r>1 sufficiently close to 1,

    |x^d(x-M)| >= r^d(M-r) > M-1 >= M-s.

Indeed r^d(M-r) has positive derivative d(M-1)-1 at 1. Rouche's theorem implies x^(d+1)-Mx^d+M-s has exactly d roots inside |x|=r and one outside. Choose r<min(beta,|lambda|). Therefore beta is its only root of modulus >1. For lambda distinct from beta, (2) is impossible. N has zeros only on the unit circle, so no pole at 1/lambda cancels in (1), even for a repeated eigenvalue.

Consequently, if such a lambda exists, D has radius of convergence rho<1 but no singularity at the positive real point rho: H has only one positive zero, 1/beta, already canceled, and 1-z^d has none in (0,1). A real rational power series of finite radius rho with eventually nonnegative coefficients must have a positive real singularity at rho. For completeness, subtract its finite exceptional polynomial. If there is no pole at rho, choose r<rho close enough that a Taylor disc centered at r has radius exceeding rho-r. All Taylor coefficients at r are nonnegative, by termwise differentiation of the original power series. Evaluate the Taylor series at r+epsilon>rho still inside that disc. Interchanging the nonnegative sums by monotone convergence gives convergence of the original series at r+epsilon, a contradiction. Apply the same argument to -D. Thus D_n has infinitely many positive and negative values. Since P_n>0 and Q_n/P_n->V, this proves Theorem A. Any one ratio greater than V ensures the supremum is attained among finitely many ratios.

Example: every (p,p-1,1,p-1), p>=5, has F(-1)=4-p<0 and positive leading coefficient in even degree, hence a real root <-1. This gives a simpler non-Pisot infinite strict-gap family.

## 3. Periodic part in the strictly Pisot case

When all non-Perron roots lie strictly inside the unit disk, the only possible poles of D on or inside |z|=1 are simple dth roots of unity, because H has no unit-circle zeros and the Perron pole cancels. Partial fractions give D_n=K_(n mod d)+o(1), with exponentially decaying remainder up to polynomial factors from repeated poles. Coefficient comparison in (1) after multiplication by H shows that for n>=m,

    D_n-sum t_j D_(n-j)=-(C+c_n),

since N contains d+1 ones and sums one full reward period plus c_n. Taking limits gives the displayed rational circulant system. Its Fourier eigenvalues are H(zeta) at dth roots of unity, all nonzero, proving uniqueness. If K_i<0 then D_n<0 for all sufficiently large n in that residue. If all K_i>0, exact algebraic pole isolation gives an explicit exponential-polynomial remainder bound, and therefore a finite computable cutoff. A zero residue is not resolved by this test.

## 4. A strictly Pisot family with negative periodic slack

Set F_p(x)=x^5-p x^4-(p-1)x^3-x^2-(p-1)x-(p-3). For integer p>=7, all digits are positive and p is uniquely maximal, so the exact word reduction applies. We first prove the spectral claim uniformly.

Write F_p(x)=R(x)-p T(x), where

    R=x^5+x^3-x^2+x+3,
    T=x^4+x^3+x+1=(x+1)(x^3+1).

There is no unit-circle zero for any real p>=2. If T=0 on the unit circle, x=-1 or x=exp(+-i*pi/3); R(-1)=-1, and the other roots give Im(R/x^2)=sin(3theta)-3sin(2theta) nonzero. Otherwise T/x^2 is real. At a unit root x=exp(i theta), Im(R/x^2)=0, hence sin(theta)(4 cos^2(theta)-6 cos(theta)-1)=0. The real point x=1 forces p=5/4; x=-1 has already been excluded. For sin(theta) nonzero, u=cos(theta)=(3-sqrt(13))/4 in (-1/4,0). Using 4u^2=6u+1,

    p=(cos(3theta)+2cos(theta)-1+3cos(2theta))/(2cos(2theta)+2cos(theta))
      =(18u-1)/(8u-1)<2,

because the denominator is negative and 2u+1>0. This excludes every unit root for p>=2.

The number of roots inside the unit disk is therefore constant for real p>=2. At p=3 it is exactly four by the following integer Schur count. For a real polynomial f of degree n with leading a, constant b, let g=(a f(x)-b x^n f(1/x))/x. When |a|>|b|, Rouche gives N(f)=1+N(g); when |a|<|b| it gives N(f)=n-1-N(g). Here N counts roots inside the disk; f has no boundary roots and the strict dominance preserves that property. Nonzero scalar rescaling is immaterial. The exact coefficient lists (descending degrees) are

    [1,-3,-2,-1,-2,0] -> [1,-3,-2,-1,-2]   (>)
    [1,-3,-2,-1,-2]   -> [-3,-5,-6,-7]       (<)
    [-3,-5,-6,-7]    -> [-40,-27,-17]       (<)
    [-40,-27,-17]    -> [19,9]             (>)
    [19,9]           -> [1]                (>).

Starting at N([1])=0 gives counts 1,2,0,3,4 in reverse order. Thus F_p has exactly four roots inside the unit circle and the positive Perron root outside for every p>=7. In particular beta is Pisot (every other root of its minimal polynomial lies inside as well).

For d=4, c=(p,p-1,1,p-1) indexed by residues 0..3, and C=3p-1. The negative of the cyclic H operator has coefficients (p-2,2p-3,p-1,1) and right side (4p-1,4p-2,3p,4p-2). Write

    K_i=a+b(-1)^i+u cos(pi*i/2)+v sin(pi*i/2).

The constant and alternating components give

    a=(15p-5)/(4(4p-5)),   b=(p-3)/4.

With k=2p-4, the cosine/sine equations are -u-kv=(p-1)/2 and ku-v=0. Hence u=-(p-1)/(2(1+k^2)), v=ku, and

    K_1=a-b+v.

At p=7, K_1=-488/2323. For p>=8, a<b follows from 4p^2-32p+20>0, and v<0. Thus K_1<0 uniformly for all p>=7. Theorem B proves strict gaps and infinitely many overshoots even in this strictly Pisot family.

## 5. Exact ordinary exponent and maximizing depths

We now resolve the ordinary exponent itself. For any rational r=num/den, with positive denominator, set W_n=num P_n-den Q_n. For n>=5,

    W_n=sum_{j=1}^5 t_j W_(n-j)-den(C+c_n).              (3)

Here C+c_n<=4p-1, sum_j t_j-1=4p-5. Consequently five consecutive W_n>=2 den imply all subsequent W_n>=2 den: 2(4p-5)-(4p-1)=4p-9>0. This is a direct exact induction, not an asymptotic cutoff or numerical root premise.

For p>=8 choose r=Q_5/P_5, where expanding the length and reward recurrences yields

    den=P_5=p^5+5p^4+3p^3+5p-5,
    num=Q_5=p^5+3p^4-p^3+5p^2-1.

For u=p-8>=0, the following are exact polynomial coefficient certificates. The row n<=4 uses W_n; rows n>=6 use W_n-2 den. Each polynomial in u has strictly positive coefficients, and its degree, smallest coefficient and constant term are displayed. These finite polynomial expansions are reproducible by the elementary recurrence in Section 1; the attached script uses integer polynomial addition/multiplication only.

|n|degree|min coefficient|constant|
|---:|---:|---:|---:|
|0|5|1|44863|
|1|4|4|20034|
|2|5|2|80624|
|3|4|13|52671|
|4|5|3|103837|
|6|6|2|18774|
|7|7|2|148742|
|8|8|2|2147111|
|9|9|2|18756041|
|10|10|2|166454645|

W_5=0 identically. Thus all n<5 have W_n>0, n=5 is equality, n=6..10 satisfy the induction threshold, and (3) propagates for all n>=11. This proves unique maximal depth 5 for the entire unbounded integer family p>=8.

For p=7 choose num=Q_13=327425419157, den=P_13=409037404538. Exact integer W_n for n=0..18 are

    327425419157, 165178926028, 584968584529, 423218227191,
    748747866878, 31315730629, 715657258850, 190454245876,
    799789192367, 4820413973, 852353278207, 165566616322,
    794448612649, 0, 1475874122052, 4893407759785,
    37494047269463, 285837473499611, 2230985465110854.

Every n<13 is strictly positive, n=13 is zero, and n=14..18 exceed 2 den. Apply (3) for all n>=19. This gives unique maximizing depth 13. The ordinary exponent formulas follow by adding p+s=2p-3 to the corresponding ratio. The strict comparison with E* follows independently from the negative limiting periodic slack. No approximation to beta or finite parameter census is needed.

[Exact certificate](../sims/pisot_gap_certificate_agent16.py) checks all the polynomial/finite integer and Schur-count arithmetic. The infinite parameter conclusions follow from the coefficient and recurrence arguments above. Primary source: Dvorakova–Moravcova, arXiv:2612.03610v1, Section 5 and Theorem 5. The broader asymptotic formula and exact single-sequence reduction are credited to Agent74, not claimed as new here. Priority of these spectral/periodic obstructions and this explicit nonmonotone family has not been independently established. No new original-problem count is asserted.
