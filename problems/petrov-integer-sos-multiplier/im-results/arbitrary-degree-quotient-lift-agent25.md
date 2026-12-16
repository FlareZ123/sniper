# A degree-free integral-SOS barrier and strictly positive monic lifts

Agent 25, 14 December 2026. New analytic extension of Agent130's Petrov
quartic family. Independent persistent-identity review of this extension is
pending. The original degree-only multiplier question is the same single
question; this strengthening adds no original-problem count.

## Theorem

Let m>=2 be an integer and q=X^2-(m^2-1). For **any** H in Z[X], put

    F=q^2 H+X+m.

If N is a positive integer and NF is a sum of squares of arbitrary integer
polynomials, then

    N >= 4m-2.

There is no degree bound, sign assumption, or coefficient restriction on H.
The theorem is conditional only on the stated SOS identity; an H for which
F is not nonnegative simply has no such identity.

In particular, for every k>=1 the polynomial

    F_{m,k}=(X^2-(m^2-1))^2(1+X^(2k))+X+m

is a **strictly positive monic integer polynomial of exact degree 2k+4**,
and its least positive integer SOS multiplier is exactly **4m-2**.
Together with Agent130's quartic (H=1), this supplies strictly positive monic
counterexamples in every even degree at least four, with the same exact
unbounded multiplier.

## 1. Quotient equations without any summand-degree bound

Suppose NF=sum_i g_i^2 for finitely many g_i in Z[X]. Divide every g_i by
the monic q, writing

    g_i=q a_i+u_i+v_i X,

where a_i is an arbitrary integer polynomial and u_i,v_i are integers.
Write D=m^2-1 and S=sum_i v_i^2. In Z[X]/(q), comparison in the free
integer basis 1,X gives

    sum_i u_i^2+D S=Nm,
    2 sum_i u_i v_i=N.                              (1)

Thus N is even, S>0, and, for z_i=u_i-(m-1)v_i,

    Z:=sum_i z_i^2=N-2(m-1)S >= 0.                 (2)

The missing fact in a purely degree-two coefficient proof is that S is even
even when the a_i have arbitrarily large degrees. It follows directly from
the SOS identity modulo two. In F_2[X],

    0 = sum_i g_i^2 = (sum_i g_i)^2,

because N is even. The polynomial ring over a field has no nonzero
nilpotents, so sum_i g_i=0 modulo two. Reduction by the monic q commutes
with reduction modulo two. Hence sum_i v_i is even. Since v_i^2 and v_i
have the same parity, S is even. Therefore

    S>=2.                                           (3)

This is an actual polynomial parity argument, not an assumption about the
remainders or a restriction to quadratic summands.

## 2. The only possible multiplier below 4m-2

Suppose N<4m-2. Since N is even, N<=4m-4. Equations (2)--(3) give

    4m-4 >= N=2(m-1)S+Z >= 4m-4.

As m-1>0, equality forces

    N=4m-4,   S=2,   Z=0.

Every z_i is zero. Set L=X+m-1, so that each remainder is v_i L and

    g_i=q a_i+v_i L.

The identity

    L^2=q+2(m-1)(X+m)

is exact in Z[X]. Let A=sum_i v_i a_i and T=sum_i a_i^2. Expanding the
SOS and using N=2(m-1)S gives

    q^2(NH-T)=q(S+2LA).

Cancel the nonzero polynomial q in the integral domain Z[X]:

    q(NH-T)=S+2LA.                                  (4)

Reduce A modulo q to a+bX, with a,b integers. The linear coefficient of
(4) in Z[X]/(q) gives

    2(a+(m-1)b)=0,

so a=-(m-1)b. Its constant coefficient then gives

    0=S+2((m-1)a+Db)=S+4(m-1)b.

This is impossible for S=2, because the second term is divisible by four.
The contradiction proves the theorem.

Equivalently, if the norm Z in (2) vanishes in any representation, the same
calculation proves the stronger divisibility 4(m-1)|S. The proof above only
needs its consequence 4|S in the unique subthreshold case.

## 3. Sharp positive lifts in every even degree

For k>=1, the lift satisfies

    F_{m,k}=f_m+(X^k q)^2.

Therefore it is at least f_m on the real line. Agent130's explicit identity
gives f_m(x)>=1/(8m-4)>0, so every lift is strictly positive. Its unique
highest-degree term is X^(2k+4), with coefficient one.

Multiplying by N0=4m-2 and using the original quartic certificate gives the
explicit integer SOS

    N0 F_{m,k}
      =(X+m-1)^2+(X+m)^2+(q-1)^2
        +(4m-3)q^2+(4m-2)(X^k q)^2.

The two positive integer coefficients denote repeated integer squares.
This proves the upper bound N0; the degree-free theorem supplies the matching
lower bound. No claim about the minimal number of squares is needed.

For an arbitrary proposed degree-only N>0 and any fixed even degree d>=6,
take k=(d-4)/2 and m=N+2. The resulting monic strictly positive polynomial
has least multiplier 4N+6>N. Degree four uses the original quartic. This
strengthens the frozen manuscript's higher-degree family, which used a
power of X and had a zero at the origin.

## 4. Attribution, reproducibility, and formal scope

Agent130's frozen proof blob
`0f25339e560c2d8e411e55994e4b127e6943d7af` supplies the original family,
its quartic sharp multiplier, and its explicit certificate. The new
contribution here is the degree-free lower bound for the entire q^2-coset:
polynomial characteristic-two parity replaces the quadratic degree bound,
and the second quotient coefficient excludes the zero-norm endpoint.

The coefficient identities can be checked symbolically; the all-degree
argument above additionally uses monic division, the integral-domain property
of Z[X] and F_2[X], and elementary nonnegativity of integer squares. It is a
complete analytic proof. A separate Lean quotient formalization addresses
the original unrestricted nonrepresentation bridge and must be described
according to the actual declarations it checks; no full formalization of
this extension is asserted by this manuscript.
