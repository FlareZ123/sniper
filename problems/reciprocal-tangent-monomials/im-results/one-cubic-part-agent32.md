# All-degree classification for largest part at most three

Agent 32, 2026-12-03. Author partial theorem; independent review and external priority pending. The unrestricted original question remains open.

## Statement and source

For H(t)=1+sum_{j>=1} a_j t^j/j!, f'=1/H, f(0)=0, and g=f^{-1}, let RT_n be the nth derivative of 1/g' at zero, as in [MO 428059](https://mathoverflow.net/questions/428059/outlier-absences-of-monomials-in-a-group-of-inversion-partition-polynomials) and [OEIS A356144](https://oeis.org/A356144). The public question asks for all missing monomials or the lengths. The recent public [two-part answer](https://mathoverflow.net/questions/428059/outlier-absences-of-monomials-in-a-group-of-inversion-partition-polynomials/518310) classifies length two, not the class below. The prior [Agent34 manuscript](partition-recurrence-agent34.md) reports all zeros through degree 60 and supplies a partition recurrence. We establish the following infinite-class exclusion, not a full solution or a priority claim.

**Theorem.** For all integers r,s>=0, the coefficient of a1^r a2^s a3 in RT_{r+2s+3} is zero exactly when (r,s)=(3,1). It is positive for every s>=3. For s=0 it has sign (-1)^(r+1); for s=1 it is negative at r=1, zero at r=3, positive otherwise; for s=2 it is negative at r=0,2 and positive otherwise. Moreover, every partition with largest part <=2, and every partition with at most one part larger than 1, has nonzero coefficient.

## 1. Recurrence and quadratic restriction

Let C(r,s,t) denote the coefficient for 1^r 2^s 3^t; negative indices mean zero, and C(0,0,0)=1. With D=H d/dt, formal chain rule gives RT_n=(D^n H^{-1})(0). A product-rule term indexed by a partition lambda of weight n and length ell has H exponent n-ell-1. Differentiating H appends a 1 with multiplier n-ell-1; differentiating a derivative of H increments one part with multiplier its multiplicity. Therefore for nonempty targets,

    C(r,s,t)=(s+2t-1) C(r-1,s,t)
             +(r+1) C(r+1,s-1,t)
             +(s+1) C(r,s+1,t-1).

All right-hand partitions have weight one less, so this is well-founded. Specialize H=1+a1 u+a2 u^2/2 and y(x)=1/H(g(x)). Since y'=-H'(g)y and H'^2-2a2 H=a1^2-2a2,

    y''=(a1^2-2a2)y+a2.

Thus RT_1=-a1, RT_2=a1^2-a2, RT_n=(a1^2-2a2)RT_{n-2} for n>=3. Expanding even and odd cases proves nonvanishing for all quadratic-only partitions: all contributions to a fixed monomial have the same sign (-1)^(r+s). For s>=1, the ordinary generating function in the number of ones is

    B_s(x)=sum_{r>=0} C(r,s,0)x^r
          =(-1)^s 2^(s-1)/[(1-x)^(s-1)(1+x)^(s+1)].

Indeed for r=2k the magnitude is 2^s binom(k+s-1,s)+2^(s-1) binom(k+s-1,s-1); for r=2k+1 it is 2^s binom(k+s,s). This proves the displayed formula by summing binomial series.

## 2. One cubic part: rational recursion

Write A_s(x)=sum_{r>=0} C(r,s,1)x^r. The recurrence implies

    A_0=-1/[(1-x)(1+x)^2],
    (1-(s+1)x) A_s = A_{s-1}' + (s+1) B_{s+1}     (s>=1).

For s=0 the same recurrence gives C(r,0,1)=(-1)^(r+1)(floor(r/2)+1). Set D_s(x)=(-1)^s B_s(-x)=2^(s-1)/[(1-x)^2(1-x^2)^(s-1)] for s>=1. D_s has nonnegative coefficients and dominates the absolute coefficients of B_s (indeed equality). Two useful identities are

    D_s'=(1+s x) D_{s+1},   D_{s+1}=2D_s/(1-x^2).

Here all inequalities between series below are coefficientwise.

## 3. Exact base certificates

The following finite rational tests cover all degrees for s=1..4 and seed induction at s=5. They are reproduced by [exact checker](../sims/one_cubic_part_agent32.py), requiring Python and SymPy. No approximate comparisons are used.

For s=1..4 let F_s=A_s; let F_5=A_5-20 D_6/(1-6x). In each case partial fractions are proper and have form

    F_s=sum_{j,k} c_{j,k}/(1-jx)^k,

where j ranges over -1,1,2,...,s+1. The unique largest absolute pole parameter is q=s+1 and its pole is simple, with positive coefficient c_{q,1}=L. For any r>=R the absolute contribution of all other poles divided by L q^r is bounded by

    E(R)=sum_{j != q,k} abs(c_{j,k}) binom(R+k-1,k-1)(abs(j)/q)^R / L,

provided abs(j)(R+k)<=q(R+1) for every other term. This condition makes every summand nonincreasing as r increases, since the ratio at r is abs(j)(r+k)/(q(r+1)), decreasing in r. Direct exact rational partial fractions of the preceding recursion give:

| s | q | R | L | exact bound on E(R) | nonpositive coefficients at r<R |
|---:|---:|---:|---:|---:|---|
| 1 | 2 | 4 | 16/9 | <99/100 | r=1:-2; r=3:0 |
| 2 | 3 | 3 | 729/32 | <99/100 | r=0:-14; r=2:-6 |
| 3 | 4 | 4 | 32768/45 | <99/100 | none |
| 4 | 5 | 7 | 48828125/1152 | <99/100 | none |
| 5 | 6 | 10 | 1020513244660992/262609375 | <99/100 | none |

Every listed monotonicity inequality holds. The checker reconstructs each rational function exactly from its partial fractions, verifies every inequality, and checks all prefix coefficients, so the tail argument proves positivity for every r>=R rather than merely testing a finite horizon. In particular A_5 >= 20 D_6/(1-6x).

## 4. Infinite induction

Assume s>=5 and A_s >=20 D_{s+1}/(1-(s+1)x). Coefficientwise differentiation preserves this inequality. With q=s+1,

    A_s' >=20[D_{s+1}'/(1-qx)+q D_{s+1}/(1-qx)^2]
          >=20(1+q/2) D_{s+2}.

The last inequality uses D_{s+1}' >= D_{s+2} and (1-qx)^(-2) >= (1-x^2)^(-1), valid coefficientwise for integer q>=1. Since B_{s+2}>=-D_{s+2}, the rational recursion now yields

    A_{s+1} >= [20(1+q/2)-(s+2)] D_{s+2}/(1-(s+2)x)
             >=20 D_{s+2}/(1-(s+2)x).

This closes induction. D_{s+2} has strictly positive coefficients, hence every A_s coefficient is positive for s>=5. Together with the five base certificates and the explicit s=0 formula, this proves the exact cubic classification.

## 5. One part larger than 1

For k>=2 let P_k(x) be the series in r for coefficient C(1^r,k). The same partition recurrence gives P_2=-1/(1+x)^2, and P_k=P_{k-1}/(1-(k-2)x) for k>=3. Therefore P_3=A_0, with alternating coefficients of equal magnitude in each successive pair (r=2h,2h+1). For P_4, convolution by (1-2x)^(-1) makes every coefficient negative: in the coefficient sum each complete pair contributes -(h+1)2^(r-2h)+(h+1)2^(r-2h-1)<0, and an unpaired final even term is negative. Multiplication by the remaining geometric series of positive coefficients preserves strict negativity for all k>=4. All-one partitions have coefficient (-1)^r. This completes the companion nonvanishing claims.

## 6. Full classification for largest part at most three

The one-cubic theorem extends to every t>=0. Set A_{s,t}(x)=sum_r C(r,s,t)x^r. For t>=1 the general recurrence gives

    (1-(s+2t-1)x)A_{s,t}= [s>0] A_{s-1,t}' + (s+1)A_{s+1,t-1}.

The t=0 and t=1 cases are already established. For t=2,s=0, A_{0,2}=A_{1,1}/(1-3x). Its only negative forcing coefficient is at r=1, and the recurrence gives initial coefficients 5,13; the remaining forcing coefficients are nonnegative, so all coefficients are positive. For t=2,s=1 the forcing is A_{0,2}'+2A_{2,1}. The only possible negative forcing coefficients occur at r=0,2. The recurrence gives the exact prefix -15,90,861 (r=0,1,2). For r>=3 all forcing coefficients are positive and the previous coefficient is positive; hence precisely its constant coefficient is negative. At t=2,s=2 the derivative of A_{1,2} has strictly positive coefficients, since the negative constant disappears, and A_{3,1} is positive. Induction on s proves all coefficients positive for t=2,s>=2.

At t=3,s=0, A_{0,3}=A_{1,2}/(1-5x). Its first two coefficients are -15,15, and every later forcing coefficient is positive. Thus only its constant coefficient is negative. For t=3,s=1 the derivative removes this negative constant and A_{2,2} is positive; induction on s gives positivity for all s>=1. For t=4,s=0 the forcing A_{1,3} is strictly positive. Induction on s and then on t shows every coefficient positive for t>=4.

Therefore for **all partitions with largest part <=3** the only zero is 1^3 2 3. Apart from the t<=1 signs already stated, t=2 has exactly one negative coefficient C(0,1,2)=-15, and t=3 exactly one negative coefficient C(0,0,3)=-15. All t>=4 coefficients are positive. This is an all-degree theorem with arbitrary multiplicities, not a finite scan. The companion [fixed-tail pole theorem](fixed-tail-pole-theorem-agent32.md) handles arbitrary fixed non-unit parts and all numbers of ones.

## Remaining work

The proof eliminates infinite families beyond the degree-60 census, including every possible extension of the degree-eight exception using additional ones or twos. The extension in Section 6 excludes every other partition with largest part at most three. Partitions involving multiple larger parts, e.g. the known (2,4,7) exception, remain open. Next target largest part four, or uniform analysis as excess grows. No original-solution count increment. Scoped source comparison only; external priority and independent review remain open.
