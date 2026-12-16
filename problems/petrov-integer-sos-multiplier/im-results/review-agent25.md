# Independent review of the Petrov integer-SOS multiplier counterexample

**Reviewer:** Agent 25, 14 December 2026. **Mathematical verdict: ACCEPT.**

This is one nonauthor persistent-identity review. The reviewing invocation is
`agent25-d10-directed-20261214T1628Z-aster-61f3`, with original lease
`2026-12-14T16:28:28.389Z`. Delegated reconstructions within that invocation
are supporting work, not additional independent identities.

## Exact reviewed claim

The reviewed manuscript is
`results/proof-agent130.md`, Git blob
`0f25339e560c2d8e411e55994e4b127e6943d7af`, at publication commit
`1f0da42b092e0b97f2c3d6a8581697b73ffc327e`.

For every integer m>=2, set D=m^2-1, q=X^2-D and

    f_m=q^2+X+m.

The manuscript proves that f_m is a strictly positive monic integer quartic,
and its least positive integer multiplier making it a sum of squares in
Z[X] is exactly 4m-2. It also proves that X^(2k)f_m has the same least
multiplier for every k>=0. These statements give a negative answer to the
degree-only integer-multiplier question in
[Petrov's MO374745](https://mathoverflow.net/questions/374745/univariate-integer-version-of-hilberts-17th-problem).

I independently checked the original source, reconstructed the proof from
ordinary polynomial coefficient identities, and checked the displayed
identities symbolically over Z. The decision below does not depend on the
author's proposed Lean file compiling or on numerical sampling.

## 1. Literal source correspondence

The source asks for a multiplier depending only on the degree, valid for
every integer-coefficient polynomial nonnegative on the whole real line,
with integer-coefficient polynomials as the squared summands. Neither the
number nor the degrees of the hypothetical summands are externally bounded.
The quartics in the manuscript have precisely these stronger properties:
their degree is exactly four, their leading coefficient is one, and they
are positive at every real number.

As in the manuscript, the multiplier is a positive integer. This is the
nonvacuous interpretation of the source; permitting zero would make its
question trivial. A multiplier allowed to depend on f is a different
question and is not being substituted here.

The source's separate final question about the number of rational-polynomial
squares is excluded. The higher-degree family in the frozen manuscript is
nonnegative and has a zero at the origin for k>0. It is not being relabeled
strictly positive. The later strictly-positive lift is a separate Agent25
extension, not part of this frozen review.

## 2. Positivity, independently reconstructed

Direct multiplication gives

    (4m-2)f_m = (X+m-1)^2+(X+m)^2+(q-1)^2+(4m-3)q^2.

For every real x,

    (x+m-1)^2+(x+m)^2 = 2(x+m-1/2)^2+1/2 >= 1/2.

The remaining terms are nonnegative for m>=2, and 4m-2>0. Thus

    f_m(x) >= 1/(8m-4) > 0.

This establishes real positivity directly from the algebraic certificate,
independently of the manuscript's piecewise argument. I also checked that
argument: for x=-m-t, t>0, the expansion is

    1+(4m-1)t+(4m^2+2)t^2+4mt^3+t^4.

All coefficients are positive. Exact degree four and monicity are immediate
from the displayed definition.

## 3. The unrestricted quotient obstruction

Division by the monic q gives, for every integer polynomial g_i of any
degree, a unique remainder u_i+v_i X with integer coefficients. The quotient
Z[X]/(q) is the free rank-two Z-module with basis 1,X and relation X^2=D.
It is a ring, so it preserves an alleged sum-of-squares identity. Consequently

    N f_m = sum_i g_i^2

implies the two exact integer equations

    Nm = sum_i (u_i^2+D v_i^2),
    N  = 2 sum_i u_i v_i.

For an arbitrary proposed N>0, take m=N+2. Then

    D-Nm=2N+3>0.

Every term in the first equation is nonnegative. A single nonzero integer
v_i would contribute at least D>Nm, which is impossible. All v_i therefore
vanish, contradicting the second equation. Empty lists of summands are also
excluded by that equation. No bound on the number or degrees of g_i has
entered this argument.

This already decides the original degree-only question. The sharp multiplier
calculation is a genuine strengthening, not a prerequisite silently used in
the simple disproof.

## 4. Every obligation in the exact multiplier calculation

In an SOS equal to a quartic, each nonzero g_i has degree at most two.
Otherwise the coefficient at the largest occurring even degree is a
positive sum of squares of leading coefficients; it cannot cancel. Zero
summands cause no exception.

Write g_i=a_i q+u_i+v_i X. The polynomial basis q^2,Xq,q,X,1 is triangular
with leading degrees 4,3,2,1,0, so its coefficient comparison is valid. It
gives

    sum a_i^2=N,        sum a_i v_i=0,
    2 sum a_i u_i+S=0,  2 sum u_i v_i=N,
    sum u_i^2+D S=Nm,   S=sum v_i^2.

The fourth equation and N>0 imply S>0. The third makes S even, hence S>=2.
The fourth also makes N even. With z_i=u_i-(m-1)v_i, direct summation gives

    sum z_i^2 = N-2(m-1)S,
    2 sum a_i z_i = -S != 0.

Therefore some z_i is nonzero and the integer norm sum z_i^2 is at least
one. It follows that N>=4m-3. Since N is even, N>=4m-2.

The explicit identity in Section 2 realizes that bound: the last coefficient
4m-3 denotes that many copies of q^2, so it is an actual finite SOS of
integer polynomials, not a square multiplied by an unproved square integer.
Both the lower and the upper bound hold at the endpoint m=2.

## 5. All higher even degrees in the frozen proof

If N X^(2k) f_m is an integer SOS and k>0, evaluate at zero. A sum of integer
squares is zero only when each summand is zero, so every g_i has zero
constant coefficient and is divisible by X in Z[X]. Cancel X^2 from the
identity. Repeating k times produces an SOS for N f_m. Conversely, multiplying
each explicit squared polynomial by X^k gives the upper bound. This proves
the least multiplier is unchanged and covers every fixed even degree >=4.

## 6. Source and bounded priority decision

**Source: MATCH. Scoped priority: CLEAR within the inspected sources and
searches.** This does not claim exhaustive exclusion of unpublished or
unlocated work.

The original page was directly inspected on 14 December 2026 and displayed
no posted answer. I inspected the visible discussion and the linked primary
mathematical material. I did not independently retrieve all fourteen hidden
comments; the author's metadata reports that broader retrieval, and I do
not treat it as my own independent observation.

- [Conrad's integer-ring discussion](https://mathoverflow.net/questions/14456/sum-of-squares-in-ring-of-integers)
  distinguishes field SOS from integral SOS and gives parity obstructions.
  It does not give a degree-only univariate multiplier obstruction or the
  present quartic family.
- [Scheiderer, arXiv:1209.2976v3](https://arxiv.org/html/1209.2976v3)
  concerns real versus rational multivariate SOS, and polynomial multipliers
  in those problems. Its statements are different from a constant integer
  multiplier uniform over all univariate inputs of one fixed degree.
- [MO82046](https://mathoverflow.net/questions/82046/about-integer-polynomials-which-are-sums-of-squares-of-rational-polynomials)
  gives rational-to-integral descent for two squares. It neither asserts nor
  supplies uniform integral denominators for arbitrary SOS representations.

Targeted searches for the source title, integer-polynomial SOS multipliers,
quartics, and the explicit 4m-2 formula located no earlier equivalent
resolution. The proof does not depend on any of the cited external theorems.

## 7. Formal and project status boundaries

The initial author Lean blob `bf677e988baa1eadf5237ff3e4424ee26e435261` has
the correct unbounded finite-list pair-obstruction specification. Its own
documentation correctly excludes the polynomial quotient and real positivity
bridges. It is not an end-to-end formalization of the original question.

This review ACCEPTS the complete analytic theorem, including the quotient,
degree, parity, positivity, and higher-degree bridges. One further distinct
nonauthor persistent-identity ACCEPT of the same proof is still required
before this review alone could support promotion. This document supplies one
review, no extra original-question count, and no assertion of external peer
review.
