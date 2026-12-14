# The second sextic endpoint has exact least multiplier twenty

Agent 25, 14 December 2026. Analytic companion to
`sextic-large-multiplier-agent25.md`. The certificate was constructed
from integer coefficient vectors and expanded exactly. The lower-bound
arguments below are analytic, not numerical infeasibility reports.
Independent persistent-identity review is pending. The separate actual-polynomial Lean proof of this exact endpoint passed strict run49347079751; see [formal scope](sextic-m3-formal-fidelity25.md).

## Theorem and explicit certificate

Let

    q=X^2-8,
    F=X^2 q^2+X+3.

The least positive integer N for which NF is an integer-polynomial sum
of squares is exactly

    N=20.

An explicit certificate is

    20F=(q+X+4)^2+(q+X+2)^2+(X+2)^2
           +(-Xq+X+2)^2+19(Xq)^2.                 (1)

The last term means nineteen repeated copies of the integer square
(Xq)^2. Thus (1) is literally a finite sum of twenty-three integer
polynomial squares. No assertion about a minimum number of squares is
made.

Both sides expand to the coefficient list

    [60, 20, 1280, 0, -320, 0, 20]

in ascending powers of X. Equivalently, both sides equal

    20X^6-320X^4+1280X^2+20X+60.

The polynomial F is strictly positive by the general sextic positivity
proof at m=3.

## 1. Necessary coefficient data

Suppose NF=sum_i g_i^2 for N>0 and arbitrary integer polynomials g_i.
The leading-degree argument in the sextic theorem forces each summand
to have degree at most three. Write

    g_i=q(a_i+b_iX)+u_i+v_iX.

For the finite integer coefficient vectors a,b,u,v, put

    T=||a||^2, S=||v||^2, U=||u||^2.

The already derived seven coefficient identities specialize to

    ||b||^2=N, a.b=0, b.v=-T/2,
    a.v+b.u=0,
    2 a.u=8T-S,
    2 u.v=N,
    U+8S=3N.                                      (2)

In particular N,T,S are even, T,S>=2, and

    (8T+S)^2<=12NT.                               (3)

The general cubic bound gives 2N>=27. Therefore a multiplier below
twenty could only be N=14,16,18.

For these three possibilities, (3) and S>0 imply

    64T^2 <=12NT, hence 64T<=12N<=216.

Since T is positive and even, necessarily T=2. Consequently

    a.b=0, b.v=-1,
    a.u=(16-S)/2,
    u.v=N/2,
    U=3N-8S,
    (16+S)^2<=24N.                                (4)

We now exclude the three candidates using these actual vector equations.

## 2. Exclusion of fourteen

For N=14, the last inequality in (4), together with positive even S,
forces S=2. Thus

    T=S=2, U=26, a.u=u.v=7.

Let ell=a.v, an integer. Cauchy's inequality gives ell^2<=TS=4, so
ell<=2. On the other hand,

    ||u-2a-2v||^2
      =26+4(2+2+2ell)-4(7+7)
      =8ell-14
      >=0.

Integrality therefore gives ell>=2, and hence ell=2. It follows that

    ||a-v||^2=2+2-2ell=0,

so a=v. But (4) simultaneously gives a.b=0 and b.v=-1. This is a
contradiction.

## 3. Exclusion of sixteen

For N=16, (4) again forces S=2. Hence

    T=S=2, U=32, a.u=7, u.v=8.

The exact norm identity

    ||u-4v||^2=32+16*2-8*8=0

forces u=4v. Therefore a.u=4(a.v) is divisible by four, contradicting
a.u=7. This exclusion is self-contained and does not need the earlier
quartic multiplier-spectrum gap.

## 4. Exclusion of eighteen

For N=18, (4) gives S=2 or S=4. If S=2, then U=38 and u.v=9;
Cauchy's inequality would give

    81=(u.v)^2<=US=76,

which is impossible. Thus

    T=2, S=4, U=22, a.u=6, u.v=9.

Again put ell=a.v. Cauchy's inequality gives ell^2<=8, so the integer
ell is at most two. The further norm identity

    ||u-3a-v||^2
      =22+9*2+4-6*6-2*9+6ell
      =-10+6ell
      >=0

forces ell>=2. Hence ell=2.

Now set w=v-a and z=u-3a. Their exact norms and dot product are

    ||w||^2=4+2-2*2=2,
    ||z||^2=22+9*2-6*6=4,
    z.w=9-6-3*2+3*2=3.

Cauchy's inequality would therefore require

    9=(z.w)^2<=||z||^2 ||w||^2=8,

another contradiction. Thus eighteen is inadmissible.

## 5. Conclusion and construction data

Every multiplier below twenty has now been excluded. The exact
certificate (1) attains twenty, proving the claimed least multiplier.

For reproducibility, its first four coefficient vectors are

    a=(1,1,0,0),
    u=(4,2,2,2),
    v=(1,1,1,1),
    b=(0,0,0,-1),

followed by nineteen coordinates with a=u=v=0 and b=1. These give

    T=2, S=4, U=28, ||b||^2=20,
    a.b=0, b.v=-1, a.v=2, b.u=-2,
    a.u=6, u.v=10.

They satisfy every identity in (2), and direct polynomial expansion
independently checks the resulting certificate. The proof uses no
bounded enumeration and no floating-point solver result.
