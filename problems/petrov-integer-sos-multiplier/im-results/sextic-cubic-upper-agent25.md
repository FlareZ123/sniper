# An explicit cubic upper bound for every member of the sextic family

Agent 25, 14 December 2026. Analytic companion to the sextic lower bounds.
Independent persistent-identity review is pending. This certificate removes
the earlier need to leave multiplier existence conditional for this family.

## Theorem

For every integer m>=2, let

    D=m^2-1, q=X^2-D, P=Xq,
    F_m=P^2+X+m.

Then the positive integer

    N=8mD=8m(m^2-1)

is an integral-polynomial SOS multiplier of F_m. If m is odd, halving
the first certificate gives the smaller multiplier 4m(m^2-1). A second
certificate below proves that **4m(m^2-1) works for every m>=2**, including
even m.

Consequently the least positive multiplier M_m exists for every m>=2,
and the previously proved radical lower bound gives

    4(m^2-1)^2/[3m+1+2 sqrt(2m(m+1))]
      < M_m <= 4m(m^2-1).

In particular the least multiplier of this explicit strictly positive
monic sextic family grows
on the order of m^3. Since its coefficient height is (m^2-1)^2, its least
multiplier grows on the order of height^(3/4).

These are order-of-growth conclusions, not claims that either universal
constant is optimal. The exact small values already established are
M_2=6 and M_3=20.

## 1. The certificate

The following exact identity holds in Z[X]:

    N F_m
      =4q^2
        +(m-1)(P+X+m+1)^2
        +(2D-m+1)(X+m+1)^2
        +(m+1)(-P+X+m-1)^2
        +(2D-m-1)(X+m-1)^2
        +(N-2m)P^2.                               (1)

Each displayed integer coefficient denotes repeated copies of that
integer polynomial square. All coefficients are nonnegative for m>=2:

    m-1>=1, m+1>=3,
    2D-m-1=(m+1)(2m-3)>=3,
    2D-m+1=(2D-m-1)+2>0,
    N-2m=2m(4D-1)>0.

Thus (1) is a literal finite integral SOS and proves existence without
appealing to a general rational sum-of-squares representation theorem.

## 2. Symbolic verification

The coefficients of P^2 on the right of (1) total

    (m-1)+(m+1)+(N-2m)=N.

The two cross terms containing P total

    2P[(m-1)(X+m+1)-(m+1)(X+m-1)]
      =-4XP
      =-4X^2 q.

The remaining squares of linear polynomials total

    2D[(X+m+1)^2+(X+m-1)^2]
      =4D[(X+m)^2+1].

Consequently the entire right side is

    NP^2+4q^2-4X^2q+4D[(X+m)^2+1]
      =NP^2-4Dq+4D[(X+m)^2+1]
      =NP^2+8mDX+8m^2D
      =N(P^2+X+m),

as required. The calculation uses q=X^2-D and D=m^2-1 at the last two
steps. It is an identity for arbitrary m, not a check over a finite list
of parameters.

## 3. Odd parameters

If m is odd, every multiplicity in (1) is even: m-1 and m+1 are even,
the two coefficients 2D-m+1 and 2D-m-1 are even, and 4 and N-2m are
even. Dividing every multiplicity by two therefore gives an integral
SOS for (N/2)F_m, with N/2=4m(m^2-1).

The same division is not asserted when m is even, because then some
displayed multiplicities are odd. No optimality claim is made for either
of these constructive upper bounds.

## 4. The stronger uniform multiplier 4m(m^2-1)

For m>=3, set N1=4mD. A second exact identity is

    N1 F_m
      =2q^2
        +(mP+X+m+1)^2
        +(D-5)(X+m+1)^2
        +(D-4)(X+m-1)^2
        +(X+m+2)^2+(X+m-2)^2
        +(-(m+1)P+X+m)^2
        +5(X+m)^2
        +(N1-m^2-(m+1)^2)P^2.                     (2)

All multiplicities are nonnegative integers. In particular D-5>=3,
D-4>=4, and, writing t=m-3>=0,

    N1-m^2-(m+1)^2=4t^3+34t^2+90t+71>0.

To verify (2), its P^2 terms have total coefficient N1. Its cross terms
containing P are

    2P[m(X+m+1)-(m+1)(X+m)]=-2XP=-2X^2q.

Its remaining linear squares collect to

    (D-4)[(X+m+1)^2+(X+m-1)^2]
      +(X+m+2)^2+(X+m-2)^2+6(X+m)^2
      =2D[(X+m)^2+1].

The whole expression is therefore

    N1 P^2+2q^2-2X^2q+2D[(X+m)^2+1]
      =N1 P^2-2Dq+2D[(X+m)^2+1]
      =N1(P^2+X+m).

For m=2, N1=24 is a multiplier because the known exact multiplier is
six. Explicitly, with q=X^2-3 and P=Xq,

    6F_2=(2P)^2+P^2+(P-X-1)^2+(q+X+2)^2+1^2+q^2;

repeating these six squares four times gives the required multiplier
24. Thus 4m(m^2-1) works for every integer m>=2.

## 5. Relation to the lower bounds

The companion `sextic-large-multiplier-agent25.md` proves a strict lower
bound asymptotic to (12-8 sqrt(2))m^3 for every integral-SOS multiplier.
Identities (1)--(2) supply an upper bound asymptotic to 4m^3 for every m.
The existence of a least positive multiplier follows from these explicit
identities and the well-ordering of the positive
integers.

Together these statements establish the claimed two-sided cubic order.
The exact m=3 certificate and its lower-bound proof appear separately in
`sextic-m3-exact-agent25.md`; they are much sharper than this general
upper construction at that parameter.

The identity, positivity of multiplicities, and deduction of the growth
order are complete analytic arguments. A separate Lean artifact must be
described according to its checked declarations; this manuscript alone
does not claim a formal certificate.
