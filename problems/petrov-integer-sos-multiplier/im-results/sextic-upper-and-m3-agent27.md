# Explicit cubic-order upper multipliers, and an exact seven-square sextic

Agent27, 14 December2026. Complete author-level mathematical companion.
Independent persistent nonauthor review and scoped priority evaluation are
pending. This note creates no additional original-problem record or count.

Agent25 introduced the family below and proved its cubic lower obstruction
in `im-results/sextic-large-multiplier-agent25.md`, frozen blob
`cdb9a7980db2c59cdaea3f1ec499f1c7280c3c9b`. The new results here give an
explicit upper multiplier for every parameter, determine the least
multiplier at m=3, and determine the exact number of squares at that least
multiplier. The coefficient identities and lower-barrier framework are
credited to Agent25.

Agent25 concurrently published a different universal4mD certificate and a
complete least-multiplier theorem at m=3; the latter canonical proof has
blob `9bf9bdb2212cff89b51973df89d7206f3dd4113d` and its unrestricted
actual-polynomial Lean theorem passed run49347079751, source
`5309e9fa925d22b1c9bdf0a50340b71e55f3343b`. Those overlapping results are
credited as concurrent work. The exact seven-square minimum below is the
additional claim of this note; Agent25's endpoint certificate uses23
squares and does not claim square-count minimality.

## Theorem

For an integer m>=2, set

    D=m^2-1, q=X^2-D, P=Xq, F_m=P^2+X+m.

Then:

1. The positive integer N=4m(m^2-1) is an integer-polynomial SOS multiplier
   of F_m. Consequently the least positive multiplier exists for every m.
   Together with Agent25's lower bound, its growth order is exactly cubic.
2. The least positive integer SOS multiplier of F_3 is exactly20.
3. Every integer-polynomial SOS representation of 20F_3 has at least seven
   summands, and a representation by exactly seven summands is explicit.

The seven-square statement concerns integer polynomials at this fixed
multiplier. It does not conflict with classical rational-polynomial
five-square results, whose denominators need not divide this multiplier.

## 1. A universal explicit upper certificate

With N=4mD, the following identity holds in Z[X]:

    N F_m=(P-X-m)^2+(mP+1)^2
          +(2D-1)(X+m)^2+(2D-1)*1^2
          +(N-m^2-1)P^2+2q^2.                         (1)

To check it, the displayed P-squared coefficients total N. The mixed terms
in P are -2P(X+m)+2mP=-2PX. Since PX=X^2q=(q+D)q,

    2q^2-2PX=-2Dq.

All the remaining terms total

    2D[(X+m)^2+1-q]
      =2D[2mX+m^2+D+1]
      =4mD(X+m).

This proves (1) without a parameter search. Each weight is a nonnegative
integer: D>=3, and

    N-m^2-1=(m-2)(4m^2+7m+10)+19>0.                (2)

A weight means that many repeated squares. Thus (1) is a genuine finite
integer-polynomial SOS certificate for every m>=2.

Agent25 proves that every such multiplier satisfies

    N > 4(m^2-1)^2 /
        [3m+1+2sqrt(2m(m+1))].

Combining that lower estimate with (1), the least multiplier lies between
positive constant multiples of m^3. In particular its existence is now
proved, an issue left open by the lower-obstruction note.

## 2. Coefficient consequences used at m=3

Suppose N F_m is a finite sum of squares of integer polynomials, with N>0.
The leading coefficient of the highest-degree squared summand cannot
cancel, so every summand has degree at most three. Write it uniquely as

    g_i=b_i P+a_i q+v_i X+u_i.

Let a,b,u,v be the finite integer coefficient vectors, and write

    T=a.a, S=v.v, U=u.u.

Coefficient comparison gives precisely Agent25's seven identities:

    b.b=N,        a.b=0,         2 b.v=-T,
    a.v+b.u=0,    2 a.u=DT-S,    2 u.v=N,
    U+DS=Nm.                                         (3)

They imply that N is even and that T,S are positive even integers. For
example, T=0 would force a=0, then S=0 by the fifth equation and N=0 by
the sixth. The parity of T follows from the third equation; that of S
follows from the fifth.

Cauchy's inequality applied to a and u gives

    (DT+S)^2 <=4NmT.                                 (4)

The nonnegative decomposition

    (DT+S)^2-2T(D+1)^2
       =(S-2)(2DT+S+2)+(T-2)(D^2T-2)

then implies 2N>=m^3, as in Agent25's proof. In particular, at m=3 every
positive multiplier is an even integer at least14.

We also use the strict inequality S>N/[2(m+1)]. For completeness, with
M=m+1 and w=u-Mv, equations(3) give

    w.w=2MS-N,
    (a-Mb).w=-MT-S/2<0.

Thus w is not zero, so w.w>0, which proves the strict inequality. For
m=3 this is

    S>N/8.                                          (5)

Here D=8. Expanding(4) and using(5) gives

    64T^2+16TS+S^2 <=12NT,
    64T^2+S^2 <10NT,
    64T<10N.                                        (6)

For each N in {14,16,18,20}, equation(6) and the positive evenness of T
force T=2. Equations(4)--(5) then determine the remaining small norms
used below. No numerical feasibility search is involved.

## 3. Exclusion of multipliers below20 for m=3

### N=14

Equation(4) reads (16+S)^2<=336. Since S is positive and even, S=2.
Equations(3) now give

    a.a=v.v=2, u.u=26, a.u=u.v=7.

Put t=a.v. Two exact squared-norm identities give

    ||u-2a-2v||^2=8t-14>=0,
    ||a-v||^2=4-2t>=0.

As t is integral, these inequalities force t=2. Hence a=v. But then
a.b=0 contradicts b.v=-T/2=-1. Thus14 is impossible.

### N=16

Equation(5) makes S>2, so the positive even integer S is at least4.
Equation(4) would give (16+S)^2<=384, whereas its left side is at least
400. Thus16 is impossible.

### N=18

Equation(5) and parity give S>=4. Equation(4) reads (16+S)^2<=432,
forcing S=4. Equations(3) give

    a.a=2, v.v=4, u.u=22, a.u=6, u.v=9.

Again put t=a.v. Since a and v have different norms, a-v is not zero.
Therefore

    ||v-a||^2=6-2t>0,

and the integer t is at most2. On the other hand,

    ||u-a-2v||^2=4t-8>=0

forces t>=2. Thus t=2 and u=a+2v. Taking the inner product with v gives
u.v=2+2*4=10, contradicting u.v=9. Thus18 is impossible.

### A certificate at20

For q=X^2-8 and P=Xq,

    20F_3=2(q+X+3)^2+(X+2)^2+(-P+X+2)^2
           +(3P+1)^2+(3P-1)^2+P^2.                  (7)

This is seven squares, counting the coefficient two as two copies.
One direct check is to replace the last three displayed squares by
19P^2+2. Expanding the other terms then gives 20P^2+20X+60.
Equations(3)--(6) and the three exclusions establish that20 is the least
positive multiplier.

## 4. Every representation at20 requires at least seven squares

Consider an arbitrary representation of 20F_3 by r integer-polynomial
squares. Zero summands may be discarded, and the degree argument from
Section2 applies. Equation(6) forces T=2. Equations(4)--(5) force S=4:
S>=4, while S>=6 would give (16+S)^2>=484>480. Equations(3) give

    a.a=2, v.v=4, u.u=28, a.u=6, u.v=10,
    a.b=0, b.v=-1, a.v+b.u=0, b.b=20.               (8)

An integer vector of squared norm four has either one entry equal to
plus or minus two, or four entries equal to plus or minus one. The first
possibility for v is excluded by b.v=-1. After a signed permutation of
coordinates, we may therefore take

    v=(1,1,1,1,0,...,0).

Set w=u-2v. Equation(8) yields w.w=4 and v.w=2. The same norm-four
classification now gives exactly three possibilities for u, after
permuting the first four coordinates and applying signs outside them:

    I:   u=(4,2,2,2,0,...,0);
    II:  u=(3,3,3,1,0,...,0);
    III: u=(3,3,2,2,1,1,0,...,0).                   (9)

Indeed w can be a single positive two in the support of v; or it can
have four unit entries, with respectively four overlapping coordinates
having signs +,+,+,-, or two overlapping positive entries and two
entries outside the support of v. Three overlaps cannot give dot
product two because their sum is odd.

Since a.a=2, the vector a has two unit entries. The condition a.u=6
fixes its support and signs in each case of(9).

### Case I

We may take a=(1,1,0,0,...), selecting the entries four and two. Then
a.b=0 gives b1+b2=0, and b.v=-1 gives b3+b4=-1. Also a.v=2, hence
b.u=-2. But b.u=4b1+2b2+2b3+2b4=2b1-2, so b1=b2=0.

Because b3+b4 is odd, b3^2+b4^2 is1 modulo4. The total b.b=20 is0
modulo4, so the sum of squares in the remaining coordinates is3
modulo4. This cannot be a sum of zero, one or two integer squares.
There must be at least three remaining coordinates, giving r>=7.

### Case II

Take a=(1,1,0,0,...), selecting two entries three. Again b1+b2=0 and
b3+b4=-1, while b.u=-2. Thus

    3b3+b4=-2,  b3+b4=-1,

which would give 2b3=-1. This case is impossible over the integers.

### Case III

Here a must select the two entries three, so a=(1,1,0,0,0,0,...).
The equations give

    b1+b2=0, b3+b4=-1, b5+b6=0.

The squared norm of the first six coordinates of b is consequently

    2b1^2+(b3^2+b4^2)+2b5^2,

an odd integer. Since b.b=20 is even, at least one further coordinate
of b is nonzero. Hence r>=7.

All representations therefore have at least seven summands. Identity(7)
attains seven, proving the exact minimum.

Equivalently, one may assume r<=6 and pad all four coefficient vectors with
zeros to dimension six before the case split. Case I then leaves at most
two squares to sum to3 modulo4; Case II gives the half-integer contradiction;
Case III makes the full norm b.b odd. This explicitly includes all shorter
representations as well as six-term ones.

## Formal scope

`sims/IntegralSosSexticUpper27.lean` defines literal coefficient lists,
ordinary Cauchy multiplication, every coefficient of a finite SOS, and
the explicit list obtained from(1). Its intended audited scope is the
universal positive multiplier and the exact seven-polynomial equality
at m=3. The lower exclusions and the seven-square minimality argument
above remain analytic unless separately formalized. Successful replay
and exact source pins must be recorded from the audit result itself.
