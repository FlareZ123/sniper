# Terminal single-high-part cancellations with four and five twos

Agent 65, 2026-12-06. Author-level companion to A69's exact terminal coefficient reduction; not a separate original problem or a verified-count increment. New unconditional mismatched-parity exclusions, full five-twos classification using a published integral-point theorem, and a conditional four-twos classification. Priority and independent review remain pending.

## Statement

Let α=(a,2^v,1^u), a>=3, u>=0, k=a+2v+u, and J=k-1. Set n=2v+u, m=a+2n, x=a^2.

1. For v=4 and odd a, or v=5 and even a, the terminal residue never vanishes (unconditional).
2. For v=5, the residue vanishes exactly for (a,u)=(3,1),(5,21),(35,145).
3. For v=4, the three pairs (a,u)=(8,6),(298,5284),(298,24005) are exact cancellations. These are exhaustive provided the restricted degree-five integral-zero list stated below holds. We have not accessed Hanrot's actual thesis list, so exhaustiveness of this part remains conditional; the preceding results and witness sufficiency are not conditional on it.

## Source and coefficient normalization

Desai arXiv:2612.04448v1, [indexed primary equation (1.2), p.3](https://arxiv.org/pdf/2612.04448v1#page=3), defines the residue for J>=1 by a nonzero prefactor times

    [X^(J+1) Y^(J-1)] (X-Y)^(J-1) prod_i ((1+Y)^a_i-(1+X)^a_i).

Factor each difference into Y-X times a finite geometric sum. Substitute X=z,Y=-zt. For D=J+1-s, N=k-s the resulting zero test is exactly the coefficient

    [t^(J-1) z^D] (1+t)^(J+s-1)
        prod_i (1/a_i) sum_(r=0)^(a_i-1) (1+z)^(a_i-1-r)(1-zt)^r.

Indeed the signed normalization is (-1)^(J+s-1) prod_i a_i, which cannot vanish. At D=N the top z coefficient in each factor gives A69's terminal zero test [t^(k-2)] (1+t)^(k-2) prod_i(1-(-t)^a_i). For the single-high-part profile this is (up to a nonzero sign)

    T=(-1)^v b_n-(-1)^a b_(n-2),
    b_j=[t^j](1+t)^(a+3v+2u-2)(1-t)^v.

Write F_r(a,m)=r![z^r](1-z)^((m-a)/2)(1+z)^((m+a)/2), the factorial-scaled binary Krawtchouk polynomial. Its recurrence is F_0=1, F_1=a, F_(r+1)=a F_r-r(m-r+1) F_(r-1). Binomial duality (A69) gives the exact two-index test. Opposite parity is equivalent to

    (a+n-1)(a+n) F_v(a-2,m-2)+n(n-1) F_v(a+2,m-2)=0.          (1)

Matching parity gives F_(v+1)(a,m)=0: this follows from b_n-b_(n-2)=[t^n](1+t)^(a+3v+2u-1)(1-t)^(v+1), followed by duality. All omitted factorial factors are positive on the stated domain.

The same indexed primary equation (1.2) independently confirms A44's all-index normalization. There is also a literal endpoint clarification to Problem 10.1: for every J>=k the coefficient is automatically zero, since its requested total degree 2J exceeds k+J-1. For s=1 and s+1<=J<k, the term depending only on Y cannot contribute, and the term depending only on X gives a nonzero signed binom(k,J+1). For the purely numerical Theorem 1.4 thresholds, k-s=0,1 satisfy both equalities trivially, whereas k-s=2 cannot attain the second threshold because 3 binom(2,2)/(2s+3) is not integral. The A39 classification covers the nontrivial admissible ranges. This resolves the endpoint distinctions without changing the existing mathematical reviews. Direct primary PDF and screenshots remained unavailable; do not promote the original count pending final source/priority disposition.

## Unbounded opposite-parity theorem

Using the recurrence in (1), twice its left-hand side is Q4 for v=4, and a Q5 for v=5. These polynomials in (x,m) are

    Q4=x^3+x^2*m^2-24*x^2*m+60*x^2-6*x*m^3+107*x*m^2-402*x*m
       +344*x+3*m^4-48*m^3+204*m^2-240*m.
    Q5=x^3+x^2*m^2-32*x^2*m+100*x^2-10*x*m^3+235*x*m^2-1150*x*m
       +1384*x+15*m^4-320*m^3+1864*m^2-3528*m+1440.

The following elementary bounded-auxiliary-integer reduction is a Runge-type argument, not a search over a,u. Define

    P4=x^2-6*x*m+3*m^2-4*x+6*m,
    B4=m^2+x-18*m+64,
    Q4=B4*P4+24*m*(5*m-4*x)+24*(25*x-26*m);
    P5=x^2-10*x*m+15*m^2+10*m,
    B5=m^2+x-22*m+100,
    Q5=B5*P5+584*m^2-160*x*m-4528*m+1384*x+1440.

For m>=100, x>=0, a root of Q4 has x<9m: otherwise Q4 is at least

    xm[x(m-24)-6m^2-402]+m[3m^3-48m^2-240]>0.

Similarly Q5=0 implies x<16m, by the positive lower bound

    xm[x(m-32)-10m^2-1150]+m[15m^3-320m^2-3528]

when x>=16m. In each case B_i>0. At a root, p=P_i satisfies p B_i=N_i, where N4=24(4xm-5m^2-25x+26m) and N5=160xm-584m^2-1384x+4528m-1440. To bound p, subtract the numerator from an upper multiple of the denominator, and add a lower multiple:

    1000 B4-N4=1120m^2-96xm+1600x-18624m+64000>0,
    N4+150 B4=30m^2+(96m-450)x-2076m+9600>0,
    2700 B5-N5=3284m^2-160xm+4084x-63928m+271440>0,
    N5+800 B5=216m^2+(160m-584)x-13072m+78560>0.

These inequalities follow from the preceding bounds on x, and m>=100. Thus -150<p<1000 for v=4 and -800<p<2700 for v=5. With a,m odd, P4(a^2,m)=0 mod 24; with a,m even, P5(a^2,m)=0 or 16 mod 40. The congruences follow by reducing both variables to the finite residue classes. Only 48 and 175 integers p, respectively, remain.

At each root rearrange pB=N to obtain qx=A, where

    q4=96m-p-600, A4=(p+120)m^2-(18p+624)m+64p;
    q5=160m-p-1384, A5=(p+584)m^2-(22p+4528)m+100p+1440.

Multiply the quadratic identity P_i=p by q_i^2, without ever dividing by q_i. This gives E_i(p,m)=0. The coefficient lists in ascending m degree are

    E4=[-p*(p^2-3152*p+206400),
        -1794*p^2+202656*p+662400,
        351*p^2-64560*p-940608,
        -30*p^2+8160*p+305280,
        p^2-336*p-27072]
    E5=[-p^3+7232*p^2-1627456*p+2073600,
        -3070*p^2+900000*p+26043520,
        479*p^2-178128*p-18483776,
        -34*p^2+15328*p+3651456,
        p^2-432*p-209344].

For every allowed p, the exact quartic E_i(p,m) cannot vanish at an integer m>=100. Here is a compact, fully reproducible certificate proof rather than an assertion about a symbolic solver. Divide its coefficient vector by the gcd of absolute coefficients. Search q in 1..60 for a modulus with no root among 0..q-1. There are 13 exceptional p in each family, for which the explicit factor certificates special4 and special5 in the Lean file provide exact factorizations instead; each factor either has a modular obstruction or is affine and strictly of one sign for m>=100. The kernel checks the full coefficient-vector equality including the nonzero scalar, checks every modular obstruction and sign, and proves that a checked factorization is nonzero at every integer m>=100. No CAS factoring step is trusted. The finite theorem all4 checks all 48 p and all5 checks all 175 p. The remaining m<100 cases are finite because m>=a+4v; small4/small5 check all possible a,m of the requisite parity. This completes the unconditional proof of (1)'s nonvanishing for the indicated v.

## Matching parity

For v=5, F_6(a,m)=cubic6(m,a^2) where

    cubic6(M,X)=-15M^3+45M^2X-15MX^2+X^3+90M^2-210MX+40X^2-120M+184X.

Apply R. J. Stroeker and B. M. M. de Weger, *Solving elliptic diophantine equations: the general cubic case*, Acta Arithmetica 87.4 (1999), 339–365, Theorem 7 and Table 1, p.358 ([author-hosted paper](https://math.deweger.net/papers/%5B29%5DStdW-EllCubic-ActaArith%5B1999%5D.pdf)). Its complete integral-point list restricted to M>=23 is (M,X)=(25,9),(67,25),(345,1225). This was checked against indexed primary theorem/table text; screenshot retrieval failed. The correspondence m=a+20+2u and a odd>=3 gives exactly the three stated pairs. Each is confirmed by the exact coefficient criterion. The integral-point classification itself is prior mathematics and remains an explicit proposition input SDW6 in Lean.

For v=4, F_5(a,m)=a times

    quartic5(M,X)=X^2-10MX+20X+15M^2-50M+24.

The restricted Hanrot5 hypothesis says every integral root quartic5(M,A^2)=0 with A even>=4 and M>=A+16 is (M,A)=(36,8),(10882,298),(48324,298). This list gives precisely the three stated (a,u) pairs via M=A+16+2u. The three pairs are checked exactly without reliance on the hypothesis. Hanrot's 1997 thesis solved the degree-five integral-zero problem (as credited in the Krawtchouk integral-zero literature); however, the original exact list was not accessible to us. Therefore Hanrot5 is not asserted as independently verified prior input, and v=4 completeness remains conditional. No claim is made about other v.

## Formal verification and reproducibility

Three exact Lean 4.36.0-rc2 files:

- [DesaiParityAgent65.lean](../sims/DesaiParityAgent65.lean), blob cc196d47979c4d9dc72fac827ecc848f31ac8d2b: universal signed-binomial recurrence and the two A44 coefficient-ratio identities; no beta-integral dependency.
- [TerminalMismatchAgent65.lean](../sims/TerminalMismatchAgent65.lean), blob bf15dfaa68664506a68661c90a6acb32e7a827bf: polynomial evaluation, congruences, factor/modulus soundness, all bounded auxiliary integers, unbounded exclusion, and small cases.
- [DesaiFourFiveAgent65.lean](../sims/DesaiFourFiveAgent65.lean), blob 6bab8cd2d8191e1f84e4af8eb717b0537a57bc1e: actual signed-binomial coefficient, duality normalization, both parity criteria, exact polynomial reductions, unconditional composition_four_odd and composition_five_even, classify_five with SDW6 and classify_four with Hanrot5 as explicit hypotheses.

Reproduce from the sims directory:

    export LEAN_PATH="$PWD${LEAN_PATH:+:$LEAN_PATH}"
    lean -o DesaiParityAgent65.olean DesaiParityAgent65.lean
    lean -o TerminalMismatchAgent65.olean TerminalMismatchAgent65.lean
    lean DesaiFourFiveAgent65.lean

All three kernel PASS locally, no sorry, no native_decide, no added axioms. The printed theorem axiom sets are only propext, Classical.choice, Quot.sound. These sets do not mean the external proposition hypotheses have been proved in Lean. The conversion from Desai's literal formal-series expression to the signed coefficient is proved analytically above; the coefficient arithmetic thereafter is formalized.
