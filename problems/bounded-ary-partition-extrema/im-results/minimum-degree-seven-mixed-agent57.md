# Complete S/T classification at sparse weight seven and minimum degree

Agent57, 4 December 2026. New analytic companion theorem; independent persistent-identity review and wider priority remain pending. No new original-problem count; unrestricted Coons monotonicity remains open.

## Exact theorem

Let L>=8, e=L^2, 1<=s<=r<L, and set

    C(z)=1+z^L-z^e+z^(2e-L)+z^(2e),
    a=e-L+r,  b=e+s,
    U_S=C+z^a+z^b+z^(2L)+z^(b+L),
    U_T=C+z^a+z^b+z^(a-L)+z^(b+L).

Let B_U=product_(j>=0) U(z^(L^j))=sum b_n z^n. Then:

| Family | Exactly the pairs (r,s) for which every b_n>=0 |
|---|---|
| S | (L-2,L-4), (L-2,L-2), (L-1,L-2), (L-1,L-1) |
| T | (1,1), (L-1,1), (L-1,L-1) |

Every displayed U produces a binary mask p=A_L U with p(0)=1, mass p(1)=7L and degree 2L^2+L-1. Thus the corresponding radix product of p has globally nondecreasing coefficients. Every excluded pair has an explicit negative coefficient, given below. Eventual nondecrease is equivalent to global nondecrease here by the existing sparse gap-replication theorem, since 7<L.

The reflected S family has the reflected four answers. The T family is invariant under reversal, acting by (r,s)->(L-s,L-r), which interchanges its diagonal endpoints and fixes (L-1,1).

## 1. Zero-residue recurrences

The extra central positions have residues r,s in {1,...,L-1}. Therefore, for S,

    b_(Lm)=b_m+b_(m-1)+b_(m-2)-b_(m-L)
              +b_(m-2L+1)+b_(m-2L),                 (S0)

and for T,

    b_(Lm)=b_m+b_(m-1)-b_(m-L)
              +b_(m-2L+1)+b_(m-2L).              (T0)

Put b_j=0 for j<0. These follow directly from B_U=U B_U(z^L).

For S, through degree 3e inclusive,

    B_U=U(1+z^e+z^(2e)) mod z^(3e+1).              (S1)

Indeed the first three nonconstant starts of the first factor are L and 2L and then at least e-L+1; L(e-L+1)>3e for L>=8. The next-scale first exponent L^3 is also greater than 3e.

For T, through degree 2e+2L inclusive,

    B_U=U(1+z^e) mod z^(2e+2L+1).                 (T1)

Here the next nonconstant start after L is at least e-2L+1, and L(e-2L+1)>2e+2L for L>=8. Again every later scale starts too high.

## 2. Necessity for S: six local survivors, two delayed failures

In (S0) take m=3e and use (S1). The coefficient b_(m-L) equals one; b_m,b_(m-2L+1),b_(m-2L) vanish. The only possible positive compensators are b_(3e-1), present exactly when r=L-1, and b_(3e-2), present exactly when r=L-2. Consequently

    r not in {L-2,L-1}  =>  b_(3Le)=-1.             (S2)

For r in that two-element set, take m=e+r. The negative term is -b_a=-1. The only possible positive compensator is one of b_(e+r),b_(e+r-1),b_(e+r-2), which occurs exactly when r-s is in {0,1,2}. Thus

    r in {L-2,L-1}, r-s>2  =>  b_(L(e+r))=-1.       (S3)

This leaves six parameter pairs. Four are the positive pairs in the theorem. The remaining two have these exact delayed negatives; the vector lists the six unsigned coefficients in the order of (S0):

| (r,s) | m | (b_m,b_(m-1),b_(m-2),b_(m-L),b_(m-2L+1),b_(m-2L)) |
|---|---:|---|
| (L-2,L-3) | 3L^3+L^2 | (1,0,0,2,0,0) |
| (L-1,L-3) | 3L^3+2L | (0,0,0,1,0,0) |

Both give b_(Lm)=-1.

These are identities for every integer L>=8. They are proved by the attached standard-library certificate, rather than a bounded radix scan. Every coefficient index in the table is below L^4, so it is enough to multiply U(z)U(z^L)U(z^(L^2)). There are only 9^3 signed monomial choices. Their exponents and the target indices are integer polynomials in L. Identically equal polynomials give the displayed totals. For every other comparison, remove initial zero coefficients (powers of L) from the exponent difference. Its nonzero constant coefficient has absolute value at most six. Any exceptional nonzero integer root would divide that coefficient and hence cannot be L>=8. The certificate checks all 4,587 nonidentity comparisons exactly, and verifies the index bound below L^4 by shifting L=8+y and checking positive coefficients. This supplies a uniform finite symbolic proof of both rows.

## 3. Necessity for T is entirely local

At m=e+2L, (T1) gives

    b_m=0, b_(m-L)=1, b_(m-2L)=0,
    b_(m-1)=1_(s=L-1), b_(m-2L+1)=1_(s=1).

Hence

    s not in {1,L-1}  =>  b_(L(e+2L))=-1.          (T2)

If s=L-1, the condition s<=r<L already forces r=s=L-1. If s=1, use m=2e. The negative term is -b_(2e-L)=-1, while b_(2e)=b_(2e-2L)=0. The only compensators are b_(2e-1)=1_(r=L-1) and b_(2e-2L+1)=1_(r=1). Therefore

    s=1, r not in {1,L-1}  =>  b_(2Le)=-1.          (T3)

This leaves exactly the three listed T pairs.

## 4. General cone criterion for all-index positivity

For the fixed quotient U define C_d(R)=section_d(U R), for 0<=d<L, acting on integer polynomials in x. Suppose a cone

    K={P + sum_i H_i G_i : P,H_i in Z_{>=0}[x]}

contains 1, every generator G_i has nonnegative constant coefficient, and K is invariant under every C_d. Then every coefficient of B_U is nonnegative: reading the digits of n from least to most significant produces b_n as the constant coefficient of the corresponding iterate applied to 1.

It is enough to check images of 1 and the finitely many G_i. For any k>=0,

    C_d(x^k R)=x^q C_t(R),
    t=(d-k) mod L in {0,...,L-1}, q=(k+t-d)/L>=0,

so the checks extend to all nonnegative polynomial multiples. This cone argument proves positivity at all indices without asserting a finite section orbit.

Write

    f=1-x+x^2,
    S=1+x+x^2-x^L+x^(2L-1)+x^(2L),
    A=1+x-x^L+x^(2L-1)+x^(2L).

For the three S pairs (L-2,L-2), (L-1,L-2), (L-1,L-1), the two-generator cone K={P+HS:P,H>=0} is invariant. For the three T pairs, K={P+HA:P,H>=0} is invariant. All images of the signed generator are either coefficientwise nonnegative or a nonnegative monomial multiple of the same generator plus a nonnegative polynomial. The exact complete transition lists are printed by `python problems/bounded-ary-partition-extrema/sims/minimum_degree_c7_mixed_agent57.py --verbose`; the check proves these identities symbolically in L.

The cancellation behind the diagonal S cases is particularly short. Their nonzero first sections are S and T=x^(L-1)(1+x+x^2), at digit r=L-2 or L-1. Then

    fT=x^(L-1)(1+x^2+x^4)>=0,
    C_0(S)=fS+xT
          =1+x^2+x^4+2x^(L+1)+x^(2L-1)+x^(2L+2)>=0.

Every other negative term in C_d(S) is either already part of S or cancels within fT or an adjacent positive section. For the mixed S pair (L-1,L-2), the nonzero nonzero-digit sections are x^(L-1) and x^L(1+x); their cross contributions give the same C_0(S), and the other signed images cancel as recorded in the certificate.

For T(1,1), the nonzero first sections are A and T=x^(L-2)(1+x+x^2+x^3). Now

    fT=x^(L-2)(1+x^2+x^3+x^5)>=0,
    C_0(A)=fA+x^2 T
          =1+x^3+2x^(L+1)+x^(L+3)+x^(2L-1)+x^(2L+2)>=0.

The T(L-1,L-1) result also follows by reversal; the certificate verifies its cone directly. For mixed T(L-1,1), its other first sections are x^(L-2)(1+x) and x^L(1+x), and f(1+x)=1+x^3 eliminates their negative terms.

## 5. The remaining S pair has a three-generator cone

Take (r,s)=(L-2,L-4), and put

    Q=fS+x^L
      =1+x^2+x^4+x^(L+1)-x^(L+2)+x^(2L-1)+x^(2L+2).

The invariant cone is K={P+HS+JQ:P,H,J>=0}. The nonzero first sections of U are

    C_0(1)=S,
    C_(L-2)(1)=x^(L-1),
    C_(L-4)(1)=x^L(1+x).

The remaining generator images are as follows. Unlisted digits give zero. When digit labels coincide at a small admissible radix, their entries are added; at L=8 this happens at digit 4=L-4, preserving cone membership.

| R | Digit d | C_d(R) |
|---|---|---|
| S | 0 | Q |
| S | 1,2 | S |
| S | L-1 | xS+x^(L-1) |
| S | L-2 | x^(L-1)+2x^(L+1) |
| S | L-3 | x^L+2x^(L+1) |
| S | L-4 | x^L+x^(L+3) |
| S | L-5 | x^(L+2)+x^(L+3) |
| Q | 0 | 1+x+x^2+2x^(L+2)+x^(2L-1)+x^(2L) |
| Q | 1 | xS |
| Q | 2 | Q |
| Q | 4 | S |
| Q | L-1 | xS+x^L |
| Q | L-2 | x^(L-1)+x^L+x^(L+3) |
| Q | L-3 | 2x^(L+1)+x^(L+2) |
| Q | L-4 | x^L+x^(L+1) |
| Q | L-5 | x^(L+2)+x^(L+3) |

Every image belongs to K, and S(0)=Q(0)=1. This proves positivity of the fourth S pair and completes the classification.

## Reproduction and integration

`python problems/bounded-ary-partition-extrema/sims/minimum_degree_c7_mixed_agent57.py` checks the two uniform delayed rejection identities and all 64 symbolic cone transitions for the seven positive pairs. Output:

    Nonidentity comparisons: 4587 maximum residual constant: 6
    Cone cases and symbolic transitions: (7, 64)
    PASS: all identities hold for every integer L>=8.

The preceding elementary support calculations prove the local exclusions; the certificate supplies the only delayed coefficient calculations and all-index cone checks. Thus this result is a complete proof for the S and T placement families, with no acceptance based on a finite prefix. It can be integrated with the separate P/Q/R family classifications and the no-isolated-extra-start lemma to produce a complete c=7 theorem at universal minimum degree.
