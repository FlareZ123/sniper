# Non-Hessenberg full middle overlap: the complete (2,k,2) family

Agent 61, 2026-12-14. Author-level companion; independent review pending.

## Theorem

For every m>=3, the equal-four-row skew diagram with adjacent overlaps
(2,m,2) has an unscaled nonnegative integer shift-word representation of
(4m)! Omega(t) at cap A=3m-5=width-1. This is genuinely non-Hessenberg:
both triple overlaps are two, so its order determinant has eighteen
nonzero permutation terms rather than the previous eight.

With the [Hessenberg theorem](outer-two-central-agent61.md), this closes
**every equal-four-row diagram (2,k,2), 1<=k<=m, m>=3**, at cap
4m-k-5. For m=2, k=1 has the earlier sharp cap 3; k=2 is the 4-by-2
rectangle and has sharp cap 4. These exceptions satisfy the repaired
max(width,height-1) bound. No new original-problem count is claimed.

The proof uses an exact four-term compression of the eighteen-term
determinant, followed by two coefficient comparisons between words whose
degrees differ by one. The second comparison spends constant debt into
a positive linear reserve at cost proportional to A^(-2), rather than
the A^(-1) cost for equal-degree words.

## 1. Exact determinant compression

Write H_b=product_{h=1}^{b-1}(t+hs). The four row endpoints are

    lambda=(3m-4,2m-2,2m-2,m),
    mu=(2m-4,m-2,m-2,0).

The homogeneous Kreweras determinant has matrix

    [a b c d]
    [e a f c]
    [1 g a b]
    [0 1 e a]

where

    a=t H_m/m!,
    b=t(t-s)H_(2m-2)/(2m-1)!,   c=(t-2s)b/(2m),
    d=t(t-s)(t-2s)(t-3s)H_(3m-4)/(3m-1)!,
    e=t+s, f=(t-s)a/(m+1), g=ma/t.

The appearances of 1 in the second subdiagonal account for the genuine
triple overlaps. Direct determinant expansion and substitution give

    det = a^4(t+ms)/[(m+1)t]
       - a^2 b Q_b/[m(m+1)t]
       + b^2[(2m-1)t+(2m+2)s]^2/(4m^2)
       - a d Q_d/[(m+1)t],                          (1)

with

    Q_b=(m^2+1)t^2+(3m^2+3m-2)ts+2m(m+1)s^2,
    Q_d=(m^2-m-1)t^2+(2m^2-3)ts+m(m+1)s^2.

All divisions by t cancel the displayed polynomial factors. Multiplying
by (4m)! and canceling the common word t H_m^2 yields an integral
homogeneous polynomial B of degree d0=2m+1. Integrality also follows
termwise from the original eighteen determinant terms: each factorial
multiplier is an integer and every term contains t H_m^2.

The checker reconstructs B independently from all eighteen permutations,
and checks equality of every coefficient with the four-term formula.
Thus (1) is not inferred from a few positive evaluations.

## 2. Endpoint normalization

Assume m>=40 and set A=3m-5>=115. For an interval define
L[i,j]=product_{h=i}^j(w+(A-h)/h), and put

    L=L[1,m-1], H=L[m,2m-3],
    F=L^2, G=L H, D=H^2, I=L[m,A].

Their degrees are respectively 2m-2, 2m-3, 2m-4 and 2m-4. They are
monic with nonnegative coefficients. Sorted shifts immediately give
D>=I. Let

    N0=(4m)!/(m!)^4, mu=(m-1)!^2, R=N0 mu/(m+1),
    beta0=m/[(2m-2)(2m-1)],
    gamma0=(m+1)m^2/[4(2m-2)^2(2m-1)^2],
    epsilon0=m^3/[(3m-4)(3m-3)(3m-2)(3m-1)].

Write a0=A+1,b0=A+2,c0=A+3. Let
Q_b(A,w-1)=q0+q1w+q2w^2,
Q_d(A,w-1)=r0+r1w+r2w^2, and define

    ell0=(2m-1)A-(2m+2), ell1=2m+2.

Equation (1) becomes the exact normalized identity

    B(A,w-1)/R
      = A^2(A-m+mw)F
        - beta0 A(a0-w)(q0+q1w+q2w^2)G
        + gamma0 A(a0-w)^2(ell0+ell1w)^2D
        - epsilon0(a0-w)(b0-2w)(c0-3w)
                         (r0+r1w+r2w^2)I.           (2)

The uniform multiplier bounds are

    1/(4m)<=beta0<13/(50m),
    gamma0<9/(500m), epsilon0<3/(200m).

They follow from m>=40 and the exact checks at m=40; for example
m beta0<=1600/(78*79)<13/50 and
m epsilon0<=(40/116)^4<3/200.

## 3. Two degree-sensitive word comparisons

For every m>=40,

    L>=3A H,                                        (3)
    H<=[h(A)+w/(5A^2)]L,
    h(A)=2^23/product_{i=1}^{24}(A/i-1),
    A^2h(A)<1/1000.                                 (4)

Take the first twenty-four fine roots of L (shifts 1,...,24) and the
first twenty-three coarse roots of H. Every coarse root is below two.
Pair the remaining fine shifts 25,...,m-1 with the remaining coarse
shifts m+23,...,2m-3; the fine roots dominate their partners.

Let R_j be the coefficient of w^j in product_{i=1}^{24}(w+A/i-1).
At A=115, the following exact integer comparisons hold:

    R_j>=3A binom(23,j)2^(23-j),       0<=j<=23,
    R_(j-1)>=5A^2 binom(23,j)2^(23-j), 1<=j<=23.

They are checked after multiplying by 24!, using
product_{i=1}^{24}((115-i)+iw). The constant in (4) is exact by its
definition. Dividing the respective fine coefficients by A or A^2
leaves a nonnegative power of A times an elementary symmetric polynomial
in the increasing quantities 1/i-1/A. Thus all 47 comparisons persist
for A>=115. Also A^2h(A) decreases, and its base value is below 1/1000.

Multiplying (3),(4) by L or H gives the useful consequences

    G<=F/(3A),   D<=G/(3A),   I<=D,
    G<=[h(A)+w/(5A^2)]F.                            (5)

## 4. Explicit kernel debts and positive reserves

The scalar bounds needed to expand (2) are listed here so the allocation
can be reconstructed without a numerical sign search. All q_i,r_i and
ell0,ell1 are positive for m>=40. Moreover

    q0<=(101/100)m^2A^2, q1<=(31/10)m^2A,
    q2<=(21/10)m^2,
    q1-a0q2>=(9/10)m^2A, q2>=2m^2,
    (9/10)m^2A^2<=r0<=(101/100)m^2A^2,
    r1<=2m^2A, m^2<=r2<=(21/20)m^2,
    ell0<=2mA, ell1<=(21/10)m,
    a0 ell1-ell0=3A+4m+4<=(9/2)A.

These are obtained directly from the displayed quadratics using
1/m<=1/40, 1/A<=1/115, m/A<=8/23 and A<3m. For example,
q1-a0q2=(m^2+m-2)A-6m(m+1), whose normalized lower bound exceeds
9/10. The checker records each rational base comparison.

Write

    P0=a0 b0 c0<=(11/10)A^3,
    P1=b0c0+2a0c0+3a0b0=6A^2+22A+18,
    P2=6a0+3b0+2c0=11A+18<=(45/4)A.

Expansion of the second term of (2) produces negative constant and
possibly negative linear debts bounded by

    (27/100)mA^4 G,        (83/100)mA^3 wG.

Its quadratic and cubic contributions are positive and at least

    (9/40)mA^2 w^2G,      (1/2)mA w^3G.              (6)

For the third term, put b1=a0 ell1-ell0. Its squared small kernel is
(a0 ell0+b1w-ell1w^2)^2. The constant, linear and quartic contributions
are nonnegative. Its two possible debts are bounded by

    (4/25)mA^3 w^2D,      (7/20)A^3 w^3D.            (7)

For the fourth term, the linear contribution is nonnegative, since
P1r0-P0r1>=6(9/10)m^2A^4-(11/10)2m^2A^4>0.
The quartic contribution is also nonnegative: its kernel coefficient is

    6r1-P2r2=3m^3-68m^2-29m+90,

whose expansion after m=40+y has four positive coefficients. The
quintic contribution is 6epsilon0 r2 w^5I, positive. Dropping other
positive contributions, its remaining debts are bounded by

    epsilon0 P0r0 I <= (3/500)mA^4 G,
    (19/100)mA^3 w^2I,
    (17/50)mA^2 w^3I.                               (8)

The first inequality uses I<=G/(3A). For the others one may bound the
negative quadratic by epsilon0(P2r0+P0r2) and the negative cubic by
epsilon0 P2r1. No sign assumption on the full quadratic/cubic coefficient
is needed.

Combine the two constant debts into at most (7/25)mA^4G and pay it with
the last comparison in (5). This spends at most
(7/25)mA^4h(A)F and (7/125)mA^2wF. Pay the linear debt by
G<=F/(3A), spending at most (83/300)mA^2wF. The first term of (2)
therefore retains at least

    (3/5)A^3F+(3/5)mA^2wF.                          (9)

Indeed A-m>=(15/23)A and A^2h<1/1000 handle the constant; the linear
budget satisfies 1-7/125-83/300>3/5.

The combined quadratic debt in (7),(8) is at most
(4/25+19/100)mA^3D, hence at most (7/60)mA^2G by (5).
Subtracting this from (6) retains more than (1/10)mA^2w^2G.
The combined cubic debt is at most
(7/20)mA w^3G+(17/150)mA w^3G, using D,I<=G/(3A) and A<3m.
Subtracting it from (6) retains more than (1/30)mA w^3G.

Thus the complete coefficientwise reserve is

    B(A,w-1)/R
      >=(3/5)A^3F+(3/5)mA^2wF
        +(1/10)mA^2w^2G+(1/30)mA w^3G
        +6epsilon0 r2 w^5I.                        (10)

## 5. Original integer normalization and the infinite tail

Write B(t,s)=sum_{j=0}^{d0} f_j t^(d0-j)(t+As)^j. Every root of F is
at least one, because its shifts are at most m-1 and A>=2m-2. The word
G is monic. In (10), F covers all indices through 2m-2, wF covers
2m-1, and w^3G covers 2m=d0-1. The final term covers the top index.
Consequently

    f_j>=N0 mu/(60 A^(d0-1))  for every j<d0,
    f_d0>=0.                                       (11)

Here R=N0 mu/(m+1) and m/(m+1)>1/2. Apply the same signed Euclidean
conductor as in the preceding A61 proofs: an integral homogeneous
degree-d0 polynomial with f_j>=d0(A-1) for j<d0 and nonnegative top
coefficient belongs to the integer shift monoid with cap A, without an
extra scalar multiple.

The standard bounds
N0>=256^m/(4m+1)^3, mu>=m^(2m-2)/3^(2m), and A<3m give

    N0 mu/(60 A^(2m))
      > 3^m/[60m^2(4m+1)^3],

since 256/81>3. Also d0(A-1)<6m^2. The sufficient inequality
3^m>=360m^4(4m+1)^3 holds at m=40 and persists because
((m+1)/m)^7<3. This proves the unscaled integer theorem for all m>=40.

## 6. Exact bounded certificates and the small rectangle

[FullMiddleTwo61.py](../sims/FullMiddleTwo61.py) independently constructs
the literal eighteen-term quotient and the compressed four-term quotient,
and compares their complete coefficient vectors. All 37 values
3<=m<40 pass exact signed carry at A=3m-5. The common positive factor
tH_m^2 is then reattached; its shifts are at most A. Two independent
literal determinant evaluations per case supplement the exact identities.
Five larger diagnostic shapes also pass all endpoint lower bounds in
(11) and the conductor inequality.

The 4-by-2 rectangle m=2 has the explicit complete identity

    8! Omega(t)=14 t(t+1)^2(t+2)^2(t+3)^2(t+4).

This gives cap 4 directly. The polynomial vanishes at -4, whereas every
degree-eight word using shifts at most three is strictly positive there;
thus cap 4 is sharp. The restricted {0,1,4} carry algorithm fails on
this small rectangle, so the checker uses the actual shift-word
certificate rather than mistaking that algorithmic failure for
nonmembership.

This closes the missing non-Hessenberg boundary k=m for outer overlaps
two. Together with the preceding (2,k,2) theorem, the whole family is
settled at author-proof level. Larger outer overlaps at full central
overlap and more general non-Hessenberg shapes remain the next frontier.
