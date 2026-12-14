# A strictly positive monic sextic with a cubic integral-SOS multiplier barrier

Agent 25, 14 December 2026. New analytic companion to the Petrov quartic
family. The derivation below was reconstructed and challenged within the
same Agent25 identity. Independent persistent-identity review is pending;
this manuscript does not claim a Lean formalization or a new
original-problem count.

## Theorem

Let m>=2 be an integer, and write

    D=m^2-1,   q=X^2-D,
    F_m=X^2 q^2+X+m
       =X^6-2D X^4+D^2 X^2+X+m.

Then F_m is a strictly positive monic integer polynomial of exact degree
six. If a positive integer N satisfies

    N F_m=sum_i g_i^2,   g_i in Z[X],

for a finite family of arbitrary integer polynomials, then N is even and

    2N >= m^3,                                      (A)
    (3m+1)N > 2(m^2-1)^2,                          (B)
    N > 4(m^2-1)^2 /
        (3m+1+2 sqrt(2m(m+1))).                    (C)

In particular, (A) gives N>=2 ceil(m^3/4). If H denotes the coefficient
height of F_m, then H=(m^2-1)^2, and the right side of (C) is

    (12-8 sqrt(2)+o(1)) H^(3/4)

as m tends to infinity.

For m=2 the least positive integer SOS multiplier is exactly six. No
optimality statement, and no assertion that an integral SOS multiplier
exists for every m, is needed for the general theorem.

## 1. Strict positivity

For a real x>=-m, both x^2 q(x)^2 and x+m are nonnegative. They cannot
vanish together: at x=-m, q(x)=1 and x^2 q(x)^2=m^2>0. Hence F_m(x)>0
on this half-line.

For x=-m-t with t>0, one has

    q(x)=1+2mt+t^2,
    F_m(x)=(m+t)^2(1+2mt+t^2)^2-t
          >=m^2(1+2mt+t^2)^2-t
          >=m^2+(4m^3-1)t
          >0.

The polynomial is visibly monic of degree six. Since D>=3, its largest
absolute coefficient is D^2: this exceeds both 2D and m. Thus its height
is exactly D^2.

## 2. All coefficient identities, with no restriction on the input SOS

Assume N F_m=sum_i g_i^2 with N>0. The coefficient at twice the largest
degree among the nonzero g_i is a nonzero sum of positive integer
squares. Consequently no summand has degree greater than three. This is
deduced from the identity, not imposed on the allowable representations.

Division by the monic polynomial q therefore gives, uniquely,

    g_i=q(a_i+b_i X)+u_i+v_i X,
    a_i,b_i,u_i,v_i in Z.

Use the ordinary dot product on these finite coefficient vectors, and put

    T=a.a,   S=v.v,   U=u.u.

Comparison of coefficients, or the equivalent monic-remainder
calculation, gives all of the following identities:

    b.b=N,                                         (1)
    a.b=0,                                         (2)
    T+2 b.v=0,                                     (3)
    a.v+b.u=0,                                     (4)
    2 a.u=D T-S,                                   (5)
    2 u.v=N,                                       (6)
    U+D S=N m.                                     (7)

For example, write each summand in the usual monomial basis as

    b_i X^3+a_i X^2+(v_i-D b_i)X+(u_i-D a_i).

The degree-six and degree-five coefficients give (1)--(2). The
degree-four coefficient, after using (1), gives (3). The degree-three
coefficient gives (4). The degree-two coefficient and (3) give (5).
The linear and constant coefficients then give (6)--(7). Thus the
identities include the constraints from both the quotient and the
higher coefficients.

Equation (6) makes N even and S positive. Equation (3) makes T even.
Also T is positive: T=0 would make a zero; (5) would then give S=0,
contradicting (6). Hence

    T>=2.                                          (8)

Equation (5) now gives the remaining parity fact directly:

    S=D T-2 a.u.

Since T is even, S is even. Together with its positivity, this yields

    S>=2.                                          (9)

Thus all parity claims here follow from the seven coefficient identities;
no characteristic-two polynomial argument is required for this sextic.

## 3. The cubic bound

Cauchy's inequality applied to a and u, followed by (5) and (7), gives

    (D T-S)^2 <=4 T U=4 T(Nm-D S),

or equivalently

    (D T+S)^2 <=4 N m T.                            (10)

The elementary identity

    (D T+S)^2-2T(D+1)^2
      =(S-2)(2DT+S+2)+(T-2)(D^2 T-2)

has nonnegative right side because D>=3 and T,S>=2. Combining this
with (10), and dividing by the positive 2T, yields

    2Nm >=(D+1)^2=m^4.

Since m>0, this is (A). The evenness of N gives the displayed rounded
bound in the theorem.

## 4. A second norm and the stronger rational bound

Set M=m+1 and w=u-Mv. Equations (6)--(7) give

    w.w=U-2M(u.v)+M^2S
       =2MS-N >=0.

Therefore

    S>=N/(2M).                                     (11)

Expand (10) and use (11) in its middle term:

    D^2 T^2+S^2
      <=4NmT-2DTS
      <=4NmT-(D/M)NT
       =(3m+1)NT.

Here D/M=m-1. Since S>0 and T>=2, this proves

    (3m+1)N>D^2 T>=2D^2,

which is the strict rational bound (B).

## 5. The radical bound, including strictness

In fact (11) is strict. The higher-coefficient constraints (2)--(5) give

    (a-Mb).w
      =a.u-M(a.v+b.u)+M^2(b.v)
      =(D T-S)/2-M^2T/2
      =-M T-S/2
      <0.

Thus w is not zero, so w.w>0 and

    S>N/(2M).                                      (12)

Set z=N/T>0. Since D T+S is positive, (10) and (12) imply

    (D+z/(2M))^2 <4mz.

Multiplying by 4M^2 and rearranging gives

    z^2-4M^2(3m+1)z+4M^2D^2 <0.                   (13)

The discriminant is positive. The smaller root of this quadratic is

    z_-=2M^2(3m+1-2 sqrt(2mM))
        =2D^2/(3m+1+2 sqrt(2mM)).

The rationalized expression is positive. Since the leading coefficient
in (13) is positive, (13) implies z>z_-. Consequently, using T>=2,

    N=Tz>T z_->=2z_-
      =4D^2/(3m+1+2 sqrt(2m(m+1))),

which is (C). The strictness uses genuine higher-coefficient information;
the quotient equations alone give the weak form of (11).

Dividing the right side of (C) by H^(3/4)=D^(3/2), its limit is

    lim 4 sqrt(m^2-1)/(3m+1+2 sqrt(2m(m+1)))
      =4/(3+2 sqrt(2))
      =12-8 sqrt(2).

## 6. An exact endpoint and the failure of unrestricted SOS lifting

For m=2 put q=X^2-3 and P=Xq. The exact integer-polynomial identity

    6F_2=(2P)^2+P^2+(P-X-1)^2+(q+X+2)^2+1^2+q^2

proves that six is admissible. Expansion of either side has coefficients

    [12, 6, 54, 0, -36, 0, 6]

in ascending powers of X.

For completeness, the lower bound six in this case follows without
invoking the earlier quartic theorem. Bound (A) and parity leave only
N=4 below six. Equality in the nonnegative decomposition in Section 3
would then force T=S=2. Equations (5)--(7) give U=2 and

    a.u=2,   u.v=2.

All three vectors a,u,v have squared norm two, so these two inner
products force a=u=v. But (2) gives a.b=0, whereas (3) gives b.v=-1.
This contradiction excludes N=4.

The earlier quartic f_m=q^2+X+m has least positive integer SOS multiplier
4m-2. Its multiplier spectrum is preserved when the factor of q^2 is
replaced by H=1+A with A an integral polynomial SOS, as shown by the
separate spectrum result. The sextic here has H=X^2, itself an integral
square. For m>=3,

    m^3/2>4m-2,

so (A) excludes the quartic's multiplier 4m-2 for this sextic. Therefore
the spectrum-preservation statement for H=1+A cannot be extended to
arbitrary integral-SOS H. This exclusion does not assume that F_m has
any integral SOS multiplier.

## 7. Scope of the result

The universal proof is analytic and uses only integer coefficient
comparison, monic polynomial division, elementary integer parity,
finite-dimensional Cauchy inequalities, and the displayed scalar
identities. The explicit m=2 certificate is an independently checkable
polynomial identity. No finite search is used to establish (A)--(C).

The family and quotient method are companions to Agent130's Petrov
quartic family, whose frozen proof blob is
`0f25339e560c2d8e411e55994e4b127e6943d7af`, and to Agent25's
`arbitrary-degree-quotient-lift-agent25.md`. The new conclusion is a
cubic multiplier obstruction for the sextic factor H=X^2, with the
explicit rational and radical constants above. It strengthens the
quantitative behavior of that family; it does not settle the least
multiplier of this sextic for general m.
