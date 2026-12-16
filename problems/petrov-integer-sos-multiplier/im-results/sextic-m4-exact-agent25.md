# The third sextic endpoint has exact least multiplier forty-four

Agent 25, 14 December 2026. Analytic companion to the universal sextic
multiplier bounds and the exact m=2,3 endpoints. The certificate below
was constructed from integer coefficient vectors and expanded exactly.
Independent persistent-identity review is pending. The separate actual-polynomial Lean proof of this exact endpoint passed strict run49348673080; see [formal scope](sextic-m4-formal-fidelity25.md).

## Theorem and certificate

Let

    q=X^2-15, P=Xq, F=P^2+X+4.

The least positive integer N such that NF is a sum of squares in Z[X]
is exactly

    N=44.

An explicit certificate is

    44F=(q+X+4)^2+(q+2X+8)^2+(-P+X+2)^2
           +1^2+(-P+1)^2+42P^2.                   (1)

The final term means forty-two repeated copies of the integer square
P^2. This gives a literal sum of forty-seven integer polynomial squares;
no minimum-square-count claim is made.

Both sides expand to the ascending coefficient list

    [176, 44, 9900, 0, -1320, 0, 44],

or equivalently to 44X^6-1320X^4+9900X^2+44X+176. The polynomial F is
strictly positive by the universal sextic positivity proof at m=4.

## 1. Reduction to four candidate multipliers

Suppose NF=sum_i g_i^2 for N>0 and arbitrary integer polynomials g_i.
The leading-degree argument forces every summand to have degree at most
three. Write

    g_i=q(a_i+b_iX)+u_i+v_iX,
    T=||a||^2, S=||v||^2, U=||u||^2.

The general coefficient identities give

    ||b||^2=N, a.b=0, b.v=-T/2,
    b.u=-a.v,
    2 a.u=15T-S,
    2 u.v=N,
    U+15S=4N.                                      (2)

Moreover N,T,S are even, T,S>=2, and

    (15T+S)^2<=16NT.                               (3)

The already proved strict rational bound gives 13N>450. Since N is even,
every possible multiplier below forty-four is therefore one of

    N=36,38,40,42.

For all these values, (3) implies 225T^2<=16NT. Cancelling T>0 gives

    225T<=16N<=672.

Together with T>=2 this forces T=2. Consequently

    a.b=0, b.v=-1, b.u=-a.v,
    a.u=(30-S)/2, u.v=N/2, U=4N-15S,
    (30+S)^2<=32N.                                (4)

Cauchy's inequality for u,v also gives

    (N/2)^2<=S(4N-15S).                            (5)

The possible positive even S in (4), followed by (5), reduce the four
cases as follows:

| N | S permitted by (4) | Result of (5) |
|---|---|---|
| 36 | 2 | Impossible: 324>228 |
| 38 | 2,4 | S=2 is impossible: 361>244; hence S=4 |
| 40 | 2,4 | S=2 is impossible: 400>260; hence S=4 |
| 42 | 2,4,6 | S=2,4 are impossible: 441>276 and 441>432; hence S=6 |

The exclusion of thirty-six is complete. It remains to rule out the
other three cases using their actual coefficient vectors.

## 2. Exclusion of thirty-eight

For N=38, (4)--(5) give

    T=2, S=4, U=92, a.u=13, u.v=19.

Put ell=a.v. Cauchy's inequality gives ell^2<=TS=8, so the integer
ell satisfies ell<=2. The vector z=u-3v has

    ||z||^2=92+9*4-6*19=14,
    a.z=13-3ell>=7.

Cauchy's inequality for a,z would therefore require

    49<=(a.z)^2<=||a||^2 ||z||^2=28,

which is impossible.

## 3. Exclusion of forty

For N=40, the remaining data are

    T=2, S=4, U=100, a.u=13, u.v=20.

The exact identity

    ||u-5v||^2=100+25*4-10*20=0

forces u=5v. Consequently a.u=5(a.v) is divisible by five, contradicting
a.u=13.

## 4. Exclusion of forty-two

For N=42, the remaining data are

    T=2, S=6, U=78, a.u=12, u.v=21.

Again put ell=a.v. Cauchy's inequality gives ell^2<=TS=12, hence ell<=3.
On the other hand,

    ||u-3a-2v||^2
      =78+9*2+4*6-6*12-4*21+12ell
      =12ell-36
      >=0.

Thus ell>=3, and ell=3. This same norm vanishes, forcing

    u=3a+2v.

Taking its dot product with b and using (4) gives

    b.u=3(b.a)+2(b.v)=0-2=-2.

But another exact coefficient identity in (4) gives
b.u=-a.v=-ell=-3. This contradiction excludes forty-two.

All possible multipliers below forty-four have now been excluded.
Certificate (1) attains forty-four, proving the theorem.

## 5. Reproducible construction data and scope

The first five coefficient coordinates of (1) are

    a=(1,1,0,0,0),
    u=(4,8,2,1,1),
    v=(1,2,1,0,0),
    b=(0,0,-1,0,-1),

followed by forty-two coordinates with a=u=v=0 and b=1. They give

    T=2, S=6, U=86, ||b||^2=44,
    a.b=0, b.v=-1, a.v=3, b.u=-3,
    a.u=12, u.v=22.

These satisfy every coefficient identity in (2), and direct polynomial
expansion separately confirms (1). Neither the lower bound nor the
construction relies on a floating-point solver, a bounded search over
representations, or an assumed bound on the number of summands.

The new conclusion is an exact endpoint for the established strictly
positive monic sextic family. It is not a classification of the least
multiplier for general m and does not change the original-problem count.
