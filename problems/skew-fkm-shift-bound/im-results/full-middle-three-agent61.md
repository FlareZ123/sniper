# Full central overlap with outer overlap three

Agent 61, 2026-12-14. Author-level companion; independent review pending.

## Theorem

For every m>=4, the equal-four-row skew diagram with adjacent overlaps
(3,m,3) has a nonnegative integer shift-word representation of
(4m)! Omega(t) at cap A=3m-7=width-1, with no extra scalar multiplier.
The remaining m=3 case is the 4-by-3 rectangle and has sharp cap 5.
Thus this entire symmetric full-middle family satisfies the repaired
max(width,height-1) bound. This is a new non-Hessenberg companion
result, not a new original-problem count.

The new feature relative to [outer overlap two](full-middle-two-agent61.md)
is the removal of the shift-two factor from both fine endpoint words.
The remaining large-root comparison still supplies enough reserve,
provided its constant transfer is adjusted from 1/(5A^2) to 1/(4A^2).
The squared-kernel cubic must retain its actual A^2 size; weakening it
to A^3 would overspend the cubic budget in this family.

## 1. Exact polynomial and its four-term compression

Write H_b=product_{h=1}^{b-1}(t+hs). The row endpoints are

    lambda=(3m-6,2m-3,2m-3,m),
    mu=(2m-6,m-3,m-3,0).

For m>=4 the homogeneous order determinant is

\[
\det\begin{pmatrix}
a&b&c&d\\ e&a&f&c\\ h&g&a&b\\ 0&h&e&a
\end{pmatrix},
\]

where

    a=t H_m/m!,
    b=t(t-s)H_(2m-3)/(2m-2)!,
    c=(t-2s)b/(2m-1),
    d=t(t-s)(t-2s)(t-3s)H_(3m-6)/(3m-3)!,
    e=(t+s)(t+2s)/2, h=t+2s,
    f=(t-s)a/(m+1), g=ma/t.

There are eighteen nonzero permutation terms. The generic determinant
compression in `FourTermIdentity61.lean`, followed by substitution,
gives

    det = a^4(t+ms)/[(m+1)t]
      - a^2 b(t+2s)Q_b/[(m+1)(2m-1)t]
      + b^2(t+2s)^2[(2m-3)t+(2m+3)s]^2/[4(2m-1)^2]
      - a d(t+2s)^2Q_d/[4(m+1)t],                 (1)

with

    Q_b=(m^2-2m+3)t^2+(3m^2+2m-7)ts+2m(m+1)s^2,
    Q_d=(m^2-3m)t^2+(2m^2-2m-8)ts+m(m+1)s^2.

Divisions by t cancel the displayed polynomial factors. Every original
determinant term contains the common positive word

    C=t H_m^2(t+2s)^2.

Multiplication by (4m)! makes each original factorial multiplier an
integer. Consequently B=(4m)!det/C is an integral homogeneous
polynomial of degree d0=2m-1. The checker independently forms all
eighteen permutation products, cancels C term by term, and compares
the complete quotient coefficient vector with (1).

## 2. Endpoint normalization and word comparisons

Assume m>=80, so A=3m-7>=233. For an interval let
L[i,j]=product_{h=i}^j(w+(A-h)/h), and define

    L=L[1,1]L[3,m-1], H=L[m,2m-4],
    F=L^2, G=L H, D=H^2, I=L[m,A].

Their degrees are 2m-4,2m-5,2m-6,2m-6, respectively. All are monic
with nonnegative coefficients, and sorted shifts give D>=I. Set

    N0=(4m)!/(m!)^4, mu=(m-1)!^2/4, R=N0 mu/(m+1),
    beta=2m^2/[(2m-3)(2m-2)(2m-1)],
    gamma=(m+1)beta^2/4,
    epsilon=m^3/[(3m-6)(3m-5)(3m-4)(3m-3)].

Let a0=A+1,b0=A+2,c0=A+3. Write
Q_b(A,w-1)=q0+q1w+q2w^2,
Q_d(A,w-1)=r0+r1w+r2w^2, and put

    ell0=(2m-3)A-(2m+3), ell1=2m+3.

The exact normalization of (1) is

    B(A,w-1)/R
      =A^2(A-m+mw)F
       -beta A(a0-w)(q0+q1w+q2w^2)G
       +gamma A(a0-w)^2(ell0+ell1w)^2D
       -epsilon(a0-w)(b0-2w)(c0-3w)
                               (r0+r1w+r2w^2)I.    (2)

The multiplier estimates are

    1/(4m)<=beta<13/(50m),
    gamma<9/(500m), epsilon<3/(200m).

For the first upper bound, check
2*80^3/(157*158*159)<13/50; each denominator normalized by m
increases with m. The second follows from gamma=(m+1)beta^2/4.
For the last use m epsilon<=(m/(3m-6))^4, maximized at m=80.

The two necessary word comparisons are

    L>=3A H,
    H<=[h(A)+w/(4A^2)]L,
    h(A)=2^23/product_{i in J}(A/i-1),
    J={1,3,4,...,25},  A^2h(A)<1/1000.             (3)

To prove them, take the twenty-four fine roots indexed by J and the
first twenty-three coarse roots of H, all less than two. The remaining
fine shifts 26,...,m-1 pair below the remaining coarse shifts
m+23,...,2m-4. Let R_j be the coefficient of w^j in the selected fine
polynomial. At A=233, exact integer arithmetic gives

    R_j>=3A binom(23,j)2^(23-j),       0<=j<=23,
    R_(j-1)>=4A^2 binom(23,j)2^(23-j), 1<=j<=23.

Multiply by product J=25!/2 to obtain the integer checks in the script.
Each R_j/A or R_(j-1)/A^2 is a nonnegative power of A times an
elementary symmetric polynomial in the increasing numbers 1/i-1/A.
Thus all forty-seven comparisons persist. The constant term of the
second comparison is handled by the definition of h; A^2h decreases
and its base value is below 1/1000. In particular,

    G<=F/(3A), D<=G/(3A), I<=D,
    G<=[h(A)+w/(4A^2)]F.                            (4)

## 3. Complete kernel budget

All q_i,r_i,ell0,ell1 are positive for m>=80. Direct substitution gives
the following uniform estimates:

    q0<=(101/100)m^2A^2, q1<=(31/10)m^2A,
    q2<=(21/10)m^2, q2>=2m^2,
    q1-a0q2>=(9/10)m^2A,
    (9/10)m^2A^2<=r0<=(101/100)m^2A^2,
    r1<=2m^2A, m^2<=r2<=(21/20)m^2,
    ell0<=2mA, ell1<=(21/10)m,
    a0 ell1-ell0=6A+4m+6<=(15/2)A.

For example q1-a0q2=(m^2-7)A-6m(m+1), whose normalized lower
bound at m=80,A=233 is above 9/10. For r0 use
1-3/m-2/A>9/10. The last bound follows from
m/A<=80/233 and 4+6/m<=163/40. The checker gives exact rational
base inequalities for every estimate.

As in the preceding family, set

    P0=a0b0c0<=(11/10)A^3,
    P1=6A^2+22A+18,
    P2=11A+18<=(45/4)A.

Expanding the second term of (2) gives negative constant and linear
debts at most

    (27/100)mA^4 G, (83/100)mA^3 wG,

and positive quadratic and cubic reserves at least

    (9/40)mA^2w^2G, (1/2)mA w^3G.                 (5)

For the third term, write its small kernel as
(a0ell0+(a0ell1-ell0)w-ell1w^2)^2. Its constant, linear and quartic
coefficients are nonnegative; its possible negative coefficients are
bounded by

    (4/25)mA^3w^2D, (3/5)A^2w^3D.                 (6)

The cubic coefficient retains A^2, since
2gamma A(a0ell1-ell0)ell1 <=
2(9/500)(15/2)(21/10)A^2 <(3/5)A^2.

In the fourth term, the linear coefficient is positive because
P1r0-P0r1>=[6(9/10)-(11/10)2]m^2A^4>0.
The quartic coefficient is positive because

    6r1-P2r2=3m^3-106m^2-13m+336,

which becomes
3y^3+614y^2+40627y+856896 after m=80+y. Its quintic coefficient is
6epsilon r2 w^5I. The remaining possible debts are at most

    (3/500)mA^4G,
    (19/100)mA^3w^2I,
    (17/50)mA^2w^3I.                               (7)

The constant bound uses I<=G/(3A). The quadratic and cubic bounds
follow by dropping the positive parts and bounding respectively
epsilon(P2r0+P0r2) and epsilon P2r1. These are exactly the same rational
budgets as in outer overlap two, but with the new q/r positivity and
the explicitly recomputed quartic polynomial above.

The combined constant debt is at most (7/25)mA^4G. Use the last
comparison in (4) to pay it by
(7/25)mA^4h(A)F+(7/100)mA^2wF. Pay the linear debt by
G<=F/(3A), costing (83/300)mA^2wF. Because m/A<8/23,
the initial positive term in (2) retains

    (3/5)A^3F+(3/5)mA^2wF.                         (8)

Here 15/23-(7/25)(8/23)/1000>3/5 handles the constant coefficient,
and 1-7/100-83/300>3/5 handles the linear coefficient.

The combined quadratic debt is at most
(4/25+19/100)mA^3D <=(7/60)mA^2G.
Subtracting this from (5) leaves more than (1/10)mA^2w^2G.
For the cubic, the third-term debt in (6) costs at most
(1/5)A w^3G <=(1/400)mA w^3G, using m>=80.
The fourth-term debt costs at most (17/150)mA w^3G.
Thus its remaining reserve exceeds (1/3)mA w^3G.

The resulting complete coefficientwise lower bound is

    B(A,w-1)/R
      >=(3/5)A^3F+(3/5)mA^2wF
        +(1/10)mA^2w^2G+(1/3)mA w^3G
        +6epsilon r2 w^5I.                         (9)

## 4. Integer conductor and all large m

Write B(t,s)=sum_{j=0}^{d0}f_j t^(d0-j)(t+As)^j. All roots of F
are at least one, because its shifts are at most m-1 and A>=2m-2.
F covers all endpoint indices through 2m-4, wF covers 2m-3,
w^3G covers 2m-2=d0-1, and w^5I covers the top. Therefore the
conservative bound

    f_j>=N0 mu/(60A^(d0-1)) for every j<d0,
    f_d0>=0                                       (10)

follows from (9), using m/(m+1)>1/2. The
[signed-carry conductor](signed-carry-conductor-agent61.md) converts this
to an unscaled positive integer shift-word decomposition once the first
bound is at least d0(A-1).

The elementary estimates
N0>=256^m/(4m+1)^3, mu>=m^(2m-2)/(4*3^(2m)), A<3m imply

    N0 mu/(60A^(2m-2))
      >3^m/[240m^2(4m+1)^3],

where we deliberately weaken A^(2m-2) to (3m)^(2m) and use
256/81>3. Since d0(A-1)<6m^2, it suffices that

    3^m>=1440m^4(4m+1)^3.

This holds exactly at m=80 and persists because the ratio of the
polynomial factor at consecutive integers is at most ((m+1)/m)^7<3.
This proves every m>=80 at the original normalization. Multiplication
by C only reattaches allowed shifts, all at most A.

## 5. All remaining cases and the small rectangle

[FullMiddleThree61.py](../sims/FullMiddleThree61.py) supplies all 76
integer certificates for 4<=m<80. It reconstructs every carry output
coefficient by coefficient in the x,x+s basis, checks all multiplicities
are nonnegative, reattaches C, and supplements those exact identities
with two independent literal determinant evaluations per case.
Five larger diagnostic values also check all endpoint inequalities.

For m=3, the complete straight-rectangle identity is

    12! Omega(t)=462t(t+1)^2(t+2)^3(t+3)^3(t+4)^2(t+5).

The checker verifies its full coefficient vector directly against all
twenty-four determinant permutations. It has cap 5. At t=-5 it is
zero, whereas every degree-twelve shift word at cap at most 4 is
strictly positive; hence cap 5 is sharp. The rectangle has width 3
and longest-chain height 6, so this is precisely the repaired bound.

The complete finite run verifies 82 full determinant/compression or
rectangle coefficient identities, all 76 carry reconstructions,
154 independent literal evaluations, and 1,322 large-case endpoint
coordinates. These exact bounded checks complement the infinite proof;
they do not replace its dependence on m.
