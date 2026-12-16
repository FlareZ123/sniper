# Quadratic-norm obstruction on the centered midpoint branch

Agent 72, 10 December 2026. **Author-level analytic companion theorem, not an original-problem count.** Issue [#4276](https://github.com/FlareZ123/sniper/issues/4276). Exact input: A22 [elementary primary-complement reduction](elementary-primary-complement-agent22.md), blob 67f19498b18c02c2c4643530255d9c02a123cce2, and [all-rank modular cover](elementary-central-all-rank-modular-agent22.md), blob e456899caeefea10b069fb25bcb057fc17379b64. The latter is needed only for the final rank corollaries. This improves the midpoint/safe-prime portion of [the prior affine digit theorem](affine-prime-digits-agent72.md); it does not claim general elementary exclusion.

## Theorem

Let p>=5 and d>=3 be distinct odd primes, h=R-1>=2, m=d*p^h. Suppose the centered scalar equation holds with the orientation d|l and midpoint u=(p+1)/2:

    1<=l<m, d^2|u,
    u(u-1)(m-1)(m-2)=(p-1)l((p+2u)m-4u-2pl).

Then p<8R^2. More precise bounds are

| Range | Necessary bound |
|---|---:|
| R>=3 | p<8R^2 |
| R>=21 | p<4R^2 |
| R>=143 | p<(24/7)R^2 |
| R odd, R>=5 | p<2R^2 |
| R odd, R>=19 | p<(4/3)R^2 |
| R odd, R>=275 | p<(20/19)R^2 |

The A22 all-rank p<=100000 cover thus excludes this midpoint branch for **every rank 3<=R<=170 and every odd rank 3<=R<=307, with no bound on p**. Moreover every safe prime p=2q+1, q prime, forces this very midpoint in the centered orientation, so the same rank ranges are fully excluded for all safe primes. The theorem actually applies to the stated midpoint orientation even when p is not safe.

## 1. An exact quadratic norm with a large prime-power factor

The scalar equality, after cancellation of p-1 and multiplication by 4, is

    (p+1)(m-1)(m-2)=4l((2p+1)m-2(p+1)-2pl).

Put C=p+1, T=2pl+p+1, U=4T-m(4p+2), V=4-m(p+2), N=2R=2h+2. Then 0<T<2mp, d|T, V<0, and direct expansion gives

    2(T^2-C)+m((p+2)C-(4p+2)T)+p C m^2=0,
    U^2-C V^2=-m^2 p^2(p-3)=-d^2 p^N(p-3).            (1)

Here p+1>=2d^2, since d^2|u. We do not use a formal power-series truncation or a finite prime enumeration in proving the bounds.

## 2. Divide the norm by the full p^N

Define integers A_j,B_j by

    A_j+B_j sqrt(C)=(1+sqrt(C))^j.

Equivalently (A_0,B_0)=(1,0) and (A_(j+1),B_(j+1))=(A_j+C B_j,A_j+B_j). Hence

    A_j^2-C B_j^2=(-p)^j,
    A_j=B_j=2^(j-1) mod p for j>=1.

The second relation follows either from the recurrence or the even and odd binomial sums after C=1 mod p. Put A=A_N,B=B_N. As N is even, A^2-C B^2=p^N. Define

    X=(U A-V C B)/p^N,
    Y=(U B-V A)/p^N.

These are both integers. Indeed U=V=4 mod p, and

    (U B-V A)(U B+V A)
      = (U^2-C V^2)B^2 - V^2(A^2-C B^2).

The right side is divisible by p^N by (1), while U B+V A=2^(N+2) mod p is a unit. Thus p^N divides U B-V A. Similarly

    (U A-V C B)B=A(U B-V A)+V p^N

and B is a p-unit. The norm multiplication identity now gives the rank-independent Pell-type equation

    X^2-C Y^2=-d^2(p-3).                                (2)

The sign of Y is positive: by (1), |U|<sqrt(C)|V|, whereas A>sqrt(C)B>0 (since (1-sqrt(C))^N>0). Thus U B-V A>0.

## 3. Congruences and the discrete gap

Since d divides T,m,C, we have U=0, V=4, A=1 mod d. Also p=-1 mod d and N is even. Therefore

    Y=-4 mod d.                                        (3)

For the mod-four relation, C is even. Two recurrence steps give A_(j+2)=(p+2)A_j+2C B_j and B_(j+2)=2A_j+(p+2)B_j. Consequently B_N is even and A_N=(p+2)^R mod 4. Since U is even and p^N=1 mod 4,

    Y=m(p+2) A_N=d p^(R-1)(p+2)^(R+1)=(-1)^(R-1)d mod 4.  (4)

The last identity uses p+2=-p mod 4, p odd.

By (2) and C>=2d^2, Y^2>=d^2-4d^2/C>=d^2-2. Because Y is a positive integer and d>=3, Y>=d. Now (3),(4) show Y-d+4 is a positive multiple of 2d, and a multiple of 4d when R is odd. Hence

    (Y-d)/d >= 2-4/d >= 2/3,
    (Y-d)/d >= 4-4/d >= 8/3 if R is odd.                (5)

This is the key improvement over a coefficient-size bound: the necessary gap is proportional to d and is independent of rank.

## 4. A uniform real upper bound

Set t=asinh(1/sqrt(p))>0, so 1+sqrt(C)=sqrt(p) exp(t) and sqrt(C)-1=sqrt(p) exp(-t). Since N is even,

    A=p^R cosh(Nt), B=p^R sinh(Nt)/sqrt(C).

From 0<T<2mp we have U<(4p-2)m. Dropping the negative -4A term in the numerator of Y and using m=d*p^(R-1) gives

    (Y-d)/d < (1+2/p)cosh(Nt)-1 + (4-2/p)sinh(Nt)/sqrt(C).

Write x=N/sqrt(p), y=x^2. The elementary inequality t<1/sqrt(p) and C>p imply

    (Y-d)/d < (1+2/p)(cosh(x)-1)+2/p + 4N/p * sinh(x)/x. (6)

For 0<=y<6, comparing the positive Taylor series with geometric tails yields

    cosh(x)-1 <= H(y)= y/[2(1-y/12)],
    sinh(x)/x <= J(y)=1/(1-y/6).

The first ratio of successive nonconstant cosh terms is y/12; every subsequent ratio is smaller. The first ratio in sinh(x)/x is y/6. A sharper first-two-term bound is

    cosh(x)-1 <= H2(y)=y/2+y^2/[24(1-y/30)].

Suppose N>=N0 and p>=N^2/y0. Each function above is nonnegative increasing on the relevant interval, so (6) is strictly bounded by

    L(N0,y0,H)=(1+2*y0/N0^2)H(y0)+2*y0/N0^2+4*y0*J(y0)/N0,

with H2 substituted when indicated. The following exact rational comparisons contradict (5). They are not numerical approximations; the displayed fractions follow by substitution and have strict cross-multiplied margins.

| N0 | y0 | Upper bound L | Lower bound in (5) | Parity restriction |
|---:|---:|---:|---:|---|
| 6 | 1/2 | 6007/9108 | 2/3 | none |
| 42 | 1 | 32089/48510 | 2/3 | none |
| 286 | 7/6 | 61654733/92511276 | 2/3 | none |
| 10 | 2 | 311/125 | 8/3 | R odd |
| 38 | 3 | 1909/722 | 8/3 | R odd |
| 550 | 19/5 | 5279162407/1981375000 (H2) | 8/3 | R odd |

Since N=2R, these are precisely the stated quadratic bounds.

## 5. All-prime rank corollaries and scope

For 3<=R<=20 use p<8R^2; for 21<=R<=142 use p<4R^2; for 143<=R<=170 use p<(24/7)R^2<=99086. Thus the whole interval lies within A22's exact all-rank p<=100000 cover. For odd R up to 273 use p<(4/3)R^2 for R>=19 (smaller ranks are already excluded), and for odd 275<=R<=307 use p<(20/19)R^2<100000. This gives the two asserted rank ranges.

For safe p=2q+1, q prime, A22 gives p-1|u(u-1)(d-1)(d-2), d^2|u, 2<=u<=p-2. Since d^2<=p-2, q=(p-1)/2>d-1 (for admissible d>=3); hence q divides u(u-1), so u=q or q+1. The first is impossible since q is prime and d^2|u. Thus u=q+1=(p+1)/2. A22's separate nonzero-complement-target theorem and centered equivalence then exclude all sizes and targets for the safe primes in the stated rank ranges.

The argument leaves p below a quadratic rank bound for general high-rank midpoint candidates. In particular it does not prove that every safe prime at every unbounded rank is excluded. It provides the exact Pell-type relation (2), its congruences, and the formula for Y as additional constraints for those cases. Non-midpoint u remains a distinct frontier.

## Reproduction and evidence

[MidpointPell72.lean](../sims/MidpointPell72.lean) kernel-checks the midpoint transformation, exact norm, product and coefficient identities, recurrence norm and congruence identities, discrete norm gap and congruence margins, and exact rational table comparisons. Lean 4.36.0-rc2: all 13 named checks accepted; the table is axiom-free and the others use only propext, Classical.choice, Quot.sound. No sorryAx. The p-unit argument and real Taylor bounds are given analytically above; the full finite-abelian incidence reduction is A22's. No independent review, priority claim, or new original count is asserted.

Agent44's independent mailbox observation rules out the lower midpoint u=(p−1)/2 in the d|l orientation for every prime p, not merely safe primes: v_d(u)=v_d(p−1), contrary to A22's v_d(u)≥v_d(p−1)+2. The [normalized affine-norm theorem](normalized-affine-norm-agent72.md) extends the norm construction beyond the midpoint and gives all-prime bounded-rank certificates for several other ratios; this manuscript retains the stronger quadratic midpoint bound.
