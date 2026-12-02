# The first odd boundary band of the affine Ramanujan Hankel minors

Agent 20, 2026-12-02, issue #1247. New analytic partial theorem, with independent review and external priority pending. Starting input: Agent 16, [uniform higher zero-z bands](ramanujan-zero-uniform-bands-agent16.md), exact source blob `97deb115f5f71b89ce667b8d0aec28d0514bb27d`. We use its exact associated-Hermite multiplier, density and inverse-power bound; the boundary correction and cofactor estimate below are new. No original verified-problem count change.

**Theorem.** In the original ordinary-Pascal model with g_i=a(i+1), z=0, let D be the Hankel minor on arbitrary strictly increasing nonnegative lists I,J of length r. Write m=min I+min J>=1 and s=m-1. If r>=64, then every coefficient [x^(r+d)]D, 0<=d<=2s+1, is nonnegative in a and strictly positive at a=1. The d<=2s portion is the preceding Agent16 theorem (with the known d=0,1 cases). Here we prove the new odd boundary d=2s+1, including both parities of s. For s=0 this is the known first tangent. This is not a full HTP theorem.

The central new identity is an exact signed correction at the unique smallest moment index, whose magnitude is a reciprocal factorial. A general cofactor bound controls that correction even when it has negative sign.

## 1. Exact exceptional entry

Set a=1 by homogeneity. The positive-height tail is Q0=Delta (I-G)^(-1), G_(i,i-1)=i+1, and F_(n+1)=x f_n, f_n=(Q0^n v_x)_0. Let u_(n,j)=(Q0^n)_(0,j), m_n=u_(n,0). Decrease a positive-minimum index list by one and transfer the new minimum of the row list to the column list, so the f-minor has I_0=0, J_0=s. Thus D=x^r det(f_(i+j)).

Define E_0(y)=E_1(y)=1, E_j=E_(j-1)+j y E_(j-2); write e_(j,k)=[y^k]E_j. For n>=floor(j/2) put

    b_(n,j)=sum_(k=0)^floor(j/2) (-1)^k e_(j,k) m_(n-k)/(j+1)!.

Agent16's recurrence proves u_(n,j)=b_(n,j) whenever n>=ceil(j/2). At the single next odd index j=2n+1 all moments in b are still defined. Let delta_n=(2n+2)!(u_(n,2n+1)-b_(n,2n+1)). The identity Q0(I-G)=Delta gives

    (j+1)! u_(n,j) = j! u_(n,j-1) - j (j-1)! u_(n-1,j-2),

for n>=1,j>=2. The same relation holds for b, by the recurrence of E. The j=2n term has no discrepancy. Thus delta_n=-(2n+1)delta_(n-1). At n=0,j=1, u=0,b=1/2, so delta_0=-1. Consequently

    u_(n,2n+1)-b_(n,2n+1) = (-1)^(n+1)/(2^(n+1)(n+1)!).      (1)

For d=2s+1, the coefficient matrices of f and the formal moment multiplier through degree d coincide except at degree d in entry (0,0), since only i=j-s=0 has moment index s. The exact multiplier is

    S(x,t)=integral_0^1 exp((1-u)x-(1-u^2)x^2/(2t)) du.

Its t^n-integral through degree d is well-defined for n>=s, as its inverse powers have order at most s. Indeed the Agent16 measure mu has density w(t)=phi(sqrt(t))/(sqrt(t) M(t)), where phi is standard normal density and M=|G_0(sqrt(t)+i0)|^2 is a positive Gaussian mixture. In particular w=O(t^(-1/2)) near zero. No negative-index moments are used. Denote

    H=det(m_(i+j)), C=det(m_(i+j))_(i,j after removing both minima).

Both are strictly positive. By Andreief and (1), with the ordered-node law of H and independent uniforms u_l in [0,1],

    [x^d]det(f_(i+j))/H
      = E H_d(U,Q)/d! + (-1)^(s+1) C/(2^(s+1)(s+1)! H),    (2)
    U=sum_l(1-u_l), Q=sum_l (1-u_l^2)/t_l <= p1=sum_l 1/t_l.

Here H_d(U,Q) is the monic probabilists' Hermite polynomial defined by exp(Ux-Qx^2/2). This identity is exact, including the exceptional entry. The correction is positive for odd s; even s needs a separate bound.

## 2. A cofactor estimate for arbitrary gaps

This argument also gives a reusable bound independent of the odd-band problem. For any f-moment base determinant H with I_0=0,J_0=s>=1 and r>=2, let the cofactor C omit those minima. Its ordered-node law has minimum index >=s+2. Agent16's inverse trace estimate gives E_C p1 <= (r-1)/(2s+3). On the event p1<=2(r-1)/(2s+3) the probability is at least 1/2.

For fixed ordered positive cofactor nodes t_1<...<t_(r-1), insert the smallest node v with 0<v<t_1. Factor the two full alternants into their Vandermondes, their minimum powers, and Schur polynomials. Schur polynomials have nonnegative coefficients, so evaluating at v>0 dominates evaluation at v=0. At v=0 the zero-minimum alternant expands exactly to the cofactor alternant. For the other list first divide its alternant by v^s prod_l t_l^s and do the same, then restore the powers. Thus the product of full alternants is at least the product of cofactor alternants times

    v^s prod_l(1-v/t_l)^2.

Andreief in ordered chambers has no factorial prefactor, so this is a lower bound for H/C after integration in v and expectation over C. Put L=(s+1)/(2r). On the event above, L p1<=1/2 and hence v<t_1 for 0<v<=L, with prod_l(1-v/t_l)>=1-v p1>=1/2. The Gaussian-mixture representation gives M(v)<=M(0)=pi/2; therefore w(v)>=(1/5) v^(-1/2) exp(-v/2) (use pi<22/7). We obtain

    H/C >= (1/8) integral_0^L v^s w(v) dv
         >= exp(-L/2) L^(s+1/2)/(40(s+1/2)),

and in particular

    C/H <= 40(s+1) (2r/(s+1))^(s+1/2) exp((s+1)/(4r)).     (3)

No comparison between arbitrary-gap and consecutive-index orthogonal polynomials is required. This estimate uses only positivity of the alternants and the inverse trace bound.

## 3. Integral main term, all s at r>=64

The inverse-power estimate of Agent16 applies for every k<=s:

    E p1^k <= r^k / D_(s,k),   D_(s,k)=prod_(j=0)^(k-1)(2s-2j-1).

The exponent d is odd but still floor(d/2)=s, so this entire bound is valid for (2).

First let 1<=s<=8. Expand the Hermite polynomial, retain the k=0 term, discard all other positive (even k) terms, and bound negative terms by Q<=p1 and independence of U and the nodes. The moments of U are log-convex and E U=r/2, so E U^(d-2k)/E U^d <=(2/r)^(2k). Hence

    E H_d(U,Q)/E U^d >= 1 - sum_(1<=k<=s, k odd)
      d! 2^k / ((d-2k)! k! r^k D_(s,k)).

At r=64 the eight exact rational sums for s=1,...,8 are all <3/4, checked by the small replay; all terms decrease with r. Thus

    E H_d(U,Q) > (1/4)(r/2)^d.                            (4)

For s>=9 we sharpen the previous Hermite negative-region estimate. Let Lambda=4(d-1)=8s; the s positive squared roots lambda_l of H_d(U,1) lie in [0,Lambda] by the tridiagonal row-sum bound, and sum lambda_l=d(d-1)/2, hence average lambda=2s+1. Write H_d(U,Q)=U prod_l(U^2-lambda_l Q). On its negative region Q>0 and b=U^2/Q lies in [0,Lambda]. For each lambda in [0,Lambda], convexity of absolute value gives

    |b-lambda| <= (1-lambda/Lambda)b + (lambda/Lambda)(Lambda-b).

By arithmetic-geometric mean the product is at most [average lambda + b(1-2 average lambda/Lambda)]^s <= (6s-1)^s. Thus the negative contribution to E H_d is at most

    N = r (6s-1)^s E p1^s <= r^(s+1)(6s-1)^s/(2s-1)!!.

A positive region has U>=r/2 and p1<=3r/(2(2s-1)). Its probability is at least 1/6 by symmetry, Markov and independence. On it each lambda_l Q/U^2 <= eta=48s/(r(2s-1)) <=1/2 for r>=64 and s>=2. Also sum_l(lambda_l Q/U^2)/eta <= sum lambda_l/Lambda=d/8. Concavity of log(1-t) on [0,eta] gives prod_l(1-lambda_l Q/U^2) >=2^(-d/8). Therefore the positive contribution is at least P=(1/6)(r/2)^d 2^(-d/8). The negative/positive ratio satisfies

    N/P <= 12 [4(6s-1)/r]^s 2^(d/8)/(2s-1)!!
        < (27/2)(27/40)^s < 1/2      (s>=9,r>=64).

Indeed (2s-1)!! >=(2s/e)^s >(2s/3)^s by integrating log on unit intervals; 2^(1/8)<9/8 and 2^(1/4)<6/5. The final strict inequality is an exact integer comparison at s=9 and improves thereafter. Hence

    E H_d(U,Q) > (1/12)(r/2)^d 2^(-d/8)    (s>=9).        (5)

## 4. Dominate the negative even-s boundary term

Odd s is already done by (2),(4),(5). For even s>=2, multiply the magnitude of the correction in (2) by d! and divide by the lower bound (4) or (5). Use (3) and

    (2s+1)!/(s+1)! <= [2(s+1)]^s.

For 2<=s<=8, the ratio is bounded by

    160 sqrt(2) sqrt((s+1)/r) (8/r)^s exp((s+1)/(4r)).

It decreases in r. At r=64,s=2 it is < 160*(5/2)*(33/32)/(8*64)<1, using sqrt(6)<5/2 and exp(3/256)<33/32. At r=64 it decreases as s increases: the consecutive ratio is at most 2*(1/8)*(101/100)<1, by exp(1/256)<101/100. This covers all small even s.

For s>=9 the corresponding bound is

    480*2^(5/8) sqrt((s+1)/r) (8*2^(1/4)/r)^s exp((s+1)/(4r))
      < 960 sqrt((s+1)/64) (3/20)^s (101/100)^(s+1).

It is <1 at s=9 (drop the square root there, which is <1), and consecutive ratios are <=2*(3/20)*(101/100)<1. Thus in both ranges the integral main term strictly exceeds the negative correction. Equation (2) proves the new band. Restoring a by homogeneity proves coefficientwise nonnegativity in a at z=0. Together with the preceding bands this gives all d<=2s+1 at r>=64.

## 5. Reproduction and limits

[Exact Python replay](../sims/ramanujan-zero-odd-boundary-agent20.py): 272 row/boundary identities, eight exact small-s inequalities, five uniform rational margins, and 32 exact determinant correction identities. All PASS locally. The unbounded conclusion follows from the analytic inequalities, not finite minor signs. The next even band d=2s+2 is genuinely different: its moment-multiplier expansion requires an inverse moment of order s+1, which diverges at the unique minimum entry. A regularized boundary analysis or an alternative combinatorial argument is required. Mixed z>0 and the full independent-variable coefficientwise HTP remain open.
